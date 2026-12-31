# Reader-Prose Editorial Cleanup: Vol 1 (`meqou-foundations`) & Vol 2 (`meqou-geometry-and-mass`)

**Date:** 2026-12-31
**Scope:** Strictly `folio/meqou-foundations/` (Volume 0: Foundations) and `folio/meqou-geometry-and-mass/` (Volume 1: Geometry and Mass). Volumes 3–5 (`meqou-standard-model`, `meqou-empirics`, `meqou-annexes`) are untouched.

## Summary of Cleanup

Scanned all `.md` blocks and rendered `.ts` `title:` / `abstract` fields across `folio/meqou-foundations/` and `folio/meqou-geometry-and-mass/` for internal process, workflow, and audit-bookkeeping wording leaking into reader-facing prose, while preserving 100% of mathematical substance, theorems, proofs, `{{ ... }}` witness placeholders, `\cite{...}` citations, `#label` anchors, and legitimate technical terms.

| Metric | Before | After |
|---|---|---|
| Rendered `.ts` `title:` / `abstract` hits (`scorecard`, etc.) | `2` | **`0`** |
| Reader-prose `.md` hits outside `authors-note-open-access.md` | `64` (across `31` `.md` files) | **`0`** |
| Intentionally preserved (`authors-note-open-access.md` OA bibliography review / auto-generated `BEGIN:NON-OA-TABLES`) | `3` | `3` |
| Deleted block files (`fsh-guts-deletion-guard.py`) | `0` | **`0`** |

## Exact Categories Cleaned (`32` Folio Files Modified: `23` in Vol 1, `9` in Vol 2)

1. **`scorecard` & internal `owner tap` workflow notes (`2` files, `11` hits):**
   - `folio/meqou-foundations/meqou-foundations.ts`: replaced `accuracy scorecard` / `scorecard` in the paper abstract with `accuracy summary` / `comparison table`.
   - `folio/meqou-foundations/introduction/accuracy-dashboard.md`: replaced `full scorecard` (`4×`) with `full comparison table` and removed `5` leaked `(moved from Form B, owner tap 2026-12-26)` drafting parentheticals from the dependency table.
2. **`audit` / `QA audit` / internal audit file paths (`2` files, `4` hits):**
   - `folio/meqou-foundations/quantum-networks-and-entanglement/maxwell-emergence-cartan-hodge-intro.md`: replaced `an audit` / `The audit` with `a ring-level classification` / `That classification`.
   - `folio/meqou-foundations/introduction/intro-named-choices.md`: cleaned `extensive-search QA audit` (`F48`), removed internal `docs/audits/2026-12-26-f20-zero-point-offset-no-go.md` path (`F25`), and replaced `drained` / `honestly flagged` (`F26`, `F27`) with direct mathematical status descriptions.
3. **`ledger` prose labels (preserving every `#label` anchor intact; `10` files, `21` hits):**
   - `folio/meqou-foundations/introduction/chapter-overview.md` (`Standard Model interface`)
   - `folio/meqou-foundations/introduction/intro-gg-hadron-highlights.md` (`lepton word table`)
   - `folio/meqou-foundations/introduction/intro-named-choices.md` (`Standard Model parameter summary`, `8×`)
   - `folio/meqou-foundations/introduction/intro-sm-26-parameters.md` (`parameter summary`, `strong-coupling summary`, `parameter catalog`, `Rows 28--36 catalog`)
   - `folio/meqou-foundations/introduction/intro-sm-completeness-synopsis.md` (`parameter table`, `operator comparison tables`, `26-Parameter Table`)
   - `folio/meqou-foundations/dynamics-of-the-vacuum/categorical-dirac-operator-intro.md` (`open structural seams`)
   - `folio/meqou-foundations/lifting-and-descent/classical-limit-obstruction-remark.md` (`open structural seams`)
   - `folio/meqou-foundations/quantum-observable-universes/least-action-families.md` & `least-action-principle.md` (`stabiliser table`)
   - `folio/meqou-foundations/quantum-universes/quantum-universe-axiom-motivation.md` (`observer's coordinate algebra`)
   - `folio/meqou-geometry-and-mass/brings-surface/brings-surface-chapter-thread.md` (`algebraic obstructions`, `open structural seams`)
4. **Internal workflow phrasing (`root-kernel drain`, `dependency strata`, `quarantined`, `(top-down exhaustion)`, `transparently`; `16` files, `25` hits):**
   - `folio/meqou-foundations/introduction/intro-structure-to-numbers.md`: rewrote `Systematic root-kernel drain across all four dependency strata` / `preserving ... honestly` / `quarantining` to `Reduction of the leading dependency roots` / `explicit` / `leaving ... open`.
   - `folio/meqou-foundations/dynamics-of-the-vacuum/q-generic-ground-ring.md`: `remains explicitly quarantined` → `remains open`.
   - `folio/meqou-foundations/dynamics-of-the-vacuum/wz-laplacian-is-casimir.md`, `q-laplacian-heat-dimension.md`, `braids-and-knots/{bar-involution-properties,borromean-word-selection-remark,curvature-rank-remark,enveloping-algebra}.md`, `quantum-observable-universes/{affine-chart-origin-of-i-and-q,archimedean-realisations}.md`: removed `(top-down exhaustion)` drafting tags and replaced `quarantined` with direct mathematical boundary phrasing.
   - `folio/meqou-geometry-and-mass/brings-surface/{brings-curve,brings-q-hyperbolic-geometry,brings-smoothness}.md` and `fluid-dynamics/{discrete-vortex-physical,fluid-dynamics-chapter-thread,helicity-physical,planck-reynolds,q-metric-contact-deformation}.md`: removed `(top-down exhaustion)` drafting tags, replaced `quarantined` with direct open-boundary phrasing, and removed meta-filler `transparently`.

## Literature

- P. R. Halmos, *How to Write Mathematics*, L'Enseignement Mathématique **16** (1970), 123–152 (standard mathematical exposition: present timeless theorems, definitions, and open boundaries directly without exposing internal drafting history).
- N. J. Higham, *Handbook of Writing for the Mathematical Sciences*, 3rd ed., SIAM (2019) (scholarly monograph style separating mathematical prose from repository process metadata).
- J.-P. Serre, *How to Write Mathematics Badly*, video lecture / notes (clarity, precision, and omission of meta-commentary in published mathematical prose).
