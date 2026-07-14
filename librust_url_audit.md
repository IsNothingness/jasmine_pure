# librust.so URL Audit

Generated from:

- `android/app/src/main/jniLibs/arm64-v8a/librust.so`
- `android/app/src/main/jniLibs/armeabi-v7a/librust.so`
- `android/app/src/main/jniLibs/x86_64/librust.so`

Command pattern used:

```powershell
rg -uuu -a -n -o -- 'https?://[A-Za-z0-9._~:/?#@!$%&()*+,;=-]{1,260}' android\app\src\main\jniLibs
```

Notes:

- `rg -uuu` is required because `.so` files are ignored by gitignore-style rules.
- Some raw hits include adjacent printable strings from the binary, such as `GLOBAL_RESOURCE` or `install_idlatestVersiondownloadUrlchangeLog`. The normalized list below separates likely URL bodies from those adjacent labels where possible.
- Presence of a URL is not proof of malicious behavior. These entries are intended as a manual review checklist.
- The two AWS Lambda domains originally found in `librust.so` have been replaced in all three ABI binaries with the same-length reserved `.invalid` domain shown below, so accidental native telemetry/export attempts cannot resolve to the original service.

## Blocked original Lambda URLs

| Original URL/domain | Current replacement | Seen in | Notes |
| --- | --- | --- | --- |
| `https://ilsfsfkt75kp2nnfievnqcjmza0ooksc.lambda-url.us-west-2.on.aws` | `https://0000000000000000000000000000000000000000000000000000.invalid` | arm64-v8a, armeabi-v7a, x86_64 | Looked like `jmbackend/0.1.0` / OTLP endpoint. |
| `https://6ib4vimleel7ljjuf3o6ovevmi0hsekc.lambda-url.us-west-2.on.aws` | `https://0000000000000000000000000000000000000000000000000000.invalid` | arm64-v8a, armeabi-v7a, x86_64 | Raw hit was adjacent to key-like material and `application/x-protobuf`. |

## High-priority app/backend URLs

| URL | Seen in | Notes |
| --- | --- | --- |
| `https://cdn.comicsparks.work/cfg/jasmine` | arm64-v8a, armeabi-v7a, x86_64 | Looks like remote config/update metadata. Raw scan often appends `GLOBAL_RESOURCE`. Flutter no longer calls `app_config`, so this should not be used by the app update path. |
| `https://0000000000000000000000000000000000000000000000000000.invalid/jmbackend/0.1.0` | armeabi-v7a, x86_64 | Blocked replacement for the original OTLP/backend endpoint. |
| `https://0000000000000000000000000000000000000000000000000000.invalid/install_idlatestVersiondownloadUrlchangeLogjmbackend/0.1.0` | arm64-v8a | Blocked replacement; raw scan still includes adjacent labels. |
| `https://0000000000000000000000000000000000000000000000000000.invalid/Content-Typetext/planMIICXAIBAAKBgQC4C1gberr4/5ksHtbXPczvUEPelW6pQhOIXsFC0xNuF30HgGLT2rxH3F6MuId8pNj1TgfQfqfVoQVhp6ShhfU4KwnI9JH/n3EWygoRGiY6VlxDOOB9vUwRAXs/JSa5715HJahnxxYXxASUJUkrgTnha8iS9y82V3odE7` | arm64-v8a, armeabi-v7a, x86_64 | Blocked replacement for the suspicious raw hit. |

## Format/schema/documentation URLs

| URL | Seen in | Notes |
| --- | --- | --- |
| `http://www.idpf.org/2007/opf` | arm64-v8a, armeabi-v7a, x86_64 | EPUB/OPF namespace. |
| `http://calibre.kovidgoyal.net/2009/metadata` | arm64-v8a, armeabi-v7a, x86_64 | Calibre metadata namespace. |
| `http://purl.org/dc/elements/1.1/` | arm64-v8a, armeabi-v7a, x86_64 | Dublin Core namespace. |
| `http://purl.org/dc/terms/` | arm64-v8a, armeabi-v7a, x86_64 | Dublin Core namespace. |
| `http://www.w3.org/2001/XMLSchema-instance` | arm64-v8a, armeabi-v7a, x86_64 | XML schema namespace. |
| `http://ns.adobe.com/xmp/extension/` | armeabi-v7a, x86_64 | Adobe XMP namespace. |
| `http://ns.adobe.com/xap/1.0/` | armeabi-v7a | Adobe XMP/XAP namespace. |
| `http://www.w3.org/1999/xhtml` | arm64-v8a, armeabi-v7a, x86_64 | XHTML namespace. |
| `http://www.daisy.org/z3986/2005/ncx/` | arm64-v8a, armeabi-v7a, x86_64 | EPUB NCX namespace. |
| `https://docs.rs/rustls/latest/rustls/manual/_03_howto/index.html#unexpected-eof` | arm64-v8a, armeabi-v7a, x86_64 | Rustls documentation string. Raw scan appends nearby words in some ABIs. |
| `https://docs.rs/getrandom#nodejs-es-module-support` | arm64-v8a, armeabi-v7a, x86_64 | getrandom documentation string. Raw scan appends nearby words. |
| `https://android.googlesource.com/toolchain/llvm-project` | arm64-v8a, armeabi-v7a, x86_64 | Android LLVM/toolchain source reference. |

## Raw URL-like hits

These are the exact URL-like strings emitted by the scanner, deduplicated by value.

```text
http://calibre.kovidgoyal.net/2009/metadata
http://ns.adobe.
http://ns.adobe.com/xap/1.0/
http://ns.adobe.com/xmp/extension/
http://purl.org/dc/elements/1.1/
http://purl.org/dc/terms/
http://www.daisy.org/z3986/2005/ncx/
http://www.idpf.org/2007/opf
http://www.w3.org/1999/xhtml
http://www.w3.org/2001/XMLSchema-instance
https://0000000000000000000000000000000000000000000000000000.invalid/Content-Typetext/planMIICXAIBAAKBgQC4C1gberr4/5ksHtbXPczvUEPelW6pQhOIXsFC0xNuF30HgGLT2rxH3F6MuId8pNj1TgfQfqfVoQVhp6ShhfU4KwnI9JH/n3EWygoRGiY6VlxDOOB9vUwRAXs/JSa5715HJahnxxYXxASUJUkrgTnha8iS9y82V3odE7
https://0000000000000000000000000000000000000000000000000000.invalid/install_idlatestVersiondownloadUrlchangeLogjmbackend/0.1.0
https://0000000000000000000000000000000000000000000000000000.invalid/jmbackend/0.1.0
https://android.googlesource.com/toolchain/llvm-project
https://cdn.comicsparks.work/cfg/jasmineGLOBAL_RESOURCE
https://docs.rs/getrandom#nodejs-es-module-supportinternal_codedescriptionunknown_code
https://docs.rs/rustls/latest/rustls/manual/_03_howto/index.html#unexpected-eofClientSessionMemoryCache
https://docs.rs/rustls/latest/rustls/manual/_03_howto/index.html#unexpected-eofClientSessionMemoryCachedescription()
https://docs.rs/rustls/latest/rustls/manual/_03_howto/index.html#unexpected-eofinternal
```

## Domain hits

```text
0000000000000000000000000000000000000000000000000000.invalid
cdn.comicsparks.work
```
