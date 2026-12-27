# ietf-rfc-6531

Use this package when you need an email address whose local part may contain non-ASCII text, as SMTPUTF8 allows, such as 用户@example.com.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-6531", branch: "main")`
- `.product(name: "IETF RFC 6531", package: "ietf-rfc-6531")`
- `.product(name: "IETF RFC 6531 Foundation Integration", package: "ietf-rfc-6531")`
- `.product(name: "IETF RFC 6531 RFC 2822", package: "ietf-rfc-6531")`, which needs `traits: ["RFC_2822"]` on the `.package` line

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 6531` (library)
- `IETF RFC 6531 Foundation Integration` (library)
- `IETF RFC 6531 RFC 2822` (library)

## Traits

- `RFC_2822`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_6531

- `IETF.RFC.6531` (enum)
- `IETF.RFC.6531.Mailbox` (struct)
- `IETF.RFC.6531.Mailbox.ConversionError` (enum)
- `IETF.RFC.6531.Mailbox.Error` (enum)
- `IETF.RFC.6531.Mailbox.LocalPart` (struct)
- `IETF.RFC.6531.Mailbox.LocalPart.Error` (enum)
