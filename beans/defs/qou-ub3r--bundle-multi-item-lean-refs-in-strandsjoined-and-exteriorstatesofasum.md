---
# qou-ub3r
$schema: bean/1.0.0
title: "Bundle multi-item lean.ref targets in MathlibExt/StrandsJoined.lean and MathlibExt/ExteriorStatesOfASum.lean"
status: completed
type: bug
priority: normal
parent: qou-5vkl
tags:
  - stabilization
  - result-completeness
  - lean-equivalence
targets:
  - "prop:further-line"
  - "prop:strands-joined"
  - "prop:exterior-states-of-a-sum-splitting"
created_at: 2026-12-30T00:46:00Z
updated_at: 2026-12-30T17:35:00Z
---

## Defect (surfaced during S2 Wave-2 cold `proof-narrative-lean-equiv` review, 2026-12-30)

Three multi-item `proved here` propositions point `lean.ref` at a single-item helper theorem even though the sibling theorems proving the remaining items already exist in the same `.lean` file (`0` new mathematical proofs needed — purely bundling + `lean.ref` update):

1. **`folio/quantum-observable-universe/sm-forces-and-charges/further-line.ts` (`prop:further-line`, 3 items in `further-line.md`):**
   - Current `lean.ref`: `qou:MathlibExt.StrandsJoined.further_line` (covers Item 1 only).
   - Sibling theorems already proved in `folio/quantum-observable-universe/lean/MathlibExt/StrandsJoined.lean:165-190`: `further_line` (Item 1), `further_line_span` (Item 2), and `left_right_charge` (Item 3).

2. **`folio/quantum-observable-universe/sm-forces-and-charges/strands-joined.ts` (`prop:strands-joined`, 4 items in `strands-joined.md`):**
   - Current `lean.ref`: `qou:MathlibExt.StrandsJoined.joined_crossing` (covers Item 2a only).
   - Sibling theorems already proved in `folio/quantum-observable-universe/lean/MathlibExt/StrandsJoined.lean:43-160`: `Separated.no_maps` (Item 1), `joined_crossing` + `no_joined_sum` (Item 2), `cross_sq` + `turn_swaps` + `turn_not_scalar` (Item 3), and `twelve` (Item 4).

3. **`folio/quantum-observable-universe/dynamics-of-the-vacuum/exterior-states-of-a-sum-splitting.ts` (`prop:exterior-states-of-a-sum-splitting`, 4 items in `exterior-states-of-a-sum-splitting.md`):**
   - Current `lean.ref`: `qou:MathlibExt.ForceOfAStrand.exterior_states_of_a_sum` (covers Items 2–3 and single-$(i,j)$ universality).
   - Sibling theorems already proved in `folio/quantum-observable-universe/lean/MathlibExt/ExteriorStatesOfASum.lean:421-504`: `sum_splits` (Item 1 direct-sum decomposition), `exterior_states_of_a_sum` (Items 2–3), and `mixed_rule_unique` + `mixed_rule_unit` (Item 4).

## Done when
- [x] Sorry-free bundled package theorems in `StrandsJoined.lean` and `ExteriorStatesOfASum.lean` (and upstream `MathlibContrib` if migrated there) conjoin every numbered item of each `.md` statement.
- [x] `further-line.ts`, `strands-joined.ts`, and `exterior-states-of-a-sum-splitting.ts` reference the bundled package theorems and pass `result-completeness-ratchet.py` + cold independent 4-key `proof-narrative-lean-equiv` attestation.

## Progress (`2026-12-30T11:35Z` — Owner Card `A1` Approved, Ready PR `#21717` Opened)
- Owner approved Card `A1` (`2026-12-30 ~11:23Z`) to open all 3 pairwise-disjoint Wave-13 stabilization batches.
- Opened Ready PR **[`#21717`](https://github.com/litlfred/qou/pull/21717)** (`Closes #21716`, branch `claude/ub3r-ub4p-bundle-omitted-conjuncts-2026-12-30` @ `b52facc7c1b64161051579e2e8c8e8f65139f8f6` against `origin/main @ 1416b836a58`, labeled `ready-to-merge`, **`9/9 PASS`** on `merge-guard.ts`).

## Verification Block (`2026-12-30T17:35Z`)
- **Status:** `completed` (100% verified on `origin/main @ 50ff25cfb8c8`).
- **Evidence:** Merged on `origin/main` via PR `#21717` (`a3a25a050eb`, `f708c473cb7`, owner card `A1` `2026-12-30 ~11:28Z`): bundled multi-item `lean.ref` targets in `MathlibExt/StrandsJoined.lean` (`prop:further-line`, `prop:strands-joined`) and `MathlibExt/ExteriorStatesOfASum.lean` (`prop:exterior-states-of-a-sum-splitting`) and recorded cold 4-key `proof-narrative-lean-equiv: pass` attestations.
