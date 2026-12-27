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
            #expect(try mailbox.rfc5322 == rfc5322)
        }

        @Test
        func `a mailbox whose domain is not a host name has no RFC 6531 mailbox`() throws {
            let rfc5322 = try IETF.RFC.`5322`.Mailbox("jane@my_host.example")
            #expect(throws: IETF.RFC.`6531`.Mailbox.Error.self) { try IETF.RFC.`6531`.Mailbox(rfc5322) }
        }

        @Test
        func `an RFC 5321 address becomes an RFC 6531 mailbox and back`() throws {
            let rfc5321 = try IETF.RFC.`5321`.EmailAddress("jane@example.com")
            let mailbox = try IETF.RFC.`6531`.Mailbox(rfc5321)

            #expect(mailbox.address == "jane@example.com")
            #expect(try mailbox.rfc5321 == rfc5321)
        }

        @Test
        func `an empty quoted local part of RFC 5321 or 5322 has no RFC 6531 mailbox`() throws {
            let refusal = IETF.RFC.`6531`.Mailbox.Error.invalidLocalPart(.invalidQuotedString("\"\""))
            let rfc5321 = try IETF.RFC.`5321`.EmailAddress("\"\"@example.com")
            #expect(throws: refusal) { try IETF.RFC.`6531`.Mailbox(rfc5321) }
            let rfc5322 = try IETF.RFC.`5322`.Mailbox("\"\"@example.com")
            #expect(throws: refusal) { try IETF.RFC.`6531`.Mailbox(rfc5322) }
        }
    }
}
