import IETF_RFC_5321
import IETF_RFC_5322
import Testing

@testable import IETF_RFC_6531

extension `IETF.RFC.6531.Mailbox Tests` {

    @Suite
    struct Conversion {

        @Test
        func `an RFC 5322 mailbox becomes an RFC 6531 mailbox and back`() throws {
            let rfc5322 = try IETF.RFC.`5322`.Mailbox("Jane <jane@example.com>")
            let mailbox = try IETF.RFC.`6531`.Mailbox(rfc5322)

            #expect(mailbox.address == "jane@example.com")
            #expect(mailbox.displayName == "Jane")
            #expect(try IETF.RFC.`5322`.Mailbox(mailbox) == rfc5322)
        }

        @Test
        func `an RFC 5321 address becomes an RFC 6531 mailbox and back`() throws {
            let rfc5321 = try IETF.RFC.`5321`.EmailAddress("jane@example.com")
            let mailbox = try IETF.RFC.`6531`.Mailbox(rfc5321)

            #expect(mailbox.address == "jane@example.com")
            #expect(try IETF.RFC.`5321`.EmailAddress(mailbox) == rfc5321)
        }
    }
}
