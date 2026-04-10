# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

The [AGENTS.md](./AGENTS.md) file takes precedence over this one.

## What This Is

**Dioxide.jl** is a Julia micro-framework for building HTTP web servers, built on top of HTTP.jl. It provides routing macros (`@get`, `@post`, etc.), middleware, request extractors, Swagger/OpenAPI auto-documentation, cron scheduling, metrics, WebSocket/SSE/streaming support, and optional extension integrations (templating, plotting, protobuf).

## Commands

### Running Tests

```bash
# Full test suite
julia --project -e "using Pkg; Pkg.test()"

# With multiple threads (CI uses 1 and 2)
julia -t 2 --project -e "using Pkg; Pkg.test()"
```

To run a single test file, start a REPL and include it directly:

```julia
julia --project
julia> include("test/crontests.jl")
julia> include("test/extractortests.jl")
```

Tests run on port **6060** (defined in [test/Constants.jl](test/Constants.jl)) to avoid conflicts.

### Building Docs

```bash
julia --project=docs -e 'using Pkg; Pkg.develop(PackageSpec(path=pwd())); Pkg.instantiate()'
julia --project=docs docs/make.jl
```

## Architecture

### Core Request Lifecycle

[src/core.jl](src/core.jl) — the largest file — owns server startup (`serve`/`serveparallel`), the HTTP handler, and the middleware pipeline. It wires together routes registered via `methods.jl` with the middleware chain and dispatches to handlers.

All mutable server state lives in a `Ref{ServerContext}` named `CONTEXT` (defined in [src/types.jl](src/types.jl)). This global ref is what enables Revise.jl hot-reloads and multi-instance isolation.

### Routing

[src/methods.jl](src/methods.jl) defines the public routing macros (`@get`, `@post`, etc.) and their function-call equivalents. [src/routerhof.jl](src/routerhof.jl) provides a higher-order router for grouping routes under a shared prefix and/or middleware.

Middleware can be applied at three levels: global (all routes), router (prefix group), or individual route. The middleware chain is cached for performance.

### Request Extractors

[src/extractors.jl](src/extractors.jl) enables typed parameter extraction with structs like `Path{T}`, `Query{T}`, `Header{T}`, `Json{T}`, `Form{T}`, `Body`. The reflection system in [src/reflection.jl](src/reflection.jl) introspects handler signatures to power auto-documentation.

### Auto-Documentation

[src/autodoc.jl](src/autodoc.jl) generates OpenAPI/Swagger schemas by using `reflection.jl` to inspect registered route handlers at runtime.

### Extensions

Optional integrations (Bonito, CairoMakie, WGLMakie, Mustache, OteraEngine, ProtoBuf, TimeZones) are wired up via Julia's package extension system in [src/exts.jl](src/exts.jl) and the `[extensions]` section of [Project.toml](Project.toml). Extension tests live under [test/extensions/](test/extensions/).

### Test Utilities

[test/TestUtils.jl](test/TestUtils.jl) and [test/Constants.jl](test/Constants.jl) are shared helpers included by all test modules. Tests are isolated using the `@oxidize` macro, which creates a fresh module-scoped server context.

### Multi-Instance Support

[src/instances.jl](src/instances.jl) exposes `instance()` to create independent server instances, each with their own `CONTEXT` ref, enabling parallel test execution and multiple servers in one process.
