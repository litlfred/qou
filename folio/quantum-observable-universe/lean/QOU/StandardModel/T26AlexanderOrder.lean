import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Two-variable Alexander ordering on the ruled ladder `T(2,2), T(2,4), T(2,6)`

Draft analogue of `AdjointTorsionSaddlePrefactors` §4 (about the excluded word `C0`).

**In words.** With `Δ_τ(t₁,t₂) = 1 + t₁t₂ + (t₁t₂)²` for `τ = σ₀⁶σ₁⁻¹` (closure `T(2,6)`):
* on the parallel locus `(q, q)`, for every `q ≠ 0` in an ordered ring,
  `Δ_e < Δ_μ < Δ_τ` (`Δ_μ − Δ_e = q²`, `Δ_τ − Δ_μ = q⁴`);
* on the antiparallel locus `(q, q⁻¹)`, `Δ_e = 1, Δ_μ = 2, Δ_τ = 3`: the linking numbers.
So the `C0` "ordering inversion" (`Δ_C0` below `Δ_e`, negative on the bar locus) has no
analogue: on the ruled ladder the Alexander order is the linking-number order, with no
condition on `q` (the `C0` statement needed `1 < q` and `q² − q − 1 < 0`).
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.T26.AlexanderOrder

/-- As in the source module. -/
def alexE {A : Type*} [CommRing A] (_ _ : A) : A := 1
def alexMu {A : Type*} [CommRing A] (t₁ t₂ : A) : A := 1 + t₁ * t₂
/-- `Δ_{T(2,6)}(t₁,t₂) = 1 + t₁t₂ + (t₁t₂)²`. -/
def alexTau6 {A : Type*} [CommRing A] (t₁ t₂ : A) : A := 1 + t₁ * t₂ + (t₁ * t₂) ^ 2

theorem alex_ladder_differences {A : Type*} [CommRing A] (t₁ t₂ : A) :
    alexMu t₁ t₂ - alexE t₁ t₂ = t₁ * t₂ ∧ alexTau6 t₁ t₂ - alexMu t₁ t₂ = (t₁ * t₂) ^ 2 := by
  unfold alexE alexMu alexTau6; constructor <;> ring

/-- **Monotone ordering on the ruled ladder.** -/
theorem lepton_two_var_alexander_order_tau6
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (qv qi : K) (hq : qv ≠ 0) (hinv : qv * qi = 1) :
    (alexE qv qv < alexMu qv qv ∧ alexMu qv qv < alexTau6 qv qv) ∧
    (alexE qv qi = 1 ∧ alexMu qv qi = 2 ∧ alexTau6 qv qi = 3) := by
  have hsq : 0 < qv * qv := mul_self_pos.mpr hq
  refine ⟨⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · unfold alexE alexMu; linarith
  · unfold alexMu alexTau6; nlinarith [sq_nonneg (qv * qv), pow_pos hsq 2]
  · rfl
  · unfold alexMu; rw [hinv]; norm_num
  · unfold alexTau6; rw [hinv]; norm_num

end QOU.StandardModel.T26.AlexanderOrder
