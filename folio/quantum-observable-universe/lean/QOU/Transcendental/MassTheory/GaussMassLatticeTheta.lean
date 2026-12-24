import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.ThetaRTermNegLe
import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.JacobiThetaIMul

/-!
# Where the Gaussian mass `4πt` comes from: a `q → 1` limit of the lattice theta sum

Bean `qou-l4t2`. Owner question (2026-12-04): where does `4πt` in `a₀ = 1/(4π)` come from, and
how does it relate to `q`? `HeatKernelLeadingCoeffGaussian` proves `∫_{ℝ²} e^{−|z|²/4t} = 4πt`.
This file writes that number as a limit of a `q`-series, with an exact error.

* `thetaR_inv`: **Jacobi / Poisson.** For `s > 0`, `θ(1/s) = √s·θ(s)`, `θ(s) = Σ_{n∈ℤ} e^{−πsn²}`.
  From Mathlib's `jacobiTheta_S_smul` (the modular `S`-transformation) at `τ = is`.
* `abs_sqrt_mul_thetaR_sub_one_le`: `|√s·θ(s) − 1| ≤ 2e^{−π/s}/(1 − e^{−π/s})`. With the nome
  `q = e^{−πs}`, `−log q·(Σ_n q^{n²})² → π` as `q → 1⁻`, and the error is
  `O(e^{−π²/(−log q)})`, smaller than every power of `log q`.
* `gaussMass_lattice_cut`: `|h·Σ_n e^{−(nh)²/4t} − √(4πt)| ≤ √(4πt)·ε`,
  `ε = 2e^{−4π²t/h²}/(1 − e^{−4π²t/h²})`. The heat nome is `q = e^{−h²/4t}`.
* `gaussMass2_lattice_cut`: `|h²(Σ_n …)² − 4πt| ≤ 4πt·ε(2 + ε)`. The two-dimensional mass is the
  square-lattice sum `h²Σ_{a,b} q^{a²+b²}`, i.e. the Gauss-circle count `Σ r₂(n) qⁿ`.
* `thetaR_convergesTo`: `θ(s)` itself is a located cut for `s > 0`: the symmetric partial sums
  `Σ_{n<N} (e^{−πsn²} + e^{−πs(n+1)²})` converge with the geometric rate `e^{−πsN}`
  (coev routing, route (a), owner ruling 2026-11-30).

So the `π` of `4πt` is the `q → 1` cusp value of the theta function: it is what the modular
`S`-move `−log q ↦ π²/(−log q)` leaves behind. The `4t` is the heat-equation normalisation
`∂_t = Δ`. No physics identification is made in this file.

-- Ref: [jacobi1829] C. G. J. Jacobi, Fundamenta nova theoriae functionum ellipticarum (1829).
-- Ref: [mumford1983] D. Mumford, Tata Lectures on Theta I, Birkhäuser (1983), Ch. I §7.

The earlier steps of this file are a chain of modules under `GaussMassLatticeTheta/`, one
archimedean step each (issue #12834).

Archimedean step: T3 thetaR_convergesTo
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- **`θ(s)` is a located cut, by the geometric rate `e^{−πs}`** (coev routing, route (a)).
For `s > 0` the symmetric partial sums converge to `thetaR s`, each term pair being at most
`2e^{−πsn}`. -/
theorem thetaR_convergesTo (s : ℝ) (hs : 0 < s) :
    QOU.Core.CutLimit.ConvergesTo (thetaRPartial s) (thetaR s) := by
  have hpi : 0 < π := pi_pos
  set r := Real.exp (-π * s) with hr
  have hr0 : 0 ≤ r := (Real.exp_pos _).le
  have hr1 : r < 1 := Real.exp_lt_one_iff.mpr (by nlinarith [mul_pos hpi hs])
  have hpos : ∀ n : ℤ, 0 ≤ thetaRTerm s n := fun n => (Real.exp_pos _).le
  have h1 : Summable (fun n : ℕ => thetaRTerm s n) :=
    Summable.of_nonneg_of_le (fun n => hpos _) (thetaRTerm_nat_le s hs)
      (summable_geometric_of_lt_one hr0 hr1)
  have h2 : Summable (fun n : ℕ => thetaRTerm s (-((n : ℤ) + 1))) :=
    Summable.of_nonneg_of_le (fun n => hpos _) (thetaRTerm_neg_le s hs)
      (summable_geometric_of_lt_one hr0 hr1)
  have hsum : Summable (thetaRTerm s) := Summable.of_nat_of_neg_add_one h1 h2
  have heq : thetaR s = ∑' n : ℕ, (thetaRTerm s n + thetaRTerm s (-((n : ℤ) + 1))) :=
    (tsum_nat_add_neg_add_one hsum).symm
  rw [heq]
  refine QOU.Transcendental.GeometricSeriesLocatedCut.convergesTo_tsum_of_abs_le_geometric
    (C := 2) hr0 hr1 fun m => ?_
  rw [abs_of_nonneg (add_nonneg (hpos _) (hpos _))]
  linarith [thetaRTerm_nat_le s hs m, thetaRTerm_neg_le s hs m]

end GaussMassLatticeTheta
end QOU.Archimedean
