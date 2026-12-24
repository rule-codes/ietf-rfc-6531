public import IETF_RFC_1123
public import IETF_RFC_5322

extension IETF.RFC.`6531`.Mailbox {

    public var rfc5322: IETF.RFC.`5322`.Mailbox {
        get throws(ConversionError) {
            guard isASCII else {
                throw .nonASCIICharacters
            }
            let localPart: IETF.RFC.`5322`.Mailbox.LocalPart
            do throws(IETF.RFC.`5322`.Mailbox.LocalPart.Error) {
                localPart = try IETF.RFC.`5322`.Mailbox.LocalPart(self.localPart.description)
            } catch {
                throw .notRepresentableAsRFC5322(.localPart(error))
            }
            do throws(IETF.RFC.`5322`.Mailbox.Error) {
                return try IETF.RFC.`5322`.Mailbox(
                    displayName: displayName,
                    localPart: localPart,
                    domain: domain
                )
            } catch {
                throw .notRepresentableAsRFC5322(error)
            }
        }
    }
}

extension IETF.RFC.`6531`.Mailbox {

    public init(_ rfc5322: IETF.RFC.`5322`.Mailbox) throws(Error) {
        let localPart: LocalPart
        do throws(LocalPart.Error) {
            localPart = try .init(String(describing: rfc5322.localPart))
        } catch {
            throw .invalidLocalPart(error)
        }
        let domain: IETF.RFC.`1123`.Domain
        do throws(IETF.RFC.`1123`.Domain.Error) {
            domain = try IETF.RFC.`1123`.Domain(rfc5322.domain.name)
        } catch {
            throw .invalidDomain(error)
        }
        self.init(
            displayName: rfc5322.displayName,
            localPart: localPart,
            domain: domain
        )
    }
}
