import Mathlib.Tactic

/-!
# The one-loop defect: a revisited strand breaks the product of slot traces

Bean `qou-n93b`. Pure algebra; no physical reading.

Let `τ` be a cyclic linear functional on an algebra with `τ(1) = 1`, two generators `s₀`, `s₁`
with `τ(s₀) = τ(s₁) = z`, the Hecke relation `s₀² = h s₀ + 1`, and the Markov rule at `s₁` on
`s₀²`: `τ(s₀² s₁) = z τ(s₀²)`. Then

* `loop_trace`: `τ(s₀ s₁ s₀) = z (h z + 1)`;
* `loop_defect`: `τ(s₀ s₁ s₀) − τ(s₀) τ(s₁) τ(s₀) = z (1 + h z − z²)`;
* `defect_zero_iff`: with `h = q − q⁻¹`, `1 + h z − z² = 0` iff `z = q` or `z = −q⁻¹`.

So the trace of a word that returns to an earlier strand is not the product of its slot traces,
except where `τ` collapses to one of the two one-dimensional characters. A word that uses each
strand once in increasing order factors exactly, by the Markov rule alone.
-/

namespace QOU.Brings.OneLoop

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

theorem loop_trace (τ : A →+ K) (hτ_smul : ∀ (r : K) (x : A), τ (r • x) = r * τ x)
    (s₀ s₁ : A) (h z : K)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hone : τ 1 = 1) (h0 : τ s₀ = z)
    (hrel : s₀ * s₀ = h • s₀ + 1) (hmark : τ ((s₀ * s₀) * s₁) = z * τ (s₀ * s₀)) :
    τ (s₀ * s₁ * s₀) = z * (h * z + 1) := by
  have : τ (s₀ * s₁ * s₀) = τ ((s₀ * s₀) * s₁) := by
    rw [hcyc (s₀ * s₁) s₀, ← mul_assoc]
  rw [this, hmark, hrel, map_add, hτ_smul, h0, hone]

theorem loop_defect (τ : A →+ K) (hτ_smul : ∀ (r : K) (x : A), τ (r • x) = r * τ x)
    (s₀ s₁ : A) (h z : K)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x))
    (hone : τ 1 = 1) (h0 : τ s₀ = z) (h1 : τ s₁ = z)
    (hrel : s₀ * s₀ = h • s₀ + 1) (hmark : τ ((s₀ * s₀) * s₁) = z * τ (s₀ * s₀)) :
    τ (s₀ * s₁ * s₀) - τ s₀ * τ s₁ * τ s₀ = z * (1 + h * z - z ^ 2) := by
  rw [loop_trace τ hτ_smul s₀ s₁ h z hcyc hone h0 hrel hmark, h0, h1]; ring

theorem defect_zero_iff [IsDomain K] (q : Kˣ) (z : K) :
    1 + ((q : K) - ↑q⁻¹) * z - z ^ 2 = 0 ↔ z = q ∨ z = -↑q⁻¹ := by
  have e : 1 + ((q : K) - ↑q⁻¹) * z - z ^ 2 = -((z - q) * (z + ↑q⁻¹)) := by
    linear_combination (-1 : K) * Units.mul_inv q
  rw [e, neg_eq_zero, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

end QOU.Brings.OneLoop

