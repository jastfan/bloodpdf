# Security Policy

- **Offline first:** BloodPDF performs zero outbound network requests and ships zero telemetry.
- **Loopback binding:** `bloodpdf serve` binds strictly to `127.0.0.1`.
- **Sandboxed access:** Both `bloodpdf mcp` and `bloodpdf serve` accept `--read-root DIR`, `--write-root DIR`, and `--read-only`, and reject `..` traversal segments on every read/write call.
- **HashDoS resistance:** Internal object lookup tables use keyed SipHash `std.SecureMap` seeded from OS randomness (`std.crypto.SipKey.random()`).
- **Redaction notice:** Content-stream redaction removes literal text runs inside decoded streams; verify output visually for scanned images or kerning-split glyphs.
- Report security issues via GitHub Security Advisories on `jastfan/bloodpdf`.
