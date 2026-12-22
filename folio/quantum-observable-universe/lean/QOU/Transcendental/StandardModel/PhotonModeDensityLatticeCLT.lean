import QOU.Transcendental.StandardModel.PhotonModeDensityHeat
import QOU.Transcendental.MassTheory.LatticeLocalCLT.ZdLimit

/-!
# The ℤ³ return kernel and the 3D photon mode density agree at leading order

The lattice local CLT (`LatticeLocalCLT.tendsto_lattice_local_clt`, PR 14465) gives
`t^{3/2} K_{ℤ³}(t; 0, 0) → (4π)^{−3/2}`; the heat transform of the shell density
`ρ(ω) = ω²/(2π²)` is exactly `(4πt)^{−3/2}` (`PhotonModeDensityHeat.heat_transform_mode_density`).
So, scaled by `t^{3/2}`, the lattice return kernel minus the heat transform of `ρ` tends to `0`:
the density `ρ` of the Bethe prefactor is the one the aether lattice's walk sees at large `t`
(small `ω`). The lattice dispersion `ω² = Σᵢ (2 − 2 cos kᵢ)` is the one in `flatKernel`.

This is the forward direction. The converse, that the photon's mode density *is* `ρ` at small
`ω`, is the Karamata Tauberian step together with the conjecture of bean `qou-joo1`; it remains
the named premise `hρ` of `PhotonBethePrefactorBridge.bethe_prefactor_of_bridge`.

Archimedean step: T3 lattice_return_matches_mode_density
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace PhotonModeDensityLatticeCLT

open Real Filter Topology MeasureTheory Set
open QOU.Archimedean.LatticeLocalCLT (latticeReturnZd tendsto_lattice_local_clt)
open QOU.Archimedean.PhotonModeDensityHeat (heat_transform_mode_density)

/-- **Leading-order agreement.** `t^{3/2} (K_{ℤ³}(t;0,0) − ∫₀^∞ ρ(ω) e^{−tω²} dω) → 0`. -/
theorem lattice_return_matches_mode_density :
    Tendsto (fun t => √t ^ 3 * latticeReturnZd 3 t
        - √t ^ 3 * ∫ x in Ioi (0 : ℝ), x ^ (2 : ℝ) / (2 * π ^ 2) * exp (-t * x ^ (2 : ℝ)))
      atTop (𝓝 0) := by
  have hpi : 0 < π := pi_pos
  have hconst : ∀ t : ℝ, 0 < t →
      √t ^ 3 * ∫ x in Ioi (0 : ℝ), x ^ (2 : ℝ) / (2 * π ^ 2) * exp (-t * x ^ (2 : ℝ))
        = (√(4 * π))⁻¹ ^ 3 := by
    intro t ht
    rw [heat_transform_mode_density ht, mul_rpow (by positivity) ht.le, sqrt_eq_rpow,
      sqrt_eq_rpow, ← rpow_natCast, ← rpow_natCast, ← rpow_mul ht.le, inv_rpow (by positivity),
      ← rpow_mul (by positivity), ← rpow_neg (by positivity)]
    have ht' : t ^ ((1 / 2 : ℝ) * ((3 : ℕ) : ℝ)) * t ^ (-(3 / 2) : ℝ) = 1 := by
      rw [← rpow_add ht]; norm_num
    calc t ^ ((1 / 2 : ℝ) * ((3 : ℕ) : ℝ)) * ((4 * π) ^ (-(3 / 2) : ℝ) * t ^ (-(3 / 2) : ℝ))
        = (4 * π) ^ (-(3 / 2) : ℝ) * (t ^ ((1 / 2 : ℝ) * ((3 : ℕ) : ℝ)) * t ^ (-(3 / 2) : ℝ)) := by
          ring
      _ = (4 * π) ^ (-(1 / 2 * ((3 : ℕ) : ℝ))) := by rw [ht']; norm_num
  have h := (tendsto_lattice_local_clt 3).sub (tendsto_const_nhds (x := (√(4 * π))⁻¹ ^ 3))
  rw [sub_self] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with t ht
  rw [hconst t ht]

end PhotonModeDensityLatticeCLT
end QOU.Archimedean
