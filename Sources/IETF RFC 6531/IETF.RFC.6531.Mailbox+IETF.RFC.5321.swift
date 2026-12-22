public import IETF_RFC_5321

extension IETF.RFC.`6531`.Mailbox {

    public var rfc5321: IETF.RFC.`5321`.EmailAddress {
        get throws(ConversionError) {
            guard isASCII else {
                throw .nonASCIICharacters
            }
            let localPart: IETF.RFC.`5321`.EmailAddress.LocalPart
            do throws(IETF.RFC.`5321`.EmailAddress.LocalPart.Error) {
                localPart = try IETF.RFC.`5321`.EmailAddress.LocalPart(self.localPart.description)
            } catch {
                throw .notRepresentableAsRFC5321(.invalidLocalPart(error))
            }
            do throws(IETF.RFC.`5321`.EmailAddress.Error) {
                return try IETF.RFC.`5321`.EmailAddress(
                    displayName: displayName,
                    localPart: localPart,
                    domain: domain
                )
            } catch {
                throw .notRepresentableAsRFC5321(error)
            }
        }
    }
}

extension IETF.RFC.`6531`.Mailbox {

    public init(_ rfc5321: IETF.RFC.`5321`.EmailAddress) throws(Error) {
        let localPart: LocalPart
        do throws(LocalPart.Error) {
            localPart = try .init(String(describing: rfc5321.localPart))
        } catch {
            throw .invalidLocalPart(error)
        }
        self.init(
            displayName: rfc5321.displayName,
            localPart: localPart,
            domain: rfc5321.domain
        )
    }
}
