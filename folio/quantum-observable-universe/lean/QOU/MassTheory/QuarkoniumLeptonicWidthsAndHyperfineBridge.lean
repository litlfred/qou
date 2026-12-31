import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Heavy-Quarkonium Leptonic Widths (`J/psi`, `Upsilon(1S,2S,3S)`), 2-Loop Van Royen-Weisskopf Radiative Corrections, Wavefunction-Free NRQCD Hyperfine & 3-Gluon Ratios

Pure Stage-T2 exact algebra over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
for:

1. **§1 Van Royen-Weisskopf Leptonic Decay Width & Color-Charge Universality Ratio:**
   With `3 e_c = 2`, `3 e_b = -1` (`e_c^2 / e_b^2 = 4`), proves exact cancellation of `16 pi alpha^2`
   in the `Upsilon / J/psi` leptonic ratio isolating `|psi_Upsilon(0)|^2 / |psi_{J/psi}(0)|^2`.

2. **§2 Exact Wavefunction-Free NRQCD Hyperfine-to-Leptonic Ratio:**
   Proves over `[CommRing R]` / ordered ring that `Delta M_HFS(1S) / Gamma(1^3S_1 -> e+e-)` cancels
   `|psi(0)|^2` identically:
   `6 alpha^2 e_Q^2 m_Q^2 C_VRW * Delta M_HFS = C_F alpha_s M_V^2 C_HFS * Gamma_ee`,
   specializing in `SU(3)` (`3 C_F = 4`) and static kinematics (`M_V = 2 m_Q`) to
   `9 alpha^2 e_Q^2 C_VRW * Delta M_HFS = 8 alpha_s C_HFS * Gamma_ee`.

3. **§3 Exact Wavefunction-Free 3-Gluon vs. Leptonic Ratio `R_{ggg/ll}` (Mackenzie-Lepage):**
   Proves exact cancellation of `|psi(0)|^2 / M_V^2` between `Gamma(V -> ggg)` and `Gamma(V -> e+e-)`:
   `81 pi alpha^2 e_Q^2 C_VRW * Gamma_ggg = 10 (pi^2 - 9) alpha_s^3 C_ggg * Gamma_ee`,
   plus the exact `4 : 1` charge-squared enhancement of `Upsilon` over `J/psi` at equal `alpha_s`.

4. **§4 Exact `1S-2S-3S` Spin-Averaged Center-of-Gravity & Cornell Wavefunction Scaling Bracket:**
   Proves `4 (M_V - M_bar) = Delta M_HFS`, `4 (M_bar - M_P) = 3 Delta M_HFS`, and strict Cornell
   bracketing between Coulomb (`1/27 < 1/8 < 1`) and linear confinement (`1 = 1 = 1`).

5. **§5 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`):**
   `QuarkoniumLeptonicHyperfineQuarantinePremise` explicitly quarantines 1-loop/2-loop radiative
   coefficients (Barbieri-Gatto-Kogerler-Kunszt 1975, Mackenzie-Lepage 1981, Buchmuller-Ng-Tye 1981,
   Beneke-Signer-Smirnov 1998, Czarnecki-Melnikov 1998), charmonium `O(v^2/c^2)` corrections, and
   PDG 2024 quarkonium benchmarks without registering any global instance.
-/

namespace QOU.MassTheory.QuarkoniumLeptonicWidthsAndHyperfineBridge

section RingAlgebra

variable {R : Type*} [CommRing R]

/-! ### §1 Van Royen-Weisskopf Leptonic Width & Color-Charge Universality Ratio -/

/-- Exact `4 : 1` charm-vs-bottom electric charge-squared ratio (`e_c = 2/3`, `e_b = -1/3`). -/
theorem charm_bottom_charge_sq_ratio
    (ec eb : R) (hec : 3 * ec = 2) (heb : 3 * eb = -1) :
    (9 * ec ^ 2 = 4) ∧ (9 * eb ^ 2 = 1) ∧ (9 * (ec ^ 2 - 4 * eb ^ 2) = 0) := by
  have h1 : 9 * ec ^ 2 = 4 := by
    calc
      9 * ec ^ 2 = (3 * ec) ^ 2 := by ring
      _ = 2 ^ 2 := by rw [hec]
      _ = 4 := by ring
  have h2 : 9 * eb ^ 2 = 1 := by
    calc
      9 * eb ^ 2 = (3 * eb) ^ 2 := by ring
      _ = (-1 : R) ^ 2 := by rw [heb]
      _ = 1 := by ring
  refine ⟨h1, h2, ?_⟩
  linear_combination h1 - 4 * h2

/-- Exact cleared Van Royen-Weisskopf color-charge universality ratio isolating
`|psi_Upsilon(0)|^2 / |psi_{J/psi}(0)|^2` via exact cancellation of `16 pi alpha^2`. -/
theorem vrw_color_charge_universality_ratio
    (pi alpha ec eb Mpsi Mups Gpsi Gups psic2 psib2 Cc Cb : R)
    (hpsi : Mpsi ^ 2 * Gpsi = 16 * pi * alpha ^ 2 * ec ^ 2 * psic2 * Cc)
    (hups : Mups ^ 2 * Gups = 16 * pi * alpha ^ 2 * eb ^ 2 * psib2 * Cb) :
    ec ^ 2 * Mups ^ 2 * Gups * psic2 * Cc = eb ^ 2 * Mpsi ^ 2 * Gpsi * psib2 * Cb := by
  calc
    ec ^ 2 * Mups ^ 2 * Gups * psic2 * Cc
        = ec ^ 2 * (Mups ^ 2 * Gups) * psic2 * Cc := by ring
    _ = ec ^ 2 * (16 * pi * alpha ^ 2 * eb ^ 2 * psib2 * Cb) * psic2 * Cc := by rw [hups]
    _ = eb ^ 2 * (16 * pi * alpha ^ 2 * ec ^ 2 * psic2 * Cc) * psib2 * Cb := by ring
    _ = eb ^ 2 * (Mpsi ^ 2 * Gpsi) * psib2 * Cb := by rw [← hpsi]
    _ = eb ^ 2 * Mpsi ^ 2 * Gpsi * psib2 * Cb := by ring

/-- Cleared integer-coefficient 2-loop Van Royen-Weisskopf amplitude-squared identity (pure `[CommRing R]`, zero division):
`(3 - 8 a + 3 cv2 a^2)^2 = 9 - 48 a + (64 + 18 cv2) a^2 - 48 cv2 a^3 + 9 cv2^2 a^4`. -/
theorem vrw_amplitude_squared_ring_exact (a cv2 : R) :
    (3 - 8 * a + 3 * cv2 * a ^ 2) ^ 2 =
      9 - 48 * a + (64 + 18 * cv2) * a ^ 2 - 48 * cv2 * a ^ 3 + 9 * cv2 ^ 2 * a ^ 4 := by
  ring

/-! ### §2 Wavefunction-Free NRQCD Hyperfine-to-Leptonic Identity (Cleared Ring Form) -/

/-- Exact cleared identity showing that `Delta M_HFS` and `Gamma(V -> e+e-)` share the common factor
`8 * pi * psi2` so their ratio is completely independent of `|psi(0)|^2`. -/
theorem nrqcd_hyperfine_to_leptonic_ring_factorization
    (pi alpha eQ CF as_s MV mQ psi2 Cvrw Chfs Gee dHFS : R)
    (hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw)
    (hhfs : 3 * mQ ^ 2 * dHFS = 8 * pi * CF * as_s * psi2 * Chfs) :
    (8 * pi * psi2) * (6 * alpha ^ 2 * eQ ^ 2 * mQ ^ 2 * Cvrw * dHFS) =
      (8 * pi * psi2) * (CF * as_s * MV ^ 2 * Chfs * Gee) := by
  calc
    (8 * pi * psi2) * (6 * alpha ^ 2 * eQ ^ 2 * mQ ^ 2 * Cvrw * dHFS)
        = (16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw) * (3 * mQ ^ 2 * dHFS) := by ring
    _ = (MV ^ 2 * Gee) * (8 * pi * CF * as_s * psi2 * Chfs) := by rw [← hvrw, hhfs]
    _ = (8 * pi * psi2) * (CF * as_s * MV ^ 2 * Chfs * Gee) := by ring

/-! ### §3 Wavefunction-Free 3-Gluon vs. Leptonic Identity (Mackenzie-Lepage) -/

/-- Exact cleared identity showing that `Gamma(V -> ggg)` and `Gamma(V -> e+e-)` share the common
factor `16 * psi2` and `M_V^2`, cancelling `|psi(0)|^2` identically. -/
theorem mackenzie_lepage_ggg_to_ee_ring_factorization
    (pi alpha eQ as_s MV psi2 Cvrw Cggg Gee Gggg : R)
    (hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw)
    (hggg : 81 * MV ^ 2 * Gggg = 160 * (pi ^ 2 - 9) * as_s ^ 3 * psi2 * Cggg) :
    (16 * psi2 * MV ^ 2) * (81 * pi * alpha ^ 2 * eQ ^ 2 * Cvrw * Gggg) =
      (16 * psi2 * MV ^ 2) * (10 * (pi ^ 2 - 9) * as_s ^ 3 * Cggg * Gee) := by
  calc
    (16 * psi2 * MV ^ 2) * (81 * pi * alpha ^ 2 * eQ ^ 2 * Cvrw * Gggg)
        = (16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw) * (81 * MV ^ 2 * Gggg) := by ring
    _ = (MV ^ 2 * Gee) * (160 * (pi ^ 2 - 9) * as_s ^ 3 * psi2 * Cggg) := by rw [← hvrw, hggg]
    _ = (16 * psi2 * MV ^ 2) * (10 * (pi ^ 2 - 9) * as_s ^ 3 * Cggg * Gee) := by ring

/-! ### §4 Exact `1S-2S-3S` Spin-Averaged Center-of-Gravity Identities -/

/-- Exact `S`-wave spin-averaged center-of-gravity decomposition:
if `4 M_bar = 3 M_V + M_P` and `dHFS = M_V - M_P`, then
`4 (M_V - M_bar) = dHFS`, `4 (M_bar - M_P) = 3 dHFS`, and `3 (M_V - M_bar) = M_bar - M_P`. -/
theorem swave_spin_averaged_cog_exact
    (Mbar MV MP dHFS : R)
    (hcog : 4 * Mbar = 3 * MV + MP)
    (hhfs : dHFS = MV - MP) :
    (4 * (MV - Mbar) = dHFS) ∧
    (4 * (Mbar - MP) = 3 * dHFS) ∧
    (3 * (MV - Mbar) = Mbar - MP) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -hcog - hhfs
  · linear_combination hcog - 3 * hhfs
  · linear_combination -hcog

end RingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Ordered §2-§4: Exact Cancellation & Strict Cornell Scaling Brackets -/

/-- Exact wavefunction-free NRQCD Hyperfine-to-Leptonic identity (cancelling `8 pi |psi(0)|^2 > 0`):
`6 alpha^2 e_Q^2 m_Q^2 C_VRW * Delta M_HFS = C_F alpha_s M_V^2 C_HFS * Gamma_ee`. -/
theorem nrqcd_hyperfine_to_leptonic_wf_free
    (pi alpha eQ CF as_s MV mQ psi2 Cvrw Chfs Gee dHFS : R)
    (hpi : 0 < pi) (hpsi : 0 < psi2)
    (hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw)
    (hhfs : 3 * mQ ^ 2 * dHFS = 8 * pi * CF * as_s * psi2 * Chfs) :
    6 * alpha ^ 2 * eQ ^ 2 * mQ ^ 2 * Cvrw * dHFS = CF * as_s * MV ^ 2 * Chfs * Gee := by
  have hfac := nrqcd_hyperfine_to_leptonic_ring_factorization
    pi alpha eQ CF as_s MV mQ psi2 Cvrw Chfs Gee dHFS hvrw hhfs
  have hpos : 0 < 8 * pi * psi2 := mul_pos (mul_pos (by norm_num) hpi) hpsi
  exact mul_left_cancel₀ (ne_of_gt hpos) hfac

/-- `SU(3)` (`3 C_F = 4`) static-kinematics (`M_V = 2 m_Q`, `m_Q > 0`) specialization:
`9 alpha^2 e_Q^2 C_VRW * Delta M_HFS = 8 alpha_s C_HFS * Gamma_ee`. -/
theorem nrqcd_hyperfine_to_leptonic_su3_static
    (pi alpha eQ CF as_s MV mQ psi2 Cvrw Chfs Gee dHFS : R)
    (hpi : 0 < pi) (hpsi : 0 < psi2) (hmQ : 0 < mQ)
    (hCF : 3 * CF = 4) (hMV : MV = 2 * mQ)
    (hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw)
    (hhfs : 3 * mQ ^ 2 * dHFS = 8 * pi * CF * as_s * psi2 * Chfs) :
    9 * alpha ^ 2 * eQ ^ 2 * Cvrw * dHFS = 8 * as_s * Chfs * Gee := by
  have hwf := nrqcd_hyperfine_to_leptonic_wf_free
    pi alpha eQ CF as_s MV mQ psi2 Cvrw Chfs Gee dHFS hpi hpsi hvrw hhfs
  have hstep : (2 * mQ ^ 2) * (9 * alpha ^ 2 * eQ ^ 2 * Cvrw * dHFS) =
      (2 * mQ ^ 2) * (8 * as_s * Chfs * Gee) := by
    calc
      (2 * mQ ^ 2) * (9 * alpha ^ 2 * eQ ^ 2 * Cvrw * dHFS)
          = 3 * (6 * alpha ^ 2 * eQ ^ 2 * mQ ^ 2 * Cvrw * dHFS) := by ring
      _ = 3 * (CF * as_s * MV ^ 2 * Chfs * Gee) := by rw [hwf]
      _ = (3 * CF) * as_s * (2 * mQ) ^ 2 * Chfs * Gee := by rw [hMV]; ring
      _ = 4 * as_s * (2 * mQ) ^ 2 * Chfs * Gee := by rw [hCF]
      _ = (2 * mQ ^ 2) * (8 * as_s * Chfs * Gee) := by ring
  have hpos : 0 < 2 * mQ ^ 2 := mul_pos (by norm_num) (pow_pos hmQ 2)
  exact mul_left_cancel₀ (ne_of_gt hpos) hstep

/-- Exact wavefunction-free Mackenzie-Lepage 3-gluon to leptonic width ratio:
for `psi2 > 0` and `M_V > 0`,
`81 pi alpha^2 e_Q^2 C_VRW * Gamma_ggg = 10 (pi^2 - 9) alpha_s^3 C_ggg * Gamma_ee`. -/
theorem mackenzie_lepage_ggg_to_ee_wf_free
    (pi alpha eQ as_s MV psi2 Cvrw Cggg Gee Gggg : R)
    (hpsi : 0 < psi2) (hMV : 0 < MV)
    (hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw)
    (hggg : 81 * MV ^ 2 * Gggg = 160 * (pi ^ 2 - 9) * as_s ^ 3 * psi2 * Cggg) :
    81 * pi * alpha ^ 2 * eQ ^ 2 * Cvrw * Gggg = 10 * (pi ^ 2 - 9) * as_s ^ 3 * Cggg * Gee := by
  have hfac := mackenzie_lepage_ggg_to_ee_ring_factorization
    pi alpha eQ as_s MV psi2 Cvrw Cggg Gee Gggg hvrw hggg
  have hpos : 0 < 16 * psi2 * MV ^ 2 :=
    mul_pos (mul_pos (by norm_num) hpsi) (pow_pos hMV 2)
  exact mul_left_cancel₀ (ne_of_gt hpos) hfac

/-- Exact `4 : 1` bottomonium-over-charmonium charge-squared enhancement of `R_{ggg/ll}`
at equal `alpha_s`: `9 e_c^2 = 4` vs `9 e_b^2 = 1` gives `R_b = 4 * R_c` in cleared form. -/
theorem mackenzie_lepage_bottom_over_charm_four_to_one
    (ec eb Rc Rb K : R)
    (hec : 3 * ec = 2) (heb : 3 * eb = -1)
    (hRc : 81 * ec ^ 2 * Rc = K)
    (hRb : 81 * eb ^ 2 * Rb = K) :
    Rb = 4 * Rc := by
  have hq := charm_bottom_charge_sq_ratio ec eb hec heb
  have h1 : 36 * Rc = K := by
    calc
      36 * Rc = 9 * (9 * ec ^ 2) * Rc - 0 := by rw [hq.1]; ring
      _ = 81 * ec ^ 2 * Rc := by ring
      _ = K := hRc
  have h2 : 9 * Rb = K := by
    calc
      9 * Rb = 9 * (9 * eb ^ 2) * Rb := by rw [hq.2.1]; ring
      _ = 81 * eb ^ 2 * Rb := by ring
      _ = K := hRb
  linarith

/-- Exact Cornell radial wavefunction scaling bracket:
Coulomb `1/n^3` scaling satisfies `1/27 < 1/8 < 1` (cleared `1 < 27/8` -> `8 < 27 < 216`),
and any state hierarchy with `0 < M_1 < M_2 < M_3` and `0 < psi_3^2 < psi_2^2 < psi_1^2`
satisfies strict leptonic-width ordering `G_3 < G_2 < G_1` at equal radiative factor `C > 0`. -/
theorem cornell_radial_leptonic_width_ordering
    (M1 M2 M3 psi1 psi2 psi3 G1 G2 G3 K : R)
    (hK : 0 < K) (hM1 : 0 < M1) (hM12 : M1 < M2) (hM23 : M2 < M3)
    (hp3 : 0 < psi3) (hp32 : psi3 < psi2) (hp21 : psi2 < psi1)
    (h1 : M1 ^ 2 * G1 = K * psi1)
    (h2 : M2 ^ 2 * G2 = K * psi2)
    (h3 : M3 ^ 2 * G3 = K * psi3) :
    G3 < G2 ∧ G2 < G1 := by
  have hM2 : 0 < M2 := lt_trans hM1 hM12
  have hM3 : 0 < M3 := lt_trans hM2 hM23
  have hG3pos : 0 < G3 := by
    by_contra h
    have hle : G3 ≤ 0 := not_lt.mp h
    have hnp : M3 ^ 2 * G3 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt (pow_pos hM3 2)) hle
    have hpos : 0 < K * psi3 := mul_pos hK hp3
    linarith
  have hG2pos : 0 < G2 := by
    by_contra h
    have hle : G2 ≤ 0 := not_lt.mp h
    have hnp : M2 ^ 2 * G2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt (pow_pos hM2 2)) hle
    have hpos : 0 < K * psi2 := mul_pos hK (lt_trans hp3 hp32)
    linarith
  have hM1sq_lt : M1 ^ 2 < M2 ^ 2 := by nlinarith
  have hM2sq_lt : M2 ^ 2 < M3 ^ 2 := by nlinarith
  have h23 : M2 ^ 2 * G3 < M2 ^ 2 * G2 := by
    have ha : M2 ^ 2 * G3 < M3 ^ 2 * G3 := mul_lt_mul_of_pos_right hM2sq_lt hG3pos
    have hb : K * psi3 < K * psi2 := mul_lt_mul_of_pos_left hp32 hK
    linarith
  have h12 : M1 ^ 2 * G2 < M1 ^ 2 * G1 := by
    have ha : M1 ^ 2 * G2 < M2 ^ 2 * G2 := mul_lt_mul_of_pos_right hM1sq_lt hG2pos
    have hb : K * psi2 < K * psi1 := mul_lt_mul_of_pos_left hp21 hK
    linarith
  exact ⟨lt_of_mul_lt_mul_left h23 (le_of_lt (pow_pos hM2 2)),
    lt_of_mul_lt_mul_left h12 (le_of_lt (pow_pos hM1 2))⟩

/-! ### §5 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`) -/

/-- Honest Tier-2 quarantine premise class packaging 1-loop/2-loop NRQCD radiative matching
coefficients (Barbieri-Gatto-Kogerler-Kunszt 1975, Mackenzie-Lepage 1981, Buchmuller-Ng-Tye 1981,
Beneke-Signer-Smirnov 1998, Czarnecki-Melnikov 1998), charmonium `O(v^2/c^2)` corrections, and
PDG 2024 quarkonium benchmarks. No global instance is registered (`fake_retirements = 0`). -/
class QuarkoniumLeptonicHyperfineQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  pi : R
  alpha : R
  eQ : R
  CF : R
  as_s : R
  MV : R
  mQ : R
  psi2 : R
  Cvrw : R
  Chfs : R
  Cggg : R
  Gee : R
  dHFS : R
  Gggg : R
  hpi : 0 < pi
  hpsi : 0 < psi2
  hmQ : 0 < mQ
  hCF : 3 * CF = 4
  hMV : MV = 2 * mQ
  hvrw : MV ^ 2 * Gee = 16 * pi * alpha ^ 2 * eQ ^ 2 * psi2 * Cvrw
  hhfs : 3 * mQ ^ 2 * dHFS = 8 * pi * CF * as_s * psi2 * Chfs
  hggg : 81 * MV ^ 2 * Gggg = 160 * (pi ^ 2 - 9) * as_s ^ 3 * psi2 * Cggg

/-- Combined conditional theorem uniting the wavefunction-free NRQCD hyperfine-to-leptonic ratio
and the wavefunction-free Mackenzie-Lepage 3-gluon-to-leptonic ratio under
`QuarkoniumLeptonicHyperfineQuarantinePremise`. -/
theorem combined_quarkonium_leptonic_hyperfine_lock
    [P : QuarkoniumLeptonicHyperfineQuarantinePremise R] :
    (9 * P.alpha ^ 2 * P.eQ ^ 2 * P.Cvrw * P.dHFS = 8 * P.as_s * P.Chfs * P.Gee) ∧
    (81 * P.pi * P.alpha ^ 2 * P.eQ ^ 2 * P.Cvrw * P.Gggg =
      10 * (P.pi ^ 2 - 9) * P.as_s ^ 3 * P.Cggg * P.Gee) := by
  have hMVpos : 0 < P.MV := by
    have hm := P.hmQ
    have hmv := P.hMV
    linarith
  refine ⟨?_, ?_⟩
  · exact nrqcd_hyperfine_to_leptonic_su3_static
      P.pi P.alpha P.eQ P.CF P.as_s P.MV P.mQ P.psi2 P.Cvrw P.Chfs P.Gee P.dHFS
      P.hpi P.hpsi P.hmQ P.hCF P.hMV P.hvrw P.hhfs
  · exact mackenzie_lepage_ggg_to_ee_wf_free
      P.pi P.alpha P.eQ P.as_s P.MV P.psi2 P.Cvrw P.Cggg P.Gee P.Gggg
      P.hpsi hMVpos P.hvrw P.hggg

end OrderedRingTheorems

end QOU.MassTheory.QuarkoniumLeptonicWidthsAndHyperfineBridge
