import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Quasar Many-Multiplet (VLT/ESPRESSO) & Molecular H2 / CH3OH Coupled QOU q-Variation Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` /
`[LinearOrder R] [IsStrictOrderedRing R]` (`0` global instances) proving:

1. **§1 Exact Many-Multiplet `q_i`-Sensitivity Inversion:**
   - Cleared 2-line elimination of cosmological redshift `(1 + z)` from
     `(1 + z) ω̃_i = ω_{i,0} + q_i x`,
   - Exact zero-point & common-redshift cancellation in differential velocity shifts
     `δ_2 - δ_1 = (γ_2 - γ_1) δ_α`,
   - Exact 3-line linear-wavelength-stretch cancellation (combining anchor `Mg II`,
     positive shifter `Fe II λ2382`, and negative shifter `Fe II λ1608`),
   - Strict lever-arm amplification for opposite-sign shifters (`q_- < 0 < q_+`).
2. **§2 Exact QOU Coupled `Δμ/μ` vs. `Δα/α` Ratio Lock (`R_QOU = κ_μ / κ_α`):**
   - Parameter-free cleared ratio lock `κ_α δ_μ = κ_μ δ_α` linking molecular `H2`/`CH3OH`/`NH3`
     shifts directly to optical `Fe II`/`Mg II` fine-structure shifts,
   - Strict same-sign lock (`δ_α * δ_μ > 0` for `u_q ≠ 0` when `κ_α < 0, κ_μ < 0`),
   - Strict `3×` magnitude dominance (`9 δ_α² < δ_μ²` whenever `3(-κ_α) < -κ_μ`),
   - Cleared molecular bound-tightening theorem on `|Δq / q_0|`.
3. **§3 Zero-Global-Instance Tier-2 Quarantine Premise Structures:**
   - Explicit observational boundary containers for `Murphy et al. (2022 A&A)` VLT/ESPRESSO
     `HE 0515-4414`, `Webb et al. (2011)` / `King et al. (2012)` archival dipole controversy vs.
     `Molaro et al. (2013)` / `Evans et al. (2014)` UVES Large Programme, `Ubachs et al. (2016 RMP)`
     `H2` (`z = 2.0–4.2`), and `Bagdonaite et al. (2013)` / `Kanekar et al. (2015)` `CH3OH`/`NH3`.
-/

namespace QOU.StandardModel.QuasarManyMultipletH2CoupledQVariationBridge

/-! ### §1. Exact Many-Multiplet `q_i`-Sensitivity Inversion -/

/-- **Theorem 1 (Cleared 2-Line Many-Multiplet Redshift Elimination):**
From the relativistic wavenumber shift `(1 + z) ω̃_i = ω_{i,0} + q_i x` (`x = (α/α₀)² - 1`)
for two transitions `i = 1, 2`, eliminating `(1 + z)` yields the exact cleared identity
`(ω̃₂ q₁ - ω̃₁ q₂) x = ω̃₁ ω₂₀ - ω̃₂ ω₁₀`. -/
theorem many_multiplet_two_line_exact_inversion
    {R : Type*} [CommRing R]
    {zp1 w1_obs w2_obs w1_0 w2_0 q1 q2 x : R}
    (h1 : zp1 * w1_obs = w1_0 + q1 * x)
    (h2 : zp1 * w2_obs = w2_0 + q2 * x) :
    (w2_obs * q1 - w1_obs * q2) * x = w1_obs * w2_0 - w2_obs * w1_0 := by
  linear_combination -w2_obs * h1 + w1_obs * h2

/-- **Theorem 2 (Common Redshift & Velocity Zero-Point Cancellation):**
In differential velocity/redshift form `δ_i = z_0 + v_cal + γ_i δ_α`, both the
cosmological redshift `z_0` and any common spectrograph zero-point drift `v_cal`
cancel identically out of `δ_2 - δ_1`. -/
theorem many_multiplet_zero_point_cancellation
    {R : Type*} [CommRing R]
    {z0 v_cal g1 g2 da d1 d2 : R}
    (h1 : d1 = z0 + v_cal + g1 * da)
    (h2 : d2 = z0 + v_cal + g2 * da) :
    d2 - d1 = (g2 - g1) * da := by
  linear_combination h2 - h1

/-- **Theorem 3 (3-Line Linear Wavelength-Stretch Cancellation):**
For a 3-line Many-Multiplet triad `(λ₁, λ₂, λ₃)` (e.g., `Fe II λ1608`, `Fe II λ2382`,
`Mg II λ2796`) subject to BOTH a constant zero-point offset `v₀` AND a linear
spectrograph wavelength-scale distortion `s * λ_i`, the exact Wronskian linear
combination eliminates both `v₀` and `s` identically. -/
theorem many_multiplet_three_line_linear_stretch_cancellation
    {R : Type*} [CommRing R]
    {v0 s da l1 l2 l3 g1 g2 g3 d1 d2 d3 : R}
    (h1 : d1 = v0 + s * l1 + g1 * da)
    (h2 : d2 = v0 + s * l2 + g2 * da)
    (h3 : d3 = v0 + s * l3 + g3 * da) :
    (l2 - l3) * d1 + (l3 - l1) * d2 + (l1 - l2) * d3 =
      ((l2 - l3) * g1 + (l3 - l1) * g2 + (l1 - l2) * g3) * da := by
  linear_combination (l2 - l3) * h1 + (l3 - l1) * h2 + (l1 - l2) * h3

/-- **Theorem 4 (Opposite-Sign Shifter Lever-Arm Amplification):**
Pairing a negative shifter (`Fe II λ1608`, `q₋ < 0`) with a positive shifter
(`Fe II λ2382`, `q₊ > 0`) at positive rest wavenumbers `ω₊ > 0`, `ω₋ > 0` strictly
amplifies the cleared sensitivity lever `q₊ ω₋ - q₋ ω₊` above `q₊ ω₋ > 0`. -/
theorem many_multiplet_opposite_sign_shifter_amplification
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q_neg q_pos w_neg w_pos : R}
    (hqn : q_neg < 0) (hqp : 0 < q_pos) (hwn : 0 < w_neg) (hwp : 0 < w_pos) :
    0 < q_pos * w_neg ∧ q_pos * w_neg < q_pos * w_neg - q_neg * w_pos := by
  have h1 : 0 < q_pos * w_neg := mul_pos hqp hwn
  have h2 : 0 < (-q_neg) * w_pos := mul_pos (by linarith) hwp
  exact ⟨h1, by linarith⟩

/-! ### §2. Exact QOU Coupled `Δμ/μ` vs. `Δα/α` Ratio Lock -/

/-- **Theorem 5 (Parameter-Free QOU Coupled `Δμ/μ` vs. `Δα/α` Ratio Lock):**
From `δ_α = κ_α u_q` and `δ_μ = κ_μ u_q`, the quantum-deformation shift `u_q = Δq/q₀`
eliminates identically to yield the zero-parameter lock `κ_α δ_μ = κ_μ δ_α`. -/
theorem qou_coupled_mu_alpha_ratio_lock
    {R : Type*} [CommRing R]
    {ka kmu uq da dmu : R}
    (ha : da = ka * uq) (hmu : dmu = kmu * uq) :
    ka * dmu = kmu * da := by
  linear_combination ka * hmu - kmu * ha

/-- **Theorem 6 (QOU Strict Same-Sign Lock for `Δα/α` and `Δμ/μ`):**
Because both QOU elasticities are strictly negative (`κ_α < 0` and `κ_μ < 0`),
any non-zero variation `u_q ≠ 0` drives `Δα/α` and `Δμ/μ` with strictly the SAME
sign (`δ_α * δ_μ > 0`), cleanly separating QOU from `α`-only (`δ_μ = 0`) and
opposite-sign GUT/dilaton (`R < 0`) scenarios. -/
theorem qou_coupled_same_sign_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ka kmu uq da dmu : R}
    (hka : ka < 0) (hkmu : kmu < 0) (huq : uq ≠ 0)
    (ha : da = ka * uq) (hmu : dmu = kmu * uq) :
    0 < da * dmu := by
  have hprod : 0 < (-ka) * (-kmu) := mul_pos (by linarith) (by linarith)
  have hu2 : 0 < uq * uq := mul_self_pos.mpr huq
  have heq : da * dmu = ((-ka) * (-kmu)) * (uq * uq) := by
    rw [ha, hmu]
    ring
  rw [heq]
  exact mul_pos hprod hu2

/-- **Theorem 7 (QOU `3×` Molecular Magnitude Dominance `9 δ_α² < δ_μ²`):**
Whenever `κ_α < 0` and `3 (-κ_α) < -κ_μ` (as holds in QOU with `|κ_μ/κ_α| ≈ 3.0727 > 3`),
any non-zero `u_q ≠ 0` produces strictly larger fractional proton-to-electron mass
variation than fine-structure variation: `9 δ_α² < δ_μ²`. -/
theorem qou_mu_magnitude_dominance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ka kmu uq da dmu : R}
    (hka : ka < 0) (hdom : 3 * (-ka) < -kmu) (huq : uq ≠ 0)
    (ha : da = ka * uq) (hmu : dmu = kmu * uq) :
    9 * da ^ 2 < dmu ^ 2 := by
  have hpos1 : 0 < -kmu - 3 * (-ka) := by linarith
  have hpos2 : 0 < -kmu + 3 * (-ka) := by linarith
  have hkdiff : 0 < (-kmu) ^ 2 - 9 * (-ka) ^ 2 := by
    have hfac : (-kmu) ^ 2 - 9 * (-ka) ^ 2 = (-kmu - 3 * (-ka)) * (-kmu + 3 * (-ka)) := by ring
    rw [hfac]
    exact mul_pos hpos1 hpos2
  have hu2 : 0 < uq ^ 2 := by
    have : 0 < uq * uq := mul_self_pos.mpr huq
    simpa [sq] using this
  have hmul : 0 < ((-kmu) ^ 2 - 9 * (-ka) ^ 2) * uq ^ 2 := mul_pos hkdiff hu2
  have heq : dmu ^ 2 - 9 * da ^ 2 = ((-kmu) ^ 2 - 9 * (-ka) ^ 2) * uq ^ 2 := by
    rw [ha, hmu]
    ring
  linarith

/-- **Theorem 8 (Cleared Molecular Tightening of the `|Δq / q₀|` Stability Bound):**
Given positive `|Δq/q₀|` bounds `u_α`, `u_μ` derived from `(-κ_α) u_α = B_α` and
`(-κ_μ) u_μ = B_μ` with `κ_α < 0`, `κ_μ < 0`, the molecular bound is strictly
tighter (`u_μ < u_α`) if and only if `(-κ_α) B_μ < (-κ_μ) B_α`. -/
theorem qou_coupled_bound_tightening_from_mu
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {ka kmu Ba Bmu ua umu : R}
    (hka : ka < 0) (hkmu : kmu < 0)
    (hua : (-ka) * ua = Ba) (humu : (-kmu) * umu = Bmu) :
    umu < ua ↔ (-ka) * Bmu < (-kmu) * Ba := by
  have hpos : 0 < (-ka) * (-kmu) := mul_pos (by linarith) (by linarith)
  constructor
  · intro hlt
    have hmul : ((-ka) * (-kmu)) * umu < ((-ka) * (-kmu)) * ua :=
      mul_lt_mul_of_pos_left hlt hpos
    have h1 : ((-ka) * (-kmu)) * umu = (-ka) * Bmu := by
      rw [← humu]
      ring
    have h2 : ((-ka) * (-kmu)) * ua = (-kmu) * Ba := by
      rw [← hua]
      ring
    linarith
  · intro hlt
    have h1 : ((-ka) * (-kmu)) * umu = (-ka) * Bmu := by
      rw [← humu]
      ring
    have h2 : ((-ka) * (-kmu)) * ua = (-kmu) * Ba := by
      rw [← hua]
      ring
    have hmul : ((-ka) * (-kmu)) * umu < ((-ka) * (-kmu)) * ua := by linarith
    exact lt_of_mul_lt_mul_left hmul (le_of_lt hpos)

/-! ### §3. Zero-Global-Instance Tier-2 Quarantine Premise Structures -/

/-- Tier-2 observational boundary for Murphy et al. (2022, A&A 658, A123) VLT/ESPRESSO
`HE 0515-4414` (`z = 1.1508`, laser frequency comb, `R = 145,000`). -/
structure EspressoHE0515BoundaryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  z_abs : R
  da_central : R
  sigma_tot : R
  hsigma_pos : 0 < sigma_tot

/-- Tier-2 observational boundary for the archival VLT/Keck spatial dipole controversy
(`Webb et al. 2011 PRL`; `King et al. 2012 MNRAS`) vs. distortion-mitigated UVES Large
Programme (`Molaro et al. 2013 A&A`; `Evans et al. 2014 MNRAS`). -/
structure WebbDipoleVsUvesLPBoundaryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  archival_dipole_amp : R
  uves_lp_mean : R
  uves_lp_sigma : R
  hsigma_pos : 0 < uves_lp_sigma

/-- Tier-2 observational boundary for molecular `H2` (`Ubachs et al. 2016 RMP`, `z = 2.0–4.2`)
and radio `CH3OH` / `NH3` (`Bagdonaite et al. 2013 Science`; `Kanekar et al. 2015 MNRASL`,
`z = 0.88582`). -/
structure MolecularMuQuasarBoundaryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  z_h2_max : R
  bound_h2_3sigma : R
  z_methanol : R
  bound_methanol_2sigma : R
  hh2_pos : 0 < bound_h2_3sigma
  hmeth_pos : 0 < bound_methanol_2sigma

/-- **Theorem 9 (Capstone Quasar Many-Multiplet + Molecular `H2`/`CH3OH` Coupled Bridge):**
Combining exact Many-Multiplet redshift cancellation, QOU's parameter-free `κ_α δ_μ = κ_μ δ_α`
lock, and explicit Tier-2 quasar observational boundaries yields a strictly unified bound on
`|Δq / q₀|` where molecular `CH3OH` / `H2` probes tighten optical `Δα/α` constraints whenever
`(-κ_α) B_μ < (-κ_μ) B_α`. -/
theorem quasar_many_multiplet_h2_coupled_q_variation_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (esp : EspressoHE0515BoundaryPremise R)
    (_dip : WebbDipoleVsUvesLPBoundaryPremise R)
    (mol : MolecularMuQuasarBoundaryPremise R)
    {ka kmu uq da dmu ua umu : R}
    (hka : ka < 0) (hkmu : kmu < 0) (hdom : 3 * (-ka) < -kmu)
    (ha : da = ka * uq) (hmu : dmu = kmu * uq)
    (hua : (-ka) * ua = esp.sigma_tot)
    (humu : (-kmu) * umu = mol.bound_methanol_2sigma)
    (htight : (-ka) * mol.bound_methanol_2sigma < (-kmu) * esp.sigma_tot) :
    (ka * dmu = kmu * da) ∧
    (umu < ua) ∧
    (uq ≠ 0 → 0 < da * dmu ∧ 9 * da ^ 2 < dmu ^ 2) := by
  refine ⟨qou_coupled_mu_alpha_ratio_lock ha hmu,
          (qou_coupled_bound_tightening_from_mu hka hkmu hua humu).mpr htight, ?_⟩
  intro huq
  exact ⟨qou_coupled_same_sign_lock hka hkmu huq ha hmu,
         qou_mu_magnitude_dominance hka hdom huq ha hmu⟩

end QOU.StandardModel.QuasarManyMultipletH2CoupledQVariationBridge
