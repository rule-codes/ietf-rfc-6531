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
        let displayName: String?
        let addressBytes: ArraySlice<Byte>

        if let angle = Self.angleAddress(bytes) {
            var name = String(
                String(decoding: angle.name, as: UTF8.self)
                    .trimming(.ascii.whitespaces)
            )
            if name.count >= 2, name.hasPrefix("\""), name.hasSuffix("\"") {
                name = Self.unescapedFromQuotedString(String(name.dropFirst().dropLast()))
            }
            displayName = name.isEmpty ? nil : name
            addressBytes = angle.address
        } else {
            displayName = nil
            addressBytes = ArraySlice(bytes)
        }

        guard let atIndex = addressBytes.lastIndex(of: ASCII.Code.commercialAt.byte) else {
            throw Error.missingAtSign
        }

        let localPart: LocalPart
        do throws(LocalPart.Error) {
            localPart = try LocalPart(
                String(decoding: addressBytes[..<atIndex], as: UTF8.self)
            )
        } catch {
            throw Error.invalidLocalPart(error)
        }

        let domainOctets = addressBytes[atIndex...].dropFirst().map(UInt8.init(bitPattern:))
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

    private static func angleAddress(
        _ bytes: [Byte]
    ) -> (name: ArraySlice<Byte>, address: ArraySlice<Byte>)? {
        var quoted = false
        var escaped = false
        var name = bytes.prefix { byte in
            if escaped {
                escaped = false
            } else if quoted, byte == ASCII.Code.reverseSolidus.byte {
                escaped = true
            } else if byte == ASCII.Code.quotationMark.byte {
                quoted = !quoted
            } else if !quoted, byte == ASCII.Code.lessThanSign.byte {
                return false
            }
            return true
        }
        if quoted {
            name = bytes.prefix { $0 != ASCII.Code.lessThanSign.byte }
        }
        let rest = bytes.dropFirst(name.count).dropFirst()
        guard rest.contains(ASCII.Code.greaterThanSign.byte) else { return nil }
        return (name, rest.prefix { $0 != ASCII.Code.greaterThanSign.byte })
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
