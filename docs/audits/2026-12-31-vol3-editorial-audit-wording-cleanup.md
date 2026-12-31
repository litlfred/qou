# Volume 3 (`meqou-standard-model`) Editorial Cleanup: Reader-Prose Audit & Meta-Drafting Wording

**Date:** 2026-12-31
**Scope:** Strictly Volume 3 (`folio/meqou-standard-model/`: 2,818 `.md`, 2,826 `.ts`, and 2,807 `.jsonld` files). Volumes 1–2 and 4–5 were left untouched.

## Objective

Eliminate internal workflow, bookkeeping, and meta-drafting terminology from reader-facing prose and rendered block titles in `folio/meqou-standard-model/` so the monograph reads as self-contained, timeless mathematics and physics while preserving 100% of mathematical and physical content, proofs, formulas, `{{ ... }}` witness placeholders, `\cite{...}` citations, `#label` anchors, and internal `.ts` `authorNotes`/`history` metadata. Zero block files were deleted.

## Before / After Counts

All counts below scan every `.md` file under `folio/meqou-standard-model/` (excluding immutable cross-volume `#label` anchor identifiers inside markdown link targets `(#...)`) and every rendered `title` field in `.ts` and `.jsonld` files:

| Category | Scope | Before Hits (Files) | After Hits (Files) | Replacement Strategy |
|---|---|---:|---:|---|
| `audit` / `audited` / `auditing` | `.md` prose | 12 (10) | 0 (0) | `analysis`, `comparison`, `verification`, `examined`, `analysing`, `empirical comparison` |
| `ledger` (prose & link text) | `.md` prose | 23 (19) | 0 (0) | `inventory`, `catalogue`, `register`, `summary`, `balance`, `numerical record` (preserving `#...-ledger` anchors) |
| `unwanted` / `unwanted terms` | `.md` prose | 7 (2) | 0 (0) | `additional terms`, `non-minimal invariants`, `additional invariant operator` |
| `quarantine` / `quarantined` | `.md` prose | 12 (10) | 0 (0) | `remain open`, `treated separately as open questions`, `compared separately downstream` |
| `scorecard` | `.md` prose | 8 (7) | 0 (0) | `comparison table`, `accuracy comparison`, `independent comparison row`, `numerical table` |
| `half-power` | `.md` prose | 3 (2) | 0 (0) | `square-root Hecke relation` / `square-root relation` (zero new `$q^{1/2}$` tokens) |
| `top-down (algebraic) exhaustion` | `.md` prose | 8 (8) | 0 (0) | removed parenthetical meta-tags; tightened headings to mathematical substance |
| `epistemic accounting` / `framework-seam` | `.md` prose | 2 (1) | 0 (0) | `structural classification`, `register entry` |
| `honest` meta-prose (`honestly unretired`, `honesty constraint`, `claim is honest`) | `.md` prose | 3 (3) | 0 (0) | `left open`, `methodological constraint`, `count holds without circularity` |
| `blind` meta-prose (`Blind generic-QOU`, `blind expansion`) | `.md` prose | 2 (1) | 0 (0) | `Generic-QOU`, `unconstrained expansion` |
| Meta-tool / repo / deprecated-record leaks (`mpmath quadrature`, `sympy verification`, `this repository`, `deprecated computation record`, `demoted to an empirical probe`) | `.md` prose | 5 (5) | 0 (0) | `24-digit numerical quadrature`, `Direct symbolic expansion`, `this framework`, removed deprecated-record parenthetical, `remains an exploratory empirical comparison` |
| Workflow tokens (`PR #`, `bean`, `qou-xxxx`, `Wave/Mission/Pillar/Target/Arm/Cluster N`, `fake retirement`, `ratchet`, `strangler`, `worktree`, banned prose tokens) | `.md` prose | 0 (0) | 0 (0) | Already clean across all 2,818 `.md` files |
| **Total `.md` prose editorial hits** | **`.md` prose** | **85** | **0** | **51 `.md` files updated** |
| Rendered block titles (`ledger`, `Scorecard`, `deprecated`) | `.ts` & `.jsonld` | 6 pairs (12 files) | 0 (0) | Synced identical rendered `title` in both `.ts` and `.jsonld` while keeping `label` and `authorNotes` intact |

## Modified Rendered Title Pairs (`.ts` + `.jsonld`)

1. `knots-particles-confinement/gluon-stabiliser-ledger.{ts,jsonld}`: `"The stabiliser ledger: ..."` → `"The stabiliser catalogue: ..."`
2. `mass-archimedean-realisation/antiquark-channel-ledger.{ts,jsonld}`: `"The antiquark ledger: ..."` → `"The antiquark catalogue: ..."`
3. `mass-archimedean-realisation/derived-mass-formula-light-isotopes-context.{ts,jsonld}`: `"Scorecard, p-n splitting, ..."` → `"Comparison table, p-n splitting, ..."`
4. `mass-habiro-plancherel/alpha-em-categorical-trace.{ts,jsonld}`: `"Legacy empirical $\alpha_{EM}$ forms (deprecated — superseded ...)"` → `"Historical empirical $\alpha_{EM}$ forms (superseded ...)"`
5. `mass-habiro-plancherel/trace-ledger.{ts,jsonld}`: `"The trace ledger: ..."` → `"The trace catalogue: ..."`
6. `molecular-construction/assembly-emission-ledger.{ts,jsonld}`: `"Net-emission ledger: ..."` → `"Net-emission balance: ..."`

## Preserved Mathematical & Structural Usage

- **Immutable cross-volume `#label` anchors** (e.g. `#rem:trace-ledger`, `#rem:gluon-stabiliser-ledger`, `#rem:assembly-emission-ledger`, `#meqou-annexes:rem:lepton-word-gauge-ledger`) were kept untouched so no internal or cross-volume references break.
- **Domain physics and mathematics terminology** (`parity-blind`, `flavor-blind`, `vortex-blind`, `cluster decomposition`, `wave step`, `Tier 1`/`Tier 2` scaling separation in `two-tier-scaling-pq.md`, and `an honest Gibbs weight`) was preserved intact.
- **Additional editorial tightenings** in `nuclear-interactions/confinement-operator-selection-interpretation.md` (`retirement`/`retiring` → `elimination`/`eliminating`, `seams` → `results`) and `mass-archimedean-realisation/homological-shell-condensation-interpretation.md` (`demoted` → `reclassified`) were included in the 63-file cleanup (80 exact replacements total).

## Literature

- N. J. Higham, *Handbook of Writing for the Mathematical Sciences*, 3rd ed., SIAM, Philadelphia (2020) — standards for self-contained, timeless mathematical exposition free of drafting artifacts.
- P. R. Halmos, "How to Write Mathematics," *L'Enseignement Mathématique* **16** (1970), 123–152 — canonical monograph style guidelines separating exposition from internal working notes.
- J.-P. Serre, "How to Write Mathematics Badly" (lecture notes / video, 1997) — precision of mathematical terminology and avoidance of opaque notation or meta-jargon.
- Particle Data Group (R. L. Workman et al.), *Review of Particle Physics*, *Prog. Theor. Exp. Phys.* **2022**, 083C01 (2022) and 2024 update (*Phys. Rev. D* **110**, 030001) — standard reference conventions for physical comparisons in Volume 3.
- E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, "CODATA Recommended Values of the Fundamental Physical Constants: 2018 / 2022," *Rev. Mod. Phys.* **93**, 025010 (2021) — precision constant citation conventions preserved across Volume 3 comparisons.
