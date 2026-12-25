import ASCII
import IETF_RFC_5322

extension IETF.RFC.`6531`.Mailbox {

    public struct LocalPart: Hashable, Sendable {
        package let storage: Storage
    }
}

extension IETF.RFC.`6531`.Mailbox.LocalPart {

    public init(_ text: some StringProtocol) throws(Error) {
        let text = String(text)
        let bytes = text.utf8

        guard let first = bytes.first, let last = bytes.last else { throw Error.empty }

        let byteCount = bytes.count
        guard byteCount <= Limits.maxUTF8Length else { throw Error.tooLong(byteCount) }

        if first == UInt8(ascii: "\"") {
            guard byteCount >= 2, last == UInt8(ascii: "\"") else {
                throw Error.invalidQuotedString(text)
            }

            guard Self.isValidQuotedContent(bytes.dropFirst().dropLast()) else {
                throw Error.invalidQuotedString(text)
            }

            self.storage = .quoted(text)
        } else {

            if first == UInt8(ascii: ".") || last == UInt8(ascii: ".") {
                throw Error.leadingOrTrailingDot(text)
            }

            var previousWasDot = false
            for byte in bytes {
                if byte == UInt8(ascii: ".") {
                    if previousWasDot {
                        throw Error.consecutiveDots(text)
                    }
                    previousWasDot = true
                } else {
                    previousWasDot = false
                }
            }

            var rest = bytes[...]
            while true {
                let end = rest.firstIndex(of: UInt8(ascii: ".")) ?? rest.endIndex
                let atom = rest[..<end]
                guard Self.isValidUTF8Atom(atom) else {
                    throw Error.invalidUTF8Atom(String(decoding: atom, as: UTF8.self))
                }
                guard end != rest.endIndex else { break }
                rest = rest[rest.index(after: end)...]
            }

            self.storage = .utf8DotAtom(text)
        }
    }
}

extension IETF.RFC.`6531`.Mailbox.LocalPart {

    public var isASCII: Bool {
        description.utf8.allSatisfy({ $0 < 0x80 })
    }

    public var isQuoted: Bool {
        switch storage {
        case .quoted: true
        case .utf8DotAtom: false
        }
    }
}

extension IETF.RFC.`6531`.Mailbox.LocalPart {

    private static func isValidUTF8Atom(_ bytes: some Swift::Collection<UInt8>) -> Bool {
        guard !bytes.isEmpty else { return false }

        for byte in bytes where byte < 0x80 {
            guard IETF.RFC.`5322`.isAtext(ASCII.Code(byte)) else {
                return false
            }
        }
        return true
    }

    private static func isValidQuotedContent(_ bytes: some Swift::Collection<UInt8>) -> Bool {
        guard !bytes.isEmpty else { return false }

        var iterator = bytes.makeIterator()
        while let byte = iterator.next() {
            if byte == UInt8(ascii: "\\") {
                guard let next = iterator.next(), (32...126).contains(next) else {
                    return false
                }
            } else if byte < 0x80,
                !(32...33).contains(byte), !(35...91).contains(byte),
                !(93...126).contains(byte)
            {
                return false
            }
        }
        return true
    }
}

extension IETF.RFC.`6531`.Mailbox.LocalPart: CustomStringConvertible {

    public var description: String {
        switch storage {
        case .utf8DotAtom(let text), .quoted(let text):
            text
        }
    }
}
