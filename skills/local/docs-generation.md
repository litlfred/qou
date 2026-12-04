---
name: docs-generation
roles: [reader, collaborator, owner]
description: >
  Generate and deploy documentation artifacts: TypeDoc schema docs,
  Lean doc-gen4, dependency graphs, schema manifests, and per-paper
  HTML/PDF/Markdown outputs.
input: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/target.schema.json
output: https://litlfred.github.io/folio-assistant/cat-harness/skills/shared/change-set.schema.json
---

# Documentation Generation Skill

## Role

Coordinate all documentation generation pipelines. This covers the
full set of rendered artifacts. **🛑 The rendered GitHub Pages site is
DEPRECATED (owner, 2026-09-27) and the workflows this skill's tables name —
`blueprint.yml` and `lean_ci.yml` exist only as paper-scaffolding TEMPLATES
under `cat-harness/templates/`, while `publish.yml` is the PLATFORM's and is
live-but-undispatched via qou's `build.yml`;
`doc-gen4.yml` is deprecated to `fsh-guts/deprecated/workflows/`. Read
AGENTS.md §"Build output (gh-pages)" for the measured state before acting on
any row below.** Historical framing follows, from the
content-object schemas through to per-paper PDF/HTML viewers.

## Documentation artifacts

| Artifact | Generator | Output path (gh-pages) | Trigger |
|----------|-----------|----------------------|---------|
| **Paper PDF** | `content/pipeline/build.ts` + `latexmk` | `papers/<dir>/<dir>.pdf` | publish.yml |
| **Paper HTML** | `generate-html.py` (Pandoc + enhance) | `papers/<dir>/paper.html` | publish.yml |
| **Paper Markdown** | Pandoc (`latexpand` → `gfm`) | `papers/<dir>/<dir>.md` | publish.yml |
| **Paper viewer** | `generate-index.py` | `papers/<dir>/index.html` | publish.yml |
| **Folio landing** | `generate-folio-index.py` | `index.html` | publish.yml |
| **Schema docs** | TypeDoc (`npm run build:docs`) | `schema-docs/` | publish.yml |
| **Schema manifest** | `scripts/generate-schema-manifest.ts` | `/api/schema-manifest` | MCP server |
| **Lean API docs** | doc-gen4 | `docs/` | blueprint.yml |
| **Blueprint** | leanblueprint / plasTeX | `blueprint/` | blueprint.yml |
| **Blueprint PDF** | leanblueprint | `blueprint.pdf` | blueprint.yml |
| **Lean source browser** | lean_ci.yml (fallback) | `lean/docs/` | lean_ci.yml |
| **Dependency graph** | `generate_dependency_graph.py` | `dependency-graph.svg` | publish.yml / lean_ci.yml |
| **Axiom report** | lean_ci.yml / blueprint.yml | `axiom-report.txt` | lean_ci.yml |
| **Proof objects** | `extract_proof_objects.py` | `proof-objects.json` | all workflows |

## Paper document generation

### Pipeline: content objects → PDF

```
content/<paper>/<paper>.ts          paper manifest (metadata, chapters)
     ↓
content/pipeline/build.ts           validates + renders chapters → .tex
     ↓
latex/preamble.tex + manifest       generate-main-tex.ts → main.tex
     ↓
latexmk (pdflatex)                  main.tex → main.pdf
     ↓
latexpand + pandoc                  → .md → paper-raw.html
     ↓
generate-html.py                    → paper.html (enhanced)
     ↓
generate-index.py                   → per-paper index.html (viewer)
```

### Running locally

```bash
# Build chapters + generate main.tex from manifest
cd content && bun run pipeline/build.ts \
  quantum-observable-universe/quantum-observable-universe.ts \
  --out-dir ../chapters/ \
  --generate-main \
  --main-out ../main.tex \
  --preamble ../latex/preamble.tex

# Compile PDF (requires TeX Live). No engine in the sandbox? Run
# scripts/install-tex.sh first (installs texlive-full + latexmk).
cd .. && latexmk -pdf main.tex
```

### Key files

| File | Purpose |
|------|---------|
| `latex/preamble.tex` | Shared LaTeX preamble template (paper-agnostic) |
| `content/pipeline/build.ts` | Content → LaTeX chapter build |
| `content/pipeline/generate-main-tex.ts` | Manifest + preamble → `main.tex` |
| `content/pipeline/render-latex.ts` | Block-level markdown → LaTeX conversion |
| `.github/scripts/generate-html.py` | Pandoc HTML → enhanced paper.html |
| `.github/scripts/generate-index.py` | Per-paper viewer (paper/visualizer toggle) |
| `.github/scripts/generate-folio-index.py` | Root folio landing page |

## Schema documentation (TypeDoc)

Pretty-printed HTML reference for the content-object type system.

### Configuration

| File | Purpose |
|------|---------|
| `typedoc.json` | TypeDoc config (entry points, output dir, theme) |
| `folio-assistant/schemas/types.ts` | Core types: `Block`, `Chapter`, `Paper`, `Section` |
| `folio-assistant/schemas/constraints.ts` | Zod runtime validation schemas |
| `folio-assistant/schemas/builders.ts` | Constructor functions (`definition()`, `theorem()`, etc.) |
| `folio-assistant/schemas/qou-types.ts` | CI/output types (proof objects, glossary, coverage) |
| `folio-assistant/schemas/README.md` | TypeDoc landing page content |
| `package.json` | `build:docs` script |

### Running locally

```bash
# Install TypeDoc (if not already)
npm install

# Generate schema docs
npm run build:docs
# Output: build/schema-docs/
```

### Schema manifest (lightweight JSON)

For programmatic access (viewer, MCP server):

```bash
bun run scripts/generate-schema-manifest.ts
# Output: build/schema-manifest.json
```

## Lean documentation

### doc-gen4

Full API documentation with hover definitions. Generated by `blueprint.yml`.

```bash
# Requires lake build to succeed first
cd folio/quantum-observable-universe/lean && lake build
# doc-gen4 runs as part of blueprint.yml, not locally
```

### Fallback source browser

If doc-gen4 fails, `lean_ci.yml` generates a static HTML source browser
at `lean/docs/`.

### Axiom report

Lists all `sorry` declarations, axiom dependencies, and conjecture
transparency:

```bash
# Generated by lean_ci.yml; locally:
cd folio/quantum-observable-universe/lean && lake env printPaths | head -1  # verify build
```

## Folio landing page

The root `index.html` on gh-pages is a folio page listing all papers
with viewer links. Generated from `folio/folio.ts`.

### Adding a new paper to the folio

1. Create `content/<paper-dir>/<paper-dir>.ts` (paper manifest with
   title, authors, abstract, macros, chapters)
2. Create chapter directories with content objects
3. Add `paperRef({ dir: "<paper-dir>", title: "...", ... })` to
   `folio/folio.ts`
4. The pipeline discovers it automatically via `extract-folio.py`

### Key scripts

| Script | Purpose |
|--------|---------|
| `.github/scripts/extract-folio.py` | Parse `folio.ts` → JSON paper list |
| `.github/scripts/generate-folio-index.py` | Generate root `index.html` |

## Dependency graph

Visual SVG showing proof dependencies between formalized blocks.

```bash
python3 .github/scripts/generate_dependency_graph.py \
  --manifest proof-objects.json \
  --output dependency-graph.svg
```

## Unified Docker image

All CI/CD workflows use the same **paper-assistant** Docker image
(`scripts/mcp-server/Dockerfile`), which is also the folio MCP server.
This eliminates per-workflow tool installation and ensures consistent
build environments.

### Image contents

| Tool | Purpose |
|------|---------|
| TeX Live (full) | PDF compilation, SVG rendering |
| Lean 4 + elan | Formal verification, doc-gen4 |
| Bun | Content pipeline, MCP server |
| pandoc | LaTeX → HTML/Markdown conversion |
| latexdiff | Feature-branch diff PDFs |
| graphviz | Dependency graph SVGs |
| gh CLI | PR preview comments |
| Python 3 + requests | CI scripts |
| ripgrep | Lean symbol search |

### Image lifecycle

| Trigger | When |
|---------|------|
| Push to main | Content, Lean, MCP server, or CI script changes |
| Weekly (Sunday) | Picks up Mathlib cache + TeX Live updates |
| Manual dispatch | `build-lean-mcp.yml` workflow |

Image: `ghcr.io/litlfred/qou/paper-assistant:latest`

### Using locally (Docker fallback)

When pdflatex isn't installed locally, the render hooks automatically
fall back to the Docker image:

```bash
# Pull once
docker pull ghcr.io/litlfred/qou/paper-assistant:latest

# Use as CI toolbox (override entrypoint)
docker run --rm --entrypoint "" \
  -v $(pwd):/work -w /work \
  ghcr.io/litlfred/qou/paper-assistant:latest \
  latexmk -pdf main.tex
```

The `scripts/lib/docker-tex.sh` helper automates this fallback for
`render-on-change.sh` and `render-pre-commit.sh`.

### Deprecated images

These images are superseded by paper-assistant:

| Image | Dockerfile | Status |
|-------|-----------|--------|
| `qou-ci` | `.github/docker/Dockerfile` | Deprecated (workflow disabled) |
| `latex-ci` | `.github/docker/Dockerfile.latex` | Deprecated (never built) |
| `lean-mcp` | `.github/docker/Dockerfile.lean-mcp` | Deprecated (slim MCP only) |

## CI workflows

| Workflow | Container | Docs generated |
|----------|-----------|---------------|
| `publish.yml` | paper-assistant | Paper PDF/HTML/MD, folio index, schema docs, dep graph |
| `blueprint.yml` | paper-assistant | Blueprint HTML/PDF, doc-gen4, axiom report, manifests |
| `lean_ci.yml` | (installs inline) | Lean source browser, doc-gen4 fallback, axiom report |

## When to use this skill

- "generate docs" / "build docs" / "rebuild documentation"
- "schema docs" / "type docs" / "TypeDoc"
- "build paper" / "compile PDF" / "render HTML"
- "update folio page" / "add paper to landing page"
- "dependency graph" / "axiom report"
- "doc-gen4" / "lean docs" / "blueprint"
