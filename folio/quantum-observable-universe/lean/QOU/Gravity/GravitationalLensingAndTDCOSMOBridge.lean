import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Gravitational Lensing Magnification Sum Rules, Mass-Sheet Degeneracy (`TDCOSMO`), and Chromatic `∇P_Q` Lensed-Delay Null Bound (Stage `T2`)

Pure Stage-`T2` algebraic formalization (over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]`, field-free, proof-complete,
zero global instances) of four exact gravitational-lensing pillars:

1. **Point-Mass (Schwarzschild) Lens Exact Two-Image Sum Rules (Einstein 1936, Refsdal 1964):**
   - Viète relations `θ_+ + θ_- = β` and `θ_+ θ_- = -θ_E²` derived from distinct roots of
     `θ² - β θ - θ_E² = 0`,
   - Cleared signed magnifications `(θ_±⁴ - θ_E⁴) μ_± = θ_±⁴` reduce via `θ_E⁴ = θ_+² θ_-²` to
     `(θ_+² - θ_-²) μ_+ = θ_+²` and `(θ_+² - θ_-²) μ_- = -θ_-²`,
   - Exact **signed magnification sum rule** `μ_+ + μ_- = 1` (independent of `β` and `θ_E`),
   - Exact **flux-ratio identity** `θ_-² μ_+ + θ_+² μ_- = 0` (`|μ_+ / μ_-| = (θ_+ / θ_-)²`),
   - Strict **total unsigned magnification bound** `1 < μ_+ - μ_-` for `β > 0`,
   - Strict **Fermat arrival-time ordering** `Δt_{+-} > 0` (outer positive-parity image arrives
     strictly before inner negative-parity image whenever `β > 0`).
2. **Singular Isothermal Sphere (`SIS`) Exact Identities (Schneider–Ehlers–Falco 1992):**
   - Constant image separation `θ_+ - θ_- = 2 θ_E`,
   - Exact signed magnification sum `μ_+ + μ_- = 2` and total unsigned magnification
     `β (μ_+ - μ_-) = 2 θ_E`,
   - Exact cleared SIS Fermat time-delay identity `2 c Δt_SIS = D_{Δt} (θ_+² - θ_-²) = 4 D_{Δt} θ_E β > 0`.
3. **Mass-Sheet Transformation (`MST`, Falco–Gorenstein–Shapiro 1985; Birrer et al. `TDCOSMO` 2020):**
   - Exact image-position invariance under `α_λ(θ) = λ α(θ) + (1 - λ) θ`, `β_λ = λ β`,
   - Exact flux-ratio invariance `μ_{λ,1} μ_2 = μ_{λ,2} μ_1` from `λ² μ_{λ,i} = μ_i`,
   - Exact time-delay & Hubble-constant scaling `Δt_λ = λ Δt`, `H_{0,λ} = λ H_0`, `λ D_{Δt,λ} = D_{Δt}`.
4. **Achromatic GR Lensing vs Chromatic `∇P_Q` (`λ²`-Weighted) Differential Delay Bound:**
   - Exact achromaticity equivalence `Δt(s_rad) = Δt(s_opt) ↔ ΔA_QP = 0` for `s_opt < s_rad`, `L_eff > 0`,
   - Cleared radio-vs-optical bound transfer `-(c δt_max) ≤ (s_rad - s_opt) L_eff ΔA_QP ≤ c δt_max`.
5. **Bundled Bridge Structure & Non-Vacuous `ℤ` Model:**
   - Explicit `GravitationalLensingTDCOSMOBridge` structure (zero global instances) and `ℤ` model.

Note on Reeb clock / continuum bridge: this module certifies only exact Stage-`T2` cleared
polynomial and order identities; empirical lens catalogues (`RXJ1131-1231`, `B1608+656`,
`HE0435-1223`, `B1938+666`, `Abell 2744`) and `TDCOSMO` cosmography live strictly in the
companion 115/85-dps dual-engine witness.
-/

namespace QOU.Gravity.GravitationalLensingAndTDCOSMOBridge

/-! ### Section 1: Point-Mass (Schwarzschild) Lens Exact Two-Image Sum Rules -/

/-- Exact Viète relations for two distinct roots `t_p ≠ t_m` of the point-mass lens
    quadratic `t² - β t - t_E² = 0`: `t_p + t_m = β` and `t_p * t_m = - t_E²`. -/
theorem point_mass_viete_from_roots {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E : R}
    (hp : t_p ^ 2 - beta * t_p - t_E ^ 2 = 0)
    (hm : t_m ^ 2 - beta * t_m - t_E ^ 2 = 0)
    (hne : t_p ≠ t_m) :
    t_p + t_m = beta ∧ t_p * t_m = -(t_E ^ 2) := by
  have hdiff : (t_p - t_m) * (t_p + t_m - beta) = 0 := by
    linear_combination hp - hm
  have hsum : t_p + t_m = beta := by
    rcases mul_eq_zero.mp hdiff with h1 | h2
    · exact absurd (sub_eq_zero.mp h1) hne
    · linarith
  have hprod : t_p * t_m = -(t_E ^ 2) := by
    linear_combination -hp + t_p * hsum
  exact ⟨hsum, hprod⟩

/-- Cleared point-mass magnification reduction: from `t_p * t_m = - t_E²` and
    `(t_p⁴ - t_E⁴) μ_p = t_p⁴`, `(t_m⁴ - t_E⁴) μ_m = t_m⁴`, we obtain the exact
    factorized forms `t_p² ((t_p² - t_m²) μ_p - t_p²) = 0` and
    `t_m² ((t_p² - t_m²) μ_m + t_m²) = 0`. -/
theorem point_mass_magnification_factor_reduction {R : Type*} [CommRing R]
    {t_p t_m t_E mu_p mu_m : R}
    (hprod : t_p * t_m = -(t_E ^ 2))
    (hmu_p : (t_p ^ 4 - t_E ^ 4) * mu_p = t_p ^ 4)
    (hmu_m : (t_m ^ 4 - t_E ^ 4) * mu_m = t_m ^ 4) :
    t_p ^ 2 * ((t_p ^ 2 - t_m ^ 2) * mu_p - t_p ^ 2) = 0 ∧
    t_m ^ 2 * ((t_p ^ 2 - t_m ^ 2) * mu_m + t_m ^ 2) = 0 := by
  have htE4 : t_E ^ 4 = t_p ^ 2 * t_m ^ 2 := by
    have hsq := congrArg (· ^ 2) hprod
    linear_combination -hsq
  constructor
  · linear_combination hmu_p + mu_p * htE4
  · linear_combination -hmu_m - mu_m * htE4

/-- Exact **point-mass signed magnification sum rule** `μ_+ + μ_- = 1` (independent
    of source offset `β` and Einstein radius `θ_E`), together with the exact
    **flux-ratio identity** `θ_-² μ_+ + θ_+² μ_- = 0` (`|μ_+ / μ_-| = (θ_+ / θ_-)²`). -/
theorem point_mass_magnification_sum_and_flux_ratio {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E mu_p mu_m : R}
    (hbeta : 0 < beta) (htE : 0 < t_E)
    (htp : 0 < t_p)
    (hsum : t_p + t_m = beta)
    (hprod : t_p * t_m = -(t_E ^ 2))
    (hmu_p : (t_p ^ 4 - t_E ^ 4) * mu_p = t_p ^ 4)
    (hmu_m : (t_m ^ 4 - t_E ^ 4) * mu_m = t_m ^ 4) :
    mu_p + mu_m = 1 ∧ t_m ^ 2 * mu_p + t_p ^ 2 * mu_m = 0 := by
  have htm_neg : t_m < 0 := by
    have htE2 : (0 : R) < t_E ^ 2 := sq_pos_of_pos htE
    by_contra hge
    push Not at hge
    have hnn : (0 : R) ≤ t_p * t_m := mul_nonneg (le_of_lt htp) hge
    linarith
  have htp2_pos : (0 : R) < t_p ^ 2 := sq_pos_of_pos htp
  have htm2_pos : (0 : R) < t_m ^ 2 := sq_pos_of_neg htm_neg
  have hdiff_pos : (0 : R) < t_p ^ 2 - t_m ^ 2 := by
    have hfac : t_p ^ 2 - t_m ^ 2 = (t_p - t_m) * (t_p + t_m) := by ring
    rw [hfac, hsum]
    exact mul_pos (by linarith) hbeta
  rcases point_mass_magnification_factor_reduction hprod hmu_p hmu_m with ⟨hp0, hm0⟩
  have hp_eq : (t_p ^ 2 - t_m ^ 2) * mu_p = t_p ^ 2 := by
    rcases mul_eq_zero.mp hp0 with h0 | h1
    · linarith
    · linarith
  have hm_eq : (t_p ^ 2 - t_m ^ 2) * mu_m = -(t_m ^ 2) := by
    rcases mul_eq_zero.mp hm0 with h0 | h1
    · linarith
    · linarith
  have hsum_cleared : (t_p ^ 2 - t_m ^ 2) * (mu_p + mu_m - 1) = 0 := by
    linear_combination hp_eq + hm_eq
  have hsum_one : mu_p + mu_m = 1 := by
    rcases mul_eq_zero.mp hsum_cleared with h0 | h1
    · linarith
    · linarith
  have hflux_cleared : (t_p ^ 2 - t_m ^ 2) * (t_m ^ 2 * mu_p + t_p ^ 2 * mu_m) = 0 := by
    linear_combination t_m ^ 2 * hp_eq + t_p ^ 2 * hm_eq
  have hflux : t_m ^ 2 * mu_p + t_p ^ 2 * mu_m = 0 := by
    rcases mul_eq_zero.mp hflux_cleared with h0 | h1
    · linarith
    · linarith
  exact ⟨hsum_one, hflux⟩

/-- Strict total unsigned magnification amplification (`1 < μ_+ - μ_-`) for any
    off-axis point-mass lens (`β > 0`, `θ_E > 0`): lensing strictly increases
    total received flux over an unlensed source. -/
theorem point_mass_total_magnification_gt_one {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E mu_p mu_m : R}
    (hbeta : 0 < beta) (htE : 0 < t_E) (htp : 0 < t_p)
    (hsum : t_p + t_m = beta)
    (hprod : t_p * t_m = -(t_E ^ 2))
    (hmu_p : (t_p ^ 4 - t_E ^ 4) * mu_p = t_p ^ 4)
    (hmu_m : (t_m ^ 4 - t_E ^ 4) * mu_m = t_m ^ 4) :
    (1 : R) < mu_p - mu_m := by
  have htm_neg : t_m < 0 := by
    have htE2 : (0 : R) < t_E ^ 2 := sq_pos_of_pos htE
    by_contra hge
    push Not at hge
    have hnn : (0 : R) ≤ t_p * t_m := mul_nonneg (le_of_lt htp) hge
    linarith
  have htm2_pos : (0 : R) < t_m ^ 2 := sq_pos_of_neg htm_neg
  have hdiff_pos : (0 : R) < t_p ^ 2 - t_m ^ 2 := by
    have hfac : t_p ^ 2 - t_m ^ 2 = (t_p - t_m) * (t_p + t_m) := by ring
    rw [hfac, hsum]
    exact mul_pos (by linarith) hbeta
  rcases point_mass_magnification_factor_reduction hprod hmu_p hmu_m with ⟨hp0, hm0⟩
  have htp2_pos : (0 : R) < t_p ^ 2 := sq_pos_of_pos htp
  have hp_eq : (t_p ^ 2 - t_m ^ 2) * mu_p = t_p ^ 2 := by
    rcases mul_eq_zero.mp hp0 with h0 | h1
    · linarith
    · linarith
  have hm_eq : (t_p ^ 2 - t_m ^ 2) * mu_m = -(t_m ^ 2) := by
    rcases mul_eq_zero.mp hm0 with h0 | h1
    · linarith
    · linarith
  have htot : (t_p ^ 2 - t_m ^ 2) * (mu_p - mu_m - 1) = 2 * t_m ^ 2 := by
    linear_combination hp_eq - hm_eq
  by_contra hle
  push Not at hle
  have hlhs : (t_p ^ 2 - t_m ^ 2) * (mu_p - mu_m - 1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hdiff_pos) (by linarith)
  linarith

/-- Strict Fermat arrival-time ordering for a point-mass lens: given geometric
    difference `2 Δφ_geom = (t_m - β)² - (t_p - β)²` and positive Shapiro log term
    `L_shap > 0` (`ln(t_p / |t_m|) > 0`), the total Fermat delay
    `c Δt_{+-} = D_{Δt} (Δφ_geom + t_E² L_shap)` is strictly positive (`Δt_{+-} > 0`). -/
theorem point_mass_fermat_arrival_time_pos {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E D_dt c dt_pm dphi_geom L_shap : R}
    (hbeta : 0 < beta) (htE : 0 < t_E) (htp : 0 < t_p)
    (hD : 0 < D_dt) (hc : 0 < c) (hL : 0 < L_shap)
    (hsum : t_p + t_m = beta)
    (hprod : t_p * t_m = -(t_E ^ 2))
    (hgeom : (2 : R) * dphi_geom = (t_m - beta) ^ 2 - (t_p - beta) ^ 2)
    (hdt : c * dt_pm = D_dt * (dphi_geom + t_E ^ 2 * L_shap)) :
    0 < dt_pm := by
  have htm_neg : t_m < 0 := by
    have htE2 : (0 : R) < t_E ^ 2 := sq_pos_of_pos htE
    by_contra hge
    push Not at hge
    have hnn : (0 : R) ≤ t_p * t_m := mul_nonneg (le_of_lt htp) hge
    linarith
  have hgeom_eq : (2 : R) * dphi_geom = beta * (t_p - t_m) := by
    linear_combination hgeom - (t_p - t_m) * hsum
  have hgeom_pos : (0 : R) < dphi_geom := by
    have hprod_pos : (0 : R) < beta * (t_p - t_m) := mul_pos hbeta (by linarith)
    linarith
  have hshap_pos : (0 : R) < t_E ^ 2 * L_shap := mul_pos (sq_pos_of_pos htE) hL
  have hrhs : (0 : R) < D_dt * (dphi_geom + t_E ^ 2 * L_shap) :=
    mul_pos hD (by linarith)
  by_contra hle
  push Not at hle
  have hlhs : c * dt_pm ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hc) hle
  linarith

/-! ### Section 2: Singular Isothermal Sphere (`SIS`) Exact Identities -/

/-- Exact SIS two-image separation `θ_+ - θ_- = 2 θ_E`, signed magnification sum
    `μ_+ + μ_- = 2`, and total unsigned magnification `β (μ_+ - μ_-) = 2 θ_E`. -/
theorem sis_separation_and_magnification_identities {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E mu_p mu_m : R}
    (hbeta : 0 < beta)
    (htp : t_p = beta + t_E)
    (htm : t_m = beta - t_E)
    (hmu_p : beta * mu_p = beta + t_E)
    (hmu_m : beta * mu_m = beta - t_E) :
    t_p - t_m = 2 * t_E ∧ mu_p + mu_m = 2 ∧ beta * (mu_p - mu_m) = 2 * t_E := by
  have hsep : t_p - t_m = 2 * t_E := by linear_combination htp - htm
  have hsum_cl : beta * (mu_p + mu_m - 2) = 0 := by linear_combination hmu_p + hmu_m
  have hsum : mu_p + mu_m = 2 := by
    rcases mul_eq_zero.mp hsum_cl with h0 | h1
    · linarith
    · linarith
  have htot : beta * (mu_p - mu_m) = 2 * t_E := by linear_combination hmu_p - hmu_m
  exact ⟨hsep, hsum, htot⟩

/-- Exact SIS Fermat time-delay identity:
    `2 c Δt_SIS = D_{Δt} (θ_+² - θ_-²) = 4 D_{Δt} θ_E β`, and strictly `0 < Δt_SIS`
    for `0 < β < θ_E`, `0 < D_{Δt}`, `0 < c`. -/
theorem sis_time_delay_identity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {t_p t_m beta t_E D_dt c dt_sis : R}
    (hbeta : 0 < beta) (htE : 0 < t_E) (hD : 0 < D_dt) (hc : 0 < c)
    (htp : t_p = beta + t_E)
    (htm : t_m = beta - t_E)
    (hdt : (2 : R) * c * dt_sis = D_dt * (t_p ^ 2 - t_m ^ 2)) :
    (2 : R) * c * dt_sis = 4 * D_dt * t_E * beta ∧ 0 < dt_sis := by
  have hsq : t_p ^ 2 - t_m ^ 2 = 4 * t_E * beta := by
    rw [htp, htm]
    ring
  have heq : (2 : R) * c * dt_sis = 4 * D_dt * t_E * beta := by
    rw [hsq] at hdt
    linear_combination hdt
  have hrhs : (0 : R) < 4 * D_dt * t_E * beta :=
    mul_pos (mul_pos (mul_pos (by norm_num) hD) htE) hbeta
  have hpos : 0 < dt_sis := by
    by_contra hle
    push Not at hle
    have hlhs : (2 : R) * c * dt_sis ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  exact ⟨heq, hpos⟩

/-! ### Section 3: Mass-Sheet Transformation (`MST`) Exact Degeneracy Theorem -/

/-- Exact Mass-Sheet Transformation (`MST`) image-position invariance:
    under `α_λ = λ α + (1 - λ) θ` and `β_λ = λ β`, the transformed lens equation
    `θ - α_λ = β_λ` holds identically whenever `θ - α = β`. -/
theorem mst_image_position_invariance {R : Type*} [CommRing R]
    {theta alpha beta lam alpha_lam beta_lam : R}
    (hlens : theta - alpha = beta)
    (halpha : alpha_lam = lam * alpha + (1 - lam) * theta)
    (hbeta : beta_lam = lam * beta) :
    theta - alpha_lam = beta_lam := by
  linear_combination lam * hlens - halpha - hbeta

/-- Exact `MST` flux-ratio invariance: when individual magnifications rescale via
    `λ² μ_{λ,i} = μ_i` (`i = 1, 2`) with `λ ≠ 0`, the cross-multiplied flux ratio
    `μ_{λ,1} μ_2 = μ_{λ,2} μ_1` is strictly invariant. -/
theorem mst_flux_ratio_invariance {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {lam mu1 mu2 mu1_lam mu2_lam : R}
    (hlam : lam ≠ 0)
    (hm1 : lam ^ 2 * mu1_lam = mu1)
    (hm2 : lam ^ 2 * mu2_lam = mu2) :
    mu1_lam * mu2 = mu2_lam * mu1 := by
  have hcl : lam ^ 2 * (mu1_lam * mu2 - mu2_lam * mu1) = 0 := by
    linear_combination mu2 * hm1 - mu1 * hm2
  have hlam2 : (0 : R) < lam ^ 2 := sq_pos_of_ne_zero hlam
  rcases mul_eq_zero.mp hcl with h0 | h1
  · linarith
  · linarith

/-- Exact `MST` time-delay and `H_0` degeneracy (`TDCOSMO`):
    when time delays rescale as `Δt_λ = λ Δt` while `H_0 * D_{Δt} = c_cosmo`
    and `H_{0,λ} * D_{Δt,λ} = c_cosmo` with `λ D_{Δt,λ} = D_{Δt}`, the inferred
    Hubble constant rescales identically as `H_{0,λ} = λ H_0`. -/
theorem mst_h0_degeneracy {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {lam H0 H0_lam D_dt D_dt_lam c_cosmo : R}
    (hD : 0 < D_dt_lam)
    (hcos : H0 * D_dt = c_cosmo)
    (hcos_lam : H0_lam * D_dt_lam = c_cosmo)
    (hD_scale : lam * D_dt_lam = D_dt) :
    H0_lam = lam * H0 := by
  have hcl : D_dt_lam * (H0_lam - lam * H0) = 0 := by
    linear_combination hcos_lam - hcos - H0 * hD_scale
  rcases mul_eq_zero.mp hcl with h0 | h1
  · linarith
  · linarith

/-! ### Section 4: Achromatic GR Lensing vs Chromatic `∇P_Q` Differential Delay Bound -/

/-- Exact GR lensing achromaticity equivalence: for distinct wavelength-squared bands
    `s_opt < s_rad`, `L_eff > 0`, `c > 0`, and chromatic delay
    `c Δt(s) = c Δt_GR + s L_eff ΔA_QP`, radio-vs-optical time-delay equality
    `Δt_rad = Δt_opt` holds if and only if `ΔA_QP = 0`. -/
theorem lensing_achromatic_gr_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c dt_gr dt_opt dt_rad s_opt s_rad L_eff dA_qp : R}
    (hc : 0 < c) (hL : 0 < L_eff) (hs : s_opt < s_rad)
    (hopt : c * dt_opt = c * dt_gr + s_opt * L_eff * dA_qp)
    (hrad : c * dt_rad = c * dt_gr + s_rad * L_eff * dA_qp) :
    dt_rad = dt_opt ↔ dA_qp = 0 := by
  have hdiff : c * (dt_rad - dt_opt) = (s_rad - s_opt) * L_eff * dA_qp := by
    linear_combination hrad - hopt
  have hcoeff : (0 : R) < (s_rad - s_opt) * L_eff := mul_pos (by linarith) hL
  constructor
  · intro heq
    rw [heq, sub_self, mul_zero] at hdiff
    rcases mul_eq_zero.mp hdiff.symm with h0 | h1
    · linarith
    · exact h1
  · intro hA
    rw [hA, mul_zero] at hdiff
    rcases mul_eq_zero.mp hdiff with h0 | h1
    · linarith
    · linarith

/-- Cleared multi-band chromatic `∇P_Q` differential delay bound transfer:
    any observational two-sided radio-vs-optical delay bound
    `-δt_max ≤ Δt_rad - Δt_opt ≤ δt_max` directly bounds the path-integrated
    quantum-pressure difference `-(c δt_max) ≤ (s_rad - s_opt) L_eff ΔA_QP ≤ c δt_max`. -/
theorem lensing_chromatic_delay_bound_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c dt_gr dt_opt dt_rad s_opt s_rad L_eff dA_qp dt_max : R}
    (hc : 0 < c)
    (hopt : c * dt_opt = c * dt_gr + s_opt * L_eff * dA_qp)
    (hrad : c * dt_rad = c * dt_gr + s_rad * L_eff * dA_qp)
    (hlo : -dt_max ≤ dt_rad - dt_opt)
    (hhi : dt_rad - dt_opt ≤ dt_max) :
    -(c * dt_max) ≤ (s_rad - s_opt) * L_eff * dA_qp ∧
    (s_rad - s_opt) * L_eff * dA_qp ≤ c * dt_max := by
  have hdiff : (s_rad - s_opt) * L_eff * dA_qp = c * (dt_rad - dt_opt) := by
    linear_combination hopt - hrad
  rw [hdiff]
  constructor
  · have h := mul_le_mul_of_nonneg_left hlo (le_of_lt hc)
    linarith
  · exact mul_le_mul_of_nonneg_left hhi (le_of_lt hc)

/-! ### Section 5: Bundled Stage-`T2` Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting point-mass lens Viète/magnification
    sum rules, `MST` image invariance, and achromatic/chromatic delay scaling
    (zero global instances). -/
structure GravitationalLensingTDCOSMOBridge (R : Type*) [CommRing R] where
  theta : R
  alpha : R
  beta : R
  lam : R
  alpha_lam : R
  beta_lam : R
  h_lens : theta - alpha = beta
  h_alpha_mst : alpha_lam = lam * alpha + (1 - lam) * theta
  h_beta_mst : beta_lam = lam * beta
  c_light : R
  dt_gr : R
  dt_opt : R
  dt_rad : R
  s_opt : R
  s_rad : R
  L_eff : R
  dA_qp : R
  h_opt : c_light * dt_opt = c_light * dt_gr + s_opt * L_eff * dA_qp
  h_rad : c_light * dt_rad = c_light * dt_gr + s_rad * L_eff * dA_qp

/-- Derived bundled consequence: every `GravitationalLensingTDCOSMOBridge` simultaneously
    preserves image positions under `MST` and satisfies the exact multi-band chromatic
    delay difference identity. -/
theorem GravitationalLensingTDCOSMOBridge.mst_and_chromatic_diff
    {R : Type*} [CommRing R] (B : GravitationalLensingTDCOSMOBridge R) :
    B.theta - B.alpha_lam = B.beta_lam ∧
    B.c_light * (B.dt_rad - B.dt_opt) = (B.s_rad - B.s_opt) * B.L_eff * B.dA_qp :=
  ⟨mst_image_position_invariance B.h_lens B.h_alpha_mst B.h_beta_mst,
   by linear_combination B.h_rad - B.h_opt⟩

/-- Concrete non-vacuous `ℤ` model realizing `GravitationalLensingTDCOSMOBridge ℤ`
    at Einstein–Hilbert achromatic GR (`dA_qp = 0`, `λ = 1`). -/
def gravitationalLensingTDCOSMO_int_model : GravitationalLensingTDCOSMOBridge ℤ where
  theta := 2
  alpha := 1
  beta := 1
  lam := 1
  alpha_lam := 1
  beta_lam := 1
  h_lens := by norm_num
  h_alpha_mst := by norm_num
  h_beta_mst := by norm_num
  c_light := 1
  dt_gr := 10
  dt_opt := 10
  dt_rad := 10
  s_opt := 1
  s_rad := 100
  L_eff := 1
  dA_qp := 0
  h_opt := by norm_num
  h_rad := by norm_num

end QOU.Gravity.GravitationalLensingAndTDCOSMOBridge
