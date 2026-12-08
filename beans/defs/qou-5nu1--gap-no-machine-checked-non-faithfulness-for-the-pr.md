---
# qou-5nu1
$schema: bean/1.0.0
title: 'GAP: no machine-checked non-faithfulness for the PRESENTED tower trace (~10-line wire via towerToColimit) + 3 stale claims in HeckeTowerWitness docstring'
status: completed
type: task
priority: normal
created_at: 2026-12-04T18:33:42Z
updated_at: 2026-12-07T07:50:00Z
parent: qou-rtxm
---

Found 2026-12-04 by the S1 author (`qou-cins`, #7228) returning after ~3 months,
auditing what the arc still owes. This **corrects an over-claim made earlier the
same day** in `qou-cins`'s reconciliation note (commit `cb4d5726c3`), which said
"faithfulness is settled as a proved negative" without qualifying the carrier.
It is settled on the **colimit** carrier. It is not settled on the **presented
tower** — the carrier the caveat was actually about.

## The precise state

| carrier | non-faithfulness | where |
|---|---|---|
| colimit `HeckeLim` | **proved** `¬ IsFaithful` | `HeckeColimitNotFaithful.not_isFaithful_trLim`, `HeckeColimitRadicalDescent.not_isFaithful_of_orthogonal_H` |
| `H_n` / `wtrace` | **proved** orthogonal witness | `OcneanuTraceNotFaithful.exists_nonzero_wtrace_orthogonal` |
| **presented tower** `heckeTowerMarkovTrace` | **prose only — never machine-checked** | `HeckeTemperleyLieb/HeckeTowerWitness.lean` docstring |

A repo-wide grep for `IsFaithful` / `isFaithful` in `*.lean` on `origin/main`
returns **only those two files**. There is no
`¬ IsFaithful (heckeTowerMarkovTrace h z hz)` anywhere.

## Task 1 — prove it (the separator that was missing has landed)

`towerTrace = ocneanuTrace ∘ collapse` and `collapse (twGen m) = sigma` for every
`m`, so `twGen 0 − twGen 1 ∈ ker collapse ⊆ rad`. Showing it **nonzero** needs a
separator for `σ₀` vs `σ₁` in `HeckeTower R h`, which `HeckeTowerWitness` itself
argues the rank-2 `collapse` cannot supply. That separator now exists:

```lean
HeckeTowerWitnessStrict.towerToColimit : HeckeTower K (q - q⁻¹) →ₐ[K] HeckeLim K q q⁻¹
```

generator-for-generator, plus `gLim_notMem_H`. So
`¬ IsFaithful (heckeTowerMarkovTrace (q - q⁻¹) q _)` is derivable in **~10 lines**
at `h = q − q⁻¹` over a `CharZero` field at generic `q`, with witness
`twGen 0 − twGen 1`. Converts a prose caveat into a theorem.

## Task 2 — correct three stale claims in the `HeckeTowerWitness.lean` docstring

All three are in the module docstring of the S1 file and each would mislead a
reader; this repo treats stale status notes as a real defect.

1. *"Constructing the faithful Markov trace on `H_∞(q)` is Jones' theorem and
   remains open here"* — **wrong target.** At convention D (`z = q³/(q²+1)`,
   the canonical parameter) there IS no faithful Markov trace on `H_∞(q)`:
   `not_isFaithful_trLim` proves the genuine Ocneanu trace has nonzero radical,
   sorry-free. The attainable statement is faithfulness on `H_∞/rad ≅ TL_∞`
   (`MarkovTraceQuotient.quot_pairing_nondegenerate`;
   `QCltMarkovJonesFaithful.nondegenerate_jones`). Replace with pointers to
   those plus `ocneanuTrace_faithful_iff` / `jimboTrace_faithful_iff`.
2. *"(bean `qou-g8i1`, step S2)"* — **wrong bean.** `qou-g8i1` is the `(z+d)`
   bond rule, `completed`; the pointer came from a `qou-0fmb` scoping that
   `qou-0fmb` itself retracted on 2026-09-12. Point at `qou-ejde` / `qou-p8yg`.
   (`BraidedTowerInstances.lean` already carries the corrected note.)
3. *"🛑 NOT proved. `H n < H (n+1)` for `n ≥ 1`"* — **discharged** by
   `HeckeTowerWitnessStrict.twH_lt_succ` (every level, at `h = q − q⁻¹`, generic
   `q`), and at the concrete-tower level by `HeckeTowerStrict.heckeIncl_range_lt_top`
   / `HeckeTowerStrictSharp.finrank_range_heckeIncl`. Keep the generic-`h` case
   flagged open (`qou-styr`) with `eq_of_braid_of_comm` as the stated
   obstruction. The same paragraph cites
   `braid_forces_eq_of_commuting_involutions` as "not yet on `main` … will not
   resolve until #7153 lands" — it **is** on main,
   `HeckeSandwichReduces.lean:315`.

A related stale line, one file over:
`QOU/BraidsAndKnots/InteriorMarkovOfBraidedTower.lean` §"What is NOT
established" says *"nothing in the tree yet packages that family as an
`OcneanuTrace.MarkovTrace`"* — strictly true of the presented tower only, and
stale as to the colimit (`heckeColimitMarkovTrace`,
`HeckeColimitFamilyTrace`). Worth fixing in the same pass.

## Not in scope

Formal non-faithfulness **at generic `(R, h)`** is blocked by the same
obstruction as generic-`h` strict growth — no non-commutative model of the
presented tower at free `h`, and `eq_of_braid_of_comm` shows no commutative
target can separate two stages. That leg is `qou-styr`, not this bean.

Verified sorry-free on `origin/main` (token-scanned for `sorry` as tactic/term,
not substring, across the whole cone — the single hit is a historical docstring
note at `HeckeCoset.lean:33`). No conjecture class involved:
`heckeTowerMarkovTrace` takes only `hz : z * z = h * z + 1`, and
`not_isFaithful_trLim` only ordinary genericity side conditions on `q`.


### Independently confirmed (adversarial re-check, same day)

The load-bearing negative — that caveat (i) was never converted into a
machine-checked theorem — was re-derived by a second pass instructed to *refute*
it, which reproduced the decisive grep: a whole-tree search for
`IsFaithful|isFaithful` across all 5357 `.lean` files on `origin/main`
(`25f554a716`) hits only **three** files — the definition site plus the two
colimit consumers — and there is no `¬ IsFaithful (heckeTowerMarkovTrace …)`
anywhere. Verdict sustained, not corrected.

Corroborating tree-wide census from the same pass (comment/string-stripping
tokenizer, validated on a positive control): **exactly one** real `sorry` in the
whole repo (`QOU/Transcendental/BraidKnotOctonion/JonquiereCyclotomicTateRationalityReal.lean:34`),
**zero** `axiom` declarations, 41 `opaque`, one `native_decide` — and none of
those hits lands in any cone relevant to this bean.

## 2026-12-07 — applicability review after the q-Borel no-gos (thread "Close the resurgence and answered beans")

Verdict: **ALREADY-DONE, closed.** Both tasks landed on main in bff2b8dcd (2026-12-04): `BraidKnotOctonion/HeckeTowerNotFaithful.lean` proves `not_isFaithful_heckeTowerMarkovTrace` (every admissible z) and `not_isFaithful_heckeTowerMarkovTrace_q`, with `twGen_sub_mem_rad` and `twGen_zero_ne_one` (no sorry; axioms propext, Classical.choice, Quot.sound; built by the `BraidKnotOctonion` glob). The same commit fixes the three stale docstring claims in `HeckeTowerWitness.lean` and the colimit line in `InteriorMarkovOfBraidedTower.lean`. Status todo → completed.
