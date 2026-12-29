# CLI Reference

```text
bloodpdf inspect|info <file.pdf> [--json]
bloodpdf text <file.pdf> [--no-markers]
bloodpdf search <file.pdf> <query> [--json]
bloodpdf hash <file.pdf> [--json]
bloodpdf create -o <out.pdf> [--text STR | --input <file.txt>] [--title T] [--author A] [--subject S] [--size a4|letter|legal|a5|slide] [--watermark W] [--header H] [--no-page-numbers] [--no-compress] [--json]
bloodpdf from-md <in.md> -o <out.pdf> [--title T] [--author A] [--size a4|letter|legal|a5|slide] [--watermark W] [--header H] [--no-page-numbers] [--no-compress] [--json]
bloodpdf merge <a.pdf> <b.pdf> [more.pdf...] -o <out.pdf> [--no-compress]
bloodpdf split|extract|reorder <in.pdf> --pages <1,3-5> -o <out.pdf> [--no-compress]
bloodpdf delete <in.pdf> --pages <2,4> -o <out.pdf> [--no-compress]
bloodpdf rotate <in.pdf> [--pages <1-3>] --degrees <90|180|270> -o <out.pdf> [--no-compress]
bloodpdf blank <in.pdf> [--size a4|letter|legal|a5|slide] -o <out.pdf> [--no-compress]
bloodpdf meta <in.pdf> [--title T] [--author A] [--subject S] [--keywords K] -o <out.pdf> [--no-compress]
bloodpdf strip-meta <in.pdf> -o <out.pdf> [--no-compress]
bloodpdf watermark <in.pdf> --text <STR> -o <out.pdf> [--no-compress]
bloodpdf stamp <in.pdf> [--header H] [--footer-numbers] -o <out.pdf> [--no-compress]
bloodpdf annotate <in.pdf> --page N --note <STR> [--author A] -o <out.pdf> [--no-compress]
bloodpdf replace <in.pdf> --find <OLD> --with <NEW> -o <out.pdf> [--json] [--no-compress]
bloodpdf redact <in.pdf> --secret <STR> [--with <MASK>] -o <out.pdf> [--json] [--no-compress]
bloodpdf compress <in.pdf> -o <out.pdf> [--json]
bloodpdf to-md <in.pdf> [-o <out.md>]
bloodpdf to-html <in.pdf> [-o <out.html>]
bloodpdf serve [--port 8790] [--read-root DIR] [--write-root DIR] [--read-only]
bloodpdf mcp [--read-root DIR] [--write-root DIR] [--read-only]
bloodpdf version
bloodpdf help
```
