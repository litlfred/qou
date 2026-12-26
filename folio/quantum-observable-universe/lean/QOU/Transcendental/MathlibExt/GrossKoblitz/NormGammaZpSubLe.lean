import MathlibExt.GrossKoblitzAlgebra
import Mathlib.NumberTheory.Padics.MahlerBasis
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.RootsOfUnity.Lemmas
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Module.Completion

/-!
# Gross–Koblitz formula: `norm_gammaZp_sub_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_gammaZp_sub_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- `Γ_p` does not increase distances. -/
theorem norm_gammaZp_sub_le (hp2 : p ≠ 2) (x y : ℤ_[p]) :
    ‖gammaZp hp2 x - gammaZp hp2 y‖ ≤ ‖x - y‖ := by
  rcases eq_or_ne x y with rfl | hxy
  · simp
  have h0 : x - y ≠ 0 := sub_ne_zero.mpr hxy
  have h1 := norm_eq_zpow_neg_valuation h0
  rw [h1, norm_le_pow_iff_mem_span_pow, ← ker_toZModPow, RingHom.mem_ker, map_sub, sub_eq_zero,
    toZModPow_gammaZp, toZModPow_gammaZp]
  have h2 : x - y ∈ RingHom.ker (toZModPow (p := p) (x - y).valuation) := by
    rw [ker_toZModPow, ← norm_le_pow_iff_mem_span_pow, h1]
  rw [RingHom.mem_ker, map_sub, sub_eq_zero] at h2
  rw [h2]

end MoritaGamma
