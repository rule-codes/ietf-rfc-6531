public import IETF_RFC_1123
public import IETF_RFC_5890

extension IETF.RFC.`6531`.Mailbox {

    public enum Error: Swift::Error, Equatable {
        case missingAtSign
        case invalidLocalPart(_ underlying: LocalPart.Error)
        case invalidDomain(_ underlying: IETF.RFC.`1123`.Domain.Error)
        case invalidInternationalizedDomain(_ underlying: IETF.RFC.`5890`.IDNA.Error)
    }
}

extension IETF.RFC.`6531`.Mailbox.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .missingAtSign:
            return "Email address must contain @"

        case .invalidLocalPart(let error):
            return "Invalid local-part: \(error)"

        case .invalidDomain(let error):
            return "Invalid domain: \(error)"

        case .invalidInternationalizedDomain(let error):
            return "Invalid internationalized domain: \(error)"
        }
    }
}

extension IETF.RFC.`6531`.Mailbox.Error: Swift.Hashable {}
