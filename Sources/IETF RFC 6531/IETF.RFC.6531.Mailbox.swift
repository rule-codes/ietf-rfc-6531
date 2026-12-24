import ASCII
public import Byte
public import IETF_RFC_1123
import IETF_RFC_5890
import INCITS_4
import Standard_Library_Extensions

extension IETF.RFC.`6531` {

    public struct Mailbox: Hashable, Sendable {

        public let displayName: String?

        public let localPart: LocalPart

        public let domain: IETF.RFC.`1123`.Domain

        public init(
            displayName: String? = nil,
            localPart: LocalPart,
            domain: IETF.RFC.`1123`.Domain
        ) {
            if let displayName {
                let trimmed = String(displayName.trimming(.ascii.whitespaces))
                self.displayName = trimmed.isEmpty ? nil : trimmed
            } else {
                self.displayName = nil
            }
            self.localPart = localPart
            self.domain = domain
        }
    }
}

extension IETF.RFC.`6531`.Mailbox {

    public init(_ text: some StringProtocol) throws(Error) {
        guard text.utf8.contains(ASCII.Code.commercialAt.underlying) else { throw Error.missingAtSign }
        try self.init(utf8: text.utf8.map(Byte.init(bitPattern:)))
    }

    public init(utf8 bytes: [Byte]) throws(Error) {
        guard !bytes.isEmpty else { throw Error.missingAtSign }

        let displayName: String?
        let addressBytes: ArraySlice<Byte>

        if let openAngle = Self.openingAngle(bytes),
            let closeAngle = bytes[bytes.index(after: openAngle)...]
                .firstIndex(of: ASCII.Code.greaterThanSign.byte)
        {
            var name = String(
                String(decoding: bytes[bytes.startIndex..<openAngle], as: UTF8.self)
                    .trimming(.ascii.whitespaces)
            )
            if name.count >= 2, name.hasPrefix("\""), name.hasSuffix("\"") {
                name = Self.unescapedFromQuotedString(String(name.dropFirst().dropLast()))
            }
            displayName = name.isEmpty ? nil : name
            addressBytes = bytes[bytes.index(after: openAngle)..<closeAngle]
        } else {
            displayName = nil
            addressBytes = ArraySlice(bytes)
        }

        var lastAt: Int?
        for index in addressBytes.indices where addressBytes[index] == ASCII.Code.commercialAt.byte {
            lastAt = index
        }
        guard let atIndex = lastAt else {
            throw Error.missingAtSign
        }

        let localPart: LocalPart
        do throws(LocalPart.Error) {
            localPart = try LocalPart(
                String(decoding: addressBytes[addressBytes.startIndex..<atIndex], as: UTF8.self)
            )
        } catch {
            throw Error.invalidLocalPart(error)
        }

        let domainOctets = addressBytes[addressBytes.index(after: atIndex)...].map(UInt8.init(bitPattern:))
        let asciiDomain: [Byte]
        if domainOctets.allSatisfy({ $0 < 0x80 }) {
            asciiDomain = domainOctets.map(Byte.init(bitPattern:))
        } else {
            guard let domainText = String(validating: domainOctets, as: UTF8.self) else {
                throw Error.invalidInternationalizedDomain(.invalidLabel)
            }
            do throws(IETF.RFC.`5890`.IDNA.Error) {
                asciiDomain = try IETF.RFC.`5890`.IDNA.toASCII(domainText).utf8.map(Byte.init(bitPattern:))
            } catch {
                throw Error.invalidInternationalizedDomain(error)
            }
        }

        let domain: IETF.RFC.`1123`.Domain
        do throws(IETF.RFC.`1123`.Domain.Error) {
            domain = try IETF.RFC.`1123`.Domain(ascii: asciiDomain)
        } catch {
            throw Error.invalidDomain(error)
        }

        self.init(displayName: displayName, localPart: localPart, domain: domain)
    }
}

extension IETF.RFC.`6531`.Mailbox {

    private static func openingAngle(_ bytes: [Byte]) -> Int? {
        var quoted = false
        var escaped = false
        for index in bytes.indices {
            if escaped {
                escaped = false
            } else if quoted, bytes[index] == ASCII.Code.reverseSolidus.byte {
                escaped = true
            } else if bytes[index] == ASCII.Code.quotationMark.byte {
                quoted.toggle()
            } else if !quoted, bytes[index] == ASCII.Code.lessThanSign.byte {
                return index
            }
        }
        return quoted ? bytes.firstIndex(of: ASCII.Code.lessThanSign.byte) : nil
    }
}

extension IETF.RFC.`6531`.Mailbox {

    public var address: String {
        "\(localPart)@\(domain.name)"
    }

    public var isASCII: Bool {
        localPart.isASCII && (displayName?.utf8.allSatisfy { $0 < 0x80 } ?? true)
    }
}

extension IETF.RFC.`6531`.Mailbox: CustomStringConvertible {

    public var description: String {
        guard let displayName else {
            return address
        }

        let needsQuoting = displayName.utf8.contains { byte in
            guard byte < 0x80 else { return true }
            let code = ASCII.Code(byte)
            return !(code.isLetter || code.isDigit || code.isWhitespace)
        }

        let name = needsQuoting ? "\"\(Self.escapedForQuotedString(displayName))\"" : displayName
        return "\(name) <\(address)>"
    }

    private static func escapedForQuotedString(_ displayName: String) -> String {
        var escaped = ""
        for character in displayName {
            if character == "\\" || character == "\"" {
                escaped.append("\\")
            }
            escaped.append(character)
        }
        return escaped
    }

    private static func unescapedFromQuotedString(_ content: String) -> String {
        var unescaped = ""
        var pending = false
        for character in content {
            if !pending && character == "\\" {
                pending = true
                continue
            }
            unescaped.append(character)
            pending = false
        }
        return unescaped
    }
}
