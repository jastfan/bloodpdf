[![BloodPkg](https://bloodpkg.org/badge/jastfan/bloodpdf.svg)](https://bloodpkg.org/pkg/jastfan/bloodpdf/)

<p align="center">
  <img src="assets/logo.svg" alt="BloodPDF" width="600" />
</p>

<p align="center">
  <strong>Your PDFs, on your machine. Nothing leaves it.</strong><br />
  Free, offline PDF editor, <strong>24-command CLI</strong>, local Studio UI, and <strong>20-tool sandboxed MCP server</strong> built in pure <strong>Blood 0.0.25</strong> — <strong>1.04 MB</strong> native binary, <strong>0</strong> third-party dependencies.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Blood-0.0.25-dc1f3a?style=flat-square" alt="Blood 0.0.25" />
  <img src="https://img.shields.io/badge/Binary-1.037%20MB-16a34a?style=flat-square" alt="Binary size 1.037 MB" />
  <img src="https://img.shields.io/badge/Third--Party%20Deps-0-0f172a?style=flat-square" alt="Zero third-party deps" />
  <img src="https://img.shields.io/badge/Offline-zero%20telemetry-22c55e?style=flat-square" alt="Offline, zero telemetry" />
  <img src="https://img.shields.io/badge/MCP%20Tools-20%20sandboxed-2563eb?style=flat-square" alt="20 sandboxed MCP tools" />
  <img src="https://img.shields.io/badge/License-MIT-475569?style=flat-square" alt="MIT License" />
</p>

---

## Local Studio UI (`http://127.0.0.1:8790/__ui`)

Served directly from the single `bloodpdf.exe` binary — zero Electron, zero Node.js, zero Python, zero CDN requests.

![BloodPDF offline Studio UI screenshot](assets/ui-preview.png)

---

## What's Inside

| Area | Capabilities |
|---|---|
| **Binary PDF engine** | Pure Blood `%PDF-1.4`–`2.0` object scanner, native **`FlateDecode` zlib codec** (`std.compress.deflate`), spec-compliant PDF 1.4 writer with exact byte-offset `xref` table |
| **Create from Markdown / text** | Multi-page layout with `#`, `##`, `###` headings, `- ` bullets, word wrapping, A4/Letter/Legal/A5/Slide presets, Type1 standard fonts, headers, page-number footers, diagonal watermarks |
| **Read, inspect & search** | `BT/ET`, `Tj/TJ`, escaped literal strings, `<hex>` + UTF-16BE decoding, page stats, object/stream/font/image/form/encryption counts, case-insensitive search with snippets |
| **Organize & edit** | `merge`, `split`, `extract`, `reorder`, `delete`, `rotate`, `blank`, `annotate`, `meta`, `strip-meta`, `watermark`, `stamp`, `replace`, `compress` |
| **Privacy & integrity** | Literal content-stream redaction (verified removed from raw PDF bytes & extracted text), metadata stripping, NIST-verified **SHA-256** (`std.crypto.sha256_into`) |
| **Export** | Clean offline **Markdown** and self-contained **HTML** exports |
| **Sandboxed MCP & API** | 20-tool quiet stdio MCP server & loopback-only REST API enforcing `--read-root`, `--write-root`, `--read-only`, and `..` traversal rejection |

See [`docs/LIMITATIONS.md`](docs/LIMITATIONS.md) for the exact scope of v0.1.0 (e.g. encrypted PDFs, `/ObjStm` streams, OCR rasterization, and PKCS#12 signing are out of scope in v0.1.0).

---

## Install

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/jastfan/bloodpdf/main/install.ps1 | iex
```

### Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/jastfan/bloodpdf/main/install.sh | sh
```

### Build from source (Blood `0.0.25` + Clang 16+)

```sh
git clone https://github.com/jastfan/bloodpdf.git
cd bloodpdf
blood check
blood lint
blood test
blood build bloodpdf.main -o bloodpdf.exe
```

On Windows, double-click [`START_DEMO.bat`](START_DEMO.bat) next to `bloodpdf.exe` to open `http://127.0.0.1:8790/__ui`.

![BloodPDF CLI demo](assets/cli-demo.svg)

---

## CLI Quick Reference

Complete reference: [`docs/CLI.md`](docs/CLI.md).

```sh
# Create a compressed A4 PDF from Markdown with watermark & metadata
bloodpdf from-md brief.md -o report.pdf --size a4 --title "Annual Report" --watermark DRAFT

# Inspect metadata, structure, fonts, images, and word count
bloodpdf inspect report.pdf --json

# Extract text and search case-insensitively
bloodpdf text report.pdf
bloodpdf search report.pdf "flatedecode" --json

# Merge, rotate, reorder, split, delete, annotate
bloodpdf merge report.pdf appendix.pdf -o full.pdf
bloodpdf rotate full.pdf --pages 2 --degrees 90 -o rotated.pdf
bloodpdf reorder rotated.pdf --pages 2,1 -o reordered.pdf
bloodpdf annotate full.pdf --page 1 --note "Review figures" -o annotated.pdf

# Redact a literal string from decoded content streams & compress
bloodpdf redact report.pdf --secret TOK-7741 --with "[REMOVED]" -o clean.pdf
bloodpdf compress raw.pdf -o small.pdf --json

# Compute SHA-256 digest & export Markdown / HTML
bloodpdf hash report.pdf
bloodpdf to-md report.pdf -o report.md
bloodpdf to-html report.pdf -o report.html

# Launch offline Studio UI & sandboxed 20-tool MCP server
bloodpdf serve --port 8790 --read-root ./docs --write-root ./out
bloodpdf mcp --read-root ./docs --write-root ./out --read-only
```

---

## MCP Setup (20 Sandboxed Tools)

```json
{
  "mcpServers": {
    "bloodpdf": {
      "command": "bloodpdf",
      "args": ["mcp", "--read-root", "./docs", "--write-root", "./out"]
    }
  }
}
```

Tools: `inspect_pdf`, `list_pages`, `extract_text`, `search_pdf`, `export_markdown`, `export_html`, `hash_pdf`, `create_pdf`, `merge_pdfs`, `split_pdf`, `extract_pages`, `delete_pages`, `rotate_pages`, `reorder_pages`, `set_metadata`, `strip_metadata`, `watermark_pdf`, `annotate_pdf`, `redact_text`, `compress_pdf`.

Every stdout line in `mcp` mode is a strict JSON-RPC 2.0 response with zero banners or debug logs.

---

## Architecture

![BloodPDF capability-isolated architecture](assets/architecture.svg)

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for capability boundaries and security details.

---

## Verified Results (v0.1.0, Windows 10 x64)

- `blood check` → `ok: check`
- `blood lint` → `ok: 0 lint findings`
- `blood test` → `11/11` passed (`0` failed, `0` skipped) — NIST SHA-256 vector, `FlateDecode` roundtrip, merge/split/rotate/reorder/delete, content-stream redaction, UTF-16BE hex decoding, sandbox enforcement, `MemFs` MCP tests
- `blood build bloodpdf.main -o bloodpdf.exe` → **`1.037 MB` (`1,086,976 bytes`)**
- Live E2E suite → **`24/24` passed**: Markdown → A4 `FlateDecode` PDF, `inspect`/`text`/`search`, SHA-256 cross-check vs Python `hashlib`, merge/annotate/rotate/reorder/split/delete, true redaction (verified absent from raw PDF bytes & text), real compression (`10,368 → 1,961 bytes`), `strip-meta`, Markdown/HTML export, Chrome PDF rendering check, HTTP API + traversal block, live Studio UI capture, and quiet 20-tool sandboxed MCP.

---

## Documentation

- [`docs/CLI.md`](docs/CLI.md) — Complete CLI flags
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Capability isolation & security boundaries
- [`docs/LIMITATIONS.md`](docs/LIMITATIONS.md) — Exact v0.1.0 scope
- [`skills/bloodpdf/SKILL.md`](skills/bloodpdf/SKILL.md) — Agent skill & MCP config
- [`CHANGELOG.md`](CHANGELOG.md) · [`CONTRIBUTING.md`](CONTRIBUTING.md) · [`SECURITY.md`](SECURITY.md) · [`LICENSE`](LICENSE) (MIT)
