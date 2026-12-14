import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.AbsSqrtMulThetaRSubOneLe

/-!
# `GaussMassLatticeTheta`, step 5 of 9: `gaussMass_lattice_cut`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T2 gaussMass_lattice_cut
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- **The Gaussian mass as a lattice theta sum.** For `t, h > 0`,
`|h·Σ_{n∈ℤ} e^{−(nh)²/(4t)} − √(4πt)| ≤ √(4πt)·2e^{−4π²t/h²}/(1 − e^{−4π²t/h²})`.
So `√(4πt) = lim_{h→0} h·Σ_n q^{n²}` with the heat nome `q = e^{−h²/(4t)}`; squaring gives the
two-dimensional mass `4πt` from the square-lattice sum `Σ_{a,b} q^{a²+b²}`. -/
theorem gaussMass_lattice_cut (t h : ℝ) (ht : 0 < t) (hh : 0 < h) :
    |h * ∑' n : ℤ, Real.exp (-((n : ℝ) * h) ^ 2 / (4 * t)) - Real.sqrt (4 * π * t)| ≤
      Real.sqrt (4 * π * t) *
        (2 / (1 - Real.exp (-(4 * π ^ 2 * t / h ^ 2))) * Real.exp (-(4 * π ^ 2 * t / h ^ 2))) := by
  have hpi : 0 < π := pi_pos
  set s := h ^ 2 / (4 * π * t) with hsdef
  have hs : 0 < s := by positivity
  have hθ : ∑' n : ℤ, Real.exp (-((n : ℝ) * h) ^ 2 / (4 * t)) = thetaR s := by
    unfold thetaR; congr 1; funext n; congr 1; rw [hsdef]; field_simp
  have hsq : h = Real.sqrt (4 * π * t) * Real.sqrt s := by
    rw [← Real.sqrt_mul (by positivity), hsdef]
    have : 4 * π * t * (h ^ 2 / (4 * π * t)) = h ^ 2 := by field_simp
    rw [this, Real.sqrt_sq hh.le]
  have he : -π / s = -(4 * π ^ 2 * t / h ^ 2) := by rw [hsdef]; field_simp
  have hc := abs_sqrt_mul_thetaR_sub_one_le s hs
  rw [he] at hc
  rw [hθ]
  conv_lhs => rw [hsq]
  have : Real.sqrt (4 * π * t) * Real.sqrt s * thetaR s - Real.sqrt (4 * π * t) =
      Real.sqrt (4 * π * t) * (Real.sqrt s * thetaR s - 1) := by ring
  rw [this, abs_mul, abs_of_nonneg (Real.sqrt_nonneg _)]
  exact mul_le_mul_of_nonneg_left hc (Real.sqrt_nonneg _)

end GaussMassLatticeTheta
end QOU.Archimedean
