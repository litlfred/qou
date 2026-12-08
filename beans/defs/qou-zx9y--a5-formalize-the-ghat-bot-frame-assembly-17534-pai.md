---
# qou-zx9y
$schema: bean/1.0.0
title: 'A5: formalize the Ghat_bot frame assembly — 17,534 pairs measured, 0 proved'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-10T07:03:50Z
updated_at: 2026-11-28T16:42:58Z
parent: qou-3e6w
---

Parent epic `qou-3e6w`.  The arc's Lean debt, split out 2026-10-10.

## What is already Lean (sorry-free, on `main`)

| file | role |
|---|---|
| `folio/quantum-observable-universe/lean/QOU/BraidKnot/SearchCoercivity.lean` | `sub_le_mul_of_antitone_step` — the **discrete** step bound `delta(m) = eps(m) − eps(m+1)`, proved by induction, no derivative and no `Real.log`.  This is why a clean coercivity result is *licensed* rather than merely believed. |
| `.../SupergradientCertificate.lean` | the certificate calculus: `box_mul_sub_le`, `boundary_charge_eq_zero`, `abs_charge_pos`, `sup_le_of_supergradient`, `capped_lt_not_sufficient`, `capped_gt_is_sufficient` |

On the PR branch (#7419) three more, taking the file to **nine** declarations with
`#print axioms` → `propext, Classical.choice, Quot.sound` only:

- `box_charge_eq_zero_of_nonpos` — a padded coordinate with `g ≤ 0` and `w = lo` is charged zero
  in **both** branches.  The hypothesis is `≤`, not `<`, because a padded coordinate may have
  gradient exactly zero and there the `if` takes the opposite branch.
- `sum_charge_extend` — its consequence over a `Sum` index.
- `sum_charge_extend_le` — **the honest form, and the one the measurement needs**: it *bounds* the
  padded block rather than deleting it, because that is what a geometrically decaying tail permits
  and a vanishing one would not.  Added after measuring padded charge **2.4707** at `pe = 2`, which
  refuted the design assumption behind the zero version.

## The open debt

**`Ghat_bot`'s assembly over the frame is verified empirically, not proved.**  The per-*pair* step
is the Lean lemma; the assembly

    Ghat_bot(a) =  eps(b0_a + 1)                               one-body slope
                 + Σ_{j : b0_j < b0_a} delta(b0_a − b0_j)      rows BELOW  (gain)
                 − Σ_{j : b0_j > b0_a} delta(b0_j − b0_a)      rows ABOVE  (loss)

is checked over **17,534 `(profile, pe)` pairs with 0 violations** and is **not formalised**.
Note it is a **difference, not a sum** — deep in the staircase there are ~`k` rows *above* a
displaced row contributing losses, where the top edge sits at a free end with almost nothing
above it.  That asymmetry is the substantive content, so a formalisation must not quietly drop the
negative block.

Second item, smaller: the **geometric tail bound** on `cap_sum` (`+ c · _TAIL_C`) is arithmetic in
the probe and has no Lean counterpart.  It must never be a truncated sum — the guard that refuses
one is what caught the `cap == 0` termination bug.

## Verification recipe for this arc's Lean

`lean`-direct, **never `lake build`** against a restored olean cache (it evicts the restore:
measured 6990 → 334 oleans with zero paper-library progress).  Restore from the `lake-cache/*`
orphan branch, set `LEAN_PATH`, run `lean -DautoImplicit=false -s 65536 <file>`; exit 0 and
`#print axioms` showing no `sorryAx` is the gate.  Prefer the repo's sweep over bare `lean`-direct
where one exists.

**Do not close until the frame assembly is proved or explicitly scoped as unformalised in the
consuming claim.**

## 2026-11-15 — PR opened (`Q-3E6W-1 = 1`)

- PR: https://github.com/litlfred/qou/pull/8000 (`claude/qou-fo7l-zx9y-2026-11-15`, head `59133917a93a808efb21853b8dfef6b8cd35880e`)
- Formalised `one_body_sub_le_mul_of_antitone`, `ghatBot`, `ghatBot_frame_bound`, and `sum_ghatBot_frame_bound` sorry-free in `folio/quantum-observable-universe/lean/QOU/BraidKnot/SearchCoercivity.lean`.
- Verified with `lean -DautoImplicit=false -s 65536` (`0` warnings, `0` `sorry`, `#print axioms` -> `[propext, Classical.choice, Quot.sound]`).

## 2026-11-22: main debt discharged on main; one small item left (session_01Qmmkt8qREoAzcE1YKVx5nz)
The open debt named above (the Ghat_bot per-row assembly: one-body slope + rows below − rows above) is proved on main: SearchCoercivity.lean ghatBot_frame_bound and sum_ghatBot_frame_bound (commit 59133917a9, PR #8000 merged), composed into SupergradientCertificate.sup_ghatBot_frame_certificate (commit 704fca1db0, PR #8044 merged). The negative "rows above" block is kept, as asked. Caveat for whoever closes this: sum_ghatBot_frame_bound sums single-row bounds with every other row at b0, so it does not bound interactions between two simultaneously displaced rows; check that the consuming claim only needs single-row moves. Still not in Lean: the geometric tail bound on cap_sum (_TAIL_C), the "second item, smaller" (grep of QOU/BraidKnot finds no counterpart). Status unchanged.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES as mathematics (REV_n / M_n combinatorics, proton-pinned eps_m, no z, no word, no colour; hok7's 2026-09 discipline check already verified this cone). Its priority follows the NEEDS-OWNER verdict on qou-3e6w: the arc's stated purpose (q-Borel gate for qou-v2om) is stale because that resummation is already a scope-(a) negative. Open; not closed.

- **2026-11-28 (completed)**: Landed on `origin/main` via PR `#10063` (`9c5c5e6f92fc` -> `fa5511b0aa85d1c0af7af20936ca71067d7f1322`): `UqSl2HochschildComplex.lean` + 85-dps probe (`b9gl`), simultaneous multi-row `Ghat_bot` + `_TAIL_C` geometric tail bound (`qou-zx9y`), and all 5 second-year `ex:*-su2` running examples + `quantum-universe-su2.lean` (`qou-zq1r`).
