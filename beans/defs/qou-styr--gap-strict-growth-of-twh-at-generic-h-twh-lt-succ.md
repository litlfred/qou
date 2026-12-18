---
# qou-styr
$schema: bean/1.0.0
title: 'GAP: strict growth of twH at generic h -- twH_lt_succ is char-zero-field + NotRootOfUnity only; a generic-h separator must be non-commutative'
status: completed
type: task
priority: low
created_at: 2026-12-04T18:31:35Z
updated_at: 2026-12-14T23:45:45Z
parent: qou-rtxm
---

Found 2026-12-04 by the S1 author (`qou-cins`, #7228) returning after ~3 months
away, auditing what the Hecke/Markov-trace arc still owes. Measured on
`origin/main` @ `25f554a716` by a comment-stripped transitive-import-cone scan
(126 `.lean` files under `folio/quantum-observable-universe/lean/`), detector
validated against a positive control.

## The state — `qou-p8yg` is correctly `completed`, and this is not a reopening

`twH_lt_succ` (`BraidKnotOctonion/HeckeTowerWitnessStrict.lean:165`) proves
strict growth at **every** level, sorry-free, non-vacuous, and conditional on no
class:

```lean
variable {K : Type*} [Field K] [CharZero K] {q : K}      -- line 69

theorem twH_lt_succ (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (n : ℕ) : twH (q - q⁻¹) n < twH (q - q⁻¹) (n + 1)
```

The separator is `towerToColimit`, generator-for-generator into
`HeckeLim K q q⁻¹` — not the old rank-2 `collapse`. `qou-p8yg`'s result stands;
§13a is respected.

## The residual — a generality gap, not a soundness or vacuity gap

`twH`, `twH_mono`, `twH_zero_lt_one` and `tower_nondegenerate`
(`HeckeTemperleyLieb/HeckeTowerWitness.lean`) are all stated over generic
`{R : Type*} [CommRing R]` with a **free** `h : R`. `twH_lt_succ` narrows that
three ways:

1. base ring `[CommRing R]` → char-zero **field** `K`, inherited from
   `finrank_hecke_eq_factorial` (which needs semisimplicity of `H_n(q)`);
2. free `h` → the **specialised** `h = q − q⁻¹`;
3. `q ≠ 0` and `NotRootOfUnity q` — at a root of unity the seminormal /
   Wedderburn route does not weaken, it **fails**.

`CharZero K` is genuinely carried: the `omit [CharZero K] in` markers in the file
cover only `H_le_adjoin_gLim` and `towerToColimit_twGen`, not `twH_lt_succ`.

## Why this is real work, not a generalisation exercise

The file says so itself (lines 54–60): by its own `eq_of_braid_of_comm`, any
separator at generic `h` must be **non-commutative**, and `HeckeTowerWitness`
has no non-commutative model at generic `h`. (This is the same obstruction the
arc hit in 2026-09: braiding with a central element forces equality, so a
commutative image collapses the whole tower — `braid_central_forces_eq`,
`central_tail_collapses_all`.) The existing separator escapes it only by landing
in `HeckeLim K q q⁻¹`, which is precisely where the field + genericity
hypotheses enter.

## Corpus sweep — nothing more general exists (do not re-derive)

`twH_lt_succ` is the ONLY every-level strict-growth statement for `twH` on
`origin/main`. `git grep 'twH .* < twH'` returns it plus `twH_zero_lt_one` /
`tower_nondegenerate` (bottom step only) and one prose line at
`HeckeTowerStrict.lean:61`. `HeckeTowerStrict.lean` carries only
`heckeIncl_range_lt_top`; `HeckeTowerStrictSharp.lean` only
`finrank_range_heckeIncl` (`q : ℝ`).

## To close

A strict-growth statement over generic `{R : Type*} [CommRing R]` with free `h` —
candidate routes: an Iwahori–Hecke coset basis over `R` (cf. `qou-uoal`,
`HeckeCoset.lean`, the free-module backbone), or a generic-`h` direct limit with
injectivity on the level maps.

## Scope boundaries (so this is not mis-merged with its neighbours)

Distinct from `qou-0fmb`'s residual list (CoxLim level-map injectivity,
`trT = trLim` over ℝ at generic `q`, `Defn.IwahoriHecke` /
`TypeA.IwahoriHeckeOfSn` re-indexing) and from `qou-s7z2` (WenzlTowerStep at the
Markov trace over the `TL_n` quotient).

**Priority low, deliberately.** Nothing downstream consumes generic-`h` strict
growth — every production trace lives at convention D over a field. This is a
completeness / §7c base-ring-hygiene item, not a blocker. Recorded so the next
reader does not mistake `twH_lt_succ` for the generic statement its neighbours
`twH_mono` / `twH_zero_lt_one` are phrased in.


### 2026-12-04 — companion leg: generic-`h` NON-FAITHFULNESS is blocked by the same obstruction

The generic-`(R, h)` case of *formal non-faithfulness* for the presented-tower
trace is blocked for exactly the reason given above: no non-commutative model of
the presented tower at free `h`, and `eq_of_braid_of_comm` shows no commutative
target can separate two stages. So this bean covers **two** legs of the same
obstruction — strict growth and non-faithfulness — and a single non-commutative
generic-`h` model would close both.

The `h = q − q⁻¹` / char-zero-field case of non-faithfulness is a separate,
tractable ~10-line wire and is NOT in this bean's scope.


### Independently confirmed (adversarial re-check, same day)

A second pass instructed to *refute* the verdict sustained it, including the
diagnosis: `twH_lt_succ` is sorry-free, but its conclusion is about
`twH (q - q⁻¹)` over a characteristic-zero **field** at generic `q`, whereas the
baseline it is measured against (`twH`, `twH_mono`, `twH_zero_lt_one`) lives
over `{R : Type*} [CommRing R]` with `h : R` **free**. The generic statement is
not what landed, so this bean is a real gap, not a bookkeeping artefact.

## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main @ bef0c2941dd. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
Done on main: `HeckeTemperleyLieb/HeckeTowerGenericStrict.lean` (PR #11496) proves `twH_lt_succ_generic` over every nontrivial commutative ring R and every h : R, using the non-commutative coset representation on ℕ →₀ R[z]/(z² − hz − 1); 0 sorry. Also `not_isFaithful_generic`.
