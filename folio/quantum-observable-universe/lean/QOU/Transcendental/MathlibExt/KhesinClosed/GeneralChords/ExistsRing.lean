import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords.IsDiscMdiff

/-!
# Almost every chord from a point crosses a disc transversally: `exists_ring`

One step towards `critical`; see `GeneralChords.lean`.

Archimedean step: T2 exists_ring
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A point of the unit circle. -/
lemma exists_ring {w : ℂ} (hw : ‖w‖ = 1) : ∃ s ∈ Icc (0 : ℝ) 1, w = ring 0 1 s := by
  let s := Int.fract (Complex.arg w / (2 * Real.pi))
  refine ⟨s, ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, ?_⟩
  have h1 : 2 * Real.pi * s = Complex.arg w - ⌊Complex.arg w / (2 * Real.pi)⌋ * (2 * Real.pi) := by
    change 2 * Real.pi * (Complex.arg w / (2 * Real.pi) - ⌊Complex.arg w / (2 * Real.pi)⌋) = _
    have := Real.pi_ne_zero
    field_simp
  have h2 : Circle.exp (2 * Real.pi * s) = Circle.exp (Complex.arg w) := by
    refine Circle.exp_eq_exp.2 ⟨-⌊Complex.arg w / (2 * Real.pi)⌋, ?_⟩
    rw [h1]; push_cast; ring
  rw [ring, h2, Circle.coe_exp, Complex.ofReal_one, one_mul, zero_add]
  have h3 := Complex.norm_mul_exp_arg_mul_I w
  rw [hw, Complex.ofReal_one, one_mul] at h3
  exact h3.symm

end MathlibExt.KhesinClosed
