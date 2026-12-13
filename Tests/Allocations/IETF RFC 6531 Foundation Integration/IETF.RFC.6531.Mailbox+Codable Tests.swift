#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import IETF_RFC_6531
    import IETF_RFC_6531_Foundation_Integration
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.6531.Mailbox.encode(to:)`() throws {
            let mailbox = try IETF.RFC.`6531`.Mailbox("user@example.com")
            let encoder = JSONEncoder()
            Self.record("IETF.RFC.`6531`.Mailbox.encode(to:)", expected: 11) {
                do { Benchmark.consume(try encoder.encode(mailbox)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.init(from:)`() throws {
            let data = try JSONEncoder().encode(IETF.RFC.`6531`.Mailbox("user@example.com"))
            let decoder = JSONDecoder()
            Self.record("IETF.RFC.`6531`.Mailbox.init(from:)", expected: 22) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`6531`.Mailbox.self, from: data)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.encode(to:)`() throws {
            let localPart = try IETF.RFC.`6531`.Mailbox.LocalPart("user")
            let encoder = JSONEncoder()
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.encode(to:)", expected: 4) {
                do { Benchmark.consume(try encoder.encode(localPart)) } catch {}
            }
        }

        @Test
        func `IETF.RFC.6531.Mailbox.LocalPart.init(from:)`() throws {
            let data = try JSONEncoder().encode(IETF.RFC.`6531`.Mailbox.LocalPart("user"))
            let decoder = JSONDecoder()
            Self.record("IETF.RFC.`6531`.Mailbox.LocalPart.init(from:)", expected: 6) {
                do { Benchmark.consume(try decoder.decode(IETF.RFC.`6531`.Mailbox.LocalPart.self, from: data)) } catch {}
            }
        }
    }
#endif
