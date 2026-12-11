import QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal
import QOU.Nuclear.E0TowerLegendre

/-!
# E0TowerLegendre: the archimedean step

The Legendre algebra of the `E₀` tower lives in `QOU.Nuclear.E0TowerLegendre`, over a
commutative ring: `L = -m c S`, `p = m c v Si`, `E = p v - L`, with `S² = c² - v²` and
`S · Si = 1`. This file keeps the one statement that needs the real place: inside the cone
(`1 < q`, `|v| < c_q`) the real worldline Lagrangian, momentum and energy of
`QOU.Core.CategoricalHamiltonianLegendre` are that algebra at `S = √(c_q² - v²)`. Every
ring identity of `E0TowerLegendre` (`E(1-β²) = -L`, the Legendre split, `γ²(1-β²) = 1`, mass
blindness, the two readings) then holds for the real worldline.

Archimedean step: T3 worldline_legendre_realisation
-/

set_option autoImplicit false

namespace QOU.QBeta.E0TowerLegendre

open QOU.Core.CategoricalHamiltonianLegendre

/-- **The real worldline is the Legendre algebra at `S = √(c_q² - v²)`.** -/
theorem worldline_legendre_realisation (m q v : ℝ) (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ^ 2 = lightconeSpeed q ^ 2 - v ^ 2 ∧
      Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) * (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))⁻¹ = 1 ∧
      worldlineLagrangian m q v = legL m (lightconeSpeed q) (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) ∧
      worldlineMomentum m q v =
        legP m (lightconeSpeed q) v (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))⁻¹ ∧
      worldlineEnergy m q v = legE m (lightconeSpeed q) v (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))
        (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))⁻¹ := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hcone)
  have hL : worldlineLagrangian m q v =
      legL m (lightconeSpeed q) (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)) := by
    unfold worldlineLagrangian legL; ring
  have hP : worldlineMomentum m q v =
      legP m (lightconeSpeed q) v (Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))⁻¹ := by
    unfold worldlineMomentum legP; rw [div_eq_mul_inv]
  refine ⟨Real.sq_sqrt hcone.le, mul_inv_cancel₀ hrt, hL, hP, ?_⟩
  unfold worldlineEnergy legE
  rw [hP, hL]

end QOU.QBeta.E0TowerLegendre
