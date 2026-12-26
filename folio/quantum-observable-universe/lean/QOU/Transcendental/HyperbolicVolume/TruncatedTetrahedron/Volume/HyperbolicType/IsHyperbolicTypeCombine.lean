import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity

/-!
# Colours of hyperbolic type: `IsHyperbolicType.combine`

A step of `HyperbolicType.lean`.

Archimedean step: T3 IsHyperbolicType.combine
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real

/-- **The set of colours of hyperbolic type is convex.** -/
theorem IsHyperbolicType.combine {θ η : Fin 6 → ℝ} (h : IsHyperbolicType θ)
    (h' : IsHyperbolicType η) {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    IsHyperbolicType fun e => (1 - t) * θ e + t * η e := by
  have key : ∀ {a b l u : ℝ}, l < a → a < u → l < b → b < u →
      l < (1 - t) * a + t * b ∧ (1 - t) * a + t * b < u := by
    intro a b l u h2 h3 h4 h5
    rcases h0.eq_or_lt with rfl | h0
    · constructor <;> linarith
    · constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 h2).le,
        mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 h3).le, mul_pos h0 (sub_pos.2 h4),
        mul_pos h0 (sub_pos.2 h5)]
  refine ⟨fun e => ⟨add_nonneg (mul_nonneg (by linarith) (h.1 e).1) (mul_nonneg h0 (h'.1 e).1),
    ?_⟩, fun i => ?_⟩
  · have h2 := mul_le_mul_of_nonneg_left (h.1 e).2 (sub_nonneg.2 h1)
    have h3 := mul_le_mul_of_nonneg_left (h'.1 e).2 h0
    linarith
  obtain ⟨a1, a2, a3⟩ := h.2 i
  obtain ⟨b1, b2, b3⟩ := h'.2 i
  rw [Fin.sum_univ_three] at a1 a2 b1 b2 a3 b3 ⊢
  have k := key a1 a2 b1 b2
  refine ⟨by linarith [k.1], by linarith [k.2], fun j => ?_⟩
  have k' := key (a3 j).1 (a3 j).2 (b3 j).1 (b3 j).2
  exact ⟨by linarith [k'.1], by linarith [k'.2]⟩

end QOU.HyperbolicVolume.TruncatedTetrahedron
