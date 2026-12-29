---
name: bloodpdf
description: Inspect, search, create, merge, split, rotate, watermark, redact, compress, hash, and export PDFs offline via BloodPDF's sandboxed 20-tool MCP server or CLI.
---

# BloodPDF Skill

## MCP Setup (Sandboxed)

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

Pass `--read-only` to disallow all writes.

## Tools (20)

- Read/Inspect: `inspect_pdf`, `list_pages`, `extract_text`, `search_pdf`, `export_markdown`, `export_html`, `hash_pdf`
- Create/Organize: `create_pdf`, `merge_pdfs`, `split_pdf`, `extract_pages`, `delete_pages`, `rotate_pages`, `reorder_pages`
- Edit/Security: `set_metadata`, `strip_metadata`, `watermark_pdf`, `annotate_pdf`, `redact_text`, `compress_pdf`
