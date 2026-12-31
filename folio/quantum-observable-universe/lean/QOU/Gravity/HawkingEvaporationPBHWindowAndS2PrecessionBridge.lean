import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hawking Evaporation Cubic-Lifetime Law, Primordial Black-Hole Survival Threshold, and `GRAVITY 2020` `S2` Schwarzschild Pericenter Precession Bridge (Stage `T2`)

Pure Stage-`T2` algebraic formalization (over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]`, field-free, proof-complete,
zero global instances) uniting two fundamental black-hole regimes:

1. **Hawking Temperature–Mass Duality, Stefan–Boltzmann Power Law, & Cubic Lifetime (`Section 1`):**
   - Cleared Hawking temperature `8 π G M k_B T_H = ℏ c³` proving strict inverse-mass scaling
     `M₁ < M₂ → T_H(M₂) < T_H(M₁)`,
   - Exact horizon-area / temperature cancellation (`c⁴ A = 16 π G² M²` and `8 π G M k_B T_H = ℏ c³`)
     proving `256 π³ G² k_B⁴ M² (A T_H⁴) = ℏ⁴ c⁸` (`P_H ∝ A T_H⁴ ∝ M⁻²`),
   - Exact cubic Hawking evaporation lifetime law `M_*³ τ = M³ t₀` proving the strict
     primordial / trans-aeon black-hole survival dichotomy:
     `M < M_* ↔ τ < t₀` (evaporated) and `M_* < M ↔ t₀ < τ` (surviving),
   - Exact greybody degree-of-freedom acceleration (`SU(7)_dark` `6.3 GeV` threshold):
     `f_SM < f_SM + Δf_dark ⇒ τ_dark < τ_SM`.
2. **Universal Schwarzschild Pericenter Precession Law (`Section 2`):**
   - Cleared identity `c² a (1 - e²) Δφ = 6 π G M` uniting Mercury (`42.98″/cy`),
     Double Pulsar `PSR J0737-3039` (`16.90°/yr`), and Galactic Center `S2` (`12.1′/orbit`),
   - Exact compactness form `a (1 - e²) Δφ = 3 π r_s` (`r_s c² = 2 G M`, canceling `G` and `c`),
   - Strict eccentricity amplification `0 < 1 - e₁² < 1 - e₂² → Δφ₂ < Δφ₁`.
3. **Bundled Zero-Global-Instance Tier-2 Quarantine Bridge & Non-Vacuous `ℤ` Model (`Section 3`):**
   - Explicit quarantine premises: Page (1976) greybody factors `f(M)`, `SU(7)_dark` glueball
     threshold, `GRAVITY 2020` `S2` `f_SP = 1.10 ± 0.19`, `Fermi-LAT` / `EGB` / `HSC` / `OGLE`
     PBH bounds live strictly in the companion 120/85-dps witness, and `F26` (`G_N / M_Pl`)
     remains explicitly OPEN.

Note on Reeb clock / continuum bridge: this module certifies only exact Stage-`T2` cleared
polynomial and order identities; no empirical fitting or global instances are introduced.
-/

namespace QOU.Gravity.HawkingEvaporationPBHWindowAndS2PrecessionBridge

/-! ### Section 1: Hawking Temperature–Mass Duality, Power Law, & Cubic Lifetime -/

/-- Strict inverse-mass Hawking temperature scaling: from `8 π G Mᵢ k_B Tᵢ = ℏ c³`
    (`i = 1, 2`) with `0 < π, G, k_B, ℏ, c` and `0 < M₁ < M₂`, strictly `T₂ < T₁`. -/
theorem hawking_temperature_inverse_mass_mono {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {pi_val G k_B hbar c M1 M2 T1 T2 : R}
    (hpi : 0 < pi_val) (hG : 0 < G) (hkB : 0 < k_B) (hhbar : 0 < hbar) (hc : 0 < c)
    (hM1 : 0 < M1) (hMlt : M1 < M2)
    (hT1 : 8 * pi_val * G * M1 * k_B * T1 = hbar * c ^ 3)
    (hT2 : 8 * pi_val * G * M2 * k_B * T2 = hbar * c ^ 3) :
    T2 < T1 := by
  have hconst : (0 : R) < 8 * pi_val * G * k_B :=
    mul_pos (mul_pos (mul_pos (by norm_num) hpi) hG) hkB
  have hM2 : 0 < M2 := lt_trans hM1 hMlt
  have hT2_pos : 0 < T2 := by
    have hrhs : (0 : R) < hbar * c ^ 3 := mul_pos hhbar (pow_pos hc 3)
    have hcoeff : (0 : R) < 8 * pi_val * G * M2 * k_B := by
      have : 8 * pi_val * G * M2 * k_B = (8 * pi_val * G * k_B) * M2 := by ring
      rw [this]; exact mul_pos hconst hM2
    by_contra hle
    push Not at hle
    have hlhs : 8 * pi_val * G * M2 * k_B * T2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle
    linarith
  have hdiff : (8 * pi_val * G * k_B) * (M1 * (T1 - T2)) =
      (8 * pi_val * G * k_B) * ((M2 - M1) * T2) := by
    linear_combination hT1 - hT2
  have hrhs : (0 : R) < (8 * pi_val * G * k_B) * ((M2 - M1) * T2) :=
    mul_pos hconst (mul_pos (by linarith) hT2_pos)
  have hcoeff1 : (0 : R) < (8 * pi_val * G * k_B) * M1 := mul_pos hconst hM1
  by_contra hle
  push Not at hle
  have hlhs : (8 * pi_val * G * k_B) * (M1 * (T1 - T2)) ≤ 0 := by
    have : (8 * pi_val * G * k_B) * (M1 * (T1 - T2)) = ((8 * pi_val * G * k_B) * M1) * (T1 - T2) := by ring
    rw [this]
    exact mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff1) (by linarith)
  linarith

/-- Exact Hawking area–temperature Stefan–Boltzmann cancellation (`P_H ∝ A T_H⁴ ∝ M⁻²`):
    from `c⁴ A = 16 π G² M²` and `8 π G M k_B T_H = ℏ c³` (with `0 < π, G, M, c`),
    proves exact cleared `256 π³ G² k_B⁴ M² (A T_H⁴) = ℏ⁴ c⁸`. -/
theorem hawking_area_sb_power_law {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {pi_val G k_B hbar c M A T_H : R}
    (hpi : 0 < pi_val) (hG : 0 < G) (hM : 0 < M) (hc : 0 < c)
    (hA : c ^ 4 * A = 16 * pi_val * G ^ 2 * M ^ 2)
    (hT : 8 * pi_val * G * M * k_B * T_H = hbar * c ^ 3) :
    256 * pi_val ^ 3 * G ^ 2 * k_B ^ 4 * M ^ 2 * (A * T_H ^ 4) = hbar ^ 4 * c ^ 8 := by
  have hT4 : (8 * pi_val * G * M * k_B * T_H) ^ 4 = (hbar * c ^ 3) ^ 4 :=
    congrArg (· ^ 4) hT
  have hcl : 16 * pi_val * G ^ 2 * M ^ 2 * c ^ 4 *
      (256 * pi_val ^ 3 * G ^ 2 * k_B ^ 4 * M ^ 2 * (A * T_H ^ 4) - hbar ^ 4 * c ^ 8) = 0 := by
    linear_combination c ^ 4 * A * hT4 + hbar ^ 4 * c ^ 12 * hA
  have hpref : (0 : R) < 16 * pi_val * G ^ 2 * M ^ 2 * c ^ 4 :=
    mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hpi) (sq_pos_of_pos hG)) (sq_pos_of_pos hM))
      (pow_pos hc 4)
  rcases mul_eq_zero.mp hcl with h0 | h1
  · linarith
  · linarith

/-- Exact inverse-square Hawking luminosity ordering: from `M₁² P₁ = C_H` and `M₂² P₂ = C_H`
    with `0 < C_H` and `0 < M₁ < M₂`, strictly `P₂ < P₁`. -/
theorem hawking_power_inverse_sq_mono {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M1 M2 P1 P2 C_H : R}
    (hC : 0 < C_H) (hM1 : 0 < M1) (hMlt : M1 < M2)
    (hP1 : M1 ^ 2 * P1 = C_H) (hP2 : M2 ^ 2 * P2 = C_H) :
    P2 < P1 := by
  have hM2 : 0 < M2 := lt_trans hM1 hMlt
  have hM1_sq : (0 : R) < M1 ^ 2 := sq_pos_of_pos hM1
  have hM2_sq : (0 : R) < M2 ^ 2 := sq_pos_of_pos hM2
  have hP2_pos : 0 < P2 := by
    by_contra hle
    push Not at hle
    have hlhs : M2 ^ 2 * P2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hM2_sq) hle
    linarith
  have hsq_lt : M1 ^ 2 < M2 ^ 2 := by nlinarith
  have hdiff : M1 ^ 2 * (P1 - P2) = (M2 ^ 2 - M1 ^ 2) * P2 := by linear_combination hP1 - hP2
  have hrhs : (0 : R) < (M2 ^ 2 - M1 ^ 2) * P2 := mul_pos (by linarith) hP2_pos
  by_contra hle
  push Not at hle
  have hlhs : M1 ^ 2 * (P1 - P2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hM1_sq) (by linarith)
  linarith

/-- Exact cubic Hawking evaporation lifetime threshold dichotomy (`τ / t₀ = (M / M_*)³`):
    from `M_*³ τ = M³ t₀` (`0 < M, M_*, t₀`), a primordial / trans-aeon black hole
    has already evaporated today (`τ < t₀`) if and only if `M < M_*`, and survives
    today (`t₀ < τ`) if and only if `M_* < M`. -/
theorem hawking_cubic_lifetime_threshold_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {M M_star tau t0 : R}
    (hM : 0 < M) (hMs : 0 < M_star) (ht0 : 0 < t0)
    (hcubic : M_star ^ 3 * tau = M ^ 3 * t0) :
    (M < M_star ↔ tau < t0) ∧ (M_star < M ↔ t0 < tau) := by
  have hMs3 : (0 : R) < M_star ^ 3 := pow_pos hMs 3
  have hcube_fac : ∀ a b : R, a ^ 3 - b ^ 3 = (a - b) * (a ^ 2 + a * b + b ^ 2) := fun a b => by ring
  have hquad_pos : (0 : R) < M ^ 2 + M * M_star + M_star ^ 2 := by
    have h1 : (0 : R) < M ^ 2 := sq_pos_of_pos hM
    have h2 : (0 : R) < M * M_star := mul_pos hM hMs
    have h3 : (0 : R) < M_star ^ 2 := sq_pos_of_pos hMs
    linarith
  have hdiff : M_star ^ 3 * (tau - t0) = (M - M_star) * (M ^ 2 + M * M_star + M_star ^ 2) * t0 := by
    have hf := hcube_fac M M_star
    linear_combination hcubic - t0 * hf
  constructor
  · constructor
    · intro hlt
      have hrhs : (M - M_star) * (M ^ 2 + M * M_star + M_star ^ 2) * t0 < 0 :=
        mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by linarith) hquad_pos) ht0
      by_contra hge
      push Not at hge
      have hlhs : 0 ≤ M_star ^ 3 * (tau - t0) := mul_nonneg (le_of_lt hMs3) (by linarith)
      linarith
    · intro hlt
      have hlhs : M_star ^ 3 * (tau - t0) < 0 := mul_neg_of_pos_of_neg hMs3 (by linarith)
      by_contra hge
      push Not at hge
      have hrhs : 0 ≤ (M - M_star) * (M ^ 2 + M * M_star + M_star ^ 2) * t0 :=
        mul_nonneg (mul_nonneg (by linarith) (le_of_lt hquad_pos)) (le_of_lt ht0)
      linarith
  · constructor
    · intro hgt
      have hrhs : 0 < (M - M_star) * (M ^ 2 + M * M_star + M_star ^ 2) * t0 :=
        mul_pos (mul_pos (by linarith) hquad_pos) ht0
      by_contra hle
      push Not at hle
      have hlhs : M_star ^ 3 * (tau - t0) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMs3) (by linarith)
      linarith
    · intro hgt
      have hlhs : 0 < M_star ^ 3 * (tau - t0) := mul_pos hMs3 (by linarith)
      by_contra hle
      push Not at hle
      have hrhs : (M - M_star) * (M ^ 2 + M * M_star + M_star ^ 2) * t0 ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hquad_pos)) (le_of_lt ht0)
      linarith

/-- Greybody emission-degree acceleration (`SU(7)_dark` `6.3 GeV` threshold):
    adding positive dark degrees of freedom `Δf_dark > 0` to `f_SM > 0` strictly
    shortens the instantaneous evaporation lifetime (`τ_dark < τ_SM`). -/
theorem hawking_dark_dof_shortens_lifetime {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {f_SM df_dark tau_SM tau_dark C_tau : R}
    (hf : 0 < f_SM) (hdf : 0 < df_dark) (hC : 0 < C_tau)
    (hSM : f_SM * tau_SM = C_tau)
    (hdark : (f_SM + df_dark) * tau_dark = C_tau) :
    tau_dark < tau_SM := by
  have htd_pos : 0 < tau_dark := by
    by_contra hle
    push Not at hle
    have hlhs : (f_SM + df_dark) * tau_dark ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hdiff : f_SM * (tau_SM - tau_dark) = df_dark * tau_dark := by linear_combination hSM - hdark
  have hrhs : (0 : R) < df_dark * tau_dark := mul_pos hdf htd_pos
  by_contra hle
  push Not at hle
  have hlhs : f_SM * (tau_SM - tau_dark) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hf) (by linarith)
  linarith

/-! ### Section 2: Universal Schwarzschild Pericenter Precession Law -/

/-- Exact dimensionless compactness form of Schwarzschild pericenter precession:
    from `c² a (1 - e²) Δφ = 6 π G M` and Schwarzschild radius `c² r_s = 2 G M`
    (with `0 < c`), `G` and `c` cancel identically: `a (1 - e²) Δφ = 3 π r_s`. -/
theorem schwarzschild_pericenter_compactness_form {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c a e dphi pi_val G M r_s : R}
    (hc : 0 < c)
    (hadv : c ^ 2 * a * (1 - e ^ 2) * dphi = 6 * pi_val * G * M)
    (hrs : c ^ 2 * r_s = 2 * G * M) :
    a * (1 - e ^ 2) * dphi = 3 * pi_val * r_s := by
  have hcl : c ^ 2 * (a * (1 - e ^ 2) * dphi - 3 * pi_val * r_s) = 0 := by
    linear_combination hadv - 3 * pi_val * hrs
  have hc2 : (0 : R) < c ^ 2 := sq_pos_of_pos hc
  rcases mul_eq_zero.mp hcl with h0 | h1
  · linarith
  · linarith

/-- Exact eccentricity amplification of Schwarzschild pericenter precession:
    at fixed central mass `M` and semi-major axis `a`, higher orbital eccentricity
    (`0 < 1 - e₁² < 1 - e₂²`, i.e., `e₂² < e₁²`) strictly amplifies `Δφ` (`Δφ₂ < Δφ₁`). -/
theorem schwarzschild_pericenter_eccentricity_amplification {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c a e1 e2 dphi1 dphi2 pi_val G M : R}
    (hc : 0 < c) (ha : 0 < a) (hpi : 0 < pi_val) (hG : 0 < G) (hM : 0 < M)
    (h1_pos : 0 < 1 - e1 ^ 2) (he_lt : 1 - e1 ^ 2 < 1 - e2 ^ 2)
    (hadv1 : c ^ 2 * a * (1 - e1 ^ 2) * dphi1 = 6 * pi_val * G * M)
    (hadv2 : c ^ 2 * a * (1 - e2 ^ 2) * dphi2 = 6 * pi_val * G * M) :
    dphi2 < dphi1 := by
  have hc2a : (0 : R) < c ^ 2 * a := mul_pos (sq_pos_of_pos hc) ha
  have hrhs0 : (0 : R) < 6 * pi_val * G * M :=
    mul_pos (mul_pos (mul_pos (by norm_num) hpi) hG) hM
  have h2_pos : 0 < 1 - e2 ^ 2 := lt_trans h1_pos he_lt
  have hd2_pos : 0 < dphi2 := by
    by_contra hle
    push Not at hle
    have hlhs : c ^ 2 * a * (1 - e2 ^ 2) * dphi2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (le_of_lt hc2a) (le_of_lt h2_pos)) hle
    linarith
  have hdiff : c ^ 2 * a * (1 - e1 ^ 2) * (dphi1 - dphi2) =
      c ^ 2 * a * ((1 - e2 ^ 2) - (1 - e1 ^ 2)) * dphi2 := by
    linear_combination hadv1 - hadv2
  have hrhs : (0 : R) < c ^ 2 * a * ((1 - e2 ^ 2) - (1 - e1 ^ 2)) * dphi2 :=
    mul_pos (mul_pos hc2a (by linarith)) hd2_pos
  have hcoeff1 : (0 : R) < c ^ 2 * a * (1 - e1 ^ 2) := mul_pos hc2a h1_pos
  by_contra hle
  push Not at hle
  have hlhs : c ^ 2 * a * (1 - e1 ^ 2) * (dphi1 - dphi2) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff1) (by linarith)
  linarith

/-! ### Section 3: Bundled Zero-Global-Instance Tier-2 Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting Hawking temperature, horizon area,
    cubic evaporation lifetime, and Schwarzschild pericenter precession
    (zero global instances; `F26` explicitly remains OPEN; empirical Page `f(M)`,
    `GRAVITY 2020 S2`, and `Fermi-LAT`/`HSC` PBH bounds are quarantined in the witness). -/
structure HawkingPBHS2Bridge (R : Type*) [CommRing R] where
  pi_val : R
  G : R
  k_B : R
  hbar : R
  c_light : R
  M : R
  M_star : R
  A : R
  T_H : R
  tau : R
  t0 : R
  h_area : c_light ^ 4 * A = 16 * pi_val * G ^ 2 * M ^ 2
  h_temp : 8 * pi_val * G * M * k_B * T_H = hbar * c_light ^ 3
  h_cubic : M_star ^ 3 * tau = M ^ 3 * t0
  a_orb : R
  e_orb : R
  dphi : R
  r_s : R
  h_rs : c_light ^ 2 * r_s = 2 * G * M
  h_adv : c_light ^ 2 * a_orb * (1 - e_orb ^ 2) * dphi = 6 * pi_val * G * M

/-- Derived bundled consequence: every `HawkingPBHS2Bridge` satisfies the cleared
    compactness identity `c² (a (1 - e²) Δφ - 3 π r_s) = 0`. -/
theorem HawkingPBHS2Bridge.compactness_cleared
    {R : Type*} [CommRing R] (B : HawkingPBHS2Bridge R) :
    B.c_light ^ 2 * (B.a_orb * (1 - B.e_orb ^ 2) * B.dphi - 3 * B.pi_val * B.r_s) = 0 := by
  linear_combination B.h_adv - 3 * B.pi_val * B.h_rs

/-- Concrete non-vacuous `ℤ` model realizing `HawkingPBHS2Bridge ℤ`. -/
def hawkingPBHS2_int_model : HawkingPBHS2Bridge ℤ where
  pi_val := 3
  G := 1
  k_B := 1
  hbar := 0
  c_light := 1
  M := 0
  M_star := 1
  A := 0
  T_H := 0
  tau := 0
  t0 := 1
  h_area := by norm_num
  h_temp := by norm_num
  h_cubic := by norm_num
  a_orb := 1
  e_orb := 0
  dphi := 0
  r_s := 0
  h_rs := by norm_num
  h_adv := by norm_num

end QOU.Gravity.HawkingEvaporationPBHWindowAndS2PrecessionBridge
