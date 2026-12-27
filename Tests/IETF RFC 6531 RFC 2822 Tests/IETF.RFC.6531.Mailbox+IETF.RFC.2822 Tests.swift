#if RFC_2822
    import IETF_RFC_2822
    import IETF_RFC_6531
    import IETF_RFC_6531_RFC_2822
    import Testing

    @Suite
    struct `IETF.RFC.6531.Mailbox+IETF.RFC.2822 Tests` {

        @Test
        func `an address specification round-trips through a mailbox`() throws {
            let addrSpec = try IETF.RFC.`2822`.AddrSpec(localPart: "john.doe", domain: .init("example.com"))
            let mailbox = try IETF.RFC.`6531`.Mailbox(addrSpec)

            #expect(mailbox.address == "john.doe@example.com")
            #expect(try IETF.RFC.`2822`.AddrSpec(mailbox) == addrSpec)
        }

        @Test
        func `an empty quoted local part or a domain literal has no RFC 6531 mailbox`() throws {
            let empty = try IETF.RFC.`2822`.AddrSpec(localPart: "\"\"", domain: .init("example.com"))
            #expect(throws: IETF.RFC.`6531`.Mailbox.Error.invalidLocalPart(.invalidQuotedString("\"\""))) {
                try IETF.RFC.`6531`.Mailbox(empty)
            }
            let literal = try IETF.RFC.`2822`.AddrSpec(localPart: "john", domain: .init("[127.0.0.1]"))
            let error = try #require(throws: IETF.RFC.`6531`.Mailbox.Error.self) {
                try IETF.RFC.`6531`.Mailbox(literal)
            }
            guard case .invalidDomain = error else {
                Issue.record("\(error)")
                return
            }
        }
    }
#endif
