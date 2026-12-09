# Tranche 8 Reorganization & Root-Coverage Ledger — Front Matter & Annexes A–G (2026-12-09)

- **Epic / Beans:** `qou-aajn` Tranche 8 (`qou-ylm8`, `qou-r8nu`, `qou-6dtd`, `qou-trt3`)
- **Branch:** `claude/stability-frontmatter-annexes-tranche8-20261209`
- **Scope (9 chapters completing 31/31 monograph coverage):**
  1. `folio/quantum-observable-universe/introduction/` (`accuracy-dashboard.*` strictly untouched)
  2. `folio/quantum-observable-universe/authors-note/`
  3. `folio/quantum-observable-universe/appendix-knot-periodic-table/` (Annex A)
  4. `folio/quantum-observable-universe/appendix-mass-binding-algorithms/` (Annex B)
  5. `folio/quantum-observable-universe/appendix-standard-model/` (Annex C)
  6. `folio/quantum-observable-universe/appendix-surreals/` (Annex D — `FRANCO_RUSSIAN_MATH_SCOPE`)
  7. `folio/quantum-observable-universe/appendix-formalisation-notes/` (Annex E)
  8. `folio/quantum-observable-universe/notation/` (Annex F)
  9. `folio/quantum-observable-universe/appendix-classical-results/` (Annex G)

---

## 1. Deliverable A (`qou-ylm8`) — Construction-History, Lab-Log, UI-Spec & Unlisted Orphan Retirements (`cat/cat-harness/fsh-guts`)

All 12 retired blocks (47 tracked files) had **0 external references** across `folio/`, `scripts/`, `computations/`, and `ACCURACY.md`, and zero mathematical statements, proofs, `:defterm` targets, or derivations were modified (`DO-NOT-TOUCH-DERIVATIONS`).

| Chapter | Retired Block Stem | Kind | `fsh-guts` Commit & Destination | Rationale |
|---|---|---|---|---|
| `introduction` | `intro-reference-assets` | `prose` (unlisted) | `dc91e57a123` (`retired-blocks/introduction/`) | Leftover unlisted orphan block on disk (`0` references, not in `introduction.ts`). |
| `appendix-knot-periodic-table` | `recursive-atom-knot-atlas-open-problems` | `remark` | `ed24ba67696` (`retired-blocks/appendix-knot-periodic-table/`) | Developer backlog / open-work tracker citing internal Python helper `hp_volume_of_link_closure(braid_word, digits=50)`. |
| `appendix-knot-periodic-table` | `recursive-atom-knot-atlas-sdp-uniqueness-wiring` | `remark` | `ed24ba67696` (`retired-blocks/appendix-knot-periodic-table/`) | Empty-constraint SDP scaffolding-wiring status note (`*-wiring`). |
| `appendix-knot-periodic-table` | `knot-centric-table-visualization-spec` | `remark` | `ed24ba67696` (`retired-blocks/appendix-knot-periodic-table/`) | Frontend HTML implementation specification (`simulators/knot_periodic_table.html`) superseded by `sim:knot-periodic-table`. |
| `appendix-surreals` | `archimedean-stpart-strategy` | `remark` | `42f1075846b` (`retired-blocks/2026-12-09-tranche8/appendix-surreals/`) | Agent proof-todo workplan checklist for `conj:archimedean-stpart`. |
| `appendix-surreals` | `b1-soft-sharpness-significance` | `remark` | `42f1075846b` (`retired-blocks/2026-12-09-tranche8/appendix-surreals/`) | Editorial before/after status-ledger meta-commentary in `sec:surreals-complements`. |
| `appendix-surreals` | `on-p-modular-hecke-significance` | `remark` | `42f1075846b` (`retired-blocks/2026-12-09-tranche8/appendix-surreals/`) | One-sentence novelty/future-program promotional blurb. |
| `appendix-formalisation-notes` | `upstream-mathlib-additions-detail` | `remark` | `71710520ae7` (`retired-blocks/2026-12-09-tranche8/appendix-formalisation-notes/`) | PR-upstreaming roadmap commentary (`"candidate Mathlib PR"`). |
| `appendix-formalisation-notes` | `cl2-pentagon-and-faddeev-partial-formalization-status` | `remark` | `71710520ae7` (`retired-blocks/2026-12-09-tranche8/appendix-formalisation-notes/`) | Duplicate formalization-status lab log for `prop:cl2-pentagon-and-faddeev-partial` (which lives in `predicted-spectra`). |
| `appendix-formalisation-notes` | `cl2-pentagon-and-faddeev-partial-table1-data` | `table` | `71710520ae7` (`retired-blocks/2026-12-09-tranche8/appendix-formalisation-notes/`) | Coupled status table referenced exclusively by `cl2-pentagon-and-faddeev-partial-formalization-status`. |
| `appendix-formalisation-notes` | `cl2-pentagon-and-faddeev-partial-table2-data` | `table` | `71710520ae7` (`retired-blocks/2026-12-09-tranche8/appendix-formalisation-notes/`) | Coupled status table referenced exclusively by `cl2-pentagon-and-faddeev-partial-formalization-status`. |
| `appendix-formalisation-notes` | `cl2-pentagon-and-faddeev-partial-table3-data` | `table` | `71710520ae7` (`retired-blocks/2026-12-09-tranche8/appendix-formalisation-notes/`) | Coupled status table referenced exclusively by `cl2-pentagon-and-faddeev-partial-formalization-status`. |

### Bonus Voice-Leak Cleanup
- `folio/quantum-observable-universe/appendix-standard-model/complex-skew-cayley-full-ckm-jarlskog-comparison.md`: Replaced raw repository script/witness paths (`computations/standard_model/ckm_full_3gen_jarlskog_probe.py` and `ckm-full-3gen-jarlskog.witness.json`) and snake_case code tokens (`WORK_DPS`, `pure_q0_hierarchical`, etc.) with clean reader-facing mathematical prose while preserving 100% of numerical digits, formulas, and citations (clearing the `[voice-no-internal-discussion:agent-to-coder]` `run-validate.ts` error).
- `folio/quantum-observable-universe/appendix-classical-results/classical-results-background.md`: Replaced `"machine-checked formalisation"` with `"machine-checked proof"` (`0` `L1` advisory hits).

---

## 2. Deliverable B (`qou-r8nu` + `qou-6dtd`) — Dense-Section Splits, Stub Merges & Lecturer-Cadence Story Leads

### Dense Sections Split (`6 -> 0` sections `> 18` blocks across all 9 chapters)
1. **`appendix-mass-binding-algorithms` (`sec:fivetwo-habiro-identities`, `21` blocks + 1-block `sec:collision-height-sdp` stub):**
   - Split into `sec:fivetwo-habiro-identities` (`11` blocks) and `sec:fivetwo-stokes-and-collision-sdp` (`13` blocks, `renamedFrom: ["sec:collision-height-sdp"]`).
2. **`appendix-standard-model` (`sec:sm-truncation`, `40` blocks):**
   - Split into `sec:sm-truncation` (`15` blocks), `sec:sm-bring-hypercharge-orientation` (`15` blocks), and `sec:sm-seesaw-pmns-orbital-gates` (`12` blocks).
3. **`appendix-standard-model` (`sec:sm-parameters`, `30` blocks):**
   - Split at existing sector-lead prose boundaries into `sec:sm-parameters` (`8` blocks), `sec:sm-parameters-electroweak-rg` (`10` blocks), and `sec:sm-parameters-strong-cp-neutrino-higgs` (`12` blocks).
4. **`appendix-surreals` (`sec:standard-part-classical-limits`, `28` blocks):**
   - Split into `sec:standard-part-classical-limits` (`14` blocks) and `sec:divided-power-saddle-and-borel-cuts` (`15` blocks).
5. **`appendix-surreals` (`sec:surreals-complements`, `20` blocks):**
   - Reduced to `17` blocks (`<= 18` and `<= 35` EGA ceiling) via retirement of the 3 zero-ref meta-remarks above.
6. **`notation` (`sec:glossary-std-algebra`, `25` blocks):**
   - Split into `sec:glossary-std-algebra` (`10` blocks: rings, ideals, valuations) and `sec:glossary-std-polynomials-algebras` (`16` blocks: polynomials, power series, algebras).

### Multi-Section Stubs Merged (`10 -> 0` non-exempted body stubs; owner-card `introduction`, single-block Annex G, and EGA terminal `sec:surreals-zadachi` preserved)
1. **`authors-note`:** Merged 5 single-block sections into `sec:authors-note-status` (`5` blocks, `renamedFrom` preserving all 4 merged section labels; internal link updated to `#prose:authors-note-contributions`).
2. **`appendix-mass-binding-algorithms`:** Merged 1-block `sec:collision-height-sdp` into `sec:fivetwo-stokes-and-collision-sdp` (`renamedFrom: ["sec:collision-height-sdp"]`).
3. **`appendix-surreals`:**
   - Merged 1-block `sec:named-surreals-singular` into `sec:relaxing-strict-equalities` (`6` blocks, `renamedFrom: ["sec:named-surreals-singular"]`).
   - Flattened empty parent `sec:categorical-hom-laurent-dynamics` + 1-block stub `sec:categorical-hom-localisation` + 8-block `sec:laurent-syracuse-dynamics` into `sec:categorical-hom-laurent-dynamics` (`10` blocks, `renamedFrom` preserving both child labels).
4. **`appendix-formalisation-notes`:** Populated empty parent `sec:lean-mathlib-upstreaming` with `intro-lean-mathlib-upstreaming` and merged 1-block `sec:lean-mathlib-algebraic-homological` into `sec:lean-mathlib-bloch-pentagon` (`6` blocks, `renamedFrom: ["sec:lean-mathlib-algebraic-homological"]`).
5. **`notation`:** Merged 1-block `sec:definition-index` and 6-block `sec:volume-indices` into `sec:definition-index` (`7` blocks, `renamedFrom: ["sec:volume-indices"]`, preserving `#sec:definition-index` anchor emitted by `scripts/gen-volume-indices.ts`).

### Headless Body Sections Closed (`22 -> 0` headless body sections across all 9 chapters)
- Authored **27** new varied Milnor lecturer-cadence opening `prose` blocks (`0` `L1–L5` voice leaks, `0` forward links, `0` mid-spine `remark` additions in `FRANCO_RUSSIAN_MATH_SCOPE`) and populated the previously 0-byte `notation/glossary-monoidal-intro.md` (moved to index `0` of `sec:glossary-monoidal`).

---

## 3. Deliverable C (`qou-trt3`) — `QOU.Transcendental.*` Root Closure Wiring

- Verified **58** unreached `QOU.Transcendental.*` modules from source (`LEAN_NUM_THREADS=1`, `-DautoImplicit=false -s 65536`, combined `UmbrellaTranscendental.lean` exit `0`, `0` `sorry`, `0` custom `axiom`, `0` `Float`, `0` critical/major `lean-best-practices-lint.py` findings, `0` fully-qualified declaration collisions against the `QOU.lean` root closure) and wired their sorted imports into `folio/quantum-observable-universe/lean/QOU.lean`, shrinking `Transcendental` unreached count from `707` to `649` (`-58`).
