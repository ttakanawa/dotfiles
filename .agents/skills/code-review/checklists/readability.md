# Readability

Weigh code that is read often (public APIs, shared utilities, core business logic) over test helpers and one-off scripts, where naming is worth flagging only when it is egregious. For a naming issue, propose a specific better name.

- **Overly complex logic** — Logic that can be split or simplified for clarity
- **Unclear naming** — Names that do not convey intent, including single-letter or generic names (x, tmp, data) in non-trivial contexts
- **Duplicate code** — Repeated blocks that could be extracted into a shared function
- **Long parameter lists** — Functions with more than 4 parameters; consider an options object
- **Boolean or flag arguments** — Bare true or false arguments that obscure meaning; use named parameters or enums
- **Inconsistent abstraction levels** — One function mixing high-level orchestration with low-level details
- **Missing or misleading comments** — Comments that contradict the code, or obvious comments while complex logic stays unexplained
