public import IETF_RFC_5321

extension IETF.RFC.`5321`.EmailAddress {

    public init(_ mailbox: IETF.RFC.`6531`.Mailbox) throws(IETF.RFC.`6531`.Mailbox.ConversionError) {
        guard mailbox.isASCII else {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.nonASCIICharacters
        }
        let localPart: IETF.RFC.`5321`.EmailAddress.LocalPart
        do throws(IETF.RFC.`5321`.EmailAddress.LocalPart.Error) {
            localPart = try IETF.RFC.`5321`.EmailAddress.LocalPart(mailbox.localPart.description)
        } catch {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.notRepresentableAsRFC5321(
                .invalidLocalPart(error)
            )
        }
        do throws(IETF.RFC.`5321`.EmailAddress.Error) {
            self = try IETF.RFC.`5321`.EmailAddress(
                displayName: mailbox.displayName,
                localPart: localPart,
                domain: mailbox.domain
            )
        } catch {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.notRepresentableAsRFC5321(error)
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
