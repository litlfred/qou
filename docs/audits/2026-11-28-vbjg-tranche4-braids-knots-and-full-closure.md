# Chapter 5 (`braids-and-knots`) Milnor-Voice Remediation & Repo-Wide `[high] qou-vbjg` Closure (Tranche 4)

**Date:** 2026-11-28  
**Bean:** `Closes: qou-vbjg` (completing Tranches 1–4 across all 28 narrative chapters & appendices)  
**Scope:** Existing content blocks in `folio/quantum-observable-universe/braids-and-knots/` (`159` `.md` blocks; chapter barrel `braids-and-knots.ts` left untouched for zero merge conflict with concurrent `ws17` additions).

---

## 1. Before / After Audit Counts in `braids-and-knots/` (`159` `.md` blocks)

| Audit / Detector | Before | After | Notes |
|---|---:|---:|---|
| `paper-commentary-audit.ts` failing blocks (`159` scanned) | `0` | **`0`** | 1 open-status advisory (`markov-trace-ambient-s3.md`). |
| `voice-leak-audit.ts` `L1` / `L2` / `L5` | `0` | **`0`** | Clean. |
| `voice-leak-audit.ts` `L3` (`we` / person leaks) | `1` | **`0`** | Replaced `We write` in `knot-notation-convention.md:1`. |
| `voice-leak-audit.ts` non-advisory `L4` (forward links) | `1` | **`1`** | Zero new forward links introduced. |
| Inline `qou:QOU.*` Lean declaration callouts & Lean `ofNat`/`negSucc` constructor leaks | `3` | **`0`** | Removed `qou:QOU.ParticleInteractions.MesonOperatorSelectionT3.T3` (`knot-notation-convention.md:1`) and `ofNat` / `negSucc` / `0^{-1} = 0 convention` (`bar-involution-grading-lean-proofs.md`). |
| Branch / repository narration (`in this corpus`, `this block`, `companion probe script`, `Fin(n-1)`, `audits`, `gate set`) | `5` | **`0`** | Rewritten in third-person Milnor mathematical prose across `bar-involution-geometric-kac-sunada.md`, `bar-involution-grading-lean-proofs.md`, `burau-invariant-form-prior-art.md`, `cusp-shape-bar-parity.md`, and `figure-eight-reeb-theta-value.md` with zero mathematical or premise changes. |
| Raw `prop:`/`rem:`/`def:` labels in `.md` prose | `8` | **`0`** | Replaced across `8` `.md` files with descriptive mathematical noun phrases without altering link targets. |
| Unlinked `"substrate"` occurrences in `.md` prose | `0` | **`0`** | Verified `aether` terminology throughout. |
| Missing `link-defined-terms.py` links in `braids-and-knots/` | `0` | **`0`** | Clean (`0` unlinked first-use defined terms in `braids-and-knots/`). |
| Mechanical / Lean / interrogative `.ts` `title:` fields | `9` (`5` non-table + `4` `-table*-data.ts`) | **`0`** | Rewrote `bar-involution-grading-lean-proofs.ts`, `borromean-word-selection-remark.ts`, `eigenbasis-structural-lemmas.ts`, `hecke-blitvic-pair-partition-mechanism.ts`, `hecke-satisfies-blitvic-hypothesis-interpretation.ts`, and `4` mechanical table titles; regenerated all `9` `.jsonld` sidecars. |

---

## 2. Combined Monograph Summary Across Tranches 1–4 (`3,907` `.md` Blocks, All 28 Narrative Chapters & Appendices)

Together with the two formalisation-exempt meta directories (`authors-note/` and `appendix-formalisation-notes/`), the four disjoint tranches cover **100%** of `folio/quantum-observable-universe/`:

| Tranche | PR | Directories (`28` total) | `.md` Blocks | `paper-commentary` Fails | Authored `L1/L2/L3/L5` Leaks | Raw Labels in `.md` | `.ts` Titles & `.jsonld` Regenerated |
|---|---|---:|---:|---:|---:|---:|---:|
| **Tranche 1** | `#10202` *(merged)* | `4` (`quantum-universes`, `quantum-observable-universes`, `brings-surface`, `information-theory`) | `827` | `0 -> 0` | `9 -> 0` (`+2 -> 0` Ch 1 `L4`) | `18 -> 0` | `28 -> 0` |
| **Tranche 2** | `#10216` *(ready)* | `11` (`introduction`, `notation`, `models-of-qous`, `knots-particles-confinement`, `mass-theory`, `mass-endomorphism`, `climax-volume-mass`, `nuclear-interactions`, `predicted-spectra`, `observations`, `measurement-observation`) | `2,129` | `3 -> 0` | `23 -> 0` | `122 -> 0` | `294 -> 0` |
| **Tranche 3** | `#10219` *(ready)* | `12` (`lifting-and-descent`, `fluid-dynamics`, `stochastic-mechanics`, `gravity-spacetime`, `eightfold-way`, `molecular-construction`, `organic-chemistry`, `q-geometric-langlands`, `appendix-knot-periodic-table`, `appendix-mass-binding-algorithms`, `appendix-standard-model`, `appendix-surreals`) | `792` | `4 -> 0` | `38 -> 0` (`+6 -> 0` `L4`) | `18 -> 0` | `97 -> 0` |
| **Tranche 4** | *(this PR)* | `1` (`braids-and-knots`) | `159` | `0 -> 0` | `1 -> 0` | `8 -> 0` | `9 -> 0` |
| **Total** | **Tranches 1–4** | **`28` chapters/appendices** | **`3,907`** | **`7 -> 0`** | **`71 -> 0`** | **`166 -> 0`** | **`428 -> 0`** |

---

## 3. Verification Gates (Tranche 4 Branch)

- `bun run folio/pipeline/paper-commentary-audit.ts folio/quantum-observable-universe/braids-and-knots`: **`0` of `159` block(s) fail** (`1` advisory)
- `bun run folio/pipeline/voice-leak-audit.ts` (`braids-and-knots/`): **`0` `L1/L2/L3/L5` hits** (`1` `L4` unchanged)
- `python3 scripts/lean-callout-check.py`: **`0` in `braids-and-knots/`** (the single upstream `shell-structure-eigenvalues-proof.md:56` callout on `origin/main` is already cleared in `#10216`)
- `python3 scripts/internal-ref-check.py --check`: **`0` unlinked internal references**
- `python3 scripts/proof-of-reciprocity-audit.py --check`: **`0` reciprocity defects** (`4,043` blocks)
- `./scripts/gen-block-jsonld.sh --check --paper quantum-observable-universe`: **`3,947` sibling(s) up to date** (per-paper `@context` verified)
- `bun scripts/run-validate.ts`: **`✓ Valid` (`0` errors)**
