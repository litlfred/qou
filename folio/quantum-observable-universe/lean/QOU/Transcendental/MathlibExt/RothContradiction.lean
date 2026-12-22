/-
# Step 4: the two bounds meet, and the inequality they meet at

Steps 2 and 3 are both proved and both are about the same number — the index of the auxiliary
polynomial at the rational point.  Step 2 (`le_index_rational_of_taylor`) bounds it from **below**
by `ν`; step 3 (`index_le_rothBound`, Roth's Lemma) bounds it from **above** by a `Θ` satisfying
`Θ^{2^{m−1}} ≤ c_m^{2^{m−1}}·(p/q)`.  Roth's theorem is the observation that for the right
parameters those two cannot both hold.  This file performs that collision.

## The interfaces fit — checked, not assumed

Correction 26 was a pair of halves that were each correct and did not compose, so the expectation
going in was that composing steps 2 and 3 would surface mismatches: `algebraMap ℤ ℚ` against
`Int.castRingHom ℚ`, `κ` against `p_h/q_h`, and step 3's `p`, `q` — which are `Γ_m`'s ratio
parameters and have nothing to do with the numerators and denominators of the approximations,
despite the shared letters.

It surfaced none.  `algebraMap ℤ ℚ` and `Int.castRingHom ℚ` unify definitionally, and I verified
that by deleting the rewrite that bridged them and rebuilding: the file still compiles, so
`algebraMap_int_rat` below is a recorded check rather than a load-bearing step.  The `p`,`q`
overloading is a real trap for a reader and was navigated by naming step 2's data `pn`, `qd`, but
nothing about it failed.  The honest report is that the two halves fit as they stood — which is
the good outcome, and worth stating as an outcome rather than dressed up as a discovery.

## The two shapes of the numeric hypothesis

`le_index_rational_of_taylor` takes its last hypothesis in multiplicative form,
`taylorConst · e^{−K(μ−ν)} < ∏_h q_h^{−r_h}`.  That is the form the estimate produces but not the
form anyone reasons in.  `mul_exp_neg_lt_one_div` converts it to

    log(taylorConst) + ∑_h r_h·log q_h  <  K·(μ − ν),

which is Roth's inequality as it is actually stated: the auxiliary polynomial's size and the
denominators' size on the left, the index gap times the approximation exponent on the right.  Both
forms are kept — the multiplicative one is what the estimate hands over, the additive one is what
a parameter choice is checked against.

## Scope

`roth_contradiction` is the collision, with both steps' hypotheses in one list.  It is deliberately
*not* wrapped in a parameter record yet: a record with one consumer is speculative structure, and
this hypothesis list is the specification such a record would have to meet.  The record earns its
place once `RothGammaProducer` is retargeted onto it — tracked on `qou-ujl8`.

Archimedean step: T3 `mul_exp_neg_lt_one_div`. The remaining 5 statement(s) of this file are one per module in the `RothContradiction/` chain; import `QOU.Transcendental.MathlibExt.RothContradiction.RothContradictionAtWitness` for all of them.
-/
import QOU.Transcendental.MathlibExt.RothIndexGap
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import MathlibExt.RothRealLadder

/-!
# RothContradiction

Logarithmic Roth inequality and Step 2–3 index collision over `ℝ`.
-/

namespace MvPolynomial

open Finset

section LogForm

variable {m : ℕ}

/-- The constant `le_index_rational_of_taylor` multiplies `e^{−K(μ−ν)}` by: the box count twice
(once for the support of `P`, once for the support of its translate), the height, and the two
peeling factors. -/
noncomputable def taylorConst (r : Fin m → ℕ) (H B : ℝ) : ℝ :=
  ((∏ h, (r h + 1) : ℕ) : ℝ) * (((∏ h, (r h + 1) : ℕ) : ℝ) * (H * (2 * B) ^ (∑ h, r h)))
    * ((2 : ℝ) ^ (∑ h, r h))

/-- **The additive form of the numeric hypothesis.**  `C·e^{−g} < 1/D` is `log C + log D < g`. -/
theorem mul_exp_neg_lt_one_div {C D g : ℝ} (hC : 0 < C) (hD : 0 < D)
    (h : Real.log C + Real.log D < g) : C * Real.exp (-g) < 1 / D := by
  rw [lt_div_iff₀ hD]
  calc C * Real.exp (-g) * D = (C * D) * Real.exp (-g) := by ring
    _ = Real.exp (Real.log C + Real.log D) * Real.exp (-g) := by
        rw [Real.exp_add, Real.exp_log hC, Real.exp_log hD]
    _ = Real.exp (Real.log C + Real.log D + -g) := (Real.exp_add _ _).symm
    _ < Real.exp 0 := Real.exp_lt_exp.mpr (by linarith)
    _ = 1 := Real.exp_zero

end LogForm

section Collision

variable {m : ℕ}

/-- **The collision.**  A lower bound `ν` and Roth's Lemma's upper bound cannot both hold once
`c_m^{2^{m−1}}·(p/q)` drops below `ν^{2^{m−1}}`.  Everything else in Roth's theorem exists to make
that one inequality available. -/
theorem false_of_le_index_of_rothBound {r : Fin m → ℕ} {κ : Fin m → ℚ}
    {Pq : MvPolynomial (Fin m) ℚ} {ν Θ t : ℚ} (hν0 : 0 ≤ ν)
    (h2 : ((ν : ℚ) : WithTop ℚ) ≤ index r κ Pq)
    (h3 : index r κ Pq ≤ ((Θ : ℚ) : WithTop ℚ))
    (hΘ : Θ ^ (2 ^ (m - 1)) ≤ (rothConstant m : ℚ) ^ (2 ^ (m - 1)) * t)
    (hgap : (rothConstant m : ℚ) ^ (2 ^ (m - 1)) * t < ν ^ (2 ^ (m - 1))) :
    False := by
  have hνΘtop : ((ν : ℚ) : WithTop ℚ) ≤ ((Θ : ℚ) : WithTop ℚ) := le_trans h2 h3
  have hνΘ : ν ≤ Θ := by exact_mod_cast hνΘtop
  have hpow : ν ^ (2 ^ (m - 1)) ≤ Θ ^ (2 ^ (m - 1)) := pow_le_pow_left₀ hν0 hνΘ _
  linarith

/-- The unique ring hom `ℤ → ℚ`, under its two names — step 3 states its conclusion with
`algebraMap`, step 2 with `Int.castRingHom`.

⚠ **Not load-bearing.**  I wrote this expecting to need it and used it to bridge the two
statements; deleting the bridging rewrite and rebuilding shows the file still compiles, so the two
unify definitionally.  Kept as a recorded check — the claim "composing the halves surfaced an
interface mismatch" was mine and was wrong, and the lemma is the evidence for the correction. -/
theorem algebraMap_int_rat : (algebraMap ℤ ℚ) = Int.castRingHom ℚ := RingHom.ext_int _ _

/-- `ℝ` discharges `SqrtOrderedField`, the one non-algebraic input of Roth's Lemma
(`RothRealLadder`).  It is supplied here because this module is already analytic (it uses
`Real.log`), so the algebraic ladder stays free of `Real.sqrt`. -/
theorem sqrtOrderedField_real : SqrtOrderedField :=
  ⟨ℝ, inferInstance, inferInstance, inferInstance,
    fun x hx => ⟨Real.sqrt x, Real.sqrt_nonneg x, Real.sq_sqrt hx⟩⟩

end Collision

end MvPolynomial
