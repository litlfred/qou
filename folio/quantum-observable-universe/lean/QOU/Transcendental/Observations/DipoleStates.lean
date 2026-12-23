import QOU.Transcendental.Observations.CoulombSpectrum
import QOU.Transcendental.Observations.DipoleWeakResolvent
import QOU.Transcendental.Observations.LogMomentIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.SumOverStates

/-!
# The 1s dipole, resolved over all P states

`p` is the scale of the 1s state (`p = b`), `v = r e^{−pr}` is the radial part of its gradient, and `H`
is the radial Coulomb operator of orbital number `1`. The energy of the 1s state is `−p²`, so
`x = E + p²` is the excitation energy.

`dipole_resolution` gives one measure `μ` on the energies `E` with

* `∫ dμ = ‖v‖² = 1/(4p³)` and `∫ (E + p²) dμ = 1/p`: the sum rule, with no state left out;
* `∫ (E + p² + k)⁻¹ dμ = matS p √(p² + k)`: the explicit resolvent;
* the P levels `−p²/(n + 2)²` with weights `|⟨S_n, v⟩|²/‖S_n‖²`, and no other point masses.

`bethe_log_states` is the Bethe logarithm of 1s as the sum over the P levels plus the integral over the
continuum. Nothing about the states is assumed.

Archimedean step: T3 dipole_resolution
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- The second parameter of the form of `H + p²`: `(p/2)² + κ₀² = p²`. -/
noncomputable def kap (p : ℝ) : ℝ := √(3 * p ^ 2 / 4)

variable {p : ℝ}

theorem kap_sq (p : ℝ) : (p / 2) ^ 2 + kap p ^ 2 = p ^ 2 := by
  rw [kap, Real.sq_sqrt (by positivity)]; ring

theorem kap_ne (hp : 0 < p) : kap p ≠ 0 := (Real.sqrt_pos.2 (by positivity)).ne'

/-- `v = r e^{−pr}` in the form space of orbital number `1`. -/
noncomputable def dipole (hp : 0 < p) : formSpace 1 (p / 2) (kap p) :=
  ⟨gradPair 0 (p / 2) (kap p) hp 1, gradient_mem hp 1⟩

/-- `v = r e^{−pr}` in `L²`. -/
noncomputable def dipL2 (hp : 0 < p) : L2 := E hp X

theorem toL2_dipole (hp : 0 < p) : toL2 1 (p / 2) (kap p) (dipole hp) = dipL2 hp := by
  have h : (kap p : ℂ) ≠ 0 := by exact_mod_cast kap_ne hp
  rw [toL2_apply]
  show ((kap p : ℂ)⁻¹) • (gradPair 0 (p / 2) (kap p) hp 1).snd = _
  rw [gradPair_snd, smul_smul, inv_mul_cancel₀ h, one_smul, dipL2]
  simp

theorem I_X_pow {c : ℝ} (hc : 0 < c) (k : ℕ) : I hc (X ^ k) = k.factorial / c ^ (k + 1) := by
  rw [I, radialReal_X_pow, show (0 : ℝ) + k + 1 = ((k + 1 : ℕ) : ℝ) by push_cast; ring,
    Real.rpow_natCast, Nat.cast_succ, Real.Gamma_nat_eq_factorial, one_div, inv_pow]
  field_simp

theorem norm_E_sq {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    ‖E hq Q‖ ^ 2 = I (add_pos hq hq) (Q * Q) := by
  have h := inner_self_eq_norm_sq_to_K (𝕜 := ℂ) (E hq Q)
  rw [inner_E] at h
  refine Complex.ofReal_injective ?_
  rw [Complex.ofReal_pow]; exact h.symm

theorem dipL2_norm (hp : 0 < p) : ‖dipL2 hp‖ ^ 2 = 1 / (4 * p ^ 3) := by
  rw [dipL2, norm_E_sq, ← pow_two, I_X_pow]
  simp [Nat.factorial]; field_simp; ring

/-- **The energy form of the dipole**: `⟨v, (H + p²) v⟩ = 1/p`. -/
theorem dipole_norm (hp : 0 < p) : ‖dipole hp‖ ^ 2 = 1 / p := by
  have hpair : ‖dipole hp‖ ^ 2 = ‖(gradPair 0 (p / 2) (kap p) hp 1).fst‖ ^ 2
      + ‖(gradPair 0 (p / 2) (kap p) hp 1).snd‖ ^ 2 := by
    rw [Submodule.coe_norm]; exact WithLp.prod_norm_sq_eq_of_L2 _
  have h1 : (gradPair 0 (p / 2) (kap p) hp 1).fst = E hp (C (-(p / 2)) * X - 1) := by
    rw [gradPair_fst]; congr 1
    simp only [lowPoly, derivative_one, C_sub, C_neg, pow_zero]
    have : (C p : ℝ[X]) = C (p / 2) + C (p / 2) := by rw [← C_add]; congr 1; ring
    rw [this]; ring
  have h2 : (gradPair 0 (p / 2) (kap p) hp 1).snd = (kap p : ℂ) • dipL2 hp := by
    rw [gradPair_snd, dipL2]; simp
  have hB := I_boundary (add_pos hp hp)
  have h3 : (C (-(p / 2)) * X - 1) * (C (-(p / 2)) * X - 1)
      = C (p ^ 2 / 4) * X ^ 2 + (C p * X ^ 1 + X ^ 0) := by
    have a : (C (p ^ 2 / 4) : ℝ[X]) = C (p / 2) * C (p / 2) := by rw [← C_mul]; congr 1; ring
    have b : (C p : ℝ[X]) = C (p / 2) + C (p / 2) := by rw [← C_add]; congr 1; ring
    rw [a, b, C_neg]; ring
  have hC : ∀ (s : ℝ) (Q : ℝ[X]), I (add_pos hp hp) (C s * Q) = s * I (add_pos hp hp) Q :=
    (isRadialIntegral_real (a := 0) (by norm_num) (add_pos hp hp)).map_C_mul
  have h4 : kap p ^ 2 = 3 * p ^ 2 / 4 := Real.sq_sqrt (by positivity)
  rw [hpair, h1, h2, norm_E_sq, h3, map_add, map_add, hC, hC, I_X_pow, I_X_pow, I_X_pow, norm_smul,
    mul_pow, dipL2_norm, Complex.norm_real, Real.norm_eq_abs, sq_abs, h4]
  simp [Nat.factorial]; field_simp; ring

/-- `⟨e^{−qr} Q, g⟩` for a real square-integrable `g`. -/
theorem inner_E_toLp {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) {g : ℝ → ℝ}
    (hg : MemLp (fun r => (g r : ℂ)) 2 (volume.restrict (Ioi 0))) :
    ⟪E hq Q, hg.toLp _⟫ = ((∫ r in Ioi (0:ℝ), expPoly q Q r * g r : ℝ) : ℂ) := by
  rw [L2.inner_def, ← integral_complex_ofReal]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hq Q).coeFn_toLp, hg.coeFn_toLp] with r h1 h2
  rw [E, h1, h2]
  simp [mul_comm]

/-- **The weak resolvent on the dipole is the explicit one.** -/
theorem resolvent_eq (hp : 0 < p) {k : ℝ} (hk : 0 < k) {w : formSpace 1 (p / 2) (kap p)}
    (hw : w + k • green (toL2 1 (p / 2) (kap p)) w
      = green (toL2 1 (p / 2) (kap p)) (dipole hp))
    (hκ : p < 2 * √(p ^ 2 + k)) :
    toL2 1 (p / 2) (kap p) w = (resS_memLp hp hκ).toLp _ := by
  set κ := √(p ^ 2 + k) with hκd
  have hκ0 : 0 < κ := by linarith
  have hsq : κ ^ 2 = p ^ 2 + k := Real.sq_sqrt (by positivity)
  have hpκ : p < κ := by
    refine lt_of_pow_lt_pow_left₀ 2 hκ0.le ?_; rw [hsq]; linarith
  rw [← sub_eq_zero]
  refine eq_zero_of_lag (ℓ := 1) hκ0 fun n => ?_
  set d : ℝ := 2 * (κ * (n + (((1:ℕ) : ℝ) + 1)) - (((1:ℕ) : ℝ) + 1) * (p / 2)) with hd
  have hd0 : d ≠ 0 := by
    have : 0 ≤ (n : ℝ) * κ := by positivity
    rw [hd]; push_cast; nlinarith
  have hs : (p / 2) ^ 2 + kap p ^ 2 - κ ^ 2 = -k := by rw [kap_sq, hsq]; ring
  -- the weak equation of `w`
  have h1 : (d : ℂ) * ⟪E hκ0 (X ^ 1 * lg 1 κ n), toL2 1 (p / 2) (kap p) w⟫
      = ((∫ r in Ioi (0:ℝ), expPoly κ (X ^ 2 * lg 1 κ n) r * dip p r : ℝ) : ℂ) := by
    have h := core_defect (ℓ := 1) (β := p / 2) (kap_ne hp) hκ0 n w
    rw [hs, neg_smul, sub_neg_eq_add, hw, green_inner, toL2_core (kap_ne hp), toL2_dipole,
      ← hd] at h
    rw [← h, dipL2, inner_E, I_eq]
    refine congrArg _ (integral_congr_ae (Eventually.of_forall fun r => ?_))
    simp only [← expPoly_mul]
    simp only [expPoly, dip, eval_X]; ring
  -- the weak equation of `resS`
  have h2 : (d : ℂ) * ⟪E hκ0 (X ^ 1 * lg 1 κ n), (resS_memLp hp hκ).toLp _⟫
      = ((∫ r in Ioi (0:ℝ), expPoly κ (X ^ 2 * lg 1 κ n) r * dip p r : ℝ) : ℂ) := by
    rw [← green_resS hp hκ, inner_E_toLp, ← Complex.ofReal_mul, ← integral_const_mul]
    refine congrArg _ (integral_congr_ae (Eventually.of_forall fun r => ?_))
    have hpoly := hamPoly_lag (ℓ := 1) (β := p / 2) (κ := kap p) κ n
    have e : X * (-(X * derivative (derivative (lg 1 κ n))) - C 4 * derivative (lg 1 κ n)
        + C (2 * κ) * (X * derivative (lg 1 κ n)) + C (4 * κ - 2 * p) * lg 1 κ n)
        = C d * (X ^ 1 * lg 1 κ n) := by
      rw [← hd, hamPoly] at hpoly
      have e1 : 2 * (((1:ℕ) : ℝ) + 1) = 4 := by norm_num
      have e2 : 2 * (((1:ℕ) : ℝ) + 1) * (κ - p / 2) = 4 * κ - 2 * p := by push_cast; ring
      rw [e2, e1] at hpoly
      linear_combination X * hpoly
    simp only
    rw [e]; simp only [expPoly, eval_mul, eval_C]; ring
  rw [inner_sub_right, sub_eq_zero]
  exact mul_left_cancel₀ (Complex.ofReal_ne_zero.2 hd0) (h1.trans h2.symm)

/-- The energy distribution of the 1s dipole. -/
abbrev IsDipoleMeasure (hp : 0 < p) (μ : Measure ℝ) : Prop :=
  IsResolution (toL2 1 (p / 2) (kap p)) ((p / 2) ^ 2 + kap p ^ 2) (dipole hp) μ

/-- **It exists.** -/
theorem dipole_resolution (hp : 0 < p) : ∃ μ : Measure ℝ, IsDipoleMeasure hp μ :=
  exists_resolution (fun _ h => toL2_injective (kap_ne hp) h) _ _

variable {μ : Measure ℝ}

theorem dipole_mass {hp : 0 < p} (h : IsDipoleMeasure hp μ) : μ.real univ = 1 / (4 * p ^ 3) := by
  rw [h.mass, toL2_dipole, dipL2_norm]

theorem dipole_energy {hp : 0 < p} (h : IsDipoleMeasure hp μ) : ∫ E, (E + p ^ 2) ∂μ = 1 / p := by
  have := h.energy
  rwa [kap_sq, dipole_norm] at this

/-- **The resolvent matrix element is the sum over states.** -/
theorem dipole_resolvent {hp : 0 < p} (h : IsDipoleMeasure hp μ) {k : ℝ} (hk : 0 < k) :
    ∫ E, 1 / (E + p ^ 2 + k) ∂μ = matS p (√(p ^ 2 + k)) := by
  have hκ : p < 2 * √(p ^ 2 + k) := by
    have : p ≤ √(p ^ 2 + k) := Real.le_sqrt_of_sq_le (by linarith)
    linarith
  have hc : p ^ 2 + k - ((p / 2) ^ 2 + kap p ^ 2) = k := by rw [kap_sq]; ring
  have hge : ∀ v : formSpace 1 (p / 2) (kap p), 1 * ‖v‖ ^ 2 ≤ ‖v‖ ^ 2
      + (p ^ 2 + k - ((p / 2) ^ 2 + kap p ^ 2)) * ‖toL2 1 (p / 2) (kap p) v‖ ^ 2 := fun v => by
    rw [hc, one_mul]; have := mul_nonneg hk.le (sq_nonneg ‖toL2 1 (p / 2) (kap p) v‖); linarith
  obtain ⟨w, hw⟩ := exists_solution one_pos hge (dipole hp)
  have hr := h.resolvent (p ^ 2 + k) 1 one_pos hge w fun v => by
    rw [← green_inner, ← green_inner, ← hw, inner_add_right, ← Complex.coe_smul, inner_smul_right]
  rw [hc] at hw
  rw [resolvent_eq hp hk hw hκ, toL2_dipole, dipL2, inner_E_toLp, Complex.ofReal_re] at hr
  simp only [add_assoc]
  rw [hr, matS]
  refine integral_congr_ae (Eventually.of_forall fun r => ?_)
  simp only [expPoly, dip, eval_X]; ring

theorem dipole_pos {hp : 0 < p} (h : IsDipoleMeasure hp μ) : ∀ᵐ E ∂μ, 0 < E + p ^ 2 := by
  have := h.pos; rwa [kap_sq] at this

/-- The distribution of the excitation energy `x = E + p²`. -/
noncomputable abbrev excitation (p : ℝ) (μ : Measure ℝ) : Measure ℝ :=
  μ.map (MeasurableEquiv.addRight (p ^ 2))

theorem excitation_integral (g : ℝ → ℝ) :
    ∫ x, g x ∂(excitation p μ) = ∫ E, g (E + p ^ 2) ∂μ := by
  rw [integral_map_equiv]; rfl

theorem excitation_integrable (g : ℝ → ℝ) :
    Integrable g (excitation p μ) ↔ Integrable (fun E => g (E + p ^ 2)) μ := by
  rw [integrable_map_equiv]; rfl

theorem excitation_pos {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    ∀ᵐ x ∂(excitation p μ), 0 < x := by
  rw [ae_map_iff (MeasurableEquiv.measurable _).aemeasurable measurableSet_Ioi]
  exact dipole_pos h

theorem excitation_first {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    Integrable (fun x : ℝ => x) (excitation p μ) := by
  rw [excitation_integrable]
  have := h.integrable; rwa [kap_sq] at this

theorem excitation_resolvent {hp : 0 < p} (h : IsDipoleMeasure hp μ) (k : ℝ) (hk : 0 < k) :
    ∫ x, 1 / (x + k) ∂(excitation p μ) = matS p (√(p ^ 2 + k)) := by
  rw [excitation_integral (fun x => 1 / (x + k)), dipole_resolvent h hk]

/-- **The logarithmic moment is finite.** -/
theorem excitation_log {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    Integrable (fun x : ℝ => x * Real.log x) (excitation p μ) := by
  haveI := h.finite
  haveI : IsFiniteMeasure (excitation p μ) := by infer_instance
  have hpos := excitation_pos h
  have hform : ∫ x, x ∂(excitation p μ) = 1 / p := by
    rw [excitation_integral (fun x => x), dipole_energy h]
  have hmass : ∫ _x, (1:ℝ) ∂(excitation p μ) = 1 / (4 * p ^ 3) := by
    rw [excitation_integral (fun _ => 1), ← dipole_mass h]; simp
  have hlim := ((bethe_log_oneS hp).add_const (Real.log (p ^ 2))).const_mul (1 / p)
  refine integrable_mul_log hpos (excitation_first h) (hlim.congr' ?_)
  filter_upwards [eventually_gt_atTop 0] with K hK
  have hin : ∫ k in (0:ℝ)..K, ∫ x, x / (x + k) ∂(excitation p μ)
      = ∫ k in (0:ℝ)..K, (1 / (4 * p ^ 3) - k * matS p (√(p ^ 2 + k))) := by
    rw [intervalIntegral.integral_of_le hK.le, intervalIntegral.integral_of_le hK.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun k hk => ?_
    have hk0 : 0 < k := hk.1
    have hi : Integrable (fun x : ℝ => 1 / (x + k)) (excitation p μ) := by
      refine (integrable_const (1 / k)).mono'
        (by apply Measurable.aestronglyMeasurable; fun_prop) ?_
      filter_upwards [hpos] with x hx
      rw [Real.norm_of_nonneg (by positivity)]
      exact one_div_le_one_div_of_le hk0 (by linarith)
    rw [← hmass, ← excitation_resolvent h k hk0, ← integral_const_mul,
      ← integral_sub (integrable_const _) (hi.const_mul k)]
    refine integral_congr_ae ?_
    filter_upwards [hpos] with x hx
    have : x + k ≠ 0 := by positivity
    field_simp; ring
  rw [hin, hform, Real.log_div hK.ne' (by positivity)]
  field_simp
  ring

/-- `∫ x ln(x/p²)` over the excitation energies, evaluated. -/
theorem dipole_log {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    p * ∫ E, (E + p ^ 2) * Real.log ((E + p ^ 2) / p ^ 2) ∂μ
      = 2 + 4 * Real.log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y) := by
  haveI := h.finite
  haveI : IsFiniteMeasure (excitation p μ) := by infer_instance
  rw [← excitation_integral (fun x => x * Real.log (x / p ^ 2))]
  refine bethe_log_sum_over_states hp _ (excitation_pos h) (excitation_first h) (excitation_log h)
    ?_ ?_ (excitation_resolvent h)
  · rw [excitation_integral (fun _ => 1), ← dipole_mass h]; simp
  · rw [excitation_integral (fun x => x), dipole_energy h]

/-- The excitation energy `p² − (p/(n + 2))²` of the P level `n`. -/
noncomputable def gapP (p : ℝ) (n : ℕ) : ℝ := p ^ 2 - (p / (n + 2)) ^ 2

theorem level_add (n : ℕ) : level 1 (p / 2) n + p ^ 2 = gapP p n := by
  have : (n : ℝ) + ((1:ℕ) + 1) = n + 2 := by push_cast; ring
  rw [level, scale, gapP, this]; push_cast; ring

/-- The oscillator weight of the P level `n` in the 1s dipole. -/
noncomputable def weightP (hp : 0 < p) (n : ℕ) : ℝ := weight 1 (half_pos hp) (dipL2 hp) n

/-- **Completeness for the dipole**: any integral over the excitation energies is the sum over the
P levels plus the continuum from `p²` on. -/
theorem dipole_states {hp : 0 < p} (h : IsDipoleMeasure hp μ) {g : ℝ → ℝ}
    (hg : Integrable (fun E => g (E + p ^ 2)) μ) :
    HasSum (fun n => weightP hp n * g (gapP p n))
      (∫ E, g (E + p ^ 2) ∂μ - ∫ E in Ici 0, g (E + p ^ 2) ∂μ) := by
  have := hasSum_level (kap_ne hp) (half_pos hp) h hg
  simpa only [toL2_dipole, level_add] using this

/-- **The sum rule** `∑ₙ x_n w_n + ∫ x dμ = 1/p`, over the P levels and the continuum. -/
theorem sum_rule {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    ∑' n, weightP hp n * gapP p n + ∫ E in Ici 0, (E + p ^ 2) ∂μ = 1 / p := by
  have hi := (excitation_integrable (p := p) (fun x => x)).1 (excitation_first h)
  rw [(dipole_states h (g := fun x => x) hi).tsum_eq, dipole_energy h, sub_add_cancel]

/-- **The Bethe logarithm of 1s as a sum over all P states.** -/
theorem bethe_log_states {hp : 0 < p} (h : IsDipoleMeasure hp μ) :
    p * (∑' n, weightP hp n * (gapP p n * Real.log (gapP p n / p ^ 2))
        + ∫ E in Ici 0, (E + p ^ 2) * Real.log ((E + p ^ 2) / p ^ 2) ∂μ)
      = 2 + 4 * Real.log 2
        + ∑' n : ℕ, (2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y) := by
  have hi : Integrable (fun x : ℝ => x * Real.log (x / p ^ 2)) (excitation p μ) := by
    refine ((excitation_log h).sub ((excitation_first h).mul_const (Real.log (p ^ 2)))).congr ?_
    filter_upwards [excitation_pos h] with x hx
    rw [Pi.sub_apply, Real.log_div hx.ne' (by positivity)]; ring
  rw [(dipole_states h (g := fun x => x * Real.log (x / p ^ 2))
    ((excitation_integrable _).1 hi)).tsum_eq, sub_add_cancel, dipole_log h]

end QOU.Transcendental.Observations.DipoleStates
