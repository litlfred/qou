import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.GaussMassLatticeCut

/-!
# `GaussMassLatticeTheta`, step 6 of 9: `gaussMass2_lattice_cut`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T2 gaussMass2_lattice_cut
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- **The two-dimensional mass `4πt`** from the square-lattice sum: with
`ε = 2e^{−4π²t/h²}/(1 − e^{−4π²t/h²})`, `|h²·(Σ_n e^{−(nh)²/(4t)})² − 4πt| ≤ 4πt·ε(2 + ε)`. -/
theorem gaussMass2_lattice_cut (t h : ℝ) (ht : 0 < t) (hh : 0 < h) :
    |(h * ∑' n : ℤ, Real.exp (-((n : ℝ) * h) ^ 2 / (4 * t))) ^ 2 - 4 * π * t| ≤
      4 * π * t *
        ((2 / (1 - Real.exp (-(4 * π ^ 2 * t / h ^ 2))) * Real.exp (-(4 * π ^ 2 * t / h ^ 2))) *
          (2 + 2 / (1 - Real.exp (-(4 * π ^ 2 * t / h ^ 2))) * Real.exp (-(4 * π ^ 2 * t / h ^ 2)))) := by
  have hpi : 0 < π := pi_pos
  set ε := 2 / (1 - Real.exp (-(4 * π ^ 2 * t / h ^ 2))) * Real.exp (-(4 * π ^ 2 * t / h ^ 2))
  set A := h * ∑' n : ℤ, Real.exp (-((n : ℝ) * h) ^ 2 / (4 * t))
  set r := Real.sqrt (4 * π * t)
  have hr0 : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = 4 * π * t := Real.sq_sqrt (by positivity)
  have hc : |A - r| ≤ r * ε := gaussMass_lattice_cut t h ht hh
  have hε : 0 ≤ ε := by
    have he1 : Real.exp (-(4 * π ^ 2 * t / h ^ 2)) < 1 := by
      have : 0 < 4 * π ^ 2 * t / h ^ 2 := by positivity
      exact Real.exp_lt_one_iff.mpr (by linarith)
    have : 0 < 1 - Real.exp (-(4 * π ^ 2 * t / h ^ 2)) := by linarith
    positivity
  have hsum : |A + r| ≤ r * (2 + ε) := by
    calc |A + r| = |(A - r) + 2 * r| := by ring_nf
      _ ≤ |A - r| + |2 * r| := abs_add_le _ _
      _ ≤ r * ε + 2 * r := by rw [abs_of_nonneg (by linarith : (0:ℝ) ≤ 2 * r)]; linarith
      _ = r * (2 + ε) := by ring
  rw [← hr2, show A ^ 2 - r ^ 2 = (A - r) * (A + r) by ring, abs_mul]
  calc |A - r| * |A + r| ≤ (r * ε) * (r * (2 + ε)) :=
        mul_le_mul hc hsum (abs_nonneg _) (by positivity)
    _ = r ^ 2 * (ε * (2 + ε)) := by ring

end GaussMassLatticeTheta
end QOU.Archimedean
