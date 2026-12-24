import QOU.Transcendental.MathlibExt.CompactSurface.EmbeddedCurve.LiftIndependent

/-!
# Coordinates that separate points and tangents give a projective curve: `lift_injective`

One step towards `isCurve_of_embeds`; see `EmbeddedCurve.lean`.

Archimedean step: T3 lift_injective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {n : ℕ}
variable {z : Fin (n + 1) → Mero X.X} {j : X.X → Fin (n + 1)}

/-- **The lift separates points.** -/
theorem lift_injective (hj : ∀ x, IsMin z x (j x)) (hE : Embeds ℂ z) {x y : X.X}
    (h : ∃ c : ℂ, lift z j x x = c • lift z j y y) : x = y := by
  obtain ⟨c, hc⟩ := h
  by_contra hne
  obtain ⟨a, h0, ⟨i, hi, h1⟩, h2⟩ := hE.sep (ord x) (ord_mem x) (ord y) (ord_mem y)
    fun e => hne (ord_injective e)
  have hx : ∑ i, a i * lift z j x x i = 0 := by
    refine (val_comb hj x a).unique (.inr ?_)
    rw [map_zero, sub_zero, ord_div x h0 (hj x).1]
    have := (hj x).2 i hi
    omega
  have hy : ∑ i, a i * lift z j y y i ≠ 0 := fun hy => by
    have h3 := val_comb hj y a
    rw [hy] at h3
    have h4 : (∑ i, a i • z i) / z (j y) - algebraMap ℂ _ 0 ≠ 0 := by
      rw [map_zero, sub_zero]; exact div_ne_zero h0 (hj y).1
    have h5 := h3.resolve_left h4
    rw [map_zero, sub_zero, ord_div y h0 (hj y).1] at h5
    have := h2 _ (hj y).1
    omega
  have h6 : ∑ i, a i * lift z j x x i = c * ∑ i, a i * lift z j y y i := by
    rw [hc, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by
      rw [Pi.smul_apply, smul_eq_mul]; ring
  rw [hx] at h6
  have hc0 : c = 0 := (mul_eq_zero.1 h6.symm).resolve_right hy
  rw [hc0, zero_smul] at hc
  exact lift_ne_zero hj x hc

end CompactSurface
