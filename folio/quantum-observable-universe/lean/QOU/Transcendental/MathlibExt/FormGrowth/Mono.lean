import QOU.Transcendental.MathlibExt.FormGrowth.NormIteratedFDerivSmulLePow

/-!
# Forms whose derivatives grow at most like a power of a weight, step 3 of 10: `mono`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.Growth.mono`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

/-- The growth of the derivatives of a form along a family of linear maps. -/
def Growth (a : X → E →L[ℝ] E) (ha : ∀ x, MapsTo (a x) U U) (o : E) (H : X → ℝ) (e : ℕ)
    (η : smoothForms F U n) : Prop :=
  ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
    ‖iteratedFDeriv ℝ j (pull (a x) (a x).contDiff.contDiffOn (ha x) η).1 o‖ ≤ C * H x ^ (e + j)

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

theorem mono (hH : ∀ x, 1 ≤ H x) (h : Growth a ha o H e η) (hee : e ≤ e') :
    Growth a ha o H e' η := fun j =>
  have ⟨C, hC, h⟩ := h j
  ⟨C, hC, fun x => (h x).trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (hH x) (Nat.add_le_add_right hee j)) hC)⟩

end Growth

end MathlibExt.SmoothForms
