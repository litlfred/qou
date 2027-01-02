# How to Build and Independently Verify (`litlfred/qou`)

This guide gives step-by-step instructions for an independent reader, referee, or auditor to reproduce and authenticate every artifact in [`litlfred/qou`](https://github.com/litlfred/qou) from a clean machine using standard open-source tools—**with no AI agent or proprietary service required**.

Companion repository build guide (for `MathlibContrib` and the 26-volume Mathlib treatise):
- **GitHub source:** [`litlfred/mathlib4/docs/HOW-TO-BUILD.md`](https://github.com/litlfred/mathlib4/blob/main/docs/HOW-TO-BUILD.md)
- **Published web guide:** [`https://litlfred.github.io/mathlib4/how-to-build/`](https://litlfred.github.io/mathlib4/how-to-build/)

---

## Architecture & Trust-Boundary Overview

Every claim in *Models and Empirics of Quantum Observable Universes* (MEQOU) is backed by checked source artifacts in four layers:

| Layer | Authoritative Source Paths | What You Can Independently Verify |
|---|---|---|
| **1. Lean 4 Formalization** (`leanprover/lean4:v4.35.0`) | Root [`lakefile.toml`](../lakefile.toml), [`folio/quantum-observable-universe/lean/`](../folio/quantum-observable-universe/lean/), [`folio/unital-groebner-bases/lean/`](../folio/unital-groebner-bases/lean/), [`folio/leitner2005-formal-groups/lean/`](../folio/leitner2005-formal-groups/lean/), [`folio/fothleitner2003-quaternionic-flags/lean/`](../folio/fothleitner2003-quaternionic-flags/lean/), plus `MathlibContrib` in [`litlfred/mathlib4`](https://github.com/litlfred/mathlib4/tree/main/MathlibContrib) | 18 Lake libraries (`33,000+` `.lean` files) type-checked by the Lean 4 `v4.35.0` kernel (either against upstream Mathlib's `.olean` cache or cold from source), plus automated `#print axioms` checks confirming `0 sorryAx` on proved results. |
| **2. Arbitrary-Precision Compute & Witnesses** (`80`–`85` dps) | [`computations/`](../computations/), [`tools/qou-substrate/`](../tools/qou-substrate/), [`tools/pyhecke/`](../tools/pyhecke/), [`crates/hecke-engine/`](../crates/hecke-engine/), [`ACCURACY.md`](../ACCURACY.md) | Arbitrary-precision `mpmath` + `python-flint` (`flint.arb`) producers emitting SHA-stamped `*.witness.json` files (`NO-FLOAT64` enforced) and deterministically generating [`ACCURACY.md`](../ACCURACY.md) against CODATA 2022, PDG 2024, NIST, and AME2020. |
| **3. Content Objects, Knowledge Graph & Typeset PDFs** | Unified 5-volume edition ([`folio/compilations/meqou-complete.ts`](../folio/compilations/meqou-complete.ts)), 5 standalone MEQOU volumes (`folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/`), + companion papers (`folio/{speculative-open-problems,unital-groebner-bases,leitner2005-formal-groups,fothleitner2003-quaternionic-flags,visualizer}/`) | Zod schema validation of every `.ts` + `.md` + `.lean` block triple, SHA-verified JSON-LD Knowledge Graph nodes (`*.jsonld` + `CompositePublication`), and clean LaTeX → PDF compilation (`meqou-complete.pdf` + per-volume & per-chapter PDFs via `latexmk -pdf`) in [`scripts/build-paper-pdf.sh`](../scripts/build-paper-pdf.sh). |
| **4. Interactive HTML Site, Lean Sub-KG Visualizers & Simulators** | [`scripts/build-site.sh`](../scripts/build-site.sh), [`scripts/site-step.sh`](../scripts/site-step.sh), [`simulators/`](../simulators/), [`folio/visualizer/`](../folio/visualizer/) | Full static site (`_site/`) serving all papers, per-package Lean declaration visualizers (`/en/lean/`), observational scorecard (`/en/accuracy/`), Rust & Python API docs, and browser WebGL/WebAssembly simulators. |

---

## 1. Prerequisites & One-Command Platform Bootstrap

### System Prerequisites

| Tool | Required For | Version & Official Install |
|---|---|---|
| **`git`, `curl`, `bash`** | All steps | Standard OS package manager (`xcode-select --install` on macOS; `apt install git curl` on Debian/Ubuntu) |
| **`bun`** | Content validation, JSON-LD KG, LaTeX emitter, HTML site | `bun >= 1.3` (`curl -fsSL https://bun.sh/install \| bash`) |
| **`elan`** (Lean version manager) | Lean 4 `v4.35.0` kernel verification | `curl -sSf https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \| sh -s -- -y --default-toolchain none`<br>Ensure `~/.elan/bin` is on `PATH` (`export PATH="$HOME/.elan/bin:$PATH"`). |
| **`python3`** | 80-dps witnesses, `ACCURACY.md`, Lean/QA audit scripts, PDF/site helpers | `python3 >= 3.11` with `venv` and `pip` |
| **TeX Live (`latexmk`, `pdflatex`, `bibtex`)** *(for PDFs)* | Typesetting volume & chapter PDFs | macOS: MacTeX / BasicTeX; Debian/Ubuntu:<br>`sudo apt-get install -y latexmk texlive-latex-base texlive-latex-recommended texlive-latex-extra texlive-fonts-recommended texlive-science texlive-bibtex-extra cm-super` |
| **`rustup` / `cargo`** *(optional)* | Native `crates/hecke-engine` tests & `/en/rust-api/` docs | `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \| sh` |
| **`pandoc`** *(optional)* | Rich GFM rendering of `/contributing/` and `/how-to-build/` during local site build | `brew install pandoc` or `sudo apt-get install -y pandoc` |

### Clone and Bootstrap the Pinned Platform Layers

> **Important:** Run `bash scripts/setup-folio-assistant.sh` **before** running `bun install`. Root [`package.json`](../package.json) declares workspace packages (`bootstrap-tools`, `cat-harness`, `cat-harness-tools`, `folio-assistant-core`, `folio-assistant-sci`) that are mounted at exact commit SHAs and verified against cryptographic SHA-256 tree digests recorded in [`index.lock.json`](../index.lock.json).

```bash
git clone https://github.com/litlfred/qou.git
cd qou

# Mounts the 5 pinned platform layers from index.lock.json (verifying SHA-256 tree digests),
# creates the ./folio-assistant compatibility shim, and runs `bun install`:
bash scripts/setup-folio-assistant.sh
```

---

## 2. Verify the Lean 4 Formalization (`leanprover/lean4:v4.35.0`)

### Two Important Workspace Conventions Before Running `lake`

1. **Generate the gitignored block and audit shadow directories first:** Content-block `.lean` sidecars sit alongside their `.md`/`.ts` files (with kebab-case filenames such as `proton-ratio.lean`). [`scripts/gen-lean-blocks-shadow.py`](../scripts/gen-lean-blocks-shadow.py) creates gitignored CamelCase symlink trees (`blocks-shadow/` and `lean-shadow/`) so Lake compiles every block sidecar and audit module alongside the main libraries.
2. **Pass explicit targets at the repository root (do not run bare `lake build` at root):** Lake prohibits `defaultTargets` from referencing targets in required sub-packages, so a bare `lake build` at the repository root prints `Build completed successfully (0 jobs)` without compiling any module. Pass `QOU` or `$(python3 scripts/lean-build-coverage.py --targets)` at the root—or run `lake build` inside `folio/quantum-observable-universe/lean/`, where `defaultTargets` builds all 9 core libraries (`MathlibExt` through `QOU`).

### 2A. Fast Verification Using Upstream Mathlib `v4.35.0` `.olean` Cache (~15–45 min)

This path downloads precompiled upstream [`leanprover-community/mathlib4`](https://github.com/leanprover-community/mathlib4) `v4.35.0` `.olean` files from `https://cache.mathlib.org` and type-checks `MathlibContrib` and all `qou` Lean modules locally through the Lean `v4.35.0` kernel:

```bash
# 1. Materialize block/audit shadow symlinks and verify 100% of .lean files are covered by Lake globs:
python3 scripts/gen-lean-blocks-shadow.py --write
python3 scripts/lean-build-coverage.py

# 2. Fetch pinned git dependencies (per lake-manifest.json) and download upstream Mathlib v4.35.0 .olean cache:
lake exe cache get

# 3a. Type-check a single module and its import cone:
lake build QOU.StandardModel.ProtonRatioTwoChannelDecomposition

# 3b. Type-check the core 9-library QOU formalization tree:
lake build QOU

# 3c. Type-check ALL 18 Lake libraries across every paper and block sidecar in the repository:
lake build $(python3 scripts/lean-build-coverage.py --targets)
```

*(To verify the `MathlibContrib` package in isolation, either run `(cd .lake/packages/mathlibContrib && lake build)` after `lake exe cache get`, or clone [`litlfred/mathlib4`](https://github.com/litlfred/mathlib4) directly and run `cd MathlibContrib && lake exe cache get && lake build` per [`litlfred.github.io/mathlib4/how-to-build/`](https://litlfred.github.io/mathlib4/how-to-build/). Optional repository cache helper: if a pre-warmed repository cache snapshot is published for the current toolchain on `origin`, `bash scripts/lean-cache-restore.sh --check` reports `0` and `bash scripts/lean-cache-restore.sh` restores `.lake/packages` + `.olean` artifacts in ~2 minutes.)*

### 2B. Cold Zero-Trust Verification Completely From Source (~2–4 hours)

To verify every proof with **zero** trust in any external `.olean` cache—compiling `batteries`, `Qq`, `aesop`, `proofwidgets`, upstream `Mathlib`, `MathlibContrib` ([`litlfred/mathlib4`](https://github.com/litlfred/mathlib4/blob/main/docs/HOW-TO-BUILD.md)), `schoenflies-lean`, `CombinatorialGames`, and all 18 `qou` libraries from source:

```bash
# Remove all cached .olean artifacts and package checkouts
rm -rf .lake folio/*/.lake folio/*/lean/.lake

# Regenerate block/audit shadow symlinks
python3 scripts/gen-lean-blocks-shadow.py --write

# Compile the entire dependency graph and all 18 libraries from source
# (On <= 16 GB RAM machines, prefix with LEAN_NUM_THREADS=1 and add -j 2)
lake build $(python3 scripts/lean-build-coverage.py --targets)
```

> **Offline / firewalled `ProofWidgets4` note:** During a cold build without `lake exe cache get`, `ProofWidgets4` downloads a prebuilt JavaScript asset (`widgetJsAll`) from GitHub Releases. If your firewall blocks GitHub Release asset redirects (HTTP 403), build the widget bundle from TypeScript source and resume:
> ```bash
> (cd .lake/packages/proofwidgets/widget && npm ci && npm run build)
> lake build $(python3 scripts/lean-build-coverage.py --targets)
> ```

### 2C. Audit Kernel Axioms, `sorryAx`, and Ring-First Boundaries

Run the repository's automated Lean verification audits:

```bash
# Verify proved content blocks rest only on standard Lean axioms (0 sorryAx):
python3 scripts/proved-result-axiom-audit.py

# Verify algebraic/ring-first modules respect the transcendental boundary:
python3 scripts/transcendental-boundary-audit.py

# Run all 16 structural & strangler ratchets against HEAD:
LEAN_NUM_THREADS=1 python3 scripts/strangler-ratchet-diff.py --fast --jobs 1 --base HEAD
```

You can also query the Lean `v4.35.0` kernel directly for the exact axiom cone of any theorem:

```bash
lake env lean --stdin <<'LEAN'
import QOU.StandardModel.ProtonRatioTwoChannelDecomposition
#print axioms QOU.StandardModel.ProtonRatioTwoChannelDecomposition.proton_two_channel_identity
LEAN
```

Every proved theorem depends exclusively on Lean's standard foundational axioms (`propext`, `Classical.choice`, `Quot.sound`), never `sorryAx`.

---

## 3. Reproduce 80/85-dps Numerical Witnesses & `ACCURACY.md`

### Set Up a Clean Python Scientific Environment

[`scripts/generate-accuracy-scorecard.py`](../scripts/generate-accuracy-scorecard.py) strictly requires `mpmath`, `python-flint` (`flint.arb` ball arithmetic), and `scipy`, refusing any IEEE-754 `float64` fallback (`exit 2`):

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install mpmath python-flint scipy sympy numpy pypdf \
  -e tools/qou-substrate \
  -e tools/pyhecke
```

### Authenticate All Scorecard Witnesses and `ACCURACY.md`

```bash
# 1. Run the scorecard generator's built-in 80-dps algebraic & metrology self-tests:
python3 scripts/generate-accuracy-scorecard.py --self-test

# 2. Verify that ACCURACY.md, accuracy-dashboard.md, and all ~287 upstream *.witness.json
#    files match deterministic 80-dps regeneration with 0 stale witnesses and 0 hygiene leaks:
python3 scripts/generate-accuracy-scorecard.py --check
```

### Re-Run Individual 80/85-dps Producers From Scratch

Every `*.witness.json` file under [`computations/`](../computations/) records the exact producer script that generated it (`script` and `scriptCommitSha`). You can re-run any producer with strict float64 trapping enabled and verify that the numerical outputs reproduce identically:

```bash
QOU_WITNESS_STRICT_FLOAT64=1 python3 computations/master_atlas_jacobian_80dps.py
QOU_WITNESS_STRICT_FLOAT64=1 python3 computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py

# Inspect diff (only timestamp / commit metadata fields move, numerical values match to 80+ dps):
git diff computations/
git checkout -- computations/
```

### Verify `NO-FLOAT64` Precision Gates & Optional Native Rust Engine

```bash
# Audit computation scripts for forbidden float64 operations:
bash scripts/precision-gates.sh --changed

# (Optional, if Rust cargo is installed) Run the native Gröbner-Shirshov / Hecke engine test suite:
cargo test --manifest-path crates/hecke-engine/Cargo.toml
```

---

## 4. Validate Content Objects, Knowledge Graph, and Build Typeset PDFs

### 4A. Validate JSON-LD Knowledge Graph & Content Blocks

Ensure `bash scripts/setup-folio-assistant.sh` (§1) has been run, then verify all JSON-LD nodes and `.ts` + `.md` + `.lean` content blocks across the 5 MEQOU volumes and 5 companion papers:

```bash
# 1. Verify all ~7,100+ block JSON-LD nodes and the CompositePublication node match their .ts/.md/.lean sources:
bash scripts/kg-update-check.sh --check

# 2. Run full Zod schema, cross-reference, citation, and LaTeX AST validation on every paper:
for paper in \
  meqou-foundations \
  meqou-geometry-and-mass \
  meqou-standard-model \
  meqou-empirics \
  meqou-annexes \
  speculative-open-problems \
  unital-groebner-bases \
  leitner2005-formal-groups \
  fothleitner2003-quaternionic-flags \
  visualizer; do
  echo "=== Validating folio/$paper ==="
  bun run scripts/run-validate.ts "folio/$paper"
done
```

*(Note: `folio/references/*.json` CSL-JSON files are the authoritative bibliography source; if `run-validate.ts` prints a QA warning that the derived `references.bib` snapshot differs in line count, run `bun run scripts/check-references-bib.ts --write` locally if you wish to refresh it.)*

### 4B. Fast LaTeX & Cross-Reference Preflight (No TeX Live Required)

To emit LaTeX from the content objects and check for undefined citations, duplicate labels, or unrendered raw Markdown without needing a TeX installation:

```bash
# Emit and preflight Volume 0 (Foundations):
bash scripts/paper-preflight.sh --paper meqou-foundations

# Or emit the unified 5-volume monograph LaTeX sources without TeX Live:
bash scripts/build-paper-pdf.sh --composite meqou-complete --out-dir build/tex/meqou-complete --tex-only
```

### 4C. Build Typeset PDFs From Scratch (Requires TeX Live)

[`scripts/build-paper-pdf.sh`](../scripts/build-paper-pdf.sh) renders LaTeX from the authoritative content objects and compiles the complete typeset PDF (`pdflatex` + `bibtex` via `latexmk`), asserting `0` unresolved `??` references and `0` `[MISSING:` markers:

```bash
# Build the unified all-volumes MEQOU monograph PDF (Volumes 0–3 + Annexes A–K -> build/pdf/meqou-complete/main.pdf):
bash scripts/build-paper-pdf.sh --composite meqou-complete --out-dir build/pdf/meqou-complete

# Build Volume 0 (Foundations -> build/pdf/meqou-foundations/main.pdf):
bash scripts/build-paper-pdf.sh --paper meqou-foundations --out-dir build/pdf/meqou-foundations

# Build all 5 standalone MEQOU volumes + 4 typeset companion papers:
for slug in \
  meqou-foundations \
  meqou-geometry-and-mass \
  meqou-standard-model \
  meqou-empirics \
  meqou-annexes \
  speculative-open-problems \
  unital-groebner-bases \
  leitner2005-formal-groups \
  fothleitner2003-quaternionic-flags; do
  bash scripts/build-paper-pdf.sh --paper "$slug" --out-dir "build/pdf/$slug"
done
```

Each finished PDF is written to `build/pdf/<slug>/main.pdf` (published on `gh-pages` at `papers/<slug>/<slug>.pdf`, including `papers/meqou-complete/meqou-complete.pdf`). To cut standalone per-chapter PDFs locally from any built volume (requiring `pypdf` in your Python environment):

```bash
python3 -I cat-harness-tools/scripts/split-pdf-by-chapter.py \
  --pdf build/pdf/meqou-foundations/main.pdf \
  --paper meqou-foundations \
  --repo . \
  --out-dir build/pdf/meqou-foundations/chapters \
  --include-appendices
```

---

## 5. Build & Serve the Full HTML Site, Lean Visualizers, & Simulators Locally

### 5A. Full Local Site Build (`_site/`)

[`scripts/build-site.sh`](../scripts/build-site.sh) runs the exact platform build pipeline (`cat-harness-tools/scripts/build-instance-site.ts` + [`scripts/site-step.sh`](../scripts/site-step.sh)) used by CI to publish [`https://litlfred.github.io/qou/`](https://litlfred.github.io/qou/):

```bash
# Build the complete interactive site into _site/
# (Set QOU_PDF_CONCURRENT=0 on machines with <= 24 GB RAM or without TeX Live):
QOU_PDF_CONCURRENT=0 bash scripts/build-site.sh

# Serve _site/ locally on port 8000:
python3 -m http.server -d _site 8000
```

Once serving, every paper and visualizer is available offline in your browser:

| Local URL | Published Counterpart | What It Serves |
|---|---|---|
| `http://localhost:8000/` | [`litlfred.github.io/qou/`](https://litlfred.github.io/qou/) | Main landing page across all 5 MEQOU volumes, companion papers, translations, and visualizers |
| `http://localhost:8000/how-to-build/` | [`/how-to-build/`](https://litlfred.github.io/qou/how-to-build/) | Rendered HTML version of this build & verification guide |
| `http://localhost:8000/en/meqou-foundations/` | [`/en/meqou-foundations/`](https://litlfred.github.io/qou/en/meqou-foundations/) | Interactive reader for Volume 0 (*Foundations*) with `∀` Lean side-panel, citations, and live simulator buttons (similarly `/en/meqou-geometry-and-mass/`, `/en/meqou-standard-model/`, `/en/meqou-empirics/`, `/en/meqou-annexes/`) |
| `http://localhost:8000/en/visualizer/` | [`/en/visualizer/`](https://litlfred.github.io/qou/en/visualizer/) | *QOU Visualizer* companion document (Bring's surface, SnapPea WebAssembly knot complements, double-slit interferometry, vortex networks, and dependency DAG) |
| `http://localhost:8000/en/lean/` | [`/en/lean/`](https://litlfred.github.io/qou/en/lean/) | Per-package Lean 4 sub-KG declaration & module visualizers (`qou`, `ugb`, `leitner2005`, `fothleitner2003`) plus [`/en/lean/without-blocks/`](https://litlfred.github.io/qou/en/lean/without-blocks/) |
| `http://localhost:8000/en/accuracy/` | [`/en/accuracy/`](https://litlfred.github.io/qou/en/accuracy/) | Rendered 80-dps Observational Accuracy & Precision Scorecard |
| `http://localhost:8000/en/simulations/` & `/simulators/` | [`/en/simulations/`](https://litlfred.github.io/qou/en/simulations/) & [`/simulators/`](https://litlfred.github.io/qou/simulators/) | Measured-data double-slit simulations and standalone WebGL / WebAssembly interactive simulators |
| `http://localhost:8000/en/rust-api/` & `/en/python-api/` | [`/en/rust-api/`](https://litlfred.github.io/qou/en/rust-api/) & [`/en/python-api/`](https://litlfred.github.io/qou/en/python-api/) | `rustdoc` (with KaTeX + Lean source-link chips) and `pdoc` API documentation for `crates/*` and `tools/*` |
| `http://localhost:8000/en/qa/` | [`/en/qa/`](https://litlfred.github.io/qou/en/qa/) | Quality-assurance dashboard across all papers and blocks |

### 5B. Running Individual Browser Simulators Without a Full Site Build

Every HTML/WebGL simulator under [`simulators/`](../simulators/) is self-contained and fetches any needed `computations/**/*.witness.json` artifacts directly over HTTP from the repository root:

```bash
python3 -m http.server 8000
# Open http://localhost:8000/simulators/double_slit_simulator.html (or any file in simulators/*.html)
```

### 5C. Optional: Building Upstream-Style `doc-gen4` Lean HTML Docs Locally

In [`folio/quantum-observable-universe/lean/lakefile.toml`](../folio/quantum-observable-universe/lean/lakefile.toml), the `doc-gen4` dependency block (`# BEGIN doc-gen4` … `# END doc-gen4`) is commented out on normal builds so `lake build` never fetches `doc-gen4` unnecessarily. To generate standalone `doc-gen4` HTML pages locally:

1. Uncomment the 5 lines between `# BEGIN doc-gen4` and `# END doc-gen4` in `folio/quantum-observable-universe/lean/lakefile.toml`.
2. Run `(cd folio/quantum-observable-universe/lean && lake update doc-gen4 && lake build QOU:docs)`.
3. Serve `folio/quantum-observable-universe/lean/.lake/build/doc` with `python3 -m http.server`, then restore `lakefile.toml` and `lake-manifest.json` via `git checkout -- folio/quantum-observable-universe/lean/lakefile.toml folio/quantum-observable-universe/lean/lake-manifest.json`.

### 5D. Optional: Reproducible Container Image (`.github/docker/Dockerfile.paper-builder`)

If you prefer a preconfigured Ubuntu 24.04 container bundling TeX Live (`texlive-full`, `latexmk`), Python (`mpmath`, `scipy`, `sympy`, `numpy`, `pypdf`), and Bun, inspect or build [`.github/docker/Dockerfile.paper-builder`](../.github/docker/Dockerfile.paper-builder) (and install `python-flint` + `elan` inside if verifying witnesses and Lean):

```bash
docker build -f .github/docker/Dockerfile.paper-builder -t qou-verify:local .
docker run --rm -it -v "$PWD:/workspace" -w /workspace qou-verify:local bash
```

---

## 6. Troubleshooting & Hardware Resource Guide

| Symptom | Cause | Fix |
|---|---|---|
| `lake build` at repo root says `Build completed successfully (0 jobs)` | Root `lakefile.toml` cannot declare cross-package `defaultTargets` | Run `python3 scripts/gen-lean-blocks-shadow.py --write` and pass targets explicitly: `lake build QOU` or `lake build $(python3 scripts/lean-build-coverage.py --targets)`. |
| `QOUBlocks` module error or missing `blocks-shadow/` file | Gitignored `blocks-shadow/` / `lean-shadow/` symlinks not yet generated | Run `python3 scripts/gen-lean-blocks-shadow.py --write`. |
| `bun install` fails on missing workspace directory (`cat-harness`, `folio-assistant-core`, …) | `bun install` was run before mounting [`index.lock.json`](../index.lock.json) | Run `bash scripts/setup-folio-assistant.sh` (which runs `bash .github/mount-from-lock.sh --root .` first). |
| `generate-accuracy-scorecard.py` exits with code `2` (`missing exact dependency`) | `python-flint`, `mpmath`, or `scipy` missing from active Python environment | Activate `.venv` and run `pip install mpmath python-flint scipy sympy numpy pypdf -e tools/qou-substrate -e tools/pyhecke`. |
| High RAM usage during `lake build` or `build-site.sh` on a 16 GB machine | Default parallel workers exceed physical RAM | Prefix Lean commands with `LEAN_NUM_THREADS=1` and pass `-j 2` to `lake build`; prefix `build-site.sh` with `QOU_PDF_CONCURRENT=0`. |
