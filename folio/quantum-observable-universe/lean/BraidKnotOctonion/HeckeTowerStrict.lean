/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HeckeWedderburnGeneral
import HeckeTemperleyLieb.HeckeInclusion
import HeckeTemperleyLieb.HeckeRegularRep

/-!
# The Hecke tower grows strictly

Bean `qou-p8yg`. The tower inclusion `H_m(q) → H_{m+1}(q)` is **never onto**, so the concrete
Iwahori–Hecke filtration is strictly increasing at every level and at every `m` — not just at
`m = 0`, which was all `HeckeTowerWitness` could reach.

## What this needed, and the one thing it did NOT need

`qou-p8yg` names the general-`n` blocker as the **lower** bound `dim H_n(q) ≥ (n+1)!`, citing
`qou-uoal`'s closing note that only the upper bound `finrank_le_factorial` was proved. That is
**stale**: `HeckeRegularRep.stdBasisAny` gives a free basis of cardinality `(n+1)!` over any
commutative ring and any parameters `q, qi`.

🛑 **And strictness does not need `heckeIncl_injective`.** `qou-ejde` lists "the FILTRATION is
strict" among the things its injectivity result buys. Measured here: it does not. Over any
nontrivial commutative ring (which satisfies `StrongRankCondition`), if `heckeIncl` were surjective
then lifting the standard basis of `H_{m+1}` would give `(m+2)!` linearly independent elements in
the free module `H_m` of rank `(m+1)!`, contradicting `(m+1)! < (m+2)!`. So
`heckeIncl_range_lt_top` below holds over any `[CommRing K] [Nontrivial K]` and any `q, qi : K`,
with injectivity nowhere in its cone.

What injectivity *does* buy is the sharp value: `finrank_range_heckeIncl` upgrades that `≤` to `=`,
pinning the image at exactly `(m+1)!`. That is a strictly stronger statement and it is the one that
inherits the `ℝ` scope, because `heckeIncl_injective` does.

## Scope, stated per statement rather than for the file

| statement | base | needs injectivity | file |
|---|---|---|---|
| `heckeIncl_range_lt_top` | any `[CommRing K] [Nontrivial K]`, any `q, qi : K` | **no** | this one |
| `finrank_range_heckeIncl` | `ℝ` | yes | `HeckeTowerStrictSharp` |

**The independence is structural, not a claim in prose.** This file does **not** import
`HeckeInclInjective` — read its import list. So `heckeIncl_injective` is not in
`heckeIncl_range_lt_top`'s cone, and the compiler enforces that rather than the docstring asserting
it. The sharp value lives in a separate file precisely so that this one's imports carry the
evidence.

## What this does NOT give

This is the **concrete** Hecke tower. It says nothing about `twH` in
`MathlibExt/HeckeTowerWitness`, whose `twH_zero_lt_one` is proved through a rank-2 collapse that
provably cannot separate `H 1` from `H 2` — transferring this there needs the bridge, which
`qou-ejde` measures as a separate and unbuilt thing. Nor does it touch `ofLim` injectivity or
`trLim` faithfulness.

`qou-p8yg` also records a **refuted** proof sketch for `twH 1 < twH 2` (an algebra map sending
`g m ↦ q·1` for `m ≥ 2`); nothing here revives it, and it remains refuted by that bean's own
`braid(1)` argument.

-- Ref: [leitner2026] beans qou-p8yg, qou-ejde; Geck-Pfeiffer, *Characters of Finite Coxeter Groups
--      and Iwahori-Hecke Algebras*, §8.1.
-/

namespace QOU.SchurWeyl

open QOU.SchurWeyl.HeckeInclusion

/-- **The tower inclusion is never onto**, so the Hecke filtration grows strictly. Needs only the
free rank count `(m+1)! < (m+2)!` over any nontrivial commutative ring — *not* injectivity and
*not* semisimplicity; see the module docstring. -/
theorem heckeIncl_range_lt_top {K : Type*} [CommRing K] [Nontrivial K] (q qi : K) (m : ℕ) :
    LinearMap.range (heckeIncl K q qi m).toLinearMap < ⊤ := by
  refine lt_of_le_of_ne le_top fun htop => ?_
  have hsurj : Function.Surjective (heckeIncl K q qi m).toLinearMap :=
    LinearMap.range_eq_top.mp htop
  let b₁ := HeckeCoset.stdBasisAny (K := K) q qi m
  let b₂ := HeckeCoset.stdBasisAny (K := K) q qi (m + 1)
  haveI : Module.Finite K (Hecke K q qi m) := Module.Finite.of_basis b₁
  choose s hs using fun w => hsurj (b₂ w)
  have hcomp : (heckeIncl K q qi m).toLinearMap ∘ s = b₂ := funext hs
  have hli : LinearIndependent K s :=
    LinearIndependent.of_comp (heckeIncl K q qi m).toLinearMap (hcomp.symm ▸ b₂.linearIndependent)
  have hle : Fintype.card (Equiv.Perm (Fin (m + 2))) ≤ Module.finrank K (Hecke K q qi m) :=
    hli.fintype_card_le_finrank
  rw [Module.finrank_eq_card_basis b₁, Fintype.card_perm, Fintype.card_perm, Fintype.card_fin,
    Fintype.card_fin] at hle
  have hlt : (m + 1).factorial < (m + 2).factorial := by
    have hs' := Nat.factorial_succ (m + 1)
    have hp := Nat.factorial_pos (m + 1)
    nlinarith [hs', hp]
  omega

end QOU.SchurWeyl
