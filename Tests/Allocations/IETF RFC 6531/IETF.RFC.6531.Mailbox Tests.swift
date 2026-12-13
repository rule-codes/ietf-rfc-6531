#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_1123
    import IETF_RFC_5321
    import IETF_RFC_5322
    import IETF_RFC_6531
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.6531.Mailbox.init(_:)`() {
            Self.record("IETF.RFC.`6531`.Mailbox.init(_:)", expected: 55) {
                do { Benchmark.consume(try IETF.RFC.`6531`.Mailbox("user@example.com")) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.init(utf8:)`() {
            let bytes = "user@example.com".utf8.map(Byte.init(bitPattern:))
            Self.record("IETF.RFC.`6531`.Mailbox.init(utf8:)", expected: 54) {
                do { Benchmark.consume(try IETF.RFC.`6531`.Mailbox(utf8: bytes)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.init(displayName:localPart:domain:)`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            let localPart = mailbox.localPart
            let domain = mailbox.domain
            Self.record("IETF.RFC.`6531`.Mailbox.init(displayName:localPart:domain:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`6531`.Mailbox(localPart: localPart, domain: domain))
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.address`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            Self.record("IETF.RFC.`6531`.Mailbox.address", expected: 1) {
                Benchmark.consume(mailbox.address)
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.description`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("Jane <user@example.com>")
            Self.record("IETF.RFC.`6531`.Mailbox.description", expected: 2) {
                Benchmark.consume(mailbox.description)
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.isASCII`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            Self.record("IETF.RFC.`6531`.Mailbox.isASCII", expected: 0) {
                Benchmark.consume(mailbox.isASCII)
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.init(_:)`() {
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.init(_:)", expected: 1) {
                do { Benchmark.consume(try IETF.RFC.`6531`.Mailbox.LocalPart("user")) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.description`() throws {
            let localPart = try IETF.RFC.`6531`.Mailbox.LocalPart("user")
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.description", expected: 0) {
                Benchmark.consume(localPart.description)
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.isASCII`() throws {
            let localPart = try IETF.RFC.`6531`.Mailbox.LocalPart("user")
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.isASCII", expected: 0) {
                Benchmark.consume(localPart.isASCII)
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.isQuoted`() throws {
            let localPart = try IETF.RFC.`6531`.Mailbox.LocalPart("user")
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.isQuoted", expected: 0) {
                Benchmark.consume(localPart.isQuoted)
            }
        }

        @Test
        func `IETF.RFC.5321.EmailAddress.init(_:)`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            Self.record("IETF.RFC.`5321`.EmailAddress.init(_:)", expected: 3) {
                do { Benchmark.consume(try IETF.RFC.`5321`.EmailAddress(mailbox)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.5322.Mailbox.init(_:)`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            Self.record("IETF.RFC.`5322`.Mailbox.init(_:)", expected: 1) {
                do { Benchmark.consume(try IETF.RFC.`5322`.Mailbox(mailbox)) } catch {}
            }
        }
    }
#endif
