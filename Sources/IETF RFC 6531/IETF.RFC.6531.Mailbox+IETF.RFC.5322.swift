public import IETF_RFC_5322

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

extension IETF.RFC.`6531`.Mailbox {

    public init(_ rfc5322: IETF.RFC.`5322`.Mailbox) throws(Error) {
        let localPart: LocalPart
        do throws(LocalPart.Error) {
            localPart = try .init(String(describing: rfc5322.localPart))
        } catch {
            throw .invalidLocalPart(error)
        }
        self.init(
            displayName: rfc5322.displayName,
            localPart: localPart,
            domain: rfc5322.domain
        )
    }
}
