/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F6` + `F10` Closure Bridge: Zero-Fit Thermal Leptogenesis (`ε_1`, `η_B`),
# Neutrinoless Double-Beta Effective Mass (`|m_{ββ}|`), & Dirac-vs-Majorana Separation

Pure Stage-`T2` algebraic formalization over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, zero custom
axioms, zero global instances) building directly on:
- `QOU.StandardModel.F3F6N70SeesawMediatorAndSpectrumBridge` (unique `N70` pole-safe `d = 5`
  seesaw mediator rung `k_med = 15`, `M_{N_R} = Λ_14² / Λ_15 = Λ_13`), and
- `QOU.StandardModel.F9F10SkewCayleyAndOctantSymmetryBridge` (`F10` anti-correlated binary pair:
  Branch A upper octant vs Branch B lower octant).

## Proved Stage-`T2` Theorems

1. **Majorana Effective Mass Squared Extrema & Strictly Positive Anti-Cancellation Floor:**
   For `mbbSq A1 A2 cα = A1² + A2² + 2 A1 A2 cα` with `A1, A2 > 0` and `-1 ≤ cα ≤ 1`:
   `(A1 - A2)² ≤ mbbSq A1 A2 cα ≤ (A1 + A2)²`. Whenever `A2 < A1` (which holds in BOTH QOU's
   hierarchical NO `|U_{e2}|² m_2 > |U_{e3}|² m_3` and IO `|U_{e1}|² m_1 > |U_{e2}|² m_2`),
   `0 < (A1 - A2)² ≤ mbbSq A1 A2 cα` for **every** Majorana phase `cα ∈ [-1, 1]`, ruling out
   cancellation to zero (`|m_{ββ}| = 0`) unconditionally.
2. **Exact `F3`-Cleared NO/IO Envelopes & Strict Band Separation:**
   Clears `[2]_q² (A2 ± A3) = (16 u_2 h² ± u_3 [2]_q²) m_3` and proves that whenever
   `A2 + A3 < B1 - B2`, every NO value lies strictly below every IO value across all phases.
3. **`F10` Binary Pair Unitarity Conservation, `|m_{ββ}|` Shift, & Octant Discriminator:**
   Exact row unitarity `(1 - s_{13})(1 - s_{12}) + (1 - s_{13}) s_{12} + s_{13} = 1`, exact
   Branch-A minus Branch-B `|m_{ββ}|` envelope shifts, and opposite-sign
   `(2 s_{23} - 1) sin δ_{CP}` octant discriminator.
4. **Division-Free Davidson–Ibarra CP-Asymmetry Ceiling & `F6` `d = 5` Scaling Lock:**
   Clears `8 π v_{EW}² ε_1^{max} = 3 M_1 (m_3 - m_1)` (and `16 π v_0² ε_1^{max} = 3 M_1 (m_3 - m_1)`
   under `v_{EW}² = 2 v_0²`), proves maximization at `m_1 = 0`, exact `d = 5` scaling
   `8 π v_{EW}² Λ_{med} ε_1^{max} = 3 c_5 v_R² (m_3 - m_1)`, and strict monotonicity in `M_1`.
5. **Exact SM `(N_g = 3, N_H = 1)` Sphaleron & Entropy-Dilution Conversion (`3612 / 371063`):**
   Exact integer-cleared Harvey–Turner sphaleron (`28 / 79`) × relativistic equilibrium (`3 / 4`)
   × entropy dilution (`172 / 4697`) conversion `371063 d_{SM} = 3612`, giving exact baryon
   asymmetry ceiling `371063 · 8 π v_{EW}² η_B^{max} = 10836 M_1 (m_3 - m_1)` and
   `0 ≤ η_B ≤ η_B^{max}` for all `0 ≤ κ_f, sin φ ≤ 1`.
6. **Cleared Equilibrium Neutrino Mass `m_*` & Strong-Washout Hierarchy (`1 < K_2 ≤ K_1 ≤ K_3`):**
   Exact cleared identity `45 M_{Pl}² m_*² = 6832 π⁵ v_{EW}⁴` (at `4 g_* = 427`) and strict
   strong-washout ordering `1 < K_2 < K_3` with `K_2 = r_{inv} K_3`.
7. **Dirac-vs-Majorana `F6` Dichotomy & Honest `§3b-cond` Capstone (`fake_retirements = 0`):**
   Simultaneously separates `c_5 = 0` (Dirac: `|m_{ββ}| = 0` and `ε_1^{max} = 0`) from `c_5 > 0`
   (Majorana `k_med = 15`: `|m_{ββ}|² ≥ (A_2 - A_3)² > 0` and `ε_1^{max} > 0`, `η_B^{max} > 0`),
   while isolating the unfixed Casas–Ibarra `R`-matrix / Majorana phases and `F10` octant bit in
   `F6F10LeptogenesisAndMbbPremise` (zero global instances).
-/

namespace QOU.StandardModel.F6F10LeptogenesisAndMajoranaMbbBridge

section MajoranaMbbAndF10

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Effective Majorana mass squared `|A_1 + A_2 e^{iα}|² = A_1² + A_2² + 2 A_1 A_2 cos α`
for a hierarchical rank-2 seesaw spectrum (`m_1 = 0` in NO, `m_3 = 0` in IO). -/
def mbbSq (A1 A2 cAlpha : R) : R :=
  A1 ^ 2 + A2 ^ 2 + 2 * A1 * A2 * cAlpha

/-- **Theorem 1 (Majorana `|m_{ββ}|²` Extrema & Unconditional Non-Zero Anti-Cancellation Floor):**
For any two strictly positive neutrino-mass amplitudes `A_1 > 0, A_2 > 0` and any Majorana phase
cosine `-1 ≤ cα ≤ 1`:
1. Exact algebraic extrema: `(A_1 - A_2)² ≤ mbbSq A_1 A_2 cα ≤ (A_1 + A_2)²`, attained at
   `cα = -1` (destructive minimum) and `cα = +1` (constructive maximum).
2. Whenever `A_2 < A_1`, `0 < (A_1 - A_2)² ≤ mbbSq A_1 A_2 cα` holds for **every** Majorana
   phase `cα ∈ [-1, 1]`, unconditionally forbidding `|m_{ββ}| = 0` (Dirac cancellation). -/
theorem majorana_mbb_sq_extrema_and_nonzero_floor
    (A1 A2 cAlpha : R)
    (hA1 : 0 < A1) (hA2 : 0 < A2)
    (hlo : -1 ≤ cAlpha) (hhi : cAlpha ≤ 1) :
    (mbbSq A1 A2 (-1) = (A1 - A2) ^ 2 ∧ mbbSq A1 A2 1 = (A1 + A2) ^ 2) ∧
    ((A1 - A2) ^ 2 ≤ mbbSq A1 A2 cAlpha ∧ mbbSq A1 A2 cAlpha ≤ (A1 + A2) ^ 2) ∧
    (A2 < A1 → 0 < (A1 - A2) ^ 2 ∧ 0 < mbbSq A1 A2 cAlpha) := by
  have h2A : 0 < 2 * A1 * A2 := by
    have h12 : 0 < A1 * A2 := mul_pos hA1 hA2
    linarith
  have hlow : (A1 - A2) ^ 2 ≤ mbbSq A1 A2 cAlpha := by
    unfold mbbSq
    have hdiff : mbbSq A1 A2 cAlpha - (A1 - A2) ^ 2 = 2 * A1 * A2 * (cAlpha + 1) := by
      unfold mbbSq; ring
    have hc : 0 ≤ cAlpha + 1 := by linarith
    have hnn : 0 ≤ 2 * A1 * A2 * (cAlpha + 1) := mul_nonneg (le_of_lt h2A) hc
    unfold mbbSq at hdiff
    linarith
  have hup : mbbSq A1 A2 cAlpha ≤ (A1 + A2) ^ 2 := by
    have hdiff : (A1 + A2) ^ 2 - mbbSq A1 A2 cAlpha = 2 * A1 * A2 * (1 - cAlpha) := by
      unfold mbbSq; ring
    have hc : 0 ≤ 1 - cAlpha := by linarith
    have hnn : 0 ≤ 2 * A1 * A2 * (1 - cAlpha) := mul_nonneg (le_of_lt h2A) hc
    linarith
  refine ⟨⟨by unfold mbbSq; ring, by unfold mbbSq; ring⟩, ⟨hlow, hup⟩, ?_⟩
  intro hlt
  have hpos : 0 < A1 - A2 := by linarith
  have hsq : 0 < (A1 - A2) ^ 2 := sq_pos_of_pos hpos
  exact ⟨hsq, lt_of_lt_of_le hsq hlow⟩

/-- **Theorem 2 (`F3`-Cleared NO Envelopes, Anti-Cancellation Criterion, & Strict NO-vs-IO Separation):**
Under `F3`'s cleared linear mass-ratio lock `d2Sq * m2 = 16 * hSq * m3` (`d2Sq = [2]_q²`,
`hSq = h²`, `A2 = u2 * m2`, `A3 = u3 * m3`):
1. Exact cleared NO upper and lower envelope identities:
   `d2Sq * (A2 + A3) = (16 * u2 * hSq + u3 * d2Sq) * m3` and
   `d2Sq * (A2 - A3) = (16 * u2 * hSq - u3 * d2Sq) * m3`.
2. For `0 < d2Sq` and `0 < m3`, exact anti-cancellation equivalence:
   `A3 < A2 ↔ u3 * d2Sq < 16 * u2 * hSq`.
3. **Strict NO-vs-IO Band Separation:** Whenever `0 < A2, A3, B1, B2` and
   `A2 + A3 < B1 - B2`, every NO Majorana phase `cNo ∈ [-1, 1]` yields strictly smaller
   `|m_{ββ}|²` than every IO Majorana phase `cIo ∈ [-1, 1]`:
   `mbbSq A2 A3 cNo < mbbSq B1 B2 cIo`. -/
theorem no_vs_io_strict_mbb_band_separation_and_f3_cleared_lock
    (d2Sq hSq u2 u3 m2 m3 B1 B2 cNo cIo : R)
    (hd2 : 0 < d2Sq) (hm3 : 0 < m3)
    (hf3 : d2Sq * m2 = 16 * hSq * m3)
    (hA2 : 0 < u2 * m2) (hA3 : 0 < u3 * m3)
    (hB1 : 0 < B1) (hB2 : 0 < B2)
    (hNoLo : -1 ≤ cNo) (hNoHi : cNo ≤ 1)
    (hIoLo : -1 ≤ cIo) (hIoHi : cIo ≤ 1) :
    (d2Sq * (u2 * m2 + u3 * m3) = (16 * u2 * hSq + u3 * d2Sq) * m3 ∧
     d2Sq * (u2 * m2 - u3 * m3) = (16 * u2 * hSq - u3 * d2Sq) * m3) ∧
    (u3 * m3 < u2 * m2 ↔ u3 * d2Sq < 16 * u2 * hSq) ∧
    (u2 * m2 + u3 * m3 < B1 - B2 → mbbSq (u2 * m2) (u3 * m3) cNo < mbbSq B1 B2 cIo) := by
  have hplus : d2Sq * (u2 * m2 + u3 * m3) = (16 * u2 * hSq + u3 * d2Sq) * m3 := by
    calc d2Sq * (u2 * m2 + u3 * m3)
        = u2 * (d2Sq * m2) + u3 * d2Sq * m3 := by ring
      _ = u2 * (16 * hSq * m3) + u3 * d2Sq * m3 := by rw [hf3]
      _ = (16 * u2 * hSq + u3 * d2Sq) * m3 := by ring
  have hminus : d2Sq * (u2 * m2 - u3 * m3) = (16 * u2 * hSq - u3 * d2Sq) * m3 := by
    calc d2Sq * (u2 * m2 - u3 * m3)
        = u2 * (d2Sq * m2) - u3 * d2Sq * m3 := by ring
      _ = u2 * (16 * hSq * m3) - u3 * d2Sq * m3 := by rw [hf3]
      _ = (16 * u2 * hSq - u3 * d2Sq) * m3 := by ring
  refine ⟨⟨hplus, hminus⟩, ?_, ?_⟩
  · constructor
    · intro hlt
      have hpos : 0 < d2Sq * (u2 * m2 - u3 * m3) := mul_pos hd2 (by linarith)
      rw [hminus] at hpos
      nlinarith
    · intro hlt
      have hpos : 0 < (16 * u2 * hSq - u3 * d2Sq) * m3 := mul_pos (by linarith) hm3
      rw [← hminus] at hpos
      nlinarith
  · intro hgap
    have hno := (majorana_mbb_sq_extrema_and_nonzero_floor (u2 * m2) (u3 * m3) cNo hA2 hA3 hNoLo hNoHi).2.1.2
    have hio := (majorana_mbb_sq_extrema_and_nonzero_floor B1 B2 cIo hB1 hB2 hIoLo hIoHi).2.1.1
    have hsum_pos : 0 < u2 * m2 + u3 * m3 := by linarith
    have hdiff_pos : 0 < B1 - B2 := by linarith
    have hsq_lt : (u2 * m2 + u3 * m3) ^ 2 < (B1 - B2) ^ 2 := by nlinarith
    exact lt_of_le_of_lt hno (lt_of_lt_of_le hsq_lt hio)

/-- **Theorem 3 (`F10` Binary Pair Unitarity, `|m_{ββ}|` Envelope Shift, & Octant Sign):**
For the surviving `F10` DUNE/Hyper-K binary pair — Branch A (upper octant `2 s_{23}^A > 1`,
`sin δ_A < 0`) vs Branch B (lower octant `2 s_{23}^B < 1`, `sin δ_B < 0`):
1. Exact PMNS first-row unitarity `(1 - s_{13})(1 - s_{12}) + (1 - s_{13}) s_{12} + s_{13} = 1`.
2. Exact Branch-A minus Branch-B `|m_{ββ}|` upper/lower envelope shifts in NO.
3. Exact opposite-sign octant-CP discriminator:
   `(2 s_{23}^A - 1) sin δ_A < 0 < (2 s_{23}^B - 1) sin δ_B`. -/
theorem f10_binary_pair_mbb_envelope_shift_and_octant_sign
    (s12 s13 u2A u3A u2B u3B m2 m3 s23A s23B sinDA sinDB : R)
    (hA_oct : 1 < 2 * s23A) (hB_oct : 2 * s23B < 1)
    (hsinA : sinDA < 0) (hsinB : sinDB < 0) :
    ((1 - s13) * (1 - s12) + (1 - s13) * s12 + s13 = 1) ∧
    ((u2A * m2 + u3A * m3) - (u2B * m2 + u3B * m3) = (u2A - u2B) * m2 + (u3A - u3B) * m3) ∧
    ((u2A * m2 - u3A * m3) - (u2B * m2 - u3B * m3) = (u2A - u2B) * m2 - (u3A - u3B) * m3) ∧
    ((2 * s23A - 1) * sinDA < 0 ∧ 0 < (2 * s23B - 1) * sinDB) := by
  refine ⟨by ring, by ring, by ring, ?_, ?_⟩
  · have hposA : 0 < 2 * s23A - 1 := by linarith
    nlinarith
  · have hnegB : 2 * s23B - 1 < 0 := by linarith
    nlinarith

end MajoranaMbbAndF10

/-! ## Section 2: Thermal Leptogenesis — Davidson–Ibarra Ceiling, `d_{SM}`, & Strong Washout -/

section ThermalLeptogenesis

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Cleared Davidson–Ibarra CP-Asymmetry Ceiling & `F6` `d = 5` Scaling Lock):**
Using `v_{EW}² = 2 v_0²` (`F1`), `8 π v_{EW}² ε_1^{max} = 3 M_1 (m_3 - m_1)`:
1. Equivalent to the electroweak-doublet form `16 π v_0² ε_1^{max} = 3 M_1 (m_3 - m_1)`.
2. Strictly positive (`0 < ε_1^{max}`) whenever `π, v_{EW}, M_1 > 0` and `m_1 < m_3`.
3. Maximized in hierarchical NO (`m_1 = 0`): for `0 ≤ m_1`, `3 M_1 (m_3 - m_1) ≤ 3 M_1 m_3`.
4. Under `F6`'s `d = 5` double-seesaw lock `M_1 Λ_{med} = c_5 v_R²`, clears identically to
   `8 π v_{EW}² Λ_{med} ε_1^{max} = 3 c_5 v_R² (m_3 - m_1)`.
5. Strictly monotone in `M_1`: `M_{1,a} < M_{1,b} → ε_{1,a}^{max} < ε_{1,b}^{max}`. -/
theorem davidson_ibarra_cleared_cp_ceiling_and_f6_d5_scaling
    (piVal vEW v0 M1 M1b LamMed c5 vR m1 m3 epsMax epsMaxB : R)
    (hpi : 0 < piVal) (hvEW : 0 < vEW) (hv0 : vEW ^ 2 = 2 * v0 ^ 2)
    (hM1 : 0 < M1) (hm1_nn : 0 ≤ m1) (hm13 : m1 < m3)
    (hDI : 8 * piVal * vEW ^ 2 * epsMax = 3 * M1 * (m3 - m1))
    (hDIb : 8 * piVal * vEW ^ 2 * epsMaxB = 3 * M1b * (m3 - m1))
    (hd5 : M1 * LamMed = c5 * vR ^ 2) :
    (16 * piVal * v0 ^ 2 * epsMax = 3 * M1 * (m3 - m1)) ∧
    (0 < epsMax) ∧
    (3 * M1 * (m3 - m1) ≤ 3 * M1 * m3) ∧
    (8 * piVal * vEW ^ 2 * LamMed * epsMax = 3 * c5 * vR ^ 2 * (m3 - m1)) ∧
    (M1 < M1b → epsMax < epsMaxB) := by
  have hden : 0 < 8 * piVal * vEW ^ 2 := by
    have hv2 : 0 < vEW ^ 2 := sq_pos_of_pos hvEW
    have hpv : 0 < piVal * vEW ^ 2 := mul_pos hpi hv2
    linarith
  have hnum : 0 < 3 * M1 * (m3 - m1) := by
    have hd : 0 < m3 - m1 := by linarith
    have hprod : 0 < M1 * (m3 - m1) := mul_pos hM1 hd
    linarith
  have heps : 0 < epsMax := by nlinarith
  have hv0eq : 16 * piVal * v0 ^ 2 * epsMax = 3 * M1 * (m3 - m1) := by
    calc 16 * piVal * v0 ^ 2 * epsMax
        = 8 * piVal * (2 * v0 ^ 2) * epsMax := by ring
      _ = 8 * piVal * vEW ^ 2 * epsMax := by rw [← hv0]
      _ = 3 * M1 * (m3 - m1) := hDI
  have hd5eq : 8 * piVal * vEW ^ 2 * LamMed * epsMax = 3 * c5 * vR ^ 2 * (m3 - m1) := by
    calc 8 * piVal * vEW ^ 2 * LamMed * epsMax
        = LamMed * (8 * piVal * vEW ^ 2 * epsMax) := by ring
      _ = LamMed * (3 * M1 * (m3 - m1)) := by rw [hDI]
      _ = 3 * (M1 * LamMed) * (m3 - m1) := by ring
      _ = 3 * (c5 * vR ^ 2) * (m3 - m1) := by rw [hd5]
      _ = 3 * c5 * vR ^ 2 * (m3 - m1) := by ring
  refine ⟨hv0eq, heps, by nlinarith, hd5eq, ?_⟩
  intro hMlt
  have hdiff : 8 * piVal * vEW ^ 2 * (epsMaxB - epsMax) = 3 * (M1b - M1) * (m3 - m1) := by
    linarith
  have hrhs : 0 < 3 * (M1b - M1) * (m3 - m1) := by
    have h1 : 0 < M1b - M1 := by linarith
    have h2 : 0 < m3 - m1 := by linarith
    have h12 : 0 < (M1b - M1) * (m3 - m1) := mul_pos h1 h2
    linarith
  nlinarith

/-- **Theorem 5 (Exact SM `(N_g = 3, N_H = 1)` Sphaleron-Dilution Factor `3612 / 371063` & `η_B` Ceiling):**
From QOU's proved `N_g = 3` (`N34`) and single-doublet `N_H = 1` (`F18`):
1. Harvey–Turner sphaleron factor `(8 N_g + 4 N_H) / (22 N_g + 13 N_H) = 28 / 79`.
2. SM relativistic DOF `4 g_*^{SM} = 4 · 28 + 7 · 45 = 427` (`g_* = 106.75`), recombination
   entropy DOF `11 g_{*S}^0 = 43`, giving exact dilution factor `f_{dil} = 4697 / 172` and exact
   rational leptogenesis-to-baryon conversion `d_{SM} = (28/79)(3/4)(172/4697) = 3612 / 371063`.
3. Cleared baryon-asymmetry ceiling `371063 · 8 π v_{EW}² η_B^{max} = 10836 M_1 (m_3 - m_1)`,
   with `0 ≤ η_B ≤ η_B^{max}` for every efficiency `0 ≤ κ_f ≤ 1` and phase `0 ≤ sin φ ≤ 1`. -/
theorem sm_sphaleron_entropy_dilution_and_eta_b_cleared_ceiling
    (piVal vEW M1 m1 m3 epsMax etaBMax kappa sinPhi : R)
    (heps : 0 < epsMax)
    (hDI : 8 * piVal * vEW ^ 2 * epsMax = 3 * M1 * (m3 - m1))
    (hetaMax : 371063 * etaBMax = 3612 * epsMax)
    (hk0 : 0 ≤ kappa) (hk1 : kappa ≤ 1)
    (hs0 : 0 ≤ sinPhi) (hs1 : sinPhi ≤ 1) :
    (8 * 3 + 4 * 1 = (28 : ℕ) ∧ 22 * 3 + 13 * 1 = (79 : ℕ) ∧
     4 * 28 + 7 * 45 = (427 : ℕ) ∧ 79 * 4697 = (371063 : ℕ) ∧
     7 * 3 * 172 = (3612 : ℕ) ∧ 3612 * 3 = (10836 : ℕ)) ∧
    (371063 * (8 * piVal * vEW ^ 2 * etaBMax) = 10836 * M1 * (m3 - m1)) ∧
    (0 < etaBMax ∧ 0 ≤ etaBMax * kappa * sinPhi ∧ etaBMax * kappa * sinPhi ≤ etaBMax) := by
  have hetaPos : 0 < etaBMax := by linarith
  have hks0 : 0 ≤ kappa * sinPhi := mul_nonneg hk0 hs0
  have hks1 : kappa * sinPhi ≤ 1 := by nlinarith
  have hlock : 371063 * (8 * piVal * vEW ^ 2 * etaBMax) = 10836 * M1 * (m3 - m1) := by
    calc 371063 * (8 * piVal * vEW ^ 2 * etaBMax)
        = 8 * piVal * vEW ^ 2 * (371063 * etaBMax) := by ring
      _ = 8 * piVal * vEW ^ 2 * (3612 * epsMax) := by rw [hetaMax]
      _ = 3612 * (8 * piVal * vEW ^ 2 * epsMax) := by ring
      _ = 3612 * (3 * M1 * (m3 - m1)) := by rw [hDI]
      _ = 10836 * M1 * (m3 - m1) := by ring
  refine ⟨by norm_num, hlock, hetaPos, ?_, ?_⟩
  · have h1 : 0 ≤ etaBMax * (kappa * sinPhi) := mul_nonneg (le_of_lt hetaPos) hks0
    have h2 : etaBMax * kappa * sinPhi = etaBMax * (kappa * sinPhi) := by ring
    linarith
  · have h1 : etaBMax * (kappa * sinPhi) ≤ etaBMax * 1 :=
      mul_le_mul_of_nonneg_left hks1 (le_of_lt hetaPos)
    have h2 : etaBMax * kappa * sinPhi = etaBMax * (kappa * sinPhi) := by ring
    linarith

/-- **Theorem 6 (Cleared Equilibrium Neutrino Mass `m_*` & Strong-Washout Hierarchy `1 < K_2 ≤ K_1 ≤ K_3`):**
1. Exact cleared equilibrium mass identity at `4 g_* = 427`:
   `45 M_{Pl}² m_*² = 6832 π⁵ v_{EW}⁴` (from `45 M_{Pl}² m_*² = 64 π⁵ g_* v_{EW}⁴`).
2. Under `F3` hierarchical NO (`m_2 = r_{inv} m_3`, `0 < r_{inv} < 1`, `0 < m_* < m_2`),
   defining washout parameters `K_2 m_* = m_2`, `K_3 m_* = m_3`, and `K_1 m_* = m̃_1` with
   `m_2 ≤ m̃_1 ≤ m_3`:
   `1 < K_2`, `K_2 < K_3`, `K_2 = r_{inv} K_3`, and `1 < K_2 ≤ K_1 ≤ K_3` (unconditional
   strong-washout regime). -/
theorem washout_equilibrium_mass_cleared_identity_and_strong_washout_hierarchy
    (mPl mStar piVal gStar vEW rInv m2 m3 mTilde1 K1 K2 K3 : R)
    (hg : 4 * gStar = 427)
    (hmStarEq : 45 * mPl ^ 2 * mStar ^ 2 = 64 * piVal ^ 5 * gStar * vEW ^ 4)
    (hmStar : 0 < mStar) (hm3 : 0 < m3)
    (hr1 : rInv < 1)
    (hm2eq : m2 = rInv * m3) (hmStar_lt_m2 : mStar < m2)
    (hmT_lo : m2 ≤ mTilde1) (hmT_hi : mTilde1 ≤ m3)
    (hK1 : K1 * mStar = mTilde1) (hK2 : K2 * mStar = m2) (hK3 : K3 * mStar = m3) :
    (45 * mPl ^ 2 * mStar ^ 2 = 6832 * piVal ^ 5 * vEW ^ 4) ∧
    (1 < K2 ∧ K2 < K3 ∧ K2 = rInv * K3 ∧ K2 ≤ K1 ∧ K1 ≤ K3) := by
  have hcleared : 45 * mPl ^ 2 * mStar ^ 2 = 6832 * piVal ^ 5 * vEW ^ 4 := by
    calc 45 * mPl ^ 2 * mStar ^ 2
        = 16 * piVal ^ 5 * (4 * gStar) * vEW ^ 4 := by linarith
      _ = 16 * piVal ^ 5 * 427 * vEW ^ 4 := by rw [hg]
      _ = 6832 * piVal ^ 5 * vEW ^ 4 := by ring
  have hK2_gt1 : 1 < K2 := by
    have h : 0 < (K2 - 1) * mStar := by linarith
    nlinarith
  have hm2_lt_m3 : m2 < m3 := by
    rw [hm2eq]; nlinarith
  have hK2_lt_K3 : K2 < K3 := by
    have h : 0 < (K3 - K2) * mStar := by linarith
    nlinarith
  have hK2_ratio : K2 = rInv * K3 := by
    have hsub : (K2 - rInv * K3) * mStar = 0 := by
      calc (K2 - rInv * K3) * mStar
          = K2 * mStar - rInv * (K3 * mStar) := by ring
        _ = m2 - rInv * m3 := by rw [hK2, hK3]
        _ = 0 := by rw [hm2eq]; ring
    rcases mul_eq_zero.mp hsub with h0 | hm0
    · linarith
    · linarith
  have hK2_le_K1 : K2 ≤ K1 := by
    have h : 0 ≤ (K1 - K2) * mStar := by linarith
    nlinarith
  have hK1_le_K3 : K1 ≤ K3 := by
    have h : 0 ≤ (K3 - K1) * mStar := by linarith
    nlinarith
  exact ⟨hcleared, hK2_gt1, hK2_lt_K3, hK2_ratio, hK2_le_K1, hK1_le_K3⟩

/-- **Theorem 7 (Dirac-vs-Majorana `F6` Separation Theorem):**
Separates the two `F6` `(1,1,1,0)` `χ_R` realizations algebraically:
1. **Dirac limit (`c_5 = 0`):** `M_1 = 0`, forcing BOTH `|m_{ββ}| = 0` identically AND
   Davidson–Ibarra `ε_1^{max} = 0` (eliminating standard thermal leptogenesis).
2. **Majorana `d = 5` limit (`c_5 > 0`, `M_1 Λ_{med} = c_5 v_R²`, `A_3 < A_2`):** simultaneously
   forces strictly positive `0 < (A_2 - A_3)² ≤ mbbSq A_2 A_3 cα` for ALL Majorana phases AND
   strictly positive `0 < ε_1^{max}`, `0 < η_B^{max}`. -/
theorem dirac_vs_majorana_f6_dichotomy
    (piVal vEW LamMed vR c5 M1 m3 A2 A3 cAlpha epsMax etaBMax : R)
    (hpi : 0 < piVal) (hvEW : 0 < vEW) (hLam : 0 < LamMed) (hvR : 0 < vR) (hm3 : 0 < m3)
    (hA2 : 0 < A2) (hA3 : 0 < A3) (hA32 : A3 < A2)
    (hlo : -1 ≤ cAlpha) (hhi : cAlpha ≤ 1)
    (hd5 : M1 * LamMed = c5 * vR ^ 2)
    (hDI : 8 * piVal * vEW ^ 2 * epsMax = 3 * M1 * m3)
    (hetaMax : 371063 * etaBMax = 3612 * epsMax) :
    (c5 = 0 → M1 = 0 ∧ epsMax = 0 ∧ etaBMax = 0) ∧
    (0 < c5 → 0 < M1 ∧ 0 < epsMax ∧ 0 < etaBMax ∧
      0 < (A2 - A3) ^ 2 ∧ (A2 - A3) ^ 2 ≤ mbbSq A2 A3 cAlpha) := by
  have hden : 0 < 8 * piVal * vEW ^ 2 := by
    have hv2 : 0 < vEW ^ 2 := sq_pos_of_pos hvEW
    have hpv : 0 < piVal * vEW ^ 2 := mul_pos hpi hv2
    linarith
  refine ⟨?_, ?_⟩
  · intro hc0
    have hM0 : M1 = 0 := by
      have h : M1 * LamMed = 0 := by rw [hd5, hc0]; ring
      rcases mul_eq_zero.mp h with h1 | h2
      · exact h1
      · linarith
    have he0 : epsMax = 0 := by
      have h : 8 * piVal * vEW ^ 2 * epsMax = 0 := by rw [hDI, hM0]; ring
      rcases mul_eq_zero.mp h with h1 | h2
      · linarith
      · exact h2
    have heta0 : etaBMax = 0 := by rw [he0] at hetaMax; linarith
    exact ⟨hM0, he0, heta0⟩
  · intro hcpos
    have hvR2 : 0 < vR ^ 2 := sq_pos_of_pos hvR
    have hMpos : 0 < M1 := by
      have hprod : 0 < c5 * vR ^ 2 := mul_pos hcpos hvR2
      nlinarith
    have hepos : 0 < epsMax := by
      have hnum : 0 < 3 * M1 * m3 := by
        have h1 : 0 < M1 * m3 := mul_pos hMpos hm3
        linarith
      nlinarith
    have hetapos : 0 < etaBMax := by linarith
    have hmbb := majorana_mbb_sq_extrema_and_nonzero_floor A2 A3 cAlpha hA2 hA3 hlo hhi
    exact ⟨hMpos, hepos, hetapos, (hmbb.2.2 hA32).1, hmbb.2.1.1⟩

end ThermalLeptogenesis

/-! ## Section 3: Honest `§3b-cond` Premise Carrier & Unified Capstone (`fake_retirements = 0`) -/

/-- **§3b-cond Honest Conditional Premise Carrier (`F6` + `F10`, ZERO global instances):**
Explicitly isolates the unfixed premises that remain genuinely conditional (`fake_retirements = 0`):
1. The high-scale Casas–Ibarra complex orthogonal matrix `R` (fixing `sin φ_{eff}` and `m̃_1`),
2. The low-energy Majorana phase `cα = cos α_{21} ∈ [-1, 1]`,
3. The dynamical UV completion of `F6`'s `d = 5` mediator at `Λ_{15}`, and
4. The surviving DUNE/Hyper-K-decidable `F10` octant binary choice (Branch A vs Branch B). -/
structure F6F10LeptogenesisAndMbbPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  /-- Constants & electroweak scale `v_{EW}² = 2 v_0²` (`F1`). -/
  piVal : R
  vEW : R
  v0 : R
  hpi : 0 < piVal
  hvEW : 0 < vEW
  hv0 : vEW ^ 2 = 2 * v0 ^ 2
  /-- `F6` `k_med = 15` `d = 5` double-seesaw parameters (`M_1 Λ_{15} = c_5 v_R²`, `c_5 > 0`). -/
  M1 : R
  Lam15 : R
  vR : R
  c5 : R
  hLam15 : 0 < Lam15
  hvR : 0 < vR
  hc5 : 0 < c5
  hd5 : M1 * Lam15 = c5 * vR ^ 2
  /-- `F3` hierarchical NO mass spectrum (`m_1 = 0`, `m_2 = r_{inv} m_3`, `0 < r_{inv} < 1`). -/
  rInv : R
  m2 : R
  m3 : R
  hm3 : 0 < m3
  hr0 : 0 < rInv
  hr1 : rInv < 1
  hm2eq : m2 = rInv * m3
  /-- `F10` PMNS electron-row weights (`A_2 = u_2 m_2 > u_3 m_3 = A_3`) and IO amplitudes. -/
  u2 : R
  u3 : R
  B1 : R
  B2 : R
  cNo : R
  cIo : R
  hA2 : 0 < u2 * m2
  hA3 : 0 < u3 * m3
  hA32 : u3 * m3 < u2 * m2
  hB1 : 0 < B1
  hB2 : 0 < B2
  hgap : u2 * m2 + u3 * m3 < B1 - B2
  hNoLo : -1 ≤ cNo
  hNoHi : cNo ≤ 1
  hIoLo : -1 ≤ cIo
  hIoHi : cIo ≤ 1
  /-- Leptogenesis observables & strong-washout parameters (`m_* < m_2 ≤ m̃_1 ≤ m_3`). -/
  epsMax : R
  etaBMax : R
  kappa : R
  sinPhi : R
  mStar : R
  mTilde1 : R
  K1 : R
  K2 : R
  K3 : R
  hDI : 8 * piVal * vEW ^ 2 * epsMax = 3 * M1 * m3
  hetaMax : 371063 * etaBMax = 3612 * epsMax
  hk0 : 0 ≤ kappa
  hk1 : kappa ≤ 1
  hs0 : 0 ≤ sinPhi
  hs1 : sinPhi ≤ 1
  hmStar : 0 < mStar
  hmStar_lt_m2 : mStar < m2
  hmT_lo : m2 ≤ mTilde1
  hmT_hi : mTilde1 ≤ m3
  hK1 : K1 * mStar = mTilde1
  hK2 : K2 * mStar = m2
  hK3 : K3 * mStar = m3

/-- **Theorem 8 (Master `F6` + `F10` Leptogenesis & Majorana `|m_{ββ}|` Conditional Capstone):**
Unconditionally derives from `F6F10LeptogenesisAndMbbPremise` (zero global instances,
`fake_retirements = 0`):
1. Strict Majorana anti-cancellation floor `0 < (u_2 m_2 - u_3 m_3)² ≤ mbbSq (u_2 m_2) (u_3 m_3) cNo`.
2. Strict NO-vs-IO band separation `mbbSq (u_2 m_2) (u_3 m_3) cNo < mbbSq B_1 B_2 cIo`.
3. Positive `k_med = 15` Majorana scale `0 < M_1`, Davidson–Ibarra ceiling `0 < ε_1^{max}`, and
   exact cleared SM baryon ceiling `371063 · 8 π v_{EW}² η_B^{max} = 10836 M_1 m_3` with
   `0 ≤ η_B^{max} κ sin φ ≤ η_B^{max}`.
4. Unconditional strong-washout hierarchy `1 < K_2 ≤ K_1 ≤ K_3` with `K_2 = r_{inv} K_3`. -/
theorem f6_f10_leptogenesis_and_mbb_conditional_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (P : F6F10LeptogenesisAndMbbPremise R) :
    (0 < (P.u2 * P.m2 - P.u3 * P.m3) ^ 2 ∧
     (P.u2 * P.m2 - P.u3 * P.m3) ^ 2 ≤ mbbSq (P.u2 * P.m2) (P.u3 * P.m3) P.cNo) ∧
    (mbbSq (P.u2 * P.m2) (P.u3 * P.m3) P.cNo < mbbSq P.B1 P.B2 P.cIo) ∧
    (0 < P.M1 ∧ 0 < P.epsMax ∧ 0 < P.etaBMax ∧
     371063 * (8 * P.piVal * P.vEW ^ 2 * P.etaBMax) = 10836 * P.M1 * P.m3 ∧
     0 ≤ P.etaBMax * P.kappa * P.sinPhi ∧ P.etaBMax * P.kappa * P.sinPhi ≤ P.etaBMax) ∧
    (1 < P.K2 ∧ P.K2 ≤ P.K1 ∧ P.K1 ≤ P.K3 ∧ P.K2 = P.rInv * P.K3) := by
  have hdich := dirac_vs_majorana_f6_dichotomy P.piVal P.vEW P.Lam15 P.vR P.c5 P.M1 P.m3
    (P.u2 * P.m2) (P.u3 * P.m3) P.cNo P.epsMax P.etaBMax
    P.hpi P.hvEW P.hLam15 P.hvR P.hm3 P.hA2 P.hA3 P.hA32 P.hNoLo P.hNoHi
    P.hd5 P.hDI P.hetaMax
  have hmaj := hdich.2 P.hc5
  have hno := (majorana_mbb_sq_extrema_and_nonzero_floor (P.u2 * P.m2) (P.u3 * P.m3) P.cNo
    P.hA2 P.hA3 P.hNoLo P.hNoHi).2.1.2
  have hio := (majorana_mbb_sq_extrema_and_nonzero_floor P.B1 P.B2 P.cIo
    P.hB1 P.hB2 P.hIoLo P.hIoHi).2.1.1
  have hsum_pos : 0 < P.u2 * P.m2 + P.u3 * P.m3 := by linarith [P.hA2, P.hA3]
  have hdiff_pos : 0 < P.B1 - P.B2 := by linarith [P.hgap]
  have hsq_lt : (P.u2 * P.m2 + P.u3 * P.m3) ^ 2 < (P.B1 - P.B2) ^ 2 := by nlinarith [P.hgap]
  have hsep : mbbSq (P.u2 * P.m2) (P.u3 * P.m3) P.cNo < mbbSq P.B1 P.B2 P.cIo :=
    lt_of_le_of_lt hno (lt_of_lt_of_le hsq_lt hio)
  have hDI0 : 8 * P.piVal * P.vEW ^ 2 * P.epsMax = 3 * P.M1 * (P.m3 - 0) := by
    simpa using P.hDI
  have hsph := sm_sphaleron_entropy_dilution_and_eta_b_cleared_ceiling
    P.piVal P.vEW P.M1 0 P.m3 P.epsMax P.etaBMax P.kappa P.sinPhi
    hmaj.2.1 hDI0 P.hetaMax P.hk0 P.hk1 P.hs0 P.hs1
  have hlock : 371063 * (8 * P.piVal * P.vEW ^ 2 * P.etaBMax) = 10836 * P.M1 * P.m3 := by
    simpa using hsph.2.1
  have hK2_gt1 : 1 < P.K2 := by
    have h : 0 < (P.K2 - 1) * P.mStar := by linarith [P.hK2, P.hmStar_lt_m2]
    nlinarith [P.hmStar]
  have hK2_le_K1 : P.K2 ≤ P.K1 := by
    have h : 0 ≤ (P.K1 - P.K2) * P.mStar := by linarith [P.hK1, P.hK2, P.hmT_lo]
    nlinarith [P.hmStar]
  have hK1_le_K3 : P.K1 ≤ P.K3 := by
    have h : 0 ≤ (P.K3 - P.K1) * P.mStar := by linarith [P.hK1, P.hK3, P.hmT_hi]
    nlinarith [P.hmStar]
  have hK2_ratio : P.K2 = P.rInv * P.K3 := by
    have hsub : (P.K2 - P.rInv * P.K3) * P.mStar = 0 := by
      calc (P.K2 - P.rInv * P.K3) * P.mStar
          = P.K2 * P.mStar - P.rInv * (P.K3 * P.mStar) := by ring
        _ = P.m2 - P.rInv * P.m3 := by rw [P.hK2, P.hK3]
        _ = 0 := by rw [P.hm2eq]; ring
    rcases mul_eq_zero.mp hsub with h0 | hm0
    · linarith
    · linarith [P.hmStar]
  exact ⟨⟨hmaj.2.2.2.1, hmaj.2.2.2.2⟩, hsep,
         ⟨hmaj.1, hmaj.2.1, hmaj.2.2.1, hlock, hsph.2.2.2.1, hsph.2.2.2.2⟩,
         ⟨hK2_gt1, hK2_le_K1, hK1_le_K3, hK2_ratio⟩⟩

end QOU.StandardModel.F6F10LeptogenesisAndMajoranaMbbBridge
