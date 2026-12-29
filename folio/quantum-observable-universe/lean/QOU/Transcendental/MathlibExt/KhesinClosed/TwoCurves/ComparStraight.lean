import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.NearPairExistsLintegralLe

/-!
# The absolute Gauss integral of two short, almost straight curves: `Compar.straight`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 Compar.straight
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

/-- A curve of class `C²` on `[0, L]`, with bounds. -/
structure Tame (K L : ℝ) (u u' u'' : ℝ → E3) : Prop where
  du : ∀ s ∈ Icc 0 L, HasDerivWithinAt u (u' s) (Icc 0 L) s
  du' : ∀ s ∈ Icc 0 L, HasDerivWithinAt u' (u'' s) (Icc 0 L) s
  bu : ∀ s ∈ Icc 0 L, ‖u' s‖ ≤ K
  bu' : ∀ s ∈ Icc 0 L, ‖u'' s‖ ≤ K

/-- What is used of the scalar products along two geodesics. -/
def Compar (c K d : ℝ) (p q : E3) : Prop := ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Q p q = Q q p ∧
  (∀ x, c * ‖x‖ ^ 2 ≤ Q x x) ∧ (∀ x, Q x x ≤ K * ‖x‖ ^ 2) ∧ c ≤ Q p p ∧ c ≤ Q q q ∧
    |Q p p - Q q q| ≤ K * d

lemma Compar.straight {c K d : ℝ} {p q : E3} (h : Compar c K d p q) :
    ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Straight Q c K d p (ε • q) := by
  obtain ⟨Q, h1, h2, h3, h4, h5, h6⟩ := h
  rcases le_total 0 (Q p q) with h0 | h0
  · exact ⟨1, Or.inl rfl, Q, by rw [one_smul]; exact ⟨h1, h2, h3, h4, h5, h6, h0⟩⟩
  · refine ⟨-1, Or.inr rfl, Q, ?_⟩
    rw [neg_one_smul]
    exact ⟨by simp [h1], h2, h3, h4, by simpa using h5, by simpa using h6, by simpa using h0⟩

end MathlibExt.KhesinClosed
