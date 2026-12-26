import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Cosmological Recombination (Saha + Peebles Bottleneck) and CMB Silk Damping Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-33 zero-fit cosmological hydrogen recombination and CMB photon-diffusion damping:
1. Exact Saha equilibrium `X_e² = S (1 - X_e)`: strict bounds `0 < X_e < 1`, uniqueness
   of the positive root, exact half-ionization lock `2 X_e = 1 ↔ 2 S = 1`, and strict
   monotonicity `S₁ < S₂ → X_e(S₁) < X_e(S₂)`,
2. Exact Peebles `C`-factor contraction `0 < C_P < 1` (proving `n = 2` photoionization
   strictly delays recombination relative to equilibrium Saha) and `Λ_2s`-monotonicity,
3. Exact photon-to-baryon entropy shift (`k_B T_* ≪ E_I`, delayed by `> 40×` below `E_I`),
4. Exact primordial-helium free-electron reduction `n_H = (1 - Y_p) n_b` and Silk damping
   monotonicity (`Y₁ < Y₂ → λ_T1 < λ_T2 ∧ r_D1 < r_D2`, i.e. `∂r_D/∂Y_p > 0`),
5. Exact Kaiser–Silk photon-diffusion weight `90 (1 + R)² W(R) = 15 R² + 16 (1 + R)`:
   radiation limit `W(0) = 8/45`, exact universal two-sided bound `88/675 ≤ W(R) ≤ 8/45`
   via the exact SOS identity `1350 (1 + R)² W - 176 (1 + R)² = (7 R - 8)²`,
6. Exact distance-free acoustic-to-Silk multipole ratio lock `r_D * l_D = r_s * l_A`.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.SahaRecombinationPeeblesAndSilkDampingBridge

section SahaAndPeeblesRecombination

/-- **Saha Equilibrium Positive Root Uniqueness, Half-Ionization Lock, and Monotonicity.**

For Saha equilibrium `X_e² = S * (1 - X_e)` with `S > 0` and `X_e > 0`, proves:
1. Strict physical ionization range `0 < X_e < 1`,
2. Uniqueness of the positive root `X_a = X_b`,
3. Exact half-ionization lock `2 * X_e = 1 ↔ 2 * S = 1`,
4. Exact strict monotonicity `S1 < S2 → X1 < X2` via `(X2 - X1) * (X2 + X1 + S2) = (S2 - S1) * (1 - X1)`. -/
theorem saha_equilibrium_positive_root_uniqueness_half_lock_and_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (S X_e X_b S1 S2 X1 X2 : R)
    (hS : 0 < S) (hX : 0 < X_e) (hXb : 0 < X_b)
    (hsaha : X_e ^ 2 = S * (1 - X_e))
    (hsaha_b : X_b ^ 2 = S * (1 - X_b))
    (hS1 : 0 < S1) (hS12 : S1 < S2) (hX1 : 0 < X1) (hX2 : 0 < X2)
    (hs1 : X1 ^ 2 = S1 * (1 - X1))
    (hs2 : X2 ^ 2 = S2 * (1 - X2)) :
    X_e < 1 ∧
    X_e = X_b ∧
    (2 * X_e = 1 ↔ 2 * S = 1) ∧
    (X2 - X1) * (X2 + X1 + S2) = (S2 - S1) * (1 - X1) ∧
    X1 < X2 := by
  have hX_lt1 : X_e < 1 := by
    have hX2_pos : 0 < X_e ^ 2 := pow_pos hX 2
    by_contra hge
    push_neg at hge
    have hprod : S * (1 - X_e) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hS) (by linarith)
    linarith
  have huniq : X_e = X_b := by
    have hfac : (X_e - X_b) * (X_e + X_b + S) = 0 := by
      calc (X_e - X_b) * (X_e + X_b + S)
          = (X_e ^ 2 - S * (1 - X_e)) - (X_b ^ 2 - S * (1 - X_b)) := by ring
        _ = 0 - 0 := by rw [hsaha, hsaha_b]; ring
        _ = 0 := by ring
    have hsum_pos : 0 < X_e + X_b + S := by linarith
    rcases mul_eq_zero.mp hfac with hsub | hadd
    · linarith
    · linarith
  have hhalf : 2 * X_e = 1 ↔ 2 * S = 1 := by
    constructor
    · intro h2X
      have h4 : (2 * X_e) ^ 2 = 2 * S * (2 - 2 * X_e) := by
        calc (2 * X_e) ^ 2 = 4 * X_e ^ 2 := by ring
          _ = 4 * (S * (1 - X_e)) := by rw [hsaha]
          _ = 2 * S * (2 - 2 * X_e) := by ring
      rw [h2X] at h4
      linarith
    · intro h2S
      have h4 : (2 * X_e) ^ 2 = (2 * S) * (2 - 2 * X_e) := by
        calc (2 * X_e) ^ 2 = 4 * X_e ^ 2 := by ring
          _ = 4 * (S * (1 - X_e)) := by rw [hsaha]
          _ = (2 * S) * (2 - 2 * X_e) := by ring
      rw [h2S] at h4
      have hfac : (2 * X_e - 1) * (2 * X_e + 2) = 0 := by linarith
      have hpos : 0 < 2 * X_e + 2 := by linarith
      rcases mul_eq_zero.mp hfac with hsub | hadd
      · linarith
      · linarith
  have hX1_lt1 : X1 < 1 := by
    have hX1sq : 0 < X1 ^ 2 := pow_pos hX1 2
    by_contra hge
    push_neg at hge
    have hprod : S1 * (1 - X1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hS1) (by linarith)
    linarith
  have hmono_id : (X2 - X1) * (X2 + X1 + S2) = (S2 - S1) * (1 - X1) := by
    calc (X2 - X1) * (X2 + X1 + S2)
        = X2 ^ 2 - X1 ^ 2 + S2 * (X2 - X1) := by ring
      _ = S2 * (1 - X2) - S1 * (1 - X1) + S2 * (X2 - X1) := by rw [hs2, hs1]
      _ = (S2 - S1) * (1 - X1) := by ring
  have hX12 : X1 < X2 := by
    have hrhs : 0 < (S2 - S1) * (1 - X1) := mul_pos (by linarith) (by linarith)
    have hfac_pos : 0 < X2 + X1 + S2 := by linarith
    by_contra hge
    push_neg at hge
    have hprod : (X2 - X1) * (X2 + X1 + S2) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hfac_pos)
    linarith
  exact ⟨hX_lt1, huniq, hhalf, hmono_id, hX12⟩

/-- **Peebles `C`-Factor Contraction and Recombination-Delay Theorem.**

From the Peebles three-level inhibition factor `(Λ_2s + Λ_α + β_2) * C_P = Λ_2s + Λ_α`
with `Λ_2s, Λ_α, β_2 > 0` and Case-B recombination rate `R_B > 0`, proves:
1. Strict contraction `0 < C_P < 1`,
2. Exact recombination delay `0 < C_P * R_B < R_B`,
3. Strict monotonicity in two-photon decay rate `Λ_2s < Λ_2s_hi → C_P < C_P_hi`. -/
theorem peebles_c_factor_contraction_and_recombination_delay
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Λ_2s Λ_2s_hi Λ_α β_2 C_P C_P_hi R_B : R)
    (h2s : 0 < Λ_2s) (h2s_inc : Λ_2s < Λ_2s_hi) (hα : 0 < Λ_α) (hβ : 0 < β_2) (hRB : 0 < R_B)
    (hCP : (Λ_2s + Λ_α + β_2) * C_P = Λ_2s + Λ_α)
    (hCPhi : (Λ_2s_hi + Λ_α + β_2) * C_P_hi = Λ_2s_hi + Λ_α) :
    0 < C_P ∧ C_P < 1 ∧
    0 < C_P * R_B ∧ C_P * R_B < R_B ∧
    (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α + β_2) * (C_P_hi - C_P) = β_2 * (Λ_2s_hi - Λ_2s) ∧
    C_P < C_P_hi := by
  have hden : 0 < Λ_2s + Λ_α + β_2 := by linarith
  have hden_hi : 0 < Λ_2s_hi + Λ_α + β_2 := by linarith
  have hCP_pos : 0 < C_P := by
    by_contra hle
    push_neg at hle
    have hprod : (Λ_2s + Λ_α + β_2) * C_P ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  have hCP_lt1 : C_P < 1 := by
    by_contra hge
    push_neg at hge
    have hmul : (Λ_2s + Λ_α + β_2) * 1 ≤ (Λ_2s + Λ_α + β_2) * C_P :=
      mul_le_mul_of_nonneg_left hge (le_of_lt hden)
    linarith
  have hCR_pos : 0 < C_P * R_B := mul_pos hCP_pos hRB
  have hCR_lt : C_P * R_B < R_B := by
    have hmul : C_P * R_B < 1 * R_B := mul_lt_mul_of_pos_right hCP_lt1 hRB
    linarith
  have hdiff : (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α + β_2) * (C_P_hi - C_P) =
      β_2 * (Λ_2s_hi - Λ_2s) := by
    calc (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α + β_2) * (C_P_hi - C_P)
        = (Λ_2s + Λ_α + β_2) * ((Λ_2s_hi + Λ_α + β_2) * C_P_hi) -
          (Λ_2s_hi + Λ_α + β_2) * ((Λ_2s + Λ_α + β_2) * C_P) := by ring
      _ = (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α) - (Λ_2s_hi + Λ_α + β_2) * (Λ_2s + Λ_α) := by
          rw [hCPhi, hCP]
      _ = β_2 * (Λ_2s_hi - Λ_2s) := by ring
  have hCP_mono : C_P < C_P_hi := by
    have hd_pos : 0 < (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α + β_2) := mul_pos hden hden_hi
    have hrhs : 0 < β_2 * (Λ_2s_hi - Λ_2s) := mul_pos hβ (by linarith)
    by_contra hge
    push_neg at hge
    have hprod : (Λ_2s + Λ_α + β_2) * (Λ_2s_hi + Λ_α + β_2) * (C_P_hi - C_P) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hd_pos) (by linarith)
    linarith
  exact ⟨hCP_pos, hCP_lt1, hCR_pos, hCR_lt, hdiff, hCP_mono⟩

/-- **Photon-to-Baryon Entropy Shift (`k_B T_* ≪ E_I`).**

From the cleared Saha balance `η_B * e_x = K_0` (`η_B, K_0 > 0`), threshold dominance
`η_B * e_40 < K_0`, and `x * kT = E_I` (`kT > 0`) with `40 < x`, proves `e_40 < e_x`
and `40 * kT < E_I` (formalizing why `η_B ~ 6 × 10⁻¹⁰` shifts recombination to
`k_B T_* ≈ E_I / 42`). -/
theorem saha_photon_to_baryon_entropy_shift_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (η_B K_0 e_x e_40 x kT E_I : R)
    (hη : 0 < η_B) (hkT : 0 < kT)
    (hbal : η_B * e_x = K_0)
    (hdom : η_B * e_40 < K_0)
    (hx_eq : x * kT = E_I)
    (hx_gt : 40 < x) :
    e_40 < e_x ∧ 40 * kT < E_I := by
  have he_lt : e_40 < e_x := by
    by_contra hge
    push_neg at hge
    have hmul : η_B * e_x ≤ η_B * e_40 := mul_le_mul_of_nonneg_left hge (le_of_lt hη)
    linarith
  have hkT_lt : 40 * kT < E_I := by
    have hmul : 40 * kT < x * kT := mul_lt_mul_of_pos_right hx_gt hkT
    linarith
  exact ⟨he_lt, hkT_lt⟩

end SahaAndPeeblesRecombination

section HeliumReductionAndSilkDamping

/-- **Primordial Helium Free-Electron Reduction and Silk Damping Monotonicity (`∂r_D/∂Y_p > 0`).**

With neutral-helium-locked hydrogen density `n_H = (1 - Y_p) n_b`, Thomson mean free path
`λ_T * (X_e * n_H * σ_T) = 1`, and squared Silk damping scale `(1 - Y_p) * r_D² = κ_D`
(`κ_D > 0`), proves that higher primordial helium `Y1 < Y2` (`0 < Y1 < Y2 < 1`) strictly
reduces `n_H`, lengthens the photon mean free path `λ_T1 < λ_T2`, and enlarges the Silk
damping scale `r_D1 < r_D2` — linking BBN (`#19080`) directly to Planck high-`ℓ` damping. -/
theorem helium_fraction_free_electron_reduction_and_silk_damping_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n_b X_e σ_T κ_D Y1 Y2 n_H1 n_H2 lam1 lam2 rD1 rD2 : R)
    (hnb : 0 < n_b) (hXe : 0 < X_e) (hσ : 0 < σ_T) (hκ : 0 < κ_D)
    (hY1_pos : 0 < Y1) (hY12 : Y1 < Y2) (hY2_lt1 : Y2 < 1)
    (hrD1_pos : 0 < rD1) (hrD2_pos : 0 < rD2)
    (hnH1 : n_H1 = (1 - Y1) * n_b) (hnH2 : n_H2 = (1 - Y2) * n_b)
    (hlam1 : lam1 * (X_e * n_H1 * σ_T) = 1) (hlam2 : lam2 * (X_e * n_H2 * σ_T) = 1)
    (hr1 : (1 - Y1) * rD1 ^ 2 = κ_D) (hr2 : (1 - Y2) * rD2 ^ 2 = κ_D) :
    0 < n_H2 ∧ n_H2 < n_H1 ∧ n_H1 < n_b ∧
    0 < lam1 ∧ lam1 < lam2 ∧
    rD1 ^ 2 < rD2 ^ 2 ∧ rD1 < rD2 := by
  have h1mY1 : 0 < 1 - Y1 := by linarith
  have h1mY2 : 0 < 1 - Y2 := by linarith
  have hnH2_pos : 0 < n_H2 := by rw [hnH2]; exact mul_pos h1mY2 hnb
  have hnH1_pos : 0 < n_H1 := by rw [hnH1]; exact mul_pos h1mY1 hnb
  have hnH_lt : n_H2 < n_H1 := by
    have hd : n_H1 - n_H2 = (Y2 - Y1) * n_b := by rw [hnH1, hnH2]; ring
    have hp : 0 < (Y2 - Y1) * n_b := mul_pos (by linarith) hnb
    linarith
  have hnH1_lt : n_H1 < n_b := by
    have hd : n_b - n_H1 = Y1 * n_b := by rw [hnH1]; ring
    have hp : 0 < Y1 * n_b := mul_pos hY1_pos hnb
    linarith
  have hne1 : 0 < X_e * n_H1 * σ_T := mul_pos (mul_pos hXe hnH1_pos) hσ
  have hne2 : 0 < X_e * n_H2 * σ_T := mul_pos (mul_pos hXe hnH2_pos) hσ
  have hlam1_pos : 0 < lam1 := by
    by_contra hle
    push_neg at hle
    have hp : lam1 * (X_e * n_H1 * σ_T) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hne1)
    linarith
  have hne_lt : X_e * n_H2 * σ_T < X_e * n_H1 * σ_T := by
    have hd : X_e * n_H1 * σ_T - X_e * n_H2 * σ_T = X_e * σ_T * (n_H1 - n_H2) := by ring
    have hp : 0 < X_e * σ_T * (n_H1 - n_H2) := mul_pos (mul_pos hXe hσ) (by linarith)
    linarith
  have hlam_lt : lam1 < lam2 := by
    have hmul : lam1 * (X_e * n_H2 * σ_T) < lam2 * (X_e * n_H2 * σ_T) := by
      calc lam1 * (X_e * n_H2 * σ_T) < lam1 * (X_e * n_H1 * σ_T) :=
            mul_lt_mul_of_pos_left hne_lt hlam1_pos
        _ = 1 := hlam1
        _ = lam2 * (X_e * n_H2 * σ_T) := hlam2.symm
    by_contra hge
    push_neg at hge
    have hc : lam2 * (X_e * n_H2 * σ_T) ≤ lam1 * (X_e * n_H2 * σ_T) :=
      mul_le_mul_of_nonneg_right hge (le_of_lt hne2)
    linarith
  have hrD2_lt : rD1 ^ 2 < rD2 ^ 2 := by
    have hr1sq_pos : 0 < rD1 ^ 2 := pow_pos hrD1_pos 2
    have hmul : (1 - Y2) * rD1 ^ 2 < (1 - Y2) * rD2 ^ 2 := by
      calc (1 - Y2) * rD1 ^ 2 < (1 - Y1) * rD1 ^ 2 :=
            mul_lt_mul_of_pos_right (by linarith) hr1sq_pos
        _ = κ_D := hr1
        _ = (1 - Y2) * rD2 ^ 2 := hr2.symm
    by_contra hge
    push_neg at hge
    have hc : (1 - Y2) * rD2 ^ 2 ≤ (1 - Y2) * rD1 ^ 2 :=
      mul_le_mul_of_nonneg_left hge (le_of_lt h1mY2)
    linarith
  have hrD_lt : rD1 < rD2 := by
    by_contra hge
    push_neg at hge
    have hd : rD1 ^ 2 - rD2 ^ 2 = (rD1 - rD2) * (rD1 + rD2) := by ring
    have hp : 0 ≤ (rD1 - rD2) * (rD1 + rD2) := mul_nonneg (by linarith) (by linarith)
    linarith
  exact ⟨hnH2_pos, hnH_lt, hnH1_lt, hlam1_pos, hlam_lt, hrD2_lt, hrD_lt⟩

/-- **Kaiser–Silk Photon-Diffusion Weight Exact Universal Two-Sided Bound (`88/675 ≤ W(R) ≤ 8/45`).**

For the exact Kaiser (1983) / Hu–Sugiyama (1995) photon-diffusion weight including
quadrupole anisotropy and linear polarization `90 * (1 + R)² * W = 15 * R² + 16 * (1 + R)`
(`R ≥ 0`), proves:
1. Exact radiation-dominated limit `R = 0 → 45 * W = 8` (`W(0) = 8/45`),
2. Exact SOS lower-bound identity `1350 * (1 + R)² * W - 176 * (1 + R)² = (7 * R - 8)² ≥ 0`,
   hence `176 ≤ 1350 * W` (`W ≥ 88/675`, attained uniquely at `R = 8/7`),
3. Exact upper-bound identity `90 * (1 + R)² * (8 - 45 * W) = 45 * R * (R + 16) ≥ 0`,
   hence `45 * W ≤ 8` (`W ≤ 8/45`, attained uniquely at `R = 0`),
4. Strict positivity `0 < W` for all `R ≥ 0`. -/
theorem kaiser_silk_diffusion_weight_and_radiation_limit
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (R_b W : R)
    (hRb : 0 ≤ R_b)
    (hW : 90 * (1 + R_b) ^ 2 * W = 15 * R_b ^ 2 + 16 * (1 + R_b)) :
    (R_b = 0 → 45 * W = 8) ∧
    1350 * (1 + R_b) ^ 2 * W - 176 * (1 + R_b) ^ 2 = (7 * R_b - 8) ^ 2 ∧
    176 ≤ 1350 * W ∧
    45 * W ≤ 8 ∧
    0 < W := by
  have h1R : 0 < 1 + R_b := by linarith
  have h1R2 : 0 < (1 + R_b) ^ 2 := pow_pos h1R 2
  have hrad : R_b = 0 → 45 * W = 8 := by
    intro h0
    rw [h0] at hW
    linarith
  have hsos : 1350 * (1 + R_b) ^ 2 * W - 176 * (1 + R_b) ^ 2 = (7 * R_b - 8) ^ 2 := by
    calc 1350 * (1 + R_b) ^ 2 * W - 176 * (1 + R_b) ^ 2
        = 15 * (90 * (1 + R_b) ^ 2 * W) - 176 * (1 + R_b) ^ 2 := by ring
      _ = 15 * (15 * R_b ^ 2 + 16 * (1 + R_b)) - 176 * (1 + R_b) ^ 2 := by rw [hW]
      _ = (7 * R_b - 8) ^ 2 := by ring
  have hlo : 176 ≤ 1350 * W := by
    have hsq : 0 ≤ (7 * R_b - 8) ^ 2 := sq_nonneg (7 * R_b - 8)
    have hmul : (1 + R_b) ^ 2 * 176 ≤ (1 + R_b) ^ 2 * (1350 * W) := by linarith
    by_contra hlt
    push_neg at hlt
    have hs : (1 + R_b) ^ 2 * (1350 * W) < (1 + R_b) ^ 2 * 176 :=
      mul_lt_mul_of_pos_left hlt h1R2
    linarith
  have hhi : 45 * W ≤ 8 := by
    have hgap : (1 + R_b) ^ 2 * (16 - 90 * W) = R_b * (R_b + 16) := by
      calc (1 + R_b) ^ 2 * (16 - 90 * W)
          = 16 * (1 + R_b) ^ 2 - 90 * (1 + R_b) ^ 2 * W := by ring
        _ = 16 * (1 + R_b) ^ 2 - (15 * R_b ^ 2 + 16 * (1 + R_b)) := by rw [hW]
        _ = R_b * (R_b + 16) := by ring
    have hrhs : 0 ≤ R_b * (R_b + 16) := mul_nonneg hRb (by linarith)
    by_contra hgt
    push_neg at hgt
    have hneg : (1 + R_b) ^ 2 * (16 - 90 * W) < 0 :=
      mul_neg_of_pos_of_neg h1R2 (by linarith)
    linarith
  have hW_pos : 0 < W := by linarith
  exact ⟨hrad, hsos, hlo, hhi, hW_pos⟩

/-- **Distance-Free Acoustic-to-Silk Multipole Ratio Lock (`r_D * l_D = r_s * l_A`).**

Eliminating the comoving angular-diameter distance `d_A(z_*)` between the acoustic peak
spacing `r_s * l_A = pi * d_A` and the Silk damping multipole `r_D * l_D = pi * d_A`
yields the exact late-time-dark-energy-free lock `r_D * l_D = r_s * l_A`, and proves
that `r_D < r_s → l_A < l_D` (damping occurs strictly at higher multipoles than the
fundamental acoustic peak). -/
theorem silk_damping_multipole_angular_diameter_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi d_A r_s r_D l_A l_D : R)
    (hpi : 0 < pi) (hdA : 0 < d_A) (hrD : 0 < r_D) (hrDs : r_D < r_s)
    (hA : r_s * l_A = pi * d_A) (hD : r_D * l_D = pi * d_A) :
    r_D * l_D = r_s * l_A ∧ 0 < l_A ∧ l_A < l_D := by
  have hlock : r_D * l_D = r_s * l_A := by rw [hD, hA]
  have hpidA : 0 < pi * d_A := mul_pos hpi hdA
  have hrs_pos : 0 < r_s := lt_trans hrD hrDs
  have hlA_pos : 0 < l_A := by
    by_contra hle
    push_neg at hle
    have hp : r_s * l_A ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hrs_pos) hle
    linarith
  have hl_lt : l_A < l_D := by
    have hmul : r_D * l_A < r_D * l_D := by
      calc r_D * l_A < r_s * l_A := mul_lt_mul_of_pos_right hrDs hlA_pos
        _ = r_D * l_D := hlock.symm
    by_contra hge
    push_neg at hge
    have hc : r_D * l_D ≤ r_D * l_A := mul_le_mul_of_nonneg_left hge (le_of_lt hrD)
    linarith
  exact ⟨hlock, hlA_pos, hl_lt⟩

end HeliumReductionAndSilkDamping

end QOU.StandardModel.SahaRecombinationPeeblesAndSilkDampingBridge
