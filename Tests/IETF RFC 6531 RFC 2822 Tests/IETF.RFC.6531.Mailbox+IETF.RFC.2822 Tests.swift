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
    }
#endif
