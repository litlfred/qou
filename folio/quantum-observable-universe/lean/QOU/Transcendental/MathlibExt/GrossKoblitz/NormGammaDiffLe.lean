import QOU.Transcendental.MathlibExt.GrossKoblitz.TendstoGammaDiff

/-!
# Gross–Koblitz formula: `norm_gammaDiff_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_gammaDiff_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- All Mahler coefficients but the first are divisible by `p`. -/
theorem norm_gammaDiff_le (hp2 : p ≠ 2) (a : ℕ) {k : ℕ} (hk : k ≠ 0) :
    ‖gammaDiff (p := p) hp2 a k‖ ≤ (p : ℝ)⁻¹ := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
  let g : C(ℤ_[p], ℤ_[p]) :=
    (gammaShift hp2 a).comp ⟨fun z => z + 1, continuous_id.add continuous_const⟩ - gammaShift hp2 a
  have hg : (Δ_[1] (fun z : ℤ_[p] => gammaZp hp2 (-(a : ℤ_[p]) - p * z)) : ℤ_[p] → ℤ_[p]) = g := rfl
  rw [gammaDiff, Function.iterate_succ_apply, hg]
  refine (IsUltrametricDist.norm_fwdDiff_iter_apply_le 1 g 0 k).trans
    ((ContinuousMap.norm_le _ (by positivity)).mpr fun z => (norm_gammaZp_sub_le hp2 _ _).trans ?_)
  change ‖(-(a : ℤ_[p]) - p * (z + 1)) - (-a - p * z)‖ ≤ _
  rw [show (-(a : ℤ_[p]) - p * (z + 1)) - (-a - p * z) = -p by ring, norm_neg, norm_p]

end MoritaGamma
