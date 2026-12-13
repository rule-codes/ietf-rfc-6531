#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_2822
    import IETF_RFC_6531
    import IETF_RFC_6531_RFC_2822
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.6531.Mailbox.init(_:) from an RFC 2822 address`() throws {
            let addrSpec = try IETF.RFC.`2822`.AddrSpec(IETF.RFC.`6531`.Mailbox("user@example.com"))
            Self.record("IETF.RFC.`6531`.Mailbox.init(_:)", expected: 8) {
                do { Benchmark.consume(try IETF.RFC.`6531`.Mailbox(addrSpec)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.2822.AddrSpec.init(_:)`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            Self.record("IETF.RFC.`2822`.AddrSpec.init(_:)", expected: 4) {
                do { Benchmark.consume(try IETF.RFC.`2822`.AddrSpec(mailbox)) } catch {}
            }
        }
    }
#endif
