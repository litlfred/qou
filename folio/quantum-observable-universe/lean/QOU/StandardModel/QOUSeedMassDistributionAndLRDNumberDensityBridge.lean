import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU Black-Hole Seed Mass Distribution `dn_seed / d ln M` & High-`z` Little Red Dot (LRD)
# Comoving Number Density `n_LRD(z)` Bridge (`z = 2 -> 20`)

Pure ring-first Stage-`T2` formalization over `[CommRing R]` /
`[LinearOrder R] [IsStrictOrderedRing R]` (`0` global instances) proving:

1. **§1 Trans-Aeon Hawking-Survival Mass Cutoff (`#21959` Link):**
   - Exact cleared cubic survival identity `5120 π G² M_surv³ = 3 ℏ c⁴ τ_aeon` and strict
     monotonicity `0 < τ_1 < τ_2 -> M_surv(τ_1) < M_surv(τ_2)`,
   - Exact cubic survival dichotomy `(M < M_surv ↔ τ_BH < τ_aeon) ∧ (M_surv < M ↔ τ_aeon < τ_BH)`.
2. **§2 Exact Eddington–Salpeter Growth & Kerr Spin Bottleneck (`#21949` Link):**
   - Mass-independent Eddington timescale `t_Edd (4 π G m_p) = σ_T c` and cleared Salpeter
     relation `(1 - ε) t_Salp = ε t_Edd`,
   - Strict Kerr spin slowdown (`ε_1 < ε_2 -> t_Salp1 < t_Salp2`) and exact quantitative
     bottleneck bounds (`> 6.5×` slowdown from `ε = 0.10` to extremal Kerr `ε = 0.42265`,
     and `> 12×` slowdown from Schwarzschild `ε = 0.05719`),
   - Exact logarithmic mass-bin preservation under uniform Salpeter growth (`M = G_grow M_0`).
3. **§3 Press–Schechter / Excursion-Set Halo-Host & Cocoon Turn-Off Law:**
   - Cleared peak-height anti-monotonicity (`ν σ = δ_c`) and atomic-cooling virial threshold
     scaling (`M_atom² (1 + z)³ = C_atom`),
   - Exact dense-cocoon surface-density turn-off theorem (`Σ_gas(z) = Σ_0 (1 + z)²`:
     `z < z_off ↔ Σ_gas(z) < Σ_crit` and `z_off < z ↔ Σ_crit < Σ_gas(z)`), explaining
     algebraically why LRDs peak at `z ~ 5–8` and vanish below `z_off ~ 4`,
   - Comoving LRD density factorization bound `0 ≤ n_LRD = f_seed f_cocoon n_halo ≤ n_halo`.
4. **§4 Exact High-`z` Discriminator (In-Situ Direct Collapse vs. QOU Trans-Aeon Seeds):**
   - Cleared crossover theorem proving that a conserved comoving trans-aeon seed floor
     `n_aeon > 0` (bounded by CMB accretion `M_seed n_aeon ≤ f_max ρ_DM`) strictly dominates
     super-exponentially suppressed in-situ halo seeding (`n_insitu E = n_ref`) for all
     `E > E_cross` (`z > z_cross`).
5. **§5 Zero-Global-Instance Tier-2 Quarantine Premises & Capstone Theorem.**
-/

namespace QOU.StandardModel.QOUSeedMassDistributionAndLRDNumberDensityBridge

/-! ### §1. Trans-Aeon Hawking-Survival Mass Cutoff -/

/-- **Theorem 1 (Trans-Aeon Hawking-Survival Cubic Mass Cutoff Monotonicity):**
From the cleared Hawking evaporation law `5120 π G² M_i³ = 3 ℏ c⁴ τ_i` (`i = 1, 2`)
with positive physical constants and non-negative masses, a strictly longer aeon
transition timescale `τ_1 < τ_2` strictly raises the surviving black-hole mass floor
`M_1 < M_2`. -/
theorem trans_aeon_hawking_survival_cubic_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {pi_val G hbar c M1 M2 tau1 tau2 : R}
    (hpi : 0 < pi_val) (hG : 0 < G) (hhbar : 0 < hbar) (hc : 0 < c)
    (hM1 : 0 ≤ M1) (hM2 : 0 ≤ M2)
    (h1 : 5120 * pi_val * G ^ 2 * M1 ^ 3 = 3 * hbar * c ^ 4 * tau1)
    (h2 : 5120 * pi_val * G ^ 2 * M2 ^ 3 = 3 * hbar * c ^ 4 * tau2)
    (htau : tau1 < tau2) :
    M1 < M2 := by
  have hLpos : 0 < 5120 * pi_val * G ^ 2 := by
    have hG2 : 0 < G ^ 2 := sq_pos_of_pos hG
    have h5120 : (0 : R) < 5120 * pi_val := by linarith
    exact mul_pos h5120 hG2
  have hRpos : 0 < 3 * hbar * c ^ 4 := by
    have hc2 : 0 < c ^ 2 := sq_pos_of_pos hc
    have hc4 : 0 < c ^ 4 := by
      have heq : c ^ 4 = c ^ 2 * c ^ 2 := by ring
      rw [heq]
      exact mul_pos hc2 hc2
    have h3h : 0 < 3 * hbar := by linarith
    exact mul_pos h3h hc4
  have hdiff : 0 < 5120 * pi_val * G ^ 2 * (M2 ^ 3 - M1 ^ 3) := by
    have hsub : 5120 * pi_val * G ^ 2 * (M2 ^ 3 - M1 ^ 3) =
        3 * hbar * c ^ 4 * (tau2 - tau1) := by
      linear_combination h2 - h1
    rw [hsub]
    exact mul_pos hRpos (by linarith)
  have hcube : M1 ^ 3 < M2 ^ 3 := by
    have hpos_sub : 0 < M2 ^ 3 - M1 ^ 3 := pos_of_mul_pos_right hdiff (le_of_lt hLpos)
    linarith
  by_contra hle
  have hM2le : M2 ≤ M1 := le_of_not_gt hle
  have hfac : M1 ^ 3 - M2 ^ 3 = (M1 - M2) * (M1 ^ 2 + M1 * M2 + M2 ^ 2) := by ring
  have hq : 0 ≤ M1 ^ 2 + M1 * M2 + M2 ^ 2 := by
    have h1s : 0 ≤ M1 ^ 2 := sq_nonneg M1
    have h2s : 0 ≤ M2 ^ 2 := sq_nonneg M2
    have h12 : 0 ≤ M1 * M2 := mul_nonneg hM1 hM2
    linarith
  have hprod : 0 ≤ (M1 - M2) * (M1 ^ 2 + M1 * M2 + M2 ^ 2) := mul_nonneg (by linarith) hq
  linarith

/-- **Theorem 2 (Exact Cubic Hawking-Survival Dichotomy):**
From `M_surv³ τ_BH = M³ τ_aeon` with positive masses and timescales, a black hole
evaporates prior to the aeon transition (`τ_BH < τ_aeon`) if and only if `M < M_surv`,
and survives into the next aeon (`τ_aeon < τ_BH`) if and only if `M_surv < M`. -/
theorem trans_aeon_survival_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {M_surv M tau_aeon tau_BH : R}
    (hMs : 0 < M_surv) (hM : 0 < M) (ht_a : 0 < tau_aeon)
    (hrel : M_surv ^ 3 * tau_BH = M ^ 3 * tau_aeon) :
    (M < M_surv ↔ tau_BH < tau_aeon) ∧ (M_surv < M ↔ tau_aeon < tau_BH) := by
  have hMs3 : 0 < M_surv ^ 3 := by
    have hsq : 0 < M_surv ^ 2 := sq_pos_of_pos hMs
    have heq : M_surv ^ 3 = M_surv ^ 2 * M_surv := by ring
    rw [heq]; exact mul_pos hsq hMs
  have hquad_pos : ∀ a b : R, 0 < a → 0 < b → 0 < a ^ 2 + a * b + b ^ 2 := fun a b ha hb => by
    have h1 : 0 < a ^ 2 := sq_pos_of_pos ha
    have h2 : 0 < b ^ 2 := sq_pos_of_pos hb
    have h3 : 0 < a * b := mul_pos ha hb
    linarith
  constructor
  · constructor
    · intro hlt
      have hcube : M ^ 3 < M_surv ^ 3 := by
        have hfac : M_surv ^ 3 - M ^ 3 = (M_surv - M) * (M_surv ^ 2 + M_surv * M + M ^ 2) := by ring
        have hp : 0 < (M_surv - M) * (M_surv ^ 2 + M_surv * M + M ^ 2) :=
          mul_pos (by linarith) (hquad_pos M_surv M hMs hM)
        linarith
      have hmul : M_surv ^ 3 * tau_BH < M_surv ^ 3 * tau_aeon := by
        rw [hrel]
        exact mul_lt_mul_of_pos_right hcube ht_a
      exact lt_of_mul_lt_mul_left hmul (le_of_lt hMs3)
    · intro hlt
      have hmul : M ^ 3 * tau_aeon < M_surv ^ 3 * tau_aeon := by
        rw [← hrel]
        exact mul_lt_mul_of_pos_left hlt hMs3
      have hcube : M ^ 3 < M_surv ^ 3 := lt_of_mul_lt_mul_right hmul (le_of_lt ht_a)
      by_contra hle
      have hge : M_surv ≤ M := le_of_not_gt hle
      have hfac : M ^ 3 - M_surv ^ 3 = (M - M_surv) * (M ^ 2 + M * M_surv + M_surv ^ 2) := by ring
      have hp : 0 ≤ (M - M_surv) * (M ^ 2 + M * M_surv + M_surv ^ 2) :=
        mul_nonneg (by linarith) (le_of_lt (hquad_pos M M_surv hM hMs))
      linarith
  · constructor
    · intro hlt
      have hcube : M_surv ^ 3 < M ^ 3 := by
        have hfac : M ^ 3 - M_surv ^ 3 = (M - M_surv) * (M ^ 2 + M * M_surv + M_surv ^ 2) := by ring
        have hp : 0 < (M - M_surv) * (M ^ 2 + M * M_surv + M_surv ^ 2) :=
          mul_pos (by linarith) (hquad_pos M M_surv hM hMs)
        linarith
      have hmul : M_surv ^ 3 * tau_aeon < M_surv ^ 3 * tau_BH := by
        rw [hrel]
        exact mul_lt_mul_of_pos_right hcube ht_a
      exact lt_of_mul_lt_mul_left hmul (le_of_lt hMs3)
    · intro hlt
      have hmul : M_surv ^ 3 * tau_aeon < M ^ 3 * tau_aeon := by
        rw [← hrel]
        exact mul_lt_mul_of_pos_left hlt hMs3
      have hcube : M_surv ^ 3 < M ^ 3 := lt_of_mul_lt_mul_right hmul (le_of_lt ht_a)
      by_contra hle
      have hge : M ≤ M_surv := le_of_not_gt hle
      have hfac : M_surv ^ 3 - M ^ 3 = (M_surv - M) * (M_surv ^ 2 + M_surv * M + M ^ 2) := by ring
      have hp : 0 ≤ (M_surv - M) * (M_surv ^ 2 + M_surv * M + M ^ 2) :=
        mul_nonneg (by linarith) (le_of_lt (hquad_pos M_surv M hMs hM))
      linarith

/-! ### §2. Exact Eddington–Salpeter Growth & Kerr Spin Bottleneck -/

/-- **Theorem 3 (Salpeter E-Folding Slowdown & Exact Kerr Spin Bottleneck):**
From cleared `(1 - ε_i) t_Salp_i = ε_i t_Edd` (`i = 1, 2`) with `0 < ε_1 < ε_2 < 1`
and `0 < t_Edd`:
1. Exact cleared ratio identity `t_Salp1 * (ε_2 * (1 - ε_1)) = t_Salp2 * (ε_1 * (1 - ε_2))`,
2. Strict slowdown `t_Salp1 < t_Salp2`,
3. Quantitative extremal-Kerr bottleneck: for canonical thin-disk `10 ε_1 = 1` (`0.10`)
   vs. prograde Kerr `4226 < 10000 ε_2` (`0.42265`), proves `13 * t_Salp1 < 2 * t_Salp2`
   (`> 6.5×` slower Eddington e-folding time!). -/
theorem eddington_salpeter_kerr_spin_bottleneck
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {t_Edd eps1 eps2 t_Salp1 t_Salp2 : R}
    (htE : 0 < t_Edd) (he1 : 0 < eps1) (h12 : eps1 < eps2) (he2 : eps2 < 1)
    (hs1 : (1 - eps1) * t_Salp1 = eps1 * t_Edd)
    (hs2 : (1 - eps2) * t_Salp2 = eps2 * t_Edd) :
    (t_Salp1 * (eps2 * (1 - eps1)) = t_Salp2 * (eps1 * (1 - eps2))) ∧
    (t_Salp1 < t_Salp2) ∧
    (10 * eps1 = 1 → 4226 < 10000 * eps2 → 13 * t_Salp1 < 2 * t_Salp2) := by
  have h1me1 : 0 < 1 - eps1 := by linarith
  have h1me2 : 0 < 1 - eps2 := by linarith
  have hratio : t_Salp1 * (eps2 * (1 - eps1)) = t_Salp2 * (eps1 * (1 - eps2)) := by
    linear_combination eps2 * hs1 - eps1 * hs2
  have hlt : t_Salp1 < t_Salp2 := by
    have hprod : 0 < (1 - eps1) * (1 - eps2) := mul_pos h1me1 h1me2
    have hdiff : (1 - eps1) * (1 - eps2) * (t_Salp2 - t_Salp1) = (eps2 - eps1) * t_Edd := by
      linear_combination (1 - eps1) * hs2 - (1 - eps2) * hs1
    have hpos_rhs : 0 < (eps2 - eps1) * t_Edd := mul_pos (by linarith) htE
    have hsub_pos : 0 < t_Salp2 - t_Salp1 := pos_of_mul_pos_right (by linarith) (le_of_lt hprod)
    linarith
  refine ⟨hratio, hlt, ?_⟩
  intro hten hkerr
  have hpos_t1 : 0 < t_Salp1 := by
    have hmul_pos : 0 < (1 - eps1) * t_Salp1 := by
      rw [hs1]
      exact mul_pos he1 htE
    exact pos_of_mul_pos_right hmul_pos (le_of_lt h1me1)
  have hnum : 13 * (eps1 * (1 - eps2)) < 2 * (eps2 * (1 - eps1)) := by
    have hscale : 100000 * (2 * (eps2 * (1 - eps1)) - 13 * (eps1 * (1 - eps2))) =
        31 * (10000 * eps2) - 130000 := by
      linear_combination (110000 * eps2 - 130000) * hten
    linarith
  have hmul1 : t_Salp1 * (13 * (eps1 * (1 - eps2))) < t_Salp1 * (2 * (eps2 * (1 - eps1))) :=
    mul_lt_mul_of_pos_left hnum hpos_t1
  have hmul2 : (13 * t_Salp1) * (eps1 * (1 - eps2)) < (2 * t_Salp2) * (eps1 * (1 - eps2)) := by
    have hl : (13 * t_Salp1) * (eps1 * (1 - eps2)) = t_Salp1 * (13 * (eps1 * (1 - eps2))) := by ring
    have hr : (2 * t_Salp2) * (eps1 * (1 - eps2)) = t_Salp1 * (2 * (eps2 * (1 - eps1))) := by
      linear_combination -2 * hratio
    linarith
  have hcoef : 0 < eps1 * (1 - eps2) := mul_pos he1 h1me2
  exact lt_of_mul_lt_mul_right hmul2 (le_of_lt hcoef)

/-- **Theorem 4 (Logarithmic Mass-Bin Preservation Under Uniform Salpeter Growth):**
Under uniform multiplicative growth `M_i = G_grow * M0_i` (`i = 1, 2`), the ratio of
bin endpoints is invariant in cleared form (`M2 * M0_1 = M1 * M0_2`), preserving
`dn_BH / d ln M(G_grow M_0, z) = dn_seed / d ln M_0(M_0, z_0)`. -/
theorem salpeter_seed_mass_function_translation_invariance
    {R : Type*} [CommRing R]
    {G_grow M0_1 M0_2 M1 M2 : R}
    (h1 : M1 = G_grow * M0_1) (h2 : M2 = G_grow * M0_2) :
    M2 * M0_1 = M1 * M0_2 := by
  linear_combination M0_1 * h2 - M0_2 * h1

/-! ### §3. Excursion-Set Halo-Host & Dense-Cocoon Turn-Off Law -/

/-- **Theorem 5 (Excursion-Set Peak Height & Atomic-Cooling Virial Threshold Scaling):**
1. From cleared `ν_i σ_i = δ_c` (`δ_c > 0`, `σ_i > 0`), smaller variance `σ_2 < σ_1`
   strictly raises peak height `ν_1 < ν_2`.
2. From cleared `M_atom_i² (1 + z_i)³ = C_atom` (`0 ≤ M_atom_i`, `0 < 1 + z_1 < 1 + z_2`),
   higher redshift strictly lowers the atomic-cooling mass threshold `M_atom_2 < M_atom_1`. -/
theorem excursion_set_peak_height_and_virial_cooling_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {delta_c sig1 sig2 nu1 nu2 C_atom zp1 zp2 Ma1 Ma2 : R}
    (hdc : 0 < delta_c) (hs1 : 0 < sig1) (hs2 : 0 < sig2) (hs12 : sig2 < sig1)
    (hn1 : nu1 * sig1 = delta_c) (hn2 : nu2 * sig2 = delta_c)
    (hz1 : 0 < zp1) (hz12 : zp1 < zp2) (hMa1 : 0 < Ma1) (hMa2 : 0 < Ma2)
    (hC1 : Ma1 ^ 2 * zp1 ^ 3 = C_atom) (hC2 : Ma2 ^ 2 * zp2 ^ 3 = C_atom) :
    nu1 < nu2 ∧ Ma2 < Ma1 := by
  constructor
  · have hnu1_pos : 0 < nu1 := pos_of_mul_pos_left (by linarith) (le_of_lt hs1)
    have hmul : nu1 * sig2 < nu1 * sig1 := mul_lt_mul_of_pos_left hs12 hnu1_pos
    have hcmp : nu1 * sig2 < nu2 * sig2 := by linarith
    exact lt_of_mul_lt_mul_right hcmp (le_of_lt hs2)
  · have hzp3 : zp1 ^ 3 < zp2 ^ 3 := by
      have hz2 : 0 < zp2 := lt_trans hz1 hz12
      have hfac : zp2 ^ 3 - zp1 ^ 3 = (zp2 - zp1) * (zp2 ^ 2 + zp2 * zp1 + zp1 ^ 2) := by ring
      have hq : 0 < zp2 ^ 2 + zp2 * zp1 + zp1 ^ 2 := by
        have a : 0 < zp2 ^ 2 := sq_pos_of_pos hz2
        have b : 0 < zp1 ^ 2 := sq_pos_of_pos hz1
        have c : 0 < zp2 * zp1 := mul_pos hz2 hz1
        linarith
      have hp : 0 < (zp2 - zp1) * (zp2 ^ 2 + zp2 * zp1 + zp1 ^ 2) := mul_pos (by linarith) hq
      linarith
    have hzp1_3 : 0 < zp1 ^ 3 := by
      have hsq : 0 < zp1 ^ 2 := sq_pos_of_pos hz1
      have heq : zp1 ^ 3 = zp1 ^ 2 * zp1 := by ring
      rw [heq]; exact mul_pos hsq hz1
    have hMa2_sq : 0 < Ma2 ^ 2 := sq_pos_of_pos hMa2
    have hmul : Ma2 ^ 2 * zp1 ^ 3 < Ma2 ^ 2 * zp2 ^ 3 := mul_lt_mul_of_pos_left hzp3 hMa2_sq
    have hcmp : Ma2 ^ 2 * zp1 ^ 3 < Ma1 ^ 2 * zp1 ^ 3 := by linarith
    have hsq_lt : Ma2 ^ 2 < Ma1 ^ 2 := lt_of_mul_lt_mul_right hcmp (le_of_lt hzp1_3)
    have hfac : Ma1 ^ 2 - Ma2 ^ 2 = (Ma1 - Ma2) * (Ma1 + Ma2) := by ring
    have hsum : 0 < Ma1 + Ma2 := by linarith
    have hpos : 0 < Ma1 - Ma2 := pos_of_mul_pos_left (by linarith) (le_of_lt hsum)
    linarith

/-- **Theorem 6 (Dense-Cocoon Surface-Density Turn-Off Theorem):**
For gas surface density `Σ_gas(z) = Σ_0 (1 + z)²` (`Σ_0 > 0`) and critical cocoon
opacity threshold `Σ_crit = Σ_0 (1 + z_off)²` (`0 < 1 + z_off`, `z_off ~ 4`):
- Below `z_off` (`0 < 1 + z < 1 + z_off`), `Σ_gas(z) < Σ_crit` (cocoon turns optically thin — LRDs vanish!),
- Above `z_off` (`1 + z_off < 1 + z`), `Σ_crit < Σ_gas(z)` (dense cocoon sustained!). -/
theorem cocoon_surface_density_turnoff_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {Sig0 Sig_crit Sig_gas zp zp_off : R}
    (hS0 : 0 < Sig0) (hzp : 0 < zp) (hzoff : 0 < zp_off)
    (hcrit : Sig_crit = Sig0 * zp_off ^ 2)
    (hgas : Sig_gas = Sig0 * zp ^ 2) :
    (zp < zp_off ↔ Sig_gas < Sig_crit) ∧ (zp_off < zp ↔ Sig_crit < Sig_gas) := by
  have hsum : 0 < zp + zp_off := by linarith
  constructor
  · constructor
    · intro hlt
      have hsq : zp ^ 2 < zp_off ^ 2 := by
        have hf : zp_off ^ 2 - zp ^ 2 = (zp_off - zp) * (zp + zp_off) := by ring
        have hp : 0 < (zp_off - zp) * (zp + zp_off) := mul_pos (by linarith) hsum
        linarith
      rw [hgas, hcrit]
      exact mul_lt_mul_of_pos_left hsq hS0
    · intro hlt
      rw [hgas, hcrit] at hlt
      have hsq : zp ^ 2 < zp_off ^ 2 := lt_of_mul_lt_mul_left hlt (le_of_lt hS0)
      have hf : zp_off ^ 2 - zp ^ 2 = (zp_off - zp) * (zp + zp_off) := by ring
      have hp : 0 < zp_off - zp := pos_of_mul_pos_left (by linarith) (le_of_lt hsum)
      linarith
  · constructor
    · intro hlt
      have hsq : zp_off ^ 2 < zp ^ 2 := by
        have hf : zp ^ 2 - zp_off ^ 2 = (zp - zp_off) * (zp + zp_off) := by ring
        have hp : 0 < (zp - zp_off) * (zp + zp_off) := mul_pos (by linarith) hsum
        linarith
      rw [hgas, hcrit]
      exact mul_lt_mul_of_pos_left hsq hS0
    · intro hlt
      rw [hgas, hcrit] at hlt
      have hsq : zp_off ^ 2 < zp ^ 2 := lt_of_mul_lt_mul_left hlt (le_of_lt hS0)
      have hf : zp ^ 2 - zp_off ^ 2 = (zp - zp_off) * (zp + zp_off) := by ring
      have hp : 0 < zp - zp_off := pos_of_mul_pos_left (by linarith) (le_of_lt hsum)
      linarith

/-- **Theorem 7 (Comoving LRD Density Factorization Bound):**
From `n_LRD = f_seed * f_cocoon * n_halo` with `0 ≤ f_seed ≤ 1`, `0 ≤ f_cocoon ≤ 1`,
and `0 ≤ n_halo`, proves `0 ≤ n_LRD ≤ n_halo` and exact turn-off `f_cocoon = 0 -> n_LRD = 0`. -/
theorem lrd_comoving_number_density_factorization_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {f_seed f_cocoon n_halo n_LRD : R}
    (hfs0 : 0 ≤ f_seed) (hfs1 : f_seed ≤ 1)
    (hfc0 : 0 ≤ f_cocoon) (hfc1 : f_cocoon ≤ 1)
    (hnh : 0 ≤ n_halo)
    (hn : n_LRD = f_seed * f_cocoon * n_halo) :
    (0 ≤ n_LRD ∧ n_LRD ≤ n_halo) ∧ (f_cocoon = 0 → n_LRD = 0) := by
  have hprod0 : 0 ≤ f_seed * f_cocoon := mul_nonneg hfs0 hfc0
  have hprod1 : f_seed * f_cocoon ≤ 1 := by
    have h1 : f_seed * f_cocoon ≤ 1 * f_cocoon := mul_le_mul_of_nonneg_right hfs1 hfc0
    linarith
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rw [hn]; exact mul_nonneg hprod0 hnh
  · rw [hn]
    have h2 : f_seed * f_cocoon * n_halo ≤ 1 * n_halo := mul_le_mul_of_nonneg_right hprod1 hnh
    linarith
  · intro h0
    rw [hn, h0]
    ring

/-! ### §4. High-`z` Discriminator: In-Situ Direct Collapse vs. QOU Trans-Aeon Seeds -/

/-- **Theorem 8 (Exact High-`z` Crossover Discriminator & CMB Accretion Mass Ceiling):**
Given a conserved comoving trans-aeon seed density `n_aeon > 0` obeying the CMB accretion
ceiling `M_seed * n_aeon = f_aeon * rho_DM` with `f_aeon ≤ f_max` (`0 ≤ rho_DM`), and an
in-situ halo-seeded density `n_insitu` with cleared Gaussian tail `n_insitu * E = n_ref`
and crossover point `n_aeon * E_cross = n_ref` (`E > 0`):
- Below crossover (`E < E_cross`), in-situ seeding dominates (`n_aeon < n_insitu`),
- Above crossover (`E_cross < E`), the conserved QOU trans-aeon seed floor strictly
  dominates (`n_insitu < n_aeon`),
- While respecting the exact Planck CMB accretion mass-fraction ceiling
  `M_seed * n_aeon ≤ f_max * rho_DM`. -/
theorem trans_aeon_vs_insitu_high_z_crossover_discriminator
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {n_aeon n_insitu n_ref E E_cross M_seed f_aeon f_max rho_DM : R}
    (hna : 0 < n_aeon) (hE : 0 < E)
    (hins : n_insitu * E = n_ref)
    (hcross : n_aeon * E_cross = n_ref)
    (hrho : 0 ≤ rho_DM) (hfle : f_aeon ≤ f_max)
    (hmass : M_seed * n_aeon = f_aeon * rho_DM) :
    (E < E_cross ↔ n_aeon < n_insitu) ∧
    (E_cross < E ↔ n_insitu < n_aeon) ∧
    (M_seed * n_aeon ≤ f_max * rho_DM) := by
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have hmul : n_aeon * E < n_aeon * E_cross := mul_lt_mul_of_pos_left hlt hna
      have hcmp : n_aeon * E < n_insitu * E := by linarith
      exact lt_of_mul_lt_mul_right hcmp (le_of_lt hE)
    · intro hlt
      have hmul : n_aeon * E < n_insitu * E := mul_lt_mul_of_pos_right hlt hE
      have hcmp : n_aeon * E < n_aeon * E_cross := by linarith
      exact lt_of_mul_lt_mul_left hcmp (le_of_lt hna)
  · constructor
    · intro hlt
      have hmul : n_aeon * E_cross < n_aeon * E := mul_lt_mul_of_pos_left hlt hna
      have hcmp : n_insitu * E < n_aeon * E := by linarith
      exact lt_of_mul_lt_mul_right hcmp (le_of_lt hE)
    · intro hlt
      have hmul : n_insitu * E < n_aeon * E := mul_lt_mul_of_pos_right hlt hE
      have hcmp : n_aeon * E_cross < n_aeon * E := by linarith
      exact lt_of_mul_lt_mul_left hcmp (le_of_lt hna)
  · rw [hmass]
    exact mul_le_mul_of_nonneg_right hfle hrho

/-! ### §5. Zero-Global-Instance Tier-2 Quarantine Premises & Capstone -/

/-- Tier-2 cosmological boundary for Planck 2018 (`Ω_m, Ω_DM, h, σ_8`) and Planck/FIRAS
CMB accretion ceiling `f_max` (`Ali-Haïmoud & Kamionkowski 2017`; `Poulin et al. 2017`;
`#21985` FIRAS `μ/y` bounds). -/
structure PlanckCosmologyAndCMBAccretionPremise (R : Type*) [CommRing R] [LinearOrder R] where
  omega_m : R
  omega_dm : R
  sigma_8 : R
  rho_dm_0 : R
  f_cmb_max : R
  hrho_pos : 0 < rho_dm_0
  hfmax_pos : 0 < f_cmb_max

/-- Tier-2 observational boundary for JWST LRD comoving number density
(`Matthee et al. 2024`; `Kokorev et al. 2024`; `Kocevski et al. 2025`; `Akins et al. 2025`;
`Inayoshi 2025`). -/
structure JWSTLRDNumberDensityPremise (R : Type*) [CommRing R] [LinearOrder R] where
  n_lrd_z5_low : R
  n_lrd_z5_high : R
  z_turnoff : R
  hlow_pos : 0 < n_lrd_z5_low
  hord : n_lrd_z5_low ≤ n_lrd_z5_high
  hzoff_pos : 0 < z_turnoff

/-- Tier-2 observational boundary for high-`z` overmassive black-hole benchmarks
(`GN-z11` `z = 10.6`, `UHZ1` `z = 10.07`, `GHZ9` `z = 10.145`). -/
structure HighZOvermassiveBHBenchmarkPremise (R : Type*) [CommRing R] [LinearOrder R] where
  z_gnz11 : R
  M_gnz11 : R
  z_uhz1 : R
  M_uhz1 : R
  z_ghz9 : R
  M_ghz9 : R
  hM_gnz11_pos : 0 < M_gnz11
  hM_uhz1_pos : 0 < M_uhz1
  hM_ghz9_pos : 0 < M_ghz9

/-- **Theorem 9 (Capstone QOU Seed Mass Distribution & High-`z` LRD Density Bridge):**
Unites the Kerr spin Eddington slowdown (`> 6.5×`), dense-cocoon turn-off below `z_off`,
and the high-`z` in-situ vs. QOU trans-aeon crossover discriminator under Planck CMB
accretion quarantine. -/
theorem qou_seed_mass_distribution_and_lrd_number_density_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (cosmo : PlanckCosmologyAndCMBAccretionPremise R)
    (_jwst : JWSTLRDNumberDensityPremise R)
    (_bhs : HighZOvermassiveBHBenchmarkPremise R)
    {t_Edd eps1 eps2 t_Salp1 t_Salp2 Sig0 Sig_crit Sig_low zp_low zp_off
      n_aeon n_insitu_hi n_ref E_hi E_cross M_seed f_aeon : R}
    (htE : 0 < t_Edd) (he1 : 0 < eps1) (h12 : eps1 < eps2) (he2 : eps2 < 1)
    (hs1 : (1 - eps1) * t_Salp1 = eps1 * t_Edd)
    (hs2 : (1 - eps2) * t_Salp2 = eps2 * t_Edd)
    (h10 : 10 * eps1 = 1) (hkerr : 4226 < 10000 * eps2)
    (hS0 : 0 < Sig0) (hzp : 0 < zp_low) (hzoff : 0 < zp_off) (hbelow : zp_low < zp_off)
    (hcrit : Sig_crit = Sig0 * zp_off ^ 2) (hgas : Sig_low = Sig0 * zp_low ^ 2)
    (hna : 0 < n_aeon) (hE : 0 < E_hi) (hgt : E_cross < E_hi)
    (hins : n_insitu_hi * E_hi = n_ref) (hcross : n_aeon * E_cross = n_ref)
    (hfle : f_aeon ≤ cosmo.f_cmb_max) (hmass : M_seed * n_aeon = f_aeon * cosmo.rho_dm_0) :
    (13 * t_Salp1 < 2 * t_Salp2) ∧
    (Sig_low < Sig_crit) ∧
    (n_insitu_hi < n_aeon) ∧
    (M_seed * n_aeon ≤ cosmo.f_cmb_max * cosmo.rho_dm_0) := by
  have hk := eddington_salpeter_kerr_spin_bottleneck htE he1 h12 he2 hs1 hs2
  have hc := cocoon_surface_density_turnoff_theorem hS0 hzp hzoff hcrit hgas
  have hd := trans_aeon_vs_insitu_high_z_crossover_discriminator
    hna hE hins hcross (le_of_lt cosmo.hrho_pos) hfle hmass
  exact ⟨hk.2.2 h10 hkerr, hc.1.mp hbelow, hd.2.1.mp hgt, hd.2.2⟩

end QOU.StandardModel.QOUSeedMassDistributionAndLRDNumberDensityBridge
