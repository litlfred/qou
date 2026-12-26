import QOU.Transcendental.Nuclear.NewtonShell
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

/-- Radial integrals on `ℝ³`. -/
theorem integral_radial (f : ℝ → ℝ) :
    ∫ x : E3, f ‖x‖ = 4 * π * ∫ r in Ioi (0 : ℝ), r ^ 2 * f r := by
  have h := integral_fun_norm_addHaar (volume : Measure E3) f
  have hv : (volume : Measure E3).real (Metric.ball 0 1) = π * 4 / 3 := by
    rw [Measure.real, EuclideanSpace.volume_ball_fin_three]
    simp; positivity
  rw [h, hv]
  simp only [finrank_euclideanSpace, Fintype.card_fin, nsmul_eq_mul, smul_eq_mul]
  norm_num
  ring

/-- Convergence of radial integrals on `ℝ³`. -/
theorem integrable_radial {f : ℝ → ℝ} :
    Integrable (fun x : E3 => f ‖x‖) ↔ IntegrableOn (fun r => r ^ 2 * f r) (Ioi 0) := by
  have h := integrable_fun_norm_addHaar (volume : Measure E3) (f := f)
  simpa using h

/-- The `1s` orbital of scale `1/c`. -/
noncomputable def orbital (c : ℝ) (x : E3) : ℝ := √(c ^ 3 / π) * exp (-(c * ‖x‖))

/-- The density `φ²` as a function of the radius. -/
noncomputable def density (c r : ℝ) : ℝ := c ^ 3 / π * exp (-(2 * c * r))

theorem measurable_density (c : ℝ) : Measurable (density c) := by unfold density; fun_prop

variable {c : ℝ}

theorem density_nonneg (hc : 0 < c) (r : ℝ) : 0 ≤ density c r := by unfold density; positivity

theorem orbital_sq (hc : 0 < c) (x : E3) : orbital c x ^ 2 = density c ‖x‖ := by
  rw [orbital, density, mul_pow, sq_sqrt (by positivity), ← exp_nat_mul]
  congr 2; push_cast; ring

/-- The orbital is normalised. -/
theorem orbital_normalised (hc : 0 < c) :
    Integrable (fun x => orbital c x ^ 2) ∧ ∫ x, orbital c x ^ 2 = 1 := by
  simp only [orbital_sq hc]
  obtain ⟨h1, h2⟩ := moment 2 (b := 2 * c) (by positivity)
  have e : (fun r => r ^ 2 * density c r) = fun r => c ^ 3 / π * (r ^ 2 * exp (-(2 * c * r))) := by
    ext r; unfold density; ring
  constructor
  · rw [integrable_radial, e]; exact h1.const_mul _
  · rw [integral_radial, e, integral_const_mul, h2]
    field_simp; norm_num [Nat.factorial]; try ring

/-- The attraction integral `∫ φ² / ‖x‖ = c`. -/
theorem orbital_attraction (hc : 0 < c) :
    Integrable (fun x => orbital c x ^ 2 / ‖x‖) ∧ ∫ x, orbital c x ^ 2 / ‖x‖ = c := by
  simp only [orbital_sq hc]
  obtain ⟨h1, h2⟩ := moment 1 (b := 2 * c) (by positivity)
  have e : EqOn (fun r => c ^ 3 / π * (r ^ 1 * exp (-(2 * c * r))))
      (fun r => r ^ 2 * (density c r / r)) (Ioi 0) := fun r hr => by
    have : r ≠ 0 := ne_of_gt hr
    simp only [density]; field_simp
  constructor
  · rw [integrable_radial (f := fun r => density c r / r)]
    exact IntegrableOn.congr_fun (h1.const_mul _) e measurableSet_Ioi
  · rw [integral_radial (fun r => density c r / r), ← setIntegral_congr_fun measurableSet_Ioi e,
      integral_const_mul, h2]
    field_simp; norm_num [Nat.factorial]; try ring

theorem norm_fderiv_orbital (hc : 0 < c) {x : E3} (hx : x ≠ 0) :
    ‖fderiv ℝ (orbital c) x‖ = c * orbital c x := by
  have hn : DifferentiableAt ℝ (fun y : E3 => ‖y‖) x := (contDiffAt_norm ℝ hx).differentiableAt one_ne_zero
  have h : HasFDerivAt (orbital c)
      ((√(c ^ 3 / π) * (exp (-(c * ‖x‖)) * -c)) • fderiv ℝ (fun y : E3 => ‖y‖) x) x := by
    have h1 := ((hn.hasFDerivAt.const_mul c).neg.exp).const_mul √(c ^ 3 / π)
    convert h1 using 1
    all_goals (try (funext v; simp [orbital, div_eq_mul_inv]; done))
    all_goals (ext v; simp; ring)
  rw [h.fderiv, norm_smul, norm_fderiv_norm hn, mul_one, Real.norm_eq_abs, abs_mul, abs_mul,
    abs_neg, abs_of_pos hc, abs_of_pos (exp_pos _), abs_of_nonneg (sqrt_nonneg _), orbital]
  ring

/-- The kinetic integral `∫ ‖∇φ‖² = c²`. -/
theorem orbital_kinetic (hc : 0 < c) :
    Integrable (fun x => ‖fderiv ℝ (orbital c) x‖ ^ 2) ∧
      ∫ x, ‖fderiv ℝ (orbital c) x‖ ^ 2 = c ^ 2 := by
  have e : (fun x => c ^ 2 * orbital c x ^ 2) =ᵐ[volume]
      fun x => ‖fderiv ℝ (orbital c) x‖ ^ 2 := by
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton (0 : E3))] with x hx
    rw [norm_fderiv_orbital hc hx, mul_pow]
  obtain ⟨h1, h2⟩ := orbital_normalised hc
  exact ⟨(h1.const_mul _).congr e, by rw [← integral_congr_ae e, integral_const_mul, h2, mul_one]⟩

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

/-- **The repulsion integral** `∬ φ(x)² φ(y)² / ‖x - y‖ = 5c/8`, over `ℝ³ × ℝ³`. -/
theorem orbital_repulsion (hc : 0 < c) :
    Integrable (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖) ∧
      ∫ p : E3 × E3, orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖ = 5 / 8 * c := by
  have hc2 : 0 < 2 * c := by positivity
  have hc4 : 0 < 4 * c := by positivity
  obtain ⟨m1, w1⟩ := moment 1 hc2
  obtain ⟨m2, w2⟩ := moment 1 hc4
  obtain ⟨m3, w3⟩ := moment 2 hc4
  have split : ∫ r in Ioi (0 : ℝ), (r ^ 1 * exp (-(2 * c * r)) - r ^ 1 * exp (-(4 * c * r)) -
      c * (r ^ 2 * exp (-(4 * c * r)))) = (Nat.factorial 1 : ℝ) / (2 * c) ^ (1 + 1) -
        (Nat.factorial 1 : ℝ) / (4 * c) ^ (1 + 1) - c * ((Nat.factorial 2 : ℝ) / (4 * c) ^ (2 + 1)) := by
    rw [← w1, ← w2, ← w3, ← integral_const_mul]
    exact (integral_sub (m1.sub m2) (m3.const_mul c)).trans
      (congrArg (· - _) (integral_sub m1 m2))
  have ae0 : ∀ᵐ x : E3, x ≠ 0 := compl_mem_ae_iff.2 (measure_singleton (0 : E3))
  have e : EqOn (fun r => c ^ 3 / π * (r ^ 1 * exp (-(2 * c * r)) - r ^ 1 * exp (-(4 * c * r)) -
      c * (r ^ 2 * exp (-(4 * c * r))))) (fun r => r ^ 2 * (density c r * cloud c r)) (Ioi 0) :=
    fun r hr => by
      have hr0 : r ≠ 0 := ne_of_gt hr
      have hx : exp (-(4 * c * r)) = exp (-(2 * c * r)) * exp (-(2 * c * r)) := by
        rw [← exp_add]; congr 1; ring
      simp only [density, cloud, hx]; field_simp; ring
  have hi : Integrable fun x : E3 => density c ‖x‖ * cloud c ‖x‖ := by
    rw [integrable_radial (f := fun r => density c r * cloud c r)]
    exact IntegrableOn.congr_fun (((m1.sub m2).sub (m3.const_mul c)).const_mul _) e
      measurableSet_Ioi
  have hv : ∫ x : E3, density c ‖x‖ * cloud c ‖x‖ = 5 / 8 * c := by
    rw [integral_radial (fun r => density c r * cloud c r),
      ← setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul, split]
    field_simp; norm_num [Nat.factorial]; try ring
  have inner : ∀ x : E3, x ≠ 0 →
      Integrable (fun y => orbital c x ^ 2 * orbital c y ^ 2 / ‖x - y‖) ∧
      ∫ y, orbital c x ^ 2 * orbital c y ^ 2 / ‖x - y‖ = density c ‖x‖ * cloud c ‖x‖ := by
    intro x hx
    obtain ⟨h1, h2⟩ := orbital_potential hc hx
    simp only [mul_div_assoc]
    exact ⟨h1.const_mul _, by rw [integral_const_mul, h2, orbital_sq hc]⟩
  have hint : Integrable
      (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖) := by
    have hm : AEStronglyMeasurable
        (fun p : E3 × E3 => orbital c p.1 ^ 2 * orbital c p.2 ^ 2 / ‖p.1 - p.2‖)
        (volume.prod volume) := by
      refine Measurable.aestronglyMeasurable ?_
      unfold orbital; fun_prop
    refine (integrable_prod_iff hm).2 ⟨ae0.mono fun x hx => (inner x hx).1, hi.congr ?_⟩
    refine ae0.mono fun x hx => ?_
    simp only
    rw [← (inner x hx).2]
    refine integral_congr_ae (.of_forall fun y => ?_)
    exact (Real.norm_of_nonneg (by positivity)).symm
  refine ⟨hint, ?_⟩
  rw [show (volume : Measure (E3 × E3)) = volume.prod volume from rfl, integral_prod _ hint, ← hv]
  exact integral_congr_ae (ae0.mono fun x hx => (inner x hx).2)

/-- The energy of two electrons in one orbital `φ`, about a nucleus of charge `Z`: the quantum
pressure of each electron, two attractions and one repulsion. -/
noncomputable def energy (τ κ Z : ℝ) (φ : E3 → ℝ) : ℝ :=
  2 * (τ * ∫ x, ‖fderiv ℝ φ x‖ ^ 2) - 2 * (Z * κ * ∫ x, φ x ^ 2 / ‖x‖) +
    κ * ∫ p : E3 × E3, φ p.1 ^ 2 * φ p.2 ^ 2 / ‖p.1 - p.2‖

/-- The energy of the orbital of scale `s` is the scale balance with `J = 5/8`. -/
theorem energy_orbital (τ κ Z : ℝ) {s : ℝ} (hs : 0 < s) :
    energy τ κ Z (orbital s⁻¹) = heliumEnergy τ κ Z (5 / 8) s := by
  have hc : 0 < s⁻¹ := inv_pos.2 hs
  rw [energy, (orbital_kinetic hc).2, (orbital_attraction hc).2, (orbital_repulsion hc).2,
    heliumEnergy, scaleEnergy, Ring.inverse_eq_inv']
  field_simp; ring

/-- **`prop:helium-scale-balance`, from the integrals.** Let `φ_s` be the `1s` orbital of scale `s`.

1. `φ_s²` is a probability density and the repulsion integral over `ℝ³ × ℝ³` converges to `5/(8s)`.
2. The energy of two electrons in `φ_s` is `2τ/s² - (2Z - 5/8)κ/s`.
3. It is at least `-(Z - 5/16)² κ²/(2τ)` for every `s > 0`, with equality at
   `s = 4τ / ((2Z - 5/8)κ)` when this is positive. -/
theorem helium_hartree {τ κ Z : ℝ} (hτ : 0 < τ) (hκ : 0 < κ) :
    (∀ s : ℝ, 0 < s → ∫ x, orbital s⁻¹ x ^ 2 = 1 ∧
      Integrable (fun p : E3 × E3 => orbital s⁻¹ p.1 ^ 2 * orbital s⁻¹ p.2 ^ 2 / ‖p.1 - p.2‖) ∧
      ∫ p : E3 × E3, orbital s⁻¹ p.1 ^ 2 * orbital s⁻¹ p.2 ^ 2 / ‖p.1 - p.2‖ = 5 / 8 / s) ∧
    (∀ s : ℝ, 0 < s → energy τ κ Z (orbital s⁻¹) = 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s) ∧
    (∀ s : ℝ, 0 < s → -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ)) ≤ energy τ κ Z (orbital s⁻¹)) ∧
    (5 / 16 < Z → energy τ κ Z (orbital (4 * τ / ((2 * Z - 5 / 8) * κ))⁻¹) =
      -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ))) := by
  have form : ∀ s : ℝ, 0 < s →
      energy τ κ Z (orbital s⁻¹) = 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s := fun s hs => by
    rw [energy_orbital τ κ Z hs, heliumEnergy, scaleEnergy, Ring.inverse_eq_inv']
    field_simp
  refine ⟨fun s hs => ?_, form, fun s hs => ?_, fun hZ => ?_⟩
  · have hc : 0 < s⁻¹ := inv_pos.2 hs
    exact ⟨(orbital_normalised hc).2, (orbital_repulsion hc).1, by
      rw [(orbital_repulsion hc).2, div_eq_mul_inv (5 / 8 : ℝ)]⟩
  · rw [form s hs, ← sub_nonneg]
    have : 2 * τ / s ^ 2 - (2 * Z - 5 / 8) * κ / s - -(Z - 5 / 16) ^ 2 * (κ ^ 2 / (2 * τ)) =
        (2 * τ / s - (Z - 5 / 16) * κ) ^ 2 / (2 * τ) := by field_simp; ring
    rw [this]; positivity
  · have h : 0 < 2 * Z - 5 / 8 := by linarith
    rw [form _ (by positivity)]
    have h' : Z - 5 / 16 ≠ 0 := by linarith
    field_simp; ring

end QOU.Observations.HeliumHartree
