# License

Determine each new dependency's license from its package registry or repository, and classify it as permissive (MIT, BSD, Apache-2.0, ISC) or copyleft (GPL, LGPL, AGPL, MPL). When a license cannot be determined, say so instead of guessing.

- **Unverified license** — A new dependency whose license has not been confirmed compatible with the project
- **Copyleft contamination** — A new dependency under a copyleft license that may impose obligations on the project
- **Transitive license risk** — A direct dependency that pulls in transitive dependencies with incompatible licenses
- **Missing license file** — Vendored or copied code without its original license file
