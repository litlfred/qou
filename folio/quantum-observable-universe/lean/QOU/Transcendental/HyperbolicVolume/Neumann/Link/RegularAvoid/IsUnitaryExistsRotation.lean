import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid.DensityEqZeroOfConst

/-!
# `IsUnitary.exists_rotation`

A unitary element whose second entry is zero is a rotation.

Archimedean step: T1 IsUnitary.exists_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- A unitary element whose second entry is zero is a rotation. -/
theorem IsUnitary.exists_rotation {g : SL2C} (h : IsUnitary g) (h0 : g 0 1 = 0) : ∃ θ : ℝ, g = rotation (halfCircle θ) := by
  have h1 : ‖g 0 0‖ = 1 := by
    have h2 := sl_det g
    rw [h0, zero_mul, sub_zero, h.2] at h2
    have h3 : ((‖g 0 0‖ ^ 2 : ℝ) : ℂ) = 1 := by
      refine Eq.trans ?_ h2
      push_cast; exact (Complex.mul_conj' _).symm
    have h4 : ‖g 0 0‖ ^ 2 = 1 := by exact_mod_cast h3
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h4
  have h2 : (halfCircle (2 * Complex.arg (g 0 0)) : ℂ) = g 0 0 := by
    rw [coe_halfCircle, halfTurn]
    have := Complex.norm_mul_exp_arg_mul_I (g 0 0)
    rw [h1, Complex.ofReal_one, one_mul] at this
    refine Eq.trans ?_ this
    congr 3; ring
  refine ⟨2 * Complex.arg (g 0 0), ?_⟩
  obtain ⟨e1, e2, e3, e4⟩ := rotation_entries (halfCircle (2 * Complex.arg (g 0 0)))
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact (h2.symm.trans e1.symm)
  · exact h0.trans e2.symm
  · exact (h.1.trans (by rw [h0, star_zero, neg_zero])).trans e3.symm
  · exact (h.2.trans (congrArg star h2.symm)).trans e4.symm

end QOU.HyperbolicVolume.Neumann
