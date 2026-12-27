import IETF_RFC_1123
import IETF_RFC_1123_Foundation_Integration
public import IETF_RFC_6531

extension IETF.RFC.`6531`.Mailbox: Encodable, Decodable {

    private enum CodingKeys: String, CodingKey {
        case displayName
        case localPart
        case domain
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.init(
            displayName: container.contains(.displayName)
                ? try container.decode(String?.self, forKey: .displayName) : nil,
            localPart: try container.decode(LocalPart.self, forKey: .localPart),
            domain: try container.decode(IETF.RFC.`1123`.Domain.self, forKey: .domain)
        )
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if let displayName {
            try container.encode(displayName, forKey: .displayName)
        }
        try container.encode(localPart, forKey: .localPart)
        try container.encode(domain, forKey: .domain)
    }
}
