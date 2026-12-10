# Security

## OWASP Top 10

### Injection (SQL, NoSQL, Command)

- Are queries parameterized?
- Is user input sanitized before use in queries?
- Are ORMs used safely (no raw queries built by string concatenation)?
- Is user input passed to shell commands or system calls?

### Broken Authentication

- Are passwords hashed with strong algorithms (bcrypt, argon2)?
- Is JWT properly validated (algorithm, expiration, signature)?
- Are sessions managed securely (rotation, expiration, secure flags)?
- Is MFA available for sensitive operations?
- Is brute-force protection in place (rate limiting, account lockout)?

### Sensitive Data Exposure

- Is HTTPS enforced for all communication?
- Are secrets stored in environment variables or a secret manager, not in code?
- Is PII encrypted at rest?
- Are logs free of credentials, tokens, and PII?

### XML External Entities (XXE)

- Are XML parsers configured to disable external entity processing?
- Is DTD processing disabled?

### Broken Access Control

- Is authorization checked on every route or endpoint?
- Are object references indirect, with no direct ID exposure without authorization?
- Is CORS configured to allow only trusted origins?

### Security Misconfiguration

- Are default credentials changed?
- Is error handling secure, with no stack traces or internal details exposed?
- Are security headers set (CSP, X-Frame-Options, HSTS)?
- Is debug mode disabled in production?

### Cross-Site Scripting (XSS)

- Is output escaped or sanitized before rendering?
- Is a Content-Security-Policy set?
- Are frameworks configured to escape by default?

### Insecure Deserialization

- Is user input deserialized safely?
- Are deserialization libraries up to date?

### Components with Known Vulnerabilities

- Are dependencies up to date?
- Is the dependency audit clean (no known CVEs)?

### Insufficient Logging and Monitoring

- Are security events logged (failed logins, permission denials)?
- Are logs monitored and alerts configured?

## Vulnerability Patterns

- **Hardcoded secrets** — API keys, passwords, or tokens embedded in source code
- **SQL injection** — User input concatenated into SQL queries
- **Command injection** — User input passed to shell commands
- **Path traversal** — User-controlled file paths without sanitization
- **Insecure authentication** — Plaintext password comparison or weak hashing
- **Insufficient authorization** — Missing or bypassable access control
- **Race conditions** — Non-atomic read-then-write on shared resources
- **XSS** — Unescaped user input rendered in HTML
- **SSRF** — User-controlled URLs fetched by the server
- **Insufficient rate limiting** — No request throttling on sensitive endpoints
- **Logging sensitive data** — Credentials, tokens, or PII written to logs

## Common False Positives

- Environment variables in `.env.example` (not actual secrets)
- Test credentials in test files, when clearly marked as test data
- Public API keys that are intended to be public
- SHA256 or MD5 used for checksums, not password hashing
