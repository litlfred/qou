import QOU.Transcendental.Nuclear.NewtonShell
import QOU.Transcendental.Nuclear.NewtonShell.IntegrableRadialNewton
import QOU.Observations.HeliumScaleBalance
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.Calculus.FDeriv.Norm

/-!
# The two-electron energy of a `1s` orbital, as integrals over `ℝ³`

`HeliumScaleBalance` starts from the radial moments. Here the moments, Newton's shell theorem and
the scaling degrees are proved, so the balance is a statement about integrals of the orbital
`φ(x) = √(c³/π) e^{-c‖x‖}`, of scale `s = 1/c`:

* `orbital_normalised`: `∫ φ² = 1`;
* `orbital_kinetic`: `∫ ‖∇φ‖² = c²`;
* `orbital_attraction`: `∫ φ² / ‖x‖ = c`;
* `orbital_potential`: `∫ φ(y)² / ‖x - y‖ dy = (1 - e^{-2c‖x‖}(1 + c‖x‖)) / ‖x‖`;
* `orbital_repulsion`: `∬ φ(x)² φ(y)² / ‖x - y‖ = 5c/8`, and the double integral converges;
* `helium_hartree`: the energy of two electrons in this orbital is `2τ/s² - (2Z - 5/8)κ/s`, and its
  minimum over `s > 0` is `-(Z - 5/16)² κ²/(2τ)`.

No measured value appears.

Ref: [hylleraas1929] E. A. Hylleraas, Z. Phys. 54 (1929) 347.
-/

open MeasureTheory Set Real Module

namespace QOU.Observations.HeliumHartree

open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder

/-- The moment `∫₀^∞ r^k e^{-br} dr = k! / b^{k+1}`, and its convergence. -/
theorem moment (k : ℕ) {b : ℝ} (hb : 0 < b) :
    IntegrableOn (fun r : ℝ => r ^ k * exp (-(b * r))) (Ioi 0) ∧
      ∫ r in Ioi (0 : ℝ), r ^ k * exp (-(b * r)) = k.factorial / b ^ (k + 1) := by
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := k + 1) (by positivity) hb
  have e : ∀ r ∈ Ioi (0 : ℝ), r ^ ((k + 1 : ℝ) - 1) * exp (-(b * r)) = r ^ k * exp (-(b * r)) :=
    fun r _ => by rw [add_sub_cancel_right, rpow_natCast]
  rw [setIntegral_congr_fun measurableSet_Ioi e, Real.Gamma_nat_eq_factorial] at h
  have h' : ∫ r in Ioi (0 : ℝ), r ^ k * exp (-(b * r)) = k.factorial / b ^ (k + 1) := by
    rw [h, ← Nat.cast_succ, rpow_natCast, one_div, inv_pow, mul_comm, div_eq_mul_inv]
  refine ⟨?_, h'⟩
  by_contra hn
  rw [integral_undef hn] at h'
  have : (0 : ℝ) < k.factorial / b ^ (k + 1) := by positivity
  exact this.ne h'

/-- The `1s` orbital of scale `1/c`. -/
noncomputable def orbital (c : ℝ) (x : E3) : ℝ := √(c ^ 3 / π) * exp (-(c * ‖x‖))

/-- The density `φ²` as a function of the radius. -/
noncomputable def density (c r : ℝ) : ℝ := c ^ 3 / π * exp (-(2 * c * r))

theorem measurable_density (c : ℝ) : Measurable (density c) := by unfold density; fun_prop

variable {c : ℝ}

theorem orbital_sq (hc : 0 < c) (x : E3) : orbital c x ^ 2 = density c ‖x‖ := by
  rw [orbital, density, mul_pow, sq_sqrt (by positivity), ← exp_nat_mul]
  congr 2; push_cast; ring

/-- The potential of the orbital at distance `a` from the nucleus. -/
noncomputable def cloud (c a : ℝ) : ℝ := (1 - exp (-(2 * c * a)) * (1 + c * a)) / a

private theorem radial_potential (hc : 0 < c) {a : ℝ} (ha : 0 < a) :
    IntegrableOn (fun r => density c r * shellWeight a r) (Ioi 0) ∧
      ∫ r in Ioi 0, density c r * shellWeight a r = cloud c a := by
  have hexp : ∀ r : ℝ, HasDerivAt (fun r => exp (-(2 * c * r))) (exp (-(2 * c * r)) * -(2 * c)) r :=
    fun r => by
      have := (((hasDerivAt_id r).const_mul (2 * c)).neg).exp
      simpa using this
  -- inside
  have e1 : EqOn (fun r => 4 * c ^ 3 / a * (r ^ 2 * exp (-(2 * c * r))))
      (fun r => density c r * shellWeight a r) (Ioc 0 a) := fun r hr => by
    simp only [density, shellWeight, max_eq_right hr.2]; field_simp
  have i1 : IntegrableOn (fun r => 4 * c ^ 3 / a * (r ^ 2 * exp (-(2 * c * r)))) (Ioc 0 a) :=
    (Continuous.integrableOn_Icc (by fun_prop)).mono_set Ioc_subset_Icc_self
  have v1 : ∫ r in Ioc 0 a, density c r * shellWeight a r =
      (1 - exp (-(2 * c * a)) * (1 + 2 * c * a + 2 * c ^ 2 * a ^ 2)) / a := by
    rw [← setIntegral_congr_fun measurableSet_Ioc e1, ← intervalIntegral.integral_of_le ha.le,
      intervalIntegral.integral_eq_sub_of_hasDerivAt
        (f := fun r => -(exp (-(2 * c * r)) * (1 + 2 * c * r + 2 * c ^ 2 * r ^ 2)) / a)]
    · simp; ring
    · intro r _
      have h2 : HasDerivAt (fun r : ℝ => 1 + 2 * c * r + 2 * c ^ 2 * r ^ 2)
          (2 * c + 2 * c ^ 2 * (2 * r)) r := by
        have := (((hasDerivAt_id r).const_mul (2 * c)).const_add 1).fun_add
          (((hasDerivAt_id r).fun_pow 2).const_mul (2 * c ^ 2))
        convert this using 1
        all_goals (simp; try ring)
      convert (((hexp r).mul h2).neg).div_const a using 1
      field_simp; ring
    · exact Continuous.intervalIntegrable (by fun_prop) _ _
  -- outside
  have e2 : EqOn (fun r => 4 * c ^ 3 * (r ^ 1 * exp (-(2 * c * r))))
      (fun r => density c r * shellWeight a r) (Ioi a) := fun r hr => by
    have hr0 : 0 < r := ha.trans hr
    simp only [density, shellWeight, max_eq_left (le_of_lt (mem_Ioi.1 hr))]; field_simp
  have i2 : IntegrableOn (fun r => 4 * c ^ 3 * (r ^ 1 * exp (-(2 * c * r)))) (Ioi a) :=
    IntegrableOn.mono_set ((moment 1 (b := 2 * c) (by positivity)).1.const_mul _)
      (Ioi_subset_Ioi ha.le)
  have v2 : ∫ r in Ioi a, density c r * shellWeight a r = exp (-(2 * c * a)) * (2 * c ^ 2 * a + c) := by
    rw [← setIntegral_congr_fun measurableSet_Ioi e2]
    have hd : ∀ r ∈ Ici a, HasDerivAt (fun r => -(exp (-(2 * c * r)) * (2 * c ^ 2 * r + c)))
        (4 * c ^ 3 * (r ^ 1 * exp (-(2 * c * r)))) r := fun r _ => by
      have h2 : HasDerivAt (fun r : ℝ => 2 * c ^ 2 * r + c) (2 * c ^ 2) r := by
        simpa using ((hasDerivAt_id r).const_mul (2 * c ^ 2)).add_const c
      convert ((hexp r).mul h2).neg using 1
      ring
    have hl : Filter.Tendsto (fun r => -(exp (-(2 * c * r)) * (2 * c ^ 2 * r + c)))
        Filter.atTop (nhds 0) := by
      have t1 := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp
        (Filter.tendsto_id.const_mul_atTop (show 0 < 2 * c by positivity))
      have t0 := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 0).comp
        (Filter.tendsto_id.const_mul_atTop (show 0 < 2 * c by positivity))
      have := ((t1.const_mul c).add (t0.const_mul c)).neg
      simp only [mul_zero, add_zero, neg_zero] at this
      refine this.congr fun r => ?_
      simp; ring
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' hd i2 hl]
    ring
  rw [← Ioc_union_Ioi_eq_Ioi ha.le]
  have j1 := i1.congr_fun e1 measurableSet_Ioc
  have j2 := i2.congr_fun e2 measurableSet_Ioi
  refine ⟨j1.union j2, ?_⟩
  rw [setIntegral_union (Ioc_disjoint_Ioi le_rfl) measurableSet_Ioi j1 j2, v1, v2, cloud]
  field_simp; ring

/-- **The potential of the orbital**, by Newton's shell theorem. -/
theorem orbital_potential (hc : 0 < c) {x : E3} (hx : x ≠ 0) :
    Integrable (fun y => orbital c y ^ 2 / ‖x - y‖) ∧
      ∫ y, orbital c y ^ 2 / ‖x - y‖ = cloud c ‖x‖ := by
  simp only [orbital_sq hc, div_eq_mul_one_div (density c _)]
  obtain ⟨h1, h2⟩ := radial_potential hc (norm_pos_iff.2 hx)
  exact ⟨(integrable_radial_newton x (measurable_density c)).2 h1,
    (integral_radial_newton x (measurable_density c)).trans h2⟩

/-- The energy of two electrons in one orbital `φ`, about a nucleus of charge `Z`: the quantum
pressure of each electron, two attractions and one repulsion. -/
noncomputable def energy (τ κ Z : ℝ) (φ : E3 → ℝ) : ℝ :=
  2 * (τ * ∫ x, ‖fderiv ℝ φ x‖ ^ 2) - 2 * (Z * κ * ∫ x, φ x ^ 2 / ‖x‖) +
    κ * ∫ p : E3 × E3, φ p.1 ^ 2 * φ p.2 ^ 2 / ‖p.1 - p.2‖

end QOU.Observations.HeliumHartree
