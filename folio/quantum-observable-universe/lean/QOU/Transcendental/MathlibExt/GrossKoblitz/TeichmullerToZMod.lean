import QOU.Transcendental.MathlibExt.GrossKoblitz.EqOfPowEqOne

/-!
# Gross–Koblitz formula: `IsTeichmuller.toZMod`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 IsTeichmuller.toZMod
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem IsTeichmuller.toZMod {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) (n : ℕ) :
    ‖ω n - n‖ ≤ (p : ℝ)⁻¹ := by
  have h := hω n
  have h1 : ω n - n ∈ RingHom.ker (toZModPow (p := p) 1) := by
    rw [RingHom.mem_ker, map_sub, h, map_natCast, sub_eq_zero]
    haveI : CharP (ZMod (p ^ 1)) p := by rw [pow_one]; infer_instance
    exact ZMod.cast_natCast dvd_rfl n
  rw [ker_toZModPow, ← norm_le_pow_iff_mem_span_pow] at h1
  simpa using h1

end MoritaGamma
