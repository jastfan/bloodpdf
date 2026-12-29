# Scope & Current Limitations (v0.1.0)

BloodPDF v0.1.0 is a pure Blood `0.0.25` binary PDF engine with zero third-party dependencies.

## Supported
- `%PDF-1.4`–`2.0` header validation and indirect object scanning (handles classic `xref` tables and incremental updates).
- Native `FlateDecode` zlib decompression and compression via `std.compress.deflate`.
- Text extraction from `BT ... ET` blocks (`Tj`, `TJ`, `'`, `"`, `T*`, `Td`, `TD`, `Tm`), escaped literal strings, and `<hex>` / UTF-16BE BOM strings.
- Multi-page PDF creation from plain text and basic Markdown (`#`, `##`, `###`, `- `), standard Type1 fonts (`Helvetica`, `Helvetica-Bold`, `Courier`).
- Merge, split, extract, reorder, delete, rotate, append blank page, annotations, metadata edit/strip, diagonal watermark, header/footer stamps, find/replace, literal content-stream redaction, compression, Markdown & HTML export, SHA-256 hashing.
- Localhost REST API, offline Studio UI (`/__ui`), and 20-tool sandboxed stdio MCP server (`--read-root`, `--write-root`, `--read-only`).

## Out of Scope in v0.1.0
- Encrypted PDFs (`/Encrypt`, RC4/AES-256 decryption). BloodPDF detects and warns on encrypted files.
- PDF 1.5+ compressed object streams (`/ObjStm`) and cross-reference streams (`/XRef`).
- Rasterization / visual page preview canvas and OCR for scanned image PDFs.
- Custom subset CID font CMap tables (complex ligatures / RTL OpenType shaping).
- Cryptographic PKCS#12 / X.509 digital signature creation.
- Content-stream redaction operates on literal text runs inside decoded streams; verify redacted output visually when handling image-based or kerning-split text.
