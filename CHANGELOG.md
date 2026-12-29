# Changelog

## 0.1.0 — 2026-12-29

- Initial release of **BloodPDF**, an offline PDF editor, 24-command CLI, local Studio UI, and 20-tool sandboxed stdio MCP server written in pure Blood `0.0.25` with zero third-party dependencies.
- 4-package capability-isolated workspace: `pkg/pdf` (pure), `pkg/store` (`[.Fs]`), `pkg/server` (`[.Fs, .Net, .Stdio]`), `apps/bloodpdf`.
- Binary PDF object scanner (`%PDF-1.4`–`2.0`), native `FlateDecode` zlib codec (`std.compress.deflate`), Catalog/Pages/Kids walker, `/Info` metadata, `/Outlines` bookmarks, `/Annots` annotations, and `/Encrypt` detection.
- Content-stream text extraction (`BT/ET`, `Tj/TJ`, escaped literals, `<hex>` + UTF-16BE), case-insensitive search with snippets, literal content-stream find/replace and redaction, Markdown/HTML export, and NIST-verified SHA-256 hashing (`std.crypto.sha256_into`).
- Spec-compliant PDF 1.4 writer with exact byte-offset `xref` table, Type1 standard fonts, multi-page Markdown/text creation, merge, split, extract, reorder, delete, rotate, blank page, watermark, header/footer stamps, annotations, metadata edit/strip, and stream compression.
- Path sandboxing (`--read-root`, `--write-root`, `--read-only`, `..` traversal rejection) enforced across the localhost API and 20-tool MCP server.
