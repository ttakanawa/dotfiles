# Performance

Focus on hot paths: code that runs per request, per loop iteration, or over large datasets. Do not flag micro-optimizations in cold paths such as setup, argument parsing, or one-time initialization. Database items apply only when the change accesses a database (check whether the project uses an ORM), and async items only to asynchronous code.

- **Inefficient algorithms** — O(n^2) where O(n log n) or O(n) is possible
- **Missing memoization** — Repeated expensive computations without caching
- **Missing caching** — Repeated I/O or API calls that could be cached
- **Synchronous I/O in async context** — Blocking operations in async code paths
- **N+1 queries** — Querying inside a loop instead of batching or eager loading
- **Memory leaks** — Resources (connections, file handles, event listeners) not released after use
- **Unnecessary object creation in loops** — Allocating objects inside tight loops when they can be reused
- **Large payload without pagination** — Endpoints returning unbounded result sets
- **Missing database indexes** — Queries filtering or sorting on columns without indexes
