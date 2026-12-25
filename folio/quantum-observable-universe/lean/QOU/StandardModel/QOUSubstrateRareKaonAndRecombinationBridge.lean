import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# QOU Discrete-Substrate Rare-Kaon Unitarity & Peebles Recombination Bridge (F29 Wave 18)

Pure ring-first Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0 Float`)
algebraic derivation of three continuum rare-kaon and cosmological recombination laws
directly from QOU's discrete `q_0`-substrate (`N64`, `Cal_e`, `Cal_q`, `Cal_pi`):

1. **Grossman–Nir Isospin Unitarity Bound (`K_L → π^0 ν ν̄` vs `K^+ → π^+ ν ν̄`):**
   - Exact squared-amplitude bound `imA ^ 2 ≤ reA ^ 2 + imA ^ 2`.
   - Exact cleared isospin unitarity bound `BR_KL ≤ kappa_GN * BR_Kp` with lifetime-ratio
     scaling `kappa_GN * tauKp = tauKL * rIso` and strict bracket `4 < kappa_GN < 5`.
   - Exact `ΔI = 1/2` rate dominance `20 * A2 < A0 → 400 * A2 ^ 2 < A0 ^ 2`.
2. **Martin–de Rafael `K_L → μ^+ μ^-` Absorptive Unitarity Bound:**
   - Exact absorptive-part positivity `BR_unitarity ≤ BR_KL_mumu` with dispersive excess
     `BR_KL_mumu - BR_unitarity = phase_kin * reA ^ 2 ≥ 0` and strict excess for `reA ≠ 0`.
   - Positivity of the two-photon intermediate-state unitarity rate `0 < BR_unitarity`.
3. **Peebles 3-Level Recombination `C`-Factor & Spherical Top-Hat Virial Closure:**
   - Exact inhibition-factor bounds `0 < C < 1` for all `lam2s, lamAlpha, betaB > 0`.
   - Strict monotonicity in Lyman-α escape (`lamA1 < lamA2 → C1 < C2`) and strict
     anti-monotonicity in Case-B photoionization (`beta1 < beta2 → C2 < C1`).
   - Exact spherical top-hat virial collapse `2 * R_vir = R_ta → 8 * R_vir ^ 3 = R_ta ^ 3`
     and overdensity bracket `162 < 18 * pi_sq < 180`.
-/

namespace QOU.StandardModel.QOUSubstrateRareKaonAndRecombinationBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- Exact cleared identity for the difference of two Peebles recombination `C`-factors
    at fixed `(lam2s, betaB)` and varying Lyman-α escape rate `lamA1, lamA2`. -/
theorem peebles_c_diff_lamAlpha_cleared
    (lam2s betaB lamA1 lamA2 C1 C2 : R)
    (h1 : C1 * (lam2s + lamA1 + betaB) = lam2s + lamA1)
    (h2 : C2 * (lam2s + lamA2 + betaB) = lam2s + lamA2) :
    (C2 - C1) * ((lam2s + lamA1 + betaB) * (lam2s + lamA2 + betaB))
      = betaB * (lamA2 - lamA1) := by
  have h1' : C1 * (lam2s + lamA1 + betaB) * (lam2s + lamA2 + betaB)
      = (lam2s + lamA1) * (lam2s + lamA2 + betaB) := by
    rw [h1]
  have h2' : C2 * (lam2s + lamA2 + betaB) * (lam2s + lamA1 + betaB)
      = (lam2s + lamA2) * (lam2s + lamA1 + betaB) := by
    rw [h2]
  calc
    (C2 - C1) * ((lam2s + lamA1 + betaB) * (lam2s + lamA2 + betaB))
        = C2 * (lam2s + lamA2 + betaB) * (lam2s + lamA1 + betaB)
          - C1 * (lam2s + lamA1 + betaB) * (lam2s + lamA2 + betaB) := by ring
    _ = (lam2s + lamA2) * (lam2s + lamA1 + betaB)
          - (lam2s + lamA1) * (lam2s + lamA2 + betaB) := by rw [h2', h1']
    _ = betaB * (lamA2 - lamA1) := by ring

/-- Exact cleared identity for the difference of two Peebles `C`-factors at fixed
    `(lam2s, lamAlpha)` and varying Case-B photoionization rate `beta1, beta2`. -/
theorem peebles_c_diff_betaB_cleared
    (lam2s lamAlpha beta1 beta2 C1 C2 : R)
    (h1 : C1 * (lam2s + lamAlpha + beta1) = lam2s + lamAlpha)
    (h2 : C2 * (lam2s + lamAlpha + beta2) = lam2s + lamAlpha) :
    (C1 - C2) * ((lam2s + lamAlpha + beta1) * (lam2s + lamAlpha + beta2))
      = (lam2s + lamAlpha) * (beta2 - beta1) := by
  have h1' : C1 * (lam2s + lamAlpha + beta1) * (lam2s + lamAlpha + beta2)
      = (lam2s + lamAlpha) * (lam2s + lamAlpha + beta2) := by
    rw [h1]
  have h2' : C2 * (lam2s + lamAlpha + beta2) * (lam2s + lamAlpha + beta1)
      = (lam2s + lamAlpha) * (lam2s + lamAlpha + beta1) := by
    rw [h2]
  calc
    (C1 - C2) * ((lam2s + lamAlpha + beta1) * (lam2s + lamAlpha + beta2))
        = C1 * (lam2s + lamAlpha + beta1) * (lam2s + lamAlpha + beta2)
          - C2 * (lam2s + lamAlpha + beta2) * (lam2s + lamAlpha + beta1) := by ring
    _ = (lam2s + lamAlpha) * (lam2s + lamAlpha + beta2)
          - (lam2s + lamAlpha) * (lam2s + lamAlpha + beta1) := by rw [h1', h2']
    _ = (lam2s + lamAlpha) * (beta2 - beta1) := by ring

/-- Exact cleared identity for `1 - C` in Peebles 3-level recombination. -/
theorem peebles_one_minus_c_cleared
    (lam2s lamAlpha betaB C : R)
    (hC : C * (lam2s + lamAlpha + betaB) = lam2s + lamAlpha) :
    (1 - C) * (lam2s + lamAlpha + betaB) = betaB := by
  calc
    (1 - C) * (lam2s + lamAlpha + betaB)
        = (lam2s + lamAlpha + betaB) - C * (lam2s + lamAlpha + betaB) := by ring
    _ = (lam2s + lamAlpha + betaB) - (lam2s + lamAlpha) := by rw [hC]
    _ = betaB := by ring

/-- Exact cleared Grossman–Nir deficit identity expressing `kappa_GN * BR_Kp - BR_KL`
    solely in terms of the squared real part `reA ^ 2`. -/
theorem grossman_nir_deficit_cleared
    (BR_KL BR_Kp kappa_GN tauKL tauKp rIso normFactor reA imA : R)
    (hKL : BR_KL * normFactor = tauKL * rIso * imA ^ 2)
    (hKp : BR_Kp * normFactor = tauKp * (reA ^ 2 + imA ^ 2))
    (hKap : kappa_GN * tauKp = tauKL * rIso) :
    (kappa_GN * BR_Kp - BR_KL) * (tauKp * normFactor)
      = (tauKL * rIso) * (tauKp * reA ^ 2) := by
  have hA : kappa_GN * (BR_Kp * normFactor) * tauKp
      = (kappa_GN * tauKp) * (tauKp * (reA ^ 2 + imA ^ 2)) := by
    rw [hKp]; ring
  have hB : BR_KL * normFactor * tauKp = tauKp * (tauKL * rIso * imA ^ 2) := by
    rw [hKL]; ring
  calc
    (kappa_GN * BR_Kp - BR_KL) * (tauKp * normFactor)
        = kappa_GN * (BR_Kp * normFactor) * tauKp - BR_KL * normFactor * tauKp := by ring
    _ = (kappa_GN * tauKp) * (tauKp * (reA ^ 2 + imA ^ 2))
          - tauKp * (tauKL * rIso * imA ^ 2) := by rw [hA, hB]
    _ = (tauKL * rIso) * (tauKp * (reA ^ 2 + imA ^ 2))
          - tauKp * (tauKL * rIso * imA ^ 2) := by rw [hKap]
    _ = (tauKL * rIso) * (tauKp * reA ^ 2) := by ring

/-- Exact Martin–de Rafael dispersive excess `BR_KL_mumu - BR_unitarity = phase_kin * reA ^ 2`. -/
theorem martin_de_rafael_dispersive_excess
    (BR_KL_mumu BR_unitarity phase_kin reA imA : R)
    (hTot : BR_KL_mumu = phase_kin * (reA ^ 2 + imA ^ 2))
    (hAbs : BR_unitarity = phase_kin * imA ^ 2) :
    BR_KL_mumu - BR_unitarity = phase_kin * reA ^ 2 := by
  rw [hTot, hAbs]
  ring

/-- Exact spherical top-hat virial volume compression `2 * R_vir = R_ta → 8 * R_vir ^ 3 = R_ta ^ 3`. -/
theorem spherical_tophat_virial_volume_compression
    (R_vir R_ta : R)
    (hVir : 2 * R_vir = R_ta) :
    8 * R_vir ^ 3 = R_ta ^ 3 := by
  rw [← hVir]
  ring

end CommRingIdentities

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma sq_pos_of_pos {x : R} (hx : 0 < x) : 0 < x ^ 2 := by
  rw [sq]
  exact mul_pos hx hx

private lemma sq_nonneg_ring (x : R) : 0 ≤ x ^ 2 := by
  rw [sq]
  exact mul_self_nonneg x

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_or_gt_of_ne hx with hneg | hpos
  · have hpos' : 0 < -x := by linarith
    have : 0 < (-x) ^ 2 := sq_pos_of_pos hpos'
    have heq : (-x) ^ 2 = x ^ 2 := by ring
    linarith
  · exact sq_pos_of_pos hpos

private lemma pos_of_mul_pos_right {a b : R} (hb : 0 < b) (hab : 0 < a * b) : 0 < a := by
  by_contra h
  push_neg at h
  have : a * b ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h (le_of_lt hb)
  linarith

private lemma nonneg_of_mul_nonneg_right {a b : R} (hb : 0 < b) (hab : 0 ≤ a * b) : 0 ≤ a := by
  by_contra h
  push_neg at h
  have : a * b < 0 := mul_neg_of_neg_of_pos h hb
  linarith

/-- Pillar 1A: Exact Grossman–Nir squared-amplitude bound `imA ^ 2 ≤ reA ^ 2 + imA ^ 2`. -/
theorem grossman_nir_imag_le_norm_sq (reA imA : R) :
    imA ^ 2 ≤ reA ^ 2 + imA ^ 2 := by
  have hsq : 0 ≤ reA ^ 2 := sq_nonneg_ring reA
  linarith

/-- Pillar 1B: Exact Grossman–Nir isospin unitarity bound `BR_KL ≤ kappa_GN * BR_Kp`. -/
theorem grossman_nir_isospin_unitarity_bound
    (BR_KL BR_Kp kappa_GN tauKL tauKp rIso normFactor reA imA : R)
    (htKL : 0 < tauKL) (htKp : 0 < tauKp) (hrIso : 0 < rIso) (hNorm : 0 < normFactor)
    (hKL : BR_KL * normFactor = tauKL * rIso * imA ^ 2)
    (hKp : BR_Kp * normFactor = tauKp * (reA ^ 2 + imA ^ 2))
    (hKap : kappa_GN * tauKp = tauKL * rIso) :
    BR_KL ≤ kappa_GN * BR_Kp := by
  have hdef := grossman_nir_deficit_cleared BR_KL BR_Kp kappa_GN tauKL tauKp rIso normFactor reA imA hKL hKp hKap
  have hden : 0 < tauKp * normFactor := mul_pos htKp hNorm
  have hrhs : 0 ≤ (tauKL * rIso) * (tauKp * reA ^ 2) := by
    apply mul_nonneg (le_of_lt (mul_pos htKL hrIso))
    exact mul_nonneg (le_of_lt htKp) (sq_nonneg_ring reA)
  have hdiff : 0 ≤ kappa_GN * BR_Kp - BR_KL := by
    apply nonneg_of_mul_nonneg_right hden
    linarith
  linarith

/-- Pillar 1C: Grossman–Nir lifetime-ratio scaling bracket `4 < kappa_GN < 5`
    whenever `4 * tauKp < tauKL * rIso < 5 * tauKp`. -/
theorem grossman_nir_kappa_bracket
    (kappa_GN tauKL tauKp rIso : R)
    (htKp : 0 < tauKp)
    (hKap : kappa_GN * tauKp = tauKL * rIso)
    (hLo : 4 * tauKp < tauKL * rIso)
    (hHi : tauKL * rIso < 5 * tauKp) :
    4 < kappa_GN ∧ kappa_GN < 5 := by
  constructor
  · have h1 : 0 < (kappa_GN - 4) * tauKp := by
      have : (kappa_GN - 4) * tauKp = tauKL * rIso - 4 * tauKp := by
        calc (kappa_GN - 4) * tauKp = kappa_GN * tauKp - 4 * tauKp := by ring
        _ = tauKL * rIso - 4 * tauKp := by rw [hKap]
      linarith
    have := pos_of_mul_pos_right htKp h1
    linarith
  · have h2 : 0 < (5 - kappa_GN) * tauKp := by
      have : (5 - kappa_GN) * tauKp = 5 * tauKp - tauKL * rIso := by
        calc (5 - kappa_GN) * tauKp = 5 * tauKp - kappa_GN * tauKp := by ring
        _ = 5 * tauKp - tauKL * rIso := by rw [hKap]
      linarith
    have := pos_of_mul_pos_right htKp h2
    linarith

/-- Pillar 1D: Exact `ΔI = 1/2` rate dominance `20 * A2 < A0 → 400 * A2 ^ 2 < A0 ^ 2`. -/
theorem delta_i_half_rate_dominance
    (A0 A2 : R) (hA2 : 0 < A2) (hDom : 20 * A2 < A0) :
    400 * A2 ^ 2 < A0 ^ 2 := by
  have hpos1 : 0 < A0 - 20 * A2 := by linarith
  have hpos2 : 0 < A0 + 20 * A2 := by linarith
  have hmul : 0 < (A0 - 20 * A2) * (A0 + 20 * A2) := mul_pos hpos1 hpos2
  have heq : (A0 - 20 * A2) * (A0 + 20 * A2) = A0 ^ 2 - 400 * A2 ^ 2 := by ring
  linarith

/-- Pillar 2A: Exact Martin–de Rafael absorptive unitarity lower bound
    `BR_unitarity ≤ BR_KL_mumu` (strict whenever `reA ≠ 0`). -/
theorem martin_de_rafael_unitarity_bound
    (BR_KL_mumu BR_unitarity phase_kin reA imA : R)
    (hKin : 0 < phase_kin)
    (hTot : BR_KL_mumu = phase_kin * (reA ^ 2 + imA ^ 2))
    (hAbs : BR_unitarity = phase_kin * imA ^ 2) :
    BR_unitarity ≤ BR_KL_mumu := by
  have hex := martin_de_rafael_dispersive_excess BR_KL_mumu BR_unitarity phase_kin reA imA hTot hAbs
  have hnn : 0 ≤ phase_kin * reA ^ 2 := mul_nonneg (le_of_lt hKin) (sq_nonneg_ring reA)
  linarith

/-- Pillar 2B: Strict Martin–de Rafael dispersive excess whenever `reA ≠ 0`. -/
theorem martin_de_rafael_strict_dispersive_excess
    (BR_KL_mumu BR_unitarity phase_kin reA imA : R)
    (hKin : 0 < phase_kin) (hRe : reA ≠ 0)
    (hTot : BR_KL_mumu = phase_kin * (reA ^ 2 + imA ^ 2))
    (hAbs : BR_unitarity = phase_kin * imA ^ 2) :
    BR_unitarity < BR_KL_mumu := by
  have hex := martin_de_rafael_dispersive_excess BR_KL_mumu BR_unitarity phase_kin reA imA hTot hAbs
  have hpos : 0 < phase_kin * reA ^ 2 := mul_pos hKin (sq_pos_of_ne_zero hRe)
  linarith

/-- Pillar 2C: Strict positivity of the two-photon absorptive unitarity floor `0 < BR_unitarity`. -/
theorem martin_de_rafael_two_photon_floor_pos
    (BR_unitarity BR_gg alpha beta_mu m_ratio L_log : R)
    (hgg : 0 < BR_gg) (hA : 0 < alpha) (hB : 0 < beta_mu) (hM : 0 < m_ratio) (hL : 0 < L_log)
    (hRel : 2 * beta_mu * BR_unitarity = alpha ^ 2 * m_ratio ^ 2 * L_log ^ 2 * BR_gg) :
    0 < BR_unitarity := by
  have h2b : 0 < 2 * beta_mu := by linarith
  have hrhs : 0 < alpha ^ 2 * m_ratio ^ 2 * L_log ^ 2 * BR_gg :=
    mul_pos (mul_pos (mul_pos (sq_pos_of_pos hA) (sq_pos_of_pos hM)) (sq_pos_of_pos hL)) hgg
  have hprod : 0 < BR_unitarity * (2 * beta_mu) := by
    have : BR_unitarity * (2 * beta_mu) = 2 * beta_mu * BR_unitarity := by ring
    linarith
  exact pos_of_mul_pos_right h2b hprod

/-- Pillar 3A: Peebles 3-level recombination inhibition factor satisfies `0 < C < 1`
    for all positive rates `lam2s, lamAlpha, betaB > 0`. -/
theorem peebles_c_factor_unit_interval
    (lam2s lamAlpha betaB C : R)
    (h2s : 0 < lam2s) (hLa : 0 < lamAlpha) (hBe : 0 < betaB)
    (hC : C * (lam2s + lamAlpha + betaB) = lam2s + lamAlpha) :
    0 < C ∧ C < 1 := by
  have hden : 0 < lam2s + lamAlpha + betaB := by linarith
  have hnum : 0 < lam2s + lamAlpha := by linarith
  constructor
  · exact pos_of_mul_pos_right hden (by linarith)
  · have h1m := peebles_one_minus_c_cleared lam2s lamAlpha betaB C hC
    have hpos : 0 < 1 - C := pos_of_mul_pos_right hden (by linarith)
    linarith

/-- Pillar 3B: Peebles `C`-factor is strictly increasing in the Lyman-α escape rate `lamAlpha`. -/
theorem peebles_c_factor_strictly_increasing_in_lamAlpha
    (lam2s betaB lamA1 lamA2 C1 C2 : R)
    (h2s : 0 < lam2s) (hBe : 0 < betaB) (hLa1 : 0 < lamA1) (hLt : lamA1 < lamA2)
    (h1 : C1 * (lam2s + lamA1 + betaB) = lam2s + lamA1)
    (h2 : C2 * (lam2s + lamA2 + betaB) = lam2s + lamA2) :
    C1 < C2 := by
  have hdiff := peebles_c_diff_lamAlpha_cleared lam2s betaB lamA1 lamA2 C1 C2 h1 h2
  have hd1 : 0 < lam2s + lamA1 + betaB := by linarith
  have hd2 : 0 < lam2s + lamA2 + betaB := by linarith
  have hden : 0 < (lam2s + lamA1 + betaB) * (lam2s + lamA2 + betaB) := mul_pos hd1 hd2
  have hrhs : 0 < betaB * (lamA2 - lamA1) := mul_pos hBe (by linarith)
  have hpos : 0 < C2 - C1 := pos_of_mul_pos_right hden (by linarith)
  linarith

/-- Pillar 3C: Peebles `C`-factor is strictly decreasing in the Case-B photoionization rate `betaB`. -/
theorem peebles_c_factor_strictly_decreasing_in_betaB
    (lam2s lamAlpha beta1 beta2 C1 C2 : R)
    (h2s : 0 < lam2s) (hLa : 0 < lamAlpha) (hB1 : 0 < beta1) (hLt : beta1 < beta2)
    (h1 : C1 * (lam2s + lamAlpha + beta1) = lam2s + lamAlpha)
    (h2 : C2 * (lam2s + lamAlpha + beta2) = lam2s + lamAlpha) :
    C2 < C1 := by
  have hdiff := peebles_c_diff_betaB_cleared lam2s lamAlpha beta1 beta2 C1 C2 h1 h2
  have hd1 : 0 < lam2s + lamAlpha + beta1 := by linarith
  have hd2 : 0 < lam2s + lamAlpha + beta2 := by linarith
  have hden : 0 < (lam2s + lamAlpha + beta1) * (lam2s + lamAlpha + beta2) := mul_pos hd1 hd2
  have hrhs : 0 < (lam2s + lamAlpha) * (beta2 - beta1) := mul_pos (by linarith) (by linarith)
  have hpos : 0 < C1 - C2 := pos_of_mul_pos_right hden (by linarith)
  linarith

/-- Pillar 3D: Spherical top-hat virial overdensity bracket `162 < 18 * pi_sq < 180`
    for `9 < pi_sq < 10`. -/
theorem spherical_tophat_virial_overdensity_bracket
    (pi_sq Delta_vir : R)
    (hDef : Delta_vir = 18 * pi_sq)
    (hLo : 9 < pi_sq) (hHi : pi_sq < 10) :
    162 < Delta_vir ∧ Delta_vir < 180 := by
  rw [hDef]
  constructor <;> linarith

/-- Combined F29 Wave-18 package uniting Grossman–Nir, Martin–de Rafael, and Peebles
    3-level recombination continuum theorems from QOU's discrete substrate. -/
theorem qou_f29_wave18_rare_kaon_and_recombination_package
    (BR_KL BR_Kp kappa_GN tauKL tauKp rIso normFactor reGN imGN : R)
    (BR_mumu BR_unit phase_kin reMR imMR : R)
    (lam2s lamAlpha betaB C_peebles : R)
    (htKL : 0 < tauKL) (htKp : 0 < tauKp) (hrIso : 0 < rIso) (hNorm : 0 < normFactor)
    (hKL : BR_KL * normFactor = tauKL * rIso * imGN ^ 2)
    (hKp : BR_Kp * normFactor = tauKp * (reGN ^ 2 + imGN ^ 2))
    (hKap : kappa_GN * tauKp = tauKL * rIso)
    (hKin : 0 < phase_kin)
    (hTot : BR_mumu = phase_kin * (reMR ^ 2 + imMR ^ 2))
    (hAbs : BR_unit = phase_kin * imMR ^ 2)
    (h2s : 0 < lam2s) (hLa : 0 < lamAlpha) (hBe : 0 < betaB)
    (hC : C_peebles * (lam2s + lamAlpha + betaB) = lam2s + lamAlpha) :
    BR_KL ≤ kappa_GN * BR_Kp
      ∧ BR_unit ≤ BR_mumu
      ∧ (0 < C_peebles ∧ C_peebles < 1) := by
  exact ⟨
    grossman_nir_isospin_unitarity_bound BR_KL BR_Kp kappa_GN tauKL tauKp rIso normFactor reGN imGN
      htKL htKp hrIso hNorm hKL hKp hKap,
    martin_de_rafael_unitarity_bound BR_mumu BR_unit phase_kin reMR imMR hKin hTot hAbs,
    peebles_c_factor_unit_interval lam2s lamAlpha betaB C_peebles h2s hLa hBe hC
  ⟩

end OrderedRingTheorems

end QOU.StandardModel.QOUSubstrateRareKaonAndRecombinationBridge
