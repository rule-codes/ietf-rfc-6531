public import IETF_RFC_5321
public import IETF_RFC_5322

extension IETF.RFC.`6531`.Mailbox {

    public enum ConversionError: Swift::Error, Equatable {
        case nonASCIICharacters

        case notRepresentableAsRFC5321(_ underlying: IETF.RFC.`5321`.EmailAddress.Error)

        case notRepresentableAsRFC5322(_ underlying: IETF.RFC.`5322`.Mailbox.Error)
    }
}

extension IETF.RFC.`6531`.Mailbox.ConversionError: CustomStringConvertible {
    public var description: String {
        switch self {
        case .nonASCIICharacters:
            return "Cannot convert internationalized email address to ASCII-only format"

        case .notRepresentableAsRFC5321(let underlying):
            return "Cannot convert email address to RFC 5321: \(underlying)"

        case .notRepresentableAsRFC5322(let underlying):
            return "Cannot convert email address to RFC 5322: \(underlying)"
        }
    }
}

extension IETF.RFC.`6531`.Mailbox.ConversionError: Swift.Hashable {}
