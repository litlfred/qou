import Mathlib.NumberTheory.ModularForms.JacobiTheta.OneVariable
import QOU.Transcendental.Core.GeometricSeriesLocatedCut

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
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace GaussMassLatticeTheta

open Real Complex


/-- The real theta sum `θ(s) = Σ_{n ∈ ℤ} e^{−π s n²}` (`q = e^{−πs}`, `θ = Σ q^{n²}`). -/
noncomputable def thetaR (s : ℝ) : ℝ := ∑' n : ℤ, Real.exp (-π * s * (n : ℝ) ^ 2)

theorem jacobiTheta_I_mul (s : ℝ) : jacobiTheta (I * s) = (thetaR s : ℂ) := by
  unfold jacobiTheta thetaR
  rw [Complex.ofReal_tsum]
  congr 1; funext n
  rw [Complex.ofReal_exp]; congr 1
  push_cast
  ring_nf; rw [I_sq]; ring

/-- **Poisson / Jacobi.** `θ(1/s) = √s · θ(s)` for `s > 0`. -/
theorem thetaR_inv (s : ℝ) (hs : 0 < s) : thetaR (1 / s) = Real.sqrt s * thetaR s := by
  let τ : UpperHalfPlane := ⟨I * s, by simp [hs]⟩
  have h := jacobiTheta_S_smul τ
  have hS : ((ModularGroup.S • τ : UpperHalfPlane) : ℂ) = I * ((1 / s : ℝ) : ℂ) := by
    rw [UpperHalfPlane.modular_S_smul]
    simp only [τ, UpperHalfPlane.coe_mk]
    have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
    have hI : (I : ℂ) * I = -1 := I_mul_I
    show (-(I * (s : ℂ)))⁻¹ = I * ((1 / s : ℝ) : ℂ)
    push_cast
    rw [inv_neg, mul_inv, Complex.inv_I]
    field_simp
  rw [hS, jacobiTheta_I_mul] at h
  have hτ : ((τ : UpperHalfPlane) : ℂ) = I * s := rfl
  rw [hτ, jacobiTheta_I_mul] at h
  have hm : (-I * (I * (s : ℂ))) = (s : ℂ) := by ring_nf; rw [I_sq]; ring
  rw [hm, show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl,
    ← Complex.ofReal_cpow hs.le] at h
  rw [Real.sqrt_eq_rpow]
  exact_mod_cast h

/-- `|θ(u) − 1| ≤ 2e^{−πu}/(1 − e^{−πu})` for `u > 0`. -/
theorem abs_thetaR_sub_one_le (u : ℝ) (hu : 0 < u) :
    |thetaR u - 1| ≤ 2 / (1 - Real.exp (-π * u)) * Real.exp (-π * u) := by
  have h := norm_jacobiTheta_sub_one_le (τ := I * u) (by simp [hu])
  rw [jacobiTheta_I_mul] at h
  have him : (I * (u : ℂ)).im = u := by simp
  rw [him] at h
  have : ‖(thetaR u : ℂ) - 1‖ = |thetaR u - 1| := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
  rwa [this] at h

/-- **The q → 1 limit, with an exact error.** For `s > 0`,
`|√s·θ(s) − 1| ≤ 2e^{−π/s}/(1 − e^{−π/s})`. With `q = e^{−πs}`, `θ(s) = Σ q^{n²}` and
`−log q = πs`, this says `√(−log q / π) · Σ_n q^{n²} → 1` as `q → 1⁻`, with a remainder
`e^{−π²/(−log q)}` that is smaller than every power of `log q`. -/
theorem abs_sqrt_mul_thetaR_sub_one_le (s : ℝ) (hs : 0 < s) :
    |Real.sqrt s * thetaR s - 1| ≤ 2 / (1 - Real.exp (-π / s)) * Real.exp (-π / s) := by
  have h := abs_thetaR_sub_one_le (1 / s) (by positivity)
  rw [thetaR_inv s hs] at h
  have e : -π * (1 / s) = -π / s := by ring
  rwa [e] at h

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

/-! ### `θ(s)` as a located cut -/

/-- The term `e^{−πsn²}` of `θ(s)`. -/
noncomputable def thetaRTerm (s : ℝ) (n : ℤ) : ℝ := Real.exp (-π * s * (n : ℝ) ^ 2)

/-- The symmetric partial sum `Σ_{n<N} (e^{−πsn²} + e^{−πs(n+1)²})` of `θ(s)`. -/
noncomputable def thetaRPartial (s : ℝ) (N : ℕ) : ℝ :=
  ∑ n ∈ Finset.range N, (thetaRTerm s n + thetaRTerm s (-((n : ℤ) + 1)))

theorem thetaRTerm_nat_le (s : ℝ) (hs : 0 < s) (n : ℕ) :
    thetaRTerm s n ≤ Real.exp (-π * s) ^ n := by
  have hpi : 0 < π := pi_pos
  have hn : (n : ℝ) ≤ (n : ℝ) ^ 2 := by
    rcases Nat.eq_zero_or_pos n with h | h
    · simp [h]
    · have : (1 : ℝ) ≤ n := by exact_mod_cast h
      nlinarith
  rw [thetaRTerm, ← Real.exp_nat_mul]
  refine Real.exp_le_exp.mpr ?_
  push_cast
  nlinarith [mul_pos hpi hs]

theorem thetaRTerm_neg_le (s : ℝ) (hs : 0 < s) (n : ℕ) :
    thetaRTerm s (-((n : ℤ) + 1)) ≤ Real.exp (-π * s) ^ n := by
  have hpi : 0 < π := pi_pos
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have h : (n : ℝ) ≤ (-((n : ℝ) + 1)) ^ 2 := by nlinarith
  rw [thetaRTerm, ← Real.exp_nat_mul]
  refine Real.exp_le_exp.mpr ?_
  push_cast
  nlinarith [mul_le_mul_of_nonneg_left h (mul_pos hpi hs).le]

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
