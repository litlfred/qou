import QOU.MassTheory.BorromeanPhotonFactorisation

/-!
# The trace difference across the γγ bond, exactly

Bean `qou-qqm4`, PR #10976. The ruled γγ bond is `V³` with `V = σ_s σ_{s+1}⁻¹`
(owner card 1 of 2026-11-25). Write `a = σ_s`, `b = σ_{s+1}`. The normal form

    V³ = −h²·ba + h³·b + (1 − h⁴) + (h⁴ + h²)·ab − (h⁵ + h³)·a

is `vertex_cube` (already in the corpus). Composing it with any `R`-linear functional
`τ` (a Markov trace is one) gives the trace difference across the bond as an exact
expression, for every `Y` and every `h`:

    τ(Y) − τ(Y·V³) = h²·(τ(Y·ba) − τ(Y·ab))
                     + h⁴·(τ(Y) − τ(Y·ab)) − h³·τ(Y·b) + (h⁵ + h³)·τ(Y·a).

(`trace_diff_bond`). With `h = q − q⁻¹ = 2ε + O(ε²)` at `q = 1 + ε`, the only term
that can reach order `ε²` is the first, so the `ε²` coefficient `c₂` of the trace
difference is `4·(τ₁(Y₀·ba) − τ₁(Y₀·ab))`, the `q = 1` values. That step uses
continuity of `τ` in `q`, which is not formalised here.
`GammaGammaSplitWordShadow` shows that difference is zero for every two-nucleon word.

No value of `q` enters. Over any commutative ring `R` (§7c).
-/

namespace QOU.MassTheory.GammaGammaBondTraceDifference

open QOU.Mass.BorromeanPhotonFactorisation

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {h : R} {a b : A}

/-- Pre-fibre `R`-linear trace functional `A →+ R` on an `R`-algebra `A`. -/
structure RLinearTrace (R A : Type*) [CommRing R] [Ring A] [Algebra R A] extends A →+ R where
  map_smul' : ∀ (r : R) (x : A), toFun (r • x) = r * toFun x

instance : FunLike (RLinearTrace R A) A R where
  coe f := f.toFun
  coe_injective' f g h := by
    cases f
    cases g
    congr
    exact DFunLike.coe_injective h

instance : AddMonoidHomClass (RLinearTrace R A) A R where
  map_add f := f.map_add'
  map_zero f := f.map_zero'

@[simp]
theorem RLinearTrace.map_smul (τ : RLinearTrace R A) (r : R) (x : A) :
    τ (r • x) = r * τ x :=
  τ.map_smul' r x

/-- **Exact trace difference across the γγ bond** `V³`, for any `R`-linear functional. -/
theorem trace_diff_bond (H : HeckeH3Rel h a b) (τ : RLinearTrace R A) (Y : A) :
    τ Y - τ (Y * (vertex h a b * vertex h a b * vertex h a b))
      = h ^ 2 * (τ (Y * (b * a)) - τ (Y * (a * b)))
        + h ^ 4 * (τ Y - τ (Y * (a * b))) - h ^ 3 * τ (Y * b)
        + (h ^ 5 + h ^ 3) * τ (Y * a) := by
  rw [vertex_cube H]
  simp only [mul_add, mul_sub, mul_smul_comm, mul_one, map_add, map_sub, RLinearTrace.map_smul,
    map_neg, neg_smul, mul_neg]
  ring

/-- With `Y = 1`: the bare bond's trace deficit. -/
theorem trace_diff_bond_one (H : HeckeH3Rel h a b) (τ : RLinearTrace R A) :
    τ 1 - τ (vertex h a b * vertex h a b * vertex h a b)
      = h ^ 2 * (τ (b * a) - τ (a * b))
        + h ^ 4 * (τ 1 - τ (a * b)) - h ^ 3 * τ b + (h ^ 5 + h ^ 3) * τ a := by
  simpa using trace_diff_bond H τ 1

end QOU.MassTheory.GammaGammaBondTraceDifference
