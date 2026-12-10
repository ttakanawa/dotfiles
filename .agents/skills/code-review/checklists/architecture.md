# Architecture

Infer the project's layering from its structure and its AGENTS.md or CLAUDE.md. For an API change, check the call sites as well as the interface.

- **Layer violation** — Domain logic leaking into upper layers (application, presentation), or infrastructure concerns mixed into the domain
- **Dependency direction reversal** — Lower layers referencing upper layers, or the domain depending on infrastructure
- **Misplaced responsibility** — Logic placed in a module or layer where it does not belong
- **Cross-cutting inconsistency** — Changes spanning multiple files with conflicting design intent
- **Circular dependency** — Modules forming a dependency cycle
- **God class or module** — One module accumulating too many responsibilities
- **Breaking API contract** — Public API signatures changed without versioning or a migration path
- **Backward compatibility violation** — Changes that break existing consumers without deprecation
