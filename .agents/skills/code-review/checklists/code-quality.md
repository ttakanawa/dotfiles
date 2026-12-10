# Code Quality

Calibrate size thresholds to the project: where 100-line functions are common, flag only functions well beyond that. Flag missing tests only when the project has tests and conventions for them. Flag dead code only after confirming nothing else references it.

- **Large functions** (>50 lines) — Split into smaller, focused functions
- **Large files** (>800 lines) — Extract modules by responsibility
- **Deep nesting** (>4 levels) — Use early returns or extract helpers
- **Missing error handling** — Unhandled errors, empty catch or rescue blocks
- **Debug output left in code** — Debug logging that should not ship
- **Missing tests** — New code paths without test coverage
- **Dead code** — Commented-out code, unused imports or variables, unreachable branches
- **Unexpected mutation** — Modifying shared state, arguments, or globals without clear intent
- **TODO or FIXME without a ticket** — TODOs should reference an issue
- **Magic numbers** — Unexplained numeric constants; extract to named constants
- **Missing documentation for public APIs** — Exported functions or commands without documentation
