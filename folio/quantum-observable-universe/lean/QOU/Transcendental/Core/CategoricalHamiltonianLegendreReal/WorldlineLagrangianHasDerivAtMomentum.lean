import QOU.Core.CategoricalHamiltonianLegendre
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# `CategoricalHamiltonianLegendreReal`, step 1 of 9: `worldlineLagrangian_hasDerivAt_momentum`

Split from `QOU.Transcendental.Core.CategoricalHamiltonianLegendreReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 worldlineLagrangian_hasDerivAt_momentum
-/

set_option autoImplicit false

namespace QOU.Core.CategoricalHamiltonianLegendre

/-- Relativistic worldline Lagrangian `L(v) = -m_in c_q √(c_q² - v²)` on the `D_∇` causal cone
`|v| < c_q`, normalized so `L(v) - L(0) = (1/2) m_in v² + O(v⁴ / c_q²)`. -/
noncomputable def worldlineLagrangian (m_in q v : ℝ) : ℝ :=
  -m_in * lightconeSpeed q * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)

/-- Canonical worldline conjugate momentum `p(v) = ∂L/∂v = m_in c_q v / √(c_q² - v²)`. -/
noncomputable def worldlineMomentum (m_in q v : ℝ) : ℝ :=
  m_in * lightconeSpeed q * v / Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2)

/-- Relativistic worldline Hamiltonian / energy `E(v) := p(v) · v - L(v)` via the Legendre transform. -/
noncomputable def worldlineEnergy (m_in q v : ℝ) : ℝ :=
  worldlineMomentum m_in q v * v - worldlineLagrangian m_in q v

/-- **Exact Calculus Conjugate-Momentum Derivative (`∂L/∂v = p`):**
For `1 < q` and `|v| < lightconeSpeed q`, `worldlineLagrangian m_in q` has exact scalar
derivative `worldlineMomentum m_in q v` at `v`. -/
theorem worldlineLagrangian_hasDerivAt_momentum (m_in q v : ℝ)
    (hq : 1 < q) (hv : |v| < lightconeSpeed q) :
    HasDerivAt (worldlineLagrangian m_in q) (worldlineMomentum m_in q v) v := by
  have hcone : 0 < lightconeSpeed q ^ 2 - v ^ 2 := lightcone_cone_interior_pos hq hv
  have hid : HasDerivAt (fun x : ℝ => x) 1 v := hasDerivAt_id v
  have hsq : HasDerivAt (fun x : ℝ => x ^ 2) (2 * v) v := by
    simpa only [sq, one_mul, mul_one, ← two_mul] using hid.mul hid
  have hinner : HasDerivAt (fun x : ℝ => lightconeSpeed q ^ 2 - x ^ 2) (0 - 2 * v) v :=
    (hasDerivAt_const v (lightconeSpeed q ^ 2)).sub hsq
  have hsqrt : HasDerivAt (fun x : ℝ => Real.sqrt (lightconeSpeed q ^ 2 - x ^ 2))
      ((0 - 2 * v) / (2 * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))) v :=
    hinner.sqrt (ne_of_gt hcone)
  have hmul := hsqrt.const_mul (-m_in * lightconeSpeed q)
  have hval : (-m_in * lightconeSpeed q) *
      ((0 - 2 * v) / (2 * Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2))) =
      worldlineMomentum m_in q v := by
    unfold worldlineMomentum
    have hrt : Real.sqrt (lightconeSpeed q ^ 2 - v ^ 2) ≠ 0 :=
      ne_of_gt (Real.sqrt_pos.mpr hcone)
    field_simp [hrt]
    ring
  rw [hval] at hmul
  exact hmul
end QOU.Core.CategoricalHamiltonianLegendre
