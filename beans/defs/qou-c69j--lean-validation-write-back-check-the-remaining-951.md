---
# qou-c69j
$schema: bean/1.0.0
title: 'Lean validation write-back: check the remaining 951 not_checked blocks'
status: in-progress
type: task
created_at: 2026-12-22T11:07:41Z
updated_at: 2026-12-30T11:43:00Z
parent: qou-5vkl
---

Filed 2026-12-22 from work item `qou-fjpw` sub-item (a), using the text its audit left ready to file (`docs/audits/2026-12-07-structural-cleanup-fjpw.md`, "Ready-to-file bean").

After a fresh `lake build QOU QOUBlocks` (or a reseeded lake-cache branch built from current `main`), run `python3 scripts/lean-validation-sync.py --write` and commit the `.ts` changes. Also wire the tool into the post-merge QA run so the field cannot drift again, and triage the 46 refs the declaration index cannot resolve (appendix of that audit) with `scripts/lean-ref-check.py --list block`.

## Done when
`not_checked` counts only blocks whose Lean has `sorryAx`, and each unresolvable ref is repointed or listed for the owner.

## 2026-12-22 — claimed (thread "Clear the stabilization platform chores", lane R5-N4)

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409: 31 blocks and one glossary entry repointed, checker indexes `foo.{u}` and `alias`. Four glossary entries still name modules absent from main (CyclotomicPrincipalPart, SortingColorEnergyGap, TruncatedAction, DequantisedAction). Remainder: a current Lean build and `scripts/lean-validation-sync.py --write`.

## 2026-12-22 — thread "Clear the stabilization platform chores", lane R5-N4
PR #17409 merged (b8c4dc88b1d).

## 2026-12-27 14:20Z claimed
Claimed by thread "Drain stability beans, slice 2 of 5" (coordinator split of the epic-less stability beans, 2nd fifth by id). Re-measure on main before acting.

## 2026-12-27 15:30Z released (thread "Drain stability beans, slice 2 of 5")
Blocked here: lean-validation-sync.py needs oleans built from current main. The cache branch lake-cache/qou-v4-24-0 is still 7c61a1b (2026-11-21), five weeks behind, and this container has no Lean toolchain and 4 cores, so a rebuild is not practical in a drain slice. Needs a cache reseed from current main first (lean-cache-manager lane), then `--write`. Claim released.

## 2026-12-27 15:30Z claim
Claimed by thread "Drain stability beans, slice 3 of 5" on the coordinator's assignment; waits on lake-cache-refresh run 52125081979. Session https://claude.ai/code/session_0151ZZK1VcLF44Aw1bQ6mBnk.

## 2026-12-30T11:43:00Z — Post-`#21664` 5-volume split & Lean `v4.35.0` + `MathlibContrib` census (Worker S5, `origin/main @ 1416b836a58`)

Re-measured live across all 5 split MEQOU papers (`folio/meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}/*/*.ts`) plus `unital-groebner-bases` and `leitner2005-formal-groups` on `1416b836a58` (Lean `v4.35.0`, warm `Mathlib` `8,736` `.olean`s + `MathlibContrib` `3,380` `.olean`s):

### 1. Corpus-wide `lean.validation` distribution (`origin/main @ 1416b836a58`)
- **`meqou-foundations` (`796` blocks with `lean:`):** `not_checked=361`, `leanok=211`, `<omitted>=211`, `trivial=7`, `validated=5`, `axioms_only=1`
- **`meqou-geometry-and-mass` (`570` blocks with `lean:`):** `not_checked=195`, `<omitted>=249`, `leanok=118`, `trivial=3`, `validated=3`, `stub=2`
- **`meqou-standard-model` (`1,387` blocks with `lean:`):** `not_checked=479`, `<omitted>=590`, `leanok=257`, `validated=34`, `trivial=18`, `stub=9`
- **`meqou-empirics` (`150` blocks with `lean:`):** `not_checked=35`, `<omitted>=100`, `leanok=8`, `stub=4`, `validated=2`, `trivial=1`
- **`meqou-annexes` (`336` blocks with `lean:`):** `not_checked=88`, `<omitted>=151`, `leanok=87`, `trivial=6`, `stub=4`
- **All 5 MEQOU papers combined (`3,239` blocks with `lean:`):** **`not_checked = 1,158`** (`<omitted>=1,301`, `leanok=681`, `validated=44`, `trivial=35`, `stub=19`, `axioms_only=1`). By block kind: `539` propositions, `267` definitions, `76` conjectures, `76` remarks, `65` theorems, `41` lemmas, `37` proofs, `24` examples, `19` corollaries, `10` algorithms, `1` axiom, `1` prose, `2` other.
- **Other papers:** `unital-groebner-bases` (`leanok=23`, `not_checked=2`); `leitner2005-formal-groups` (`leanok=57`, `not_checked=3`).

### 2. Resolution, `sorry`-freedom & `v4.35.0` cache readiness of all `1,158` MEQOU `not_checked` blocks
- **Truly unresolved `lean.ref`s:** **`0 / 1,158`** (`100%` resolve across `folio/quantum-observable-universe/lean/`, `QOUBlocks` block siblings, `UGB`, and `.lake/packages/mathlib-contrib-src/MathlibContrib/`).
- **Blocks with `sorry` in target file or local/`MathlibContrib` import cone:** **`0 / 1,158`**.
- **Exact 5-bucket drain partition:**
  1. **`145` blocks (`mathlib-contrib-decl`, `v435_olean=True`, `sorry=False`):** Declarations moved to `MathlibContrib` (`litlfred/mathlib4`, epic `qou-tcvs`) behind 9-line `import MathlibContrib.*` shims, with prebuilt `v4.35.0` `.olean`s in `.lake/packages/mathlib-contrib-direct/.lake/build/lib/lean/`. **Live-checked via `Lean.collectAxioms` (`lean -DautoImplicit=false -s 65536`, `exit=0` across `122` modules / `141` distinct declarations): `145 / 145` (`100%`) are `leanok` (`0` `sorryAx`, `0` custom axioms)** (`foundations=35`, `geometry-and-mass=36`, `standard-model=54`, `empirics=1`, `annexes=19`).
  2. **`321` blocks (`block-sibling-decl`, `only_prebuilt_v435_deps=True`, `cone_sorry=False`):** Block-sibling `.lean` files (`folio/meqou-*/<chapter>/<block>.lean`) whose entire import cone consists solely of prebuilt `v4.35.0` `Mathlib` + `MathlibContrib` `.olean`s (or 0-decl `MathlibContrib` shims) — verifiable immediately without waiting on `QOU` library `.olean` reseeding (`foundations=101`, `geometry-and-mass=51`, `standard-model=142`, `empirics=15`, `annexes=12`).
  3. **`19` blocks (`mathlib-contrib-decl`, `v435_olean=False`, `sorry=False`):** `MathlibContrib` declarations in the `1,006` unbuilt `MathlibContrib` modules (`foundations=3`, `geometry-and-mass=3`, `standard-model=8`, `annexes=5`).
  4. **`526` blocks (`524` `qou-lib-decl` + `2` `qou-lib-module`, `cone_sorry=False`):** Declarations/modules inside `folio/quantum-observable-universe/lean/{QOU,MathlibExt,<TierB>}/`, awaiting the `v4.35.0` `QOU` own-package `.olean` + `.olean.srcsha` cache seed (`foundations=167`, `geometry-and-mass=81`, `standard-model=215`, `empirics=13`, `annexes=50`).
  5. **`146` blocks (`block-sibling-decl`, `only_prebuilt_v435_deps=False`, `cone_sorry=False`) + `1` `other-pkg` (`UGB.*`, `cone_sorry=False`):** Block-sibling `.lean` files importing at least one `QOU.*` library module (`foundations=54+1`, `geometry-and-mass=24`, `standard-model=60`, `empirics=6`, `annexes=2`).

### 3. Three tooling fixes required before running `scripts/lean-validation-sync.py --write`
1. **Post-`#21664` `folio/meqou-*` glob (`scripts/lean-validation-sync.py:56,90` & `scripts/lean-ref-check.py:85`):** `lean-validation-sync.py` hardcodes `PAPER = ROOT / "folio" / "quantum-observable-universe"` and currently matches **`0` `.ts` files** on `1416b836a58`; update `blocks()` to scan all 5 `LEAN_HOST` papers (`meqou-{foundations,geometry-and-mass,standard-model,empirics,annexes}`) + `unital-groebner-bases` + `leitner2005-formal-groups`.
2. **`MathlibContrib` declaration index & `LEAN_PATH` (`scripts/lean-decl-modules.py` + `scripts/lean-validation-sync.py`):** Index `.lake/packages/mathlib-contrib-src/MathlibContrib/` so the `164` (`145 + 19`) `qou-tcvs` shim-re-exported declarations resolve rather than reporting `unindexed` (unlocks Bucket 1's `145` verified `leanok` blocks immediately).
3. **Block-sibling elaboration (`QOUBlocks`):** Allow `lean-validation-sync.py` to run `Lean.collectAxioms` directly on `QOUBlocks` sibling `.lean` files whose imports are built (unlocks Bucket 2's `321` blocks immediately, and Bucket 5's `146` blocks once Bucket 4's `QOU` `v4.35.0` cache is seeded).
