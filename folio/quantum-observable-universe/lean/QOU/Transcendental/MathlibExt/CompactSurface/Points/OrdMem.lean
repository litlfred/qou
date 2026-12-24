import QOU.Transcendental.MathlibExt.CompactSurface.Points.FiniteGaps

/-!
# The order at a point is a discrete valuation: `ord_mem`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 ord_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
variable [CompactSpace X] [ConnectedSpace X]

/-- **Every point gives a point of the function field.** -/
theorem ord_mem (P : X) : ord P ∈ curvePoints ℂ (Mero X) := by
  have hmul : ∀ F G : Mero X, F ≠ 0 → G ≠ 0 → ord P (F * G) = ord P F + ord P G :=
    fun F G => ord_mul P
  refine ⟨⟨hmul, fun F G => ord_add P, ?_⟩, ord_zero P, fun c hc => ord_algebraMap P hc⟩
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  have hex : ∀ n, N < n → ∃ F : Mero X, F ≠ 0 ∧ ord P F = -((n : ℤ) + 1) := fun n hn => by
    by_contra h
    refine absurd (hN (a := n) ?_) (not_le.2 hn)
    rintro ⟨F, -, hF⟩
    refine h ⟨F, ?_, hF⟩
    rintro rfl
    rw [ord_zero] at hF
    omega
  obtain ⟨F, hF0, hF⟩ := hex (N + 1) (by omega)
  obtain ⟨G, hG0, hG⟩ := hex (N + 2) (by omega)
  have hi : ord P (G⁻¹) = -ord P G := by
    have h1 := hmul G G⁻¹ hG0 (inv_ne_zero hG0)
    have h2 : ord P (1 : Mero X) = 0 := by
      rw [← map_one (algebraMap ℂ (Mero X))]; exact ord_algebraMap P one_ne_zero
    rw [mul_inv_cancel₀ hG0, h2] at h1
    omega
  refine ⟨F * G⁻¹, mul_ne_zero hF0 (inv_ne_zero hG0), ?_⟩
  rw [hmul _ _ hF0 (inv_ne_zero hG0), hi, hF, hG]
  push_cast; ring

end CompactSurface
