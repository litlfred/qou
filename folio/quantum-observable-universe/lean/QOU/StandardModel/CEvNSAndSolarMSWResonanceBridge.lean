import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Coherent Elastic Neutrino–Nucleus Scattering (CEvNS) and Solar MSW Resonance Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-27 zero-fit CEvNS nuclear weak charges, recoil kinematics, 2-flavor and 3-flavor
solar MSW matter-oscillation resonance, the LMA solar upturn theorem, and the common
Fermi-constant (`G_F`) lock between laboratory CEvNS and solar-core MSW matter potential.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge

section CEvNSWeakChargeAndKinematics

/-- **CEvNS Nuclear Weak Charge, Proton Suppression, and `N²` Target Hierarchy.**

With weak nuclear charge `Q_W(Z, N) = N - (1 - 4 s_W²) Z` (`0 < s_W² < 1/4`, `0 < Z ≤ N`),
proves:
1. Proton coupling is strictly suppressed: `0 < 1 - 4 s_W² < 1`,
2. Exact neutron bracket: `0 < 4 s_W² Z ≤ Q_W < N`,
3. Monotonicity in `s_W²`: higher `s_W²` strictly increases `Q_W` toward `N`,
4. Exact `Q_W²` (`≈ N²`) cross-section hierarchy across ordered targets (`40Ar < 72Ge < 127I < 132Xe < 133Cs`). -/
theorem cevns_weak_charge_proton_suppression_and_N2_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s_W2 s_W2_hi Z N Q_W Q_W_hi Q1 Q2 κ σ1 σ2 : R)
    (hs_pos : 0 < s_W2) (hs_lt : 4 * s_W2 < 1) (hs_inc : s_W2 < s_W2_hi)
    (hZ_pos : 0 < Z) (hZN : Z ≤ N)
    (hQ : Q_W = N - (1 - 4 * s_W2) * Z)
    (hQ_hi : Q_W_hi = N - (1 - 4 * s_W2_hi) * Z)
    (hQ1_pos : 0 < Q1) (hQ12 : Q1 < Q2)
    (hκ : 0 < κ) (hσ1 : σ1 = κ * Q1 ^ 2) (hσ2 : σ2 = κ * Q2 ^ 2) :
    0 < 1 - 4 * s_W2 ∧ 1 - 4 * s_W2 < 1 ∧
    0 < 4 * s_W2 * Z ∧ 4 * s_W2 * Z ≤ Q_W ∧ Q_W < N ∧
    Q_W < Q_W_hi ∧
    0 < σ1 ∧ σ1 < σ2 := by
  have hgp_pos : 0 < 1 - 4 * s_W2 := by linarith
  have hgp_lt1 : 1 - 4 * s_W2 < 1 := by linarith
  have h4sZ_pos : 0 < 4 * s_W2 * Z := mul_pos (mul_pos (by norm_num) hs_pos) hZ_pos
  have hQ_ge : 4 * s_W2 * Z ≤ Q_W := by
    have hdiff : Q_W - 4 * s_W2 * Z = N - Z := by rw [hQ]; ring
    linarith
  have hQ_ltN : Q_W < N := by
    have hprod : 0 < (1 - 4 * s_W2) * Z := mul_pos hgp_pos hZ_pos
    linarith
  have hQ_mono : Q_W < Q_W_hi := by
    have hdiff : Q_W_hi - Q_W = 4 * (s_W2_hi - s_W2) * Z := by rw [hQ_hi, hQ]; ring
    have hpos : 0 < 4 * (s_W2_hi - s_W2) * Z :=
      mul_pos (mul_pos (by norm_num) (by linarith)) hZ_pos
    linarith
  have hQ2_pos : 0 < Q2 := lt_trans hQ1_pos hQ12
  have hQ1sq_pos : 0 < Q1 ^ 2 := pow_pos hQ1_pos 2
  have hQsq_lt : Q1 ^ 2 < Q2 ^ 2 := by
    have hdiff : Q2 ^ 2 - Q1 ^ 2 = (Q2 - Q1) * (Q2 + Q1) := by ring
    have hpos : 0 < (Q2 - Q1) * (Q2 + Q1) := mul_pos (by linarith) (by linarith)
    linarith
  have hσ1_pos : 0 < σ1 := by rw [hσ1]; exact mul_pos hκ hQ1sq_pos
  have hσ_lt : σ1 < σ2 := by
    rw [hσ1, hσ2]
    exact mul_lt_mul_of_pos_left hQsq_lt hκ
  exact ⟨hgp_pos, hgp_lt1, h4sZ_pos, hQ_ge, hQ_ltN, hQ_mono, hσ1_pos, hσ_lt⟩

/-- **CEvNS Differential Recoil Kinematics and Spectrum Positivity.**

For neutrino energy `E > 0`, nuclear mass `M > 0`, maximum nuclear recoil kinetic energy
`(M + 2 * E) * T_max = 2 * E²`, and physical recoil `0 ≤ T ≤ T_max`, proves:
1. `0 < T_max < E`,
2. Exact heavy-nucleus recoil deficit `2 * E² - M * T_max = 2 * E * T_max > 0`,
3. Strict positivity of the CEvNS recoil factor `1 - M T / (2 E²)` (cleared: `0 < 2 * E² - M * T`)
   across the entire physical recoil domain `0 ≤ T ≤ T_max`. -/
theorem cevns_differential_recoil_kinematics_and_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E M T_max T : R)
    (hE : 0 < E) (hM : 0 < M)
    (hTmax : (M + 2 * E) * T_max = 2 * E ^ 2)
    (hT_ge : 0 ≤ T) (hT_le : T ≤ T_max) :
    0 < T_max ∧ T_max < E ∧
    2 * E ^ 2 - M * T_max = 2 * E * T_max ∧
    0 < 2 * E ^ 2 - M * T_max ∧
    0 < 2 * E ^ 2 - M * T := by
  have hden : 0 < M + 2 * E := by linarith
  have h2E2 : 0 < 2 * E ^ 2 := mul_pos (by norm_num) (pow_pos hE 2)
  have hTmax_pos : 0 < T_max := by
    by_contra hle
    push_neg at hle
    have hprod : (M + 2 * E) * T_max ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have hTmax_ltE : T_max < E := by
    have hME : 0 < M * E := mul_pos hM hE
    have hmul : (M + 2 * E) * T_max < (M + 2 * E) * E := by
      calc (M + 2 * E) * T_max = 2 * E ^ 2 := hTmax
        _ < M * E + 2 * E ^ 2 := by linarith
        _ = (M + 2 * E) * E := by ring
    by_contra hge
    push_neg at hge
    have hcontra : (M + 2 * E) * E ≤ (M + 2 * E) * T_max :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hden)
    linarith
  have hdeficit : 2 * E ^ 2 - M * T_max = 2 * E * T_max := by
    linear_combination -hTmax
  have hdef_pos : 0 < 2 * E ^ 2 - M * T_max := by
    rw [hdeficit]
    exact mul_pos (mul_pos (by norm_num) hE) hTmax_pos
  have hspec_pos : 0 < 2 * E ^ 2 - M * T := by
    have hMT : M * T ≤ M * T_max := mul_le_mul_of_nonneg_left hT_le (le_of_lt hM)
    linarith
  have _ : 0 ≤ T := hT_ge
  exact ⟨hTmax_pos, hTmax_ltE, hdeficit, hdef_pos, hspec_pos⟩

end CEvNSWeakChargeAndKinematics

section SolarMSWResonance

/-- **2-Flavor MSW Resonance Minimum and Maximal-Mixing Theorem.**

For vacuum splitting `Δ > 0`, mixing `(c2θ, s2θ)` with `s2θ > 0` and `c2θ² + s2θ² = 1`,
matter potential `A`, effective squared splitting `Δ_m2 = (Δ * c2θ - A)² + (Δ * s2θ)²`,
and cleared effective mixing `Δ_m2 * sin2_2θm = (Δ * s2θ)²`, proves:
1. Strict avoided level crossing: `0 < (Δ * s2θ)² ≤ Δ_m2`,
2. Exact resonance minimum characterization: `Δ_m2 = (Δ * s2θ)² ↔ A = Δ * c2θ`,
3. Bounded effective mixing `0 < sin2_2θm ≤ 1`,
4. Exact maximal mixing at resonance: `sin2_2θm = 1 ↔ A = Δ * c2θ`. -/
theorem msw_effective_mixing_resonance_minimum_and_maximal_mixing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Δ c2θ s2θ A Δ_m2 sin2_2θm : R)
    (hΔ : 0 < Δ) (hs2θ : 0 < s2θ)
    (hΔm2 : Δ_m2 = (Δ * c2θ - A) ^ 2 + (Δ * s2θ) ^ 2)
    (hmix : Δ_m2 * sin2_2θm = (Δ * s2θ) ^ 2) :
    0 < (Δ * s2θ) ^ 2 ∧
    (Δ * s2θ) ^ 2 ≤ Δ_m2 ∧
    0 < Δ_m2 ∧
    (Δ_m2 = (Δ * s2θ) ^ 2 ↔ A = Δ * c2θ) ∧
    0 < sin2_2θm ∧ sin2_2θm ≤ 1 ∧
    (sin2_2θm = 1 ↔ A = Δ * c2θ) := by
  have hDs : 0 < Δ * s2θ := mul_pos hΔ hs2θ
  have hDs2 : 0 < (Δ * s2θ) ^ 2 := pow_pos hDs 2
  have hsq_nonneg : 0 ≤ (Δ * c2θ - A) ^ 2 := sq_nonneg (Δ * c2θ - A)
  have hmin : (Δ * s2θ) ^ 2 ≤ Δ_m2 := by linarith
  have hΔm2_pos : 0 < Δ_m2 := lt_of_lt_of_le hDs2 hmin
  have hres_iff : Δ_m2 = (Δ * s2θ) ^ 2 ↔ A = Δ * c2θ := by
    constructor
    · intro heq
      have hsq0 : (Δ * c2θ - A) ^ 2 = 0 := by linarith
      have hdiff0 : Δ * c2θ - A = 0 := sq_eq_zero_iff.mp hsq0
      linarith
    · intro hA
      rw [hΔm2, hA]
      ring
  have hmix_pos : 0 < sin2_2θm := by
    by_contra hle
    push_neg at hle
    have hprod : Δ_m2 * sin2_2θm ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hΔm2_pos) hle
    linarith
  have hmix_le1 : sin2_2θm ≤ 1 := by
    by_contra hgt
    push_neg at hgt
    have hmul : Δ_m2 * 1 < Δ_m2 * sin2_2θm := mul_lt_mul_of_pos_left hgt hΔm2_pos
    linarith
  have hmax_iff : sin2_2θm = 1 ↔ A = Δ * c2θ := by
    constructor
    · intro h1
      have heq : Δ_m2 = (Δ * s2θ) ^ 2 := by
        calc Δ_m2 = Δ_m2 * 1 := by ring
          _ = Δ_m2 * sin2_2θm := by rw [h1]
          _ = (Δ * s2θ) ^ 2 := hmix
      exact hres_iff.mp heq
    · intro hA
      have heq : Δ_m2 = (Δ * s2θ) ^ 2 := hres_iff.mpr hA
      have hmul : Δ_m2 * sin2_2θm = Δ_m2 * 1 := by
        calc Δ_m2 * sin2_2θm = (Δ * s2θ) ^ 2 := hmix
          _ = Δ_m2 := heq.symm
          _ = Δ_m2 * 1 := by ring
      exact mul_left_cancel₀ (ne_of_gt hΔm2_pos) hmul
  exact ⟨hDs2, hmin, hΔm2_pos, hres_iff, hmix_pos, hmix_le1, hmax_iff⟩

/-- **Exact Solar LMA Adiabatic Upturn Theorem.**

For LMA solar angle `s12_2 = sin²θ₁₂` satisfying `0 < s12_2 < 1/2` (`c12_2 = 1 - s12_2`),
with vacuum survival `P_vac = c12_2² + s12_2²`, high-density adiabatic survival
`P_msw = s12_2`, and `sin2_2θ = 4 * s12_2 * c12_2`, proves:
1. Exact identity `2 * P_vac = 2 - sin2_2θ` (`P_vac = 1 - (1/2) sin²(2θ₁₂)`),
2. Exact Parke adiabatic endpoints: `2 * P_Parke = 1 + (c12_2 - s12_2) * c2θm` equals
   `2 * P_vac` at `c2θm = c12_2 - s12_2` (vacuum) and `2 * P_msw` at `c2θm = -1` (solar core),
3. Exact strict **LMA Solar Upturn Ordering**: `0 < P_msw < 1/2 < P_vac < 1` (cleared:
   `2 * P_msw < 1 < 2 * P_vac`),
4. Exact upturn gap `P_vac - P_msw = (1 - 2 * s12_2) * (1 - s12_2) > 0`. -/
theorem msw_solar_adiabatic_lma_upturn_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s12_2 c12_2 sin2_2θ P_vac P_msw : R)
    (hs_pos : 0 < s12_2) (hs_lt_half : 2 * s12_2 < 1)
    (hsum : s12_2 + c12_2 = 1)
    (hsin2 : sin2_2θ = 4 * s12_2 * c12_2)
    (hPvac : P_vac = c12_2 ^ 2 + s12_2 ^ 2)
    (hPmsw : P_msw = s12_2) :
    2 * P_vac = 2 - sin2_2θ ∧
    1 + (c12_2 - s12_2) * (c12_2 - s12_2) = 2 * P_vac ∧
    1 + (c12_2 - s12_2) * (-1) = 2 * P_msw ∧
    0 < P_msw ∧ 2 * P_msw < 1 ∧ 1 < 2 * P_vac ∧ P_vac < 1 ∧
    P_vac - P_msw = (1 - 2 * s12_2) * (1 - s12_2) ∧
    0 < P_vac - P_msw := by
  have hc_eq : c12_2 = 1 - s12_2 := by linarith
  have hc_pos : 0 < c12_2 := by linarith
  have h1m2s : 0 < 1 - 2 * s12_2 := by linarith
  have h2Pvac : 2 * P_vac = 2 - sin2_2θ := by
    rw [hPvac, hsin2, hc_eq]; ring
  have hParke_vac : 1 + (c12_2 - s12_2) * (c12_2 - s12_2) = 2 * P_vac := by
    rw [hPvac, hc_eq]; ring
  have hParke_msw : 1 + (c12_2 - s12_2) * (-1) = 2 * P_msw := by
    rw [hPmsw, hc_eq]; ring
  have hPmsw_pos : 0 < P_msw := by rw [hPmsw]; exact hs_pos
  have h2Pmsw_lt1 : 2 * P_msw < 1 := by rw [hPmsw]; exact hs_lt_half
  have h1_lt_2Pvac : 1 < 2 * P_vac := by
    have hdiff : 2 * P_vac - 1 = (1 - 2 * s12_2) ^ 2 := by rw [hPvac, hc_eq]; ring
    have hsq : 0 < (1 - 2 * s12_2) ^ 2 := pow_pos h1m2s 2
    linarith
  have hPvac_lt1 : P_vac < 1 := by
    have hsin2_pos : 0 < sin2_2θ := by
      rw [hsin2]
      exact mul_pos (mul_pos (by norm_num) hs_pos) hc_pos
    linarith
  have hgap : P_vac - P_msw = (1 - 2 * s12_2) * (1 - s12_2) := by
    rw [hPvac, hPmsw, hc_eq]; ring
  have hgap_pos : 0 < P_vac - P_msw := by
    rw [hgap]
    exact mul_pos h1m2s (by linarith)
  exact ⟨h2Pvac, hParke_vac, hParke_msw, hPmsw_pos, h2Pmsw_lt1, h1_lt_2Pvac, hPvac_lt1, hgap, hgap_pos⟩

/-- **Three-Flavor `θ₁₃` Suppression of Solar Survival Probability.**

For 3-flavor solar survival `P_3f = c13_2² * P_2f + s13_2²` (`s13_2 + c13_2 = 1`,
`0 < s13_2 < P_2f < 1`, `0 < c13_2`), proves exact deficit
`P_2f - P_3f = s13_2 * ((1 + c13_2) * P_2f - s13_2)` and strict bounds `0 < P_3f < P_2f < 1`. -/
theorem msw_three_flavor_theta13_correction_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s13_2 c13_2 P_2f P_3f : R)
    (hs13 : 0 < s13_2) (hc13 : 0 < c13_2) (hsum : s13_2 + c13_2 = 1)
    (hP_gt : s13_2 < P_2f) (hP_lt1 : P_2f < 1)
    (hP3 : P_3f = c13_2 ^ 2 * P_2f + s13_2 ^ 2) :
    P_2f - P_3f = s13_2 * ((1 + c13_2) * P_2f - s13_2) ∧
    0 < P_3f ∧ P_3f < P_2f := by
  have hc_eq : c13_2 = 1 - s13_2 := by linarith
  have hP_pos : 0 < P_2f := lt_trans hs13 hP_gt
  have hdef : P_2f - P_3f = s13_2 * ((1 + c13_2) * P_2f - s13_2) := by
    rw [hP3, hc_eq]; ring
  have hP3_pos : 0 < P_3f := by
    rw [hP3]
    have h1 : 0 < c13_2 ^ 2 * P_2f := mul_pos (pow_pos hc13 2) hP_pos
    have h2 : 0 < s13_2 ^ 2 := pow_pos hs13 2
    linarith
  have hP3_lt : P_3f < P_2f := by
    have hbr_pos : 0 < (1 + c13_2) * P_2f - s13_2 := by
      have h1 : P_2f < (1 + c13_2) * P_2f := by
        have hcP : 0 < c13_2 * P_2f := mul_pos hc13 hP_pos
        linarith
      linarith
    have hprod : 0 < s13_2 * ((1 + c13_2) * P_2f - s13_2) := mul_pos hs13 hbr_pos
    linarith
  have _ : P_2f < 1 := hP_lt1
  exact ⟨hdef, hP3_pos, hP3_lt⟩

/-- **Shared-`G_F` Lock Between Laboratory CEvNS and Solar-Core MSW Matter Potential.**

Eliminating the common Fermi constant `G_F` between the CEvNS zero-momentum cross section
`4 * pi * σ_0 = G_F² * Q_W² * E²` and the squared MSW charged-current matter potential
`V_CC² = 2 * G_F² * N_e²` yields the exact `G_F`-free cross-observable lock
`8 * pi * σ_0 * N_e² = V_CC² * Q_W² * E²` and strict positivity of both observables. -/
theorem cevns_coherent_to_msw_common_fermi_coupling_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi G_F Q_W E N_e σ_0 V_CC : R)
    (hpi : 0 < pi) (hGF : 0 < G_F) (hQ : 0 < Q_W) (hE : 0 < E) (hNe : 0 < N_e)
    (hσ : 4 * pi * σ_0 = G_F ^ 2 * Q_W ^ 2 * E ^ 2)
    (hV : V_CC ^ 2 = 2 * G_F ^ 2 * N_e ^ 2) :
    8 * pi * σ_0 * N_e ^ 2 = V_CC ^ 2 * Q_W ^ 2 * E ^ 2 ∧
    0 < σ_0 ∧ 0 < V_CC ^ 2 := by
  have hlock : 8 * pi * σ_0 * N_e ^ 2 = V_CC ^ 2 * Q_W ^ 2 * E ^ 2 := by
    calc 8 * pi * σ_0 * N_e ^ 2
        = 2 * N_e ^ 2 * (4 * pi * σ_0) := by ring
      _ = 2 * N_e ^ 2 * (G_F ^ 2 * Q_W ^ 2 * E ^ 2) := by rw [hσ]
      _ = (2 * G_F ^ 2 * N_e ^ 2) * Q_W ^ 2 * E ^ 2 := by ring
      _ = V_CC ^ 2 * Q_W ^ 2 * E ^ 2 := by rw [← hV]
  have hσ_pos : 0 < σ_0 := by
    have hrhs : 0 < G_F ^ 2 * Q_W ^ 2 * E ^ 2 :=
      mul_pos (mul_pos (pow_pos hGF 2) (pow_pos hQ 2)) (pow_pos hE 2)
    have h4pi : 0 < 4 * pi := mul_pos (by norm_num) hpi
    by_contra hle
    push_neg at hle
    have hprod : 4 * pi * σ_0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4pi) hle
    linarith
  have hV2_pos : 0 < V_CC ^ 2 := by
    rw [hV]
    exact mul_pos (mul_pos (by norm_num) (pow_pos hGF 2)) (pow_pos hNe 2)
  exact ⟨hlock, hσ_pos, hV2_pos⟩

end SolarMSWResonance

end QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge
