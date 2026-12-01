public import RFC_5322

extension IETF.RFC.`5322`.Mailbox {

    public init(_ mailbox: IETF.RFC.`6531`.Mailbox) throws(IETF.RFC.`6531`.Mailbox.ConversionError) {
        guard mailbox.isASCII else {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.nonASCIICharacters
        }
        let localPart: IETF.RFC.`5322`.Mailbox.LocalPart
        do throws(IETF.RFC.`5322`.Mailbox.LocalPart.Error) {
            localPart = try IETF.RFC.`5322`.Mailbox.LocalPart(mailbox.localPart.description)
        } catch {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.notRepresentableAsRFC5322(
                .localPart(error)
            )
        }
        do throws(IETF.RFC.`5322`.Mailbox.Error) {
            self = try IETF.RFC.`5322`.Mailbox(
                displayName: mailbox.displayName,
                localPart: localPart,
                domain: mailbox.domain
            )
        } catch {
            throw IETF.RFC.`6531`.Mailbox.ConversionError.notRepresentableAsRFC5322(error)
        }
    }
}
