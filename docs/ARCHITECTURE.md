# Architecture

BloodPDF is structured as a capability-isolated Blood `0.0.25` workspace with zero third-party dependencies.

| Package | Capabilities | Responsibility |
|---|---|---|
| `pkg/pdf` | `[]` (pure) | Binary PDF object scanner (`%PDF-1.4`–`2.0`), `FlateDecode` zlib codec (`std.compress.deflate`), Catalog/Pages/Kids walker, content-stream text extraction (`BT/ET`, `Tj/TJ`, escaped literals, `<hex>` + UTF-16BE), search, content-stream find/replace & redaction, Markdown/HTML export, SHA-256 (`std.crypto.sha256_into`), spec-compliant PDF 1.4 writer with exact byte-offset `xref` table |
| `pkg/store` | `[.Fs]` | Binary PDF read/write, UTF-8 export, file SHA-256 hashing, path sandbox (`--read-root`, `--write-root`, `--read-only`, `..` traversal rejection), `MemFs` unit tests |
| `pkg/server` | `[.Fs, .Net, .Stdio]` | Localhost-only (`127.0.0.1`) HTTP/1.1 REST API, offline Studio UI (`/__ui`), and 20-tool quiet stdio MCP server enforcing `SandboxPolicy` on every call |
| `apps/bloodpdf` | `[.Fs, .Net, .Env, .Stdio, .Random]` | Single `1.04 MB` native binary seeding `std.crypto.SipKey.random()` at startup |

## Security Boundaries

- **Offline & zero telemetry:** No outbound network calls, no cloud uploads, no analytics.
- **Loopback only:** `serve` binds strictly to `127.0.0.1`.
- **Sandboxed MCP & API:** `--read-root`, `--write-root`, and `--read-only` block out-of-root paths, writes in read-only mode, and `..` traversal segments.
- **HashDoS resistance:** Internal object tables use keyed SipHash `std.SecureMap`.
- **Quiet MCP stdio:** Every line written to stdout in `mcp` mode is a strict JSON-RPC 2.0 frame.
