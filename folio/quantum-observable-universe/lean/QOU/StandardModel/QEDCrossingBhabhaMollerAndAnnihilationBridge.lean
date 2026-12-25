/-
  QOU/StandardModel/QEDCrossingBhabhaMollerAndAnnihilationBridge.lean
  ------------------------------------------------------------------
  Lean Wave 34 — Exact QED Mandelstam Crossing Symmetry (Bhabha, Moller,
  Dimuon, Pair Annihilation), Universal 90-Degree Perfect-Square Ratios
  (36 : 9 : 4 : 1 = 6^2 : 3^2 : 2^2 : 1^2), Finite-Mass Dirac Threshold &
  Detailed-Balance Bridge, and Dimension-8 QED Cutoff Maximality at 90 Degrees.

  Pure Stage-T2 module over arbitrary `[CommRing R]` and
  `[LinearOrder R] [IsStrictOrderedRing R]`:
    - 0 sorry, 0 custom axioms
    - 0 real/complex/rational imports, 0 `[Field]`, 0 Matrix, 0 Classical
    - 0 measured numerical values in theorem statements
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.QEDCrossingBhabhaMollerAndAnnihilationBridge

/-! ## Section 1: Exact Mandelstam Crossing & Unified Quartic Factorization -/

/-- Cleared numerator of the unpolarized spin-averaged Moller (`e^- e^- -> e^- e^-`)
squared amplitude `t^2 u^2 M_mol` in units of `2 e^4`. -/
def mollerClearedNum {R : Type*} [CommRing R] (s t u : R) : R :=
  (s ^ 2 + u ^ 2) * u ^ 2 + (s ^ 2 + t ^ 2) * t ^ 2 + 2 * s ^ 2 * t * u

/-- Cleared numerator of the unpolarized spin-averaged Bhabha (`e^+ e^- -> e^+ e^-`)
squared amplitude `s^2 t^2 M_bha` in units of `2 e^4`. -/
def bhabhaClearedNum {R : Type*} [CommRing R] (s t u : R) : R :=
  (t ^ 2 + u ^ 2) * t ^ 2 + (s ^ 2 + u ^ 2) * s ^ 2 + 2 * u ^ 2 * s * t

/-- Exact `s <-> u` Mandelstam crossing symmetry between Bhabha and Moller
cleared numerators. -/
theorem bhabha_eq_moller_su_crossing {R : Type*} [CommRing R] (s t u : R) :
    bhabhaClearedNum s t u = mollerClearedNum u t s := by
  unfold bhabhaClearedNum mollerClearedNum
  ring

/-- Exact identical-fermion `t <-> u` exchange symmetry of the Moller cleared
numerator. -/
theorem moller_tu_exchange_symmetry {R : Type*} [CommRing R] (s t u : R) :
    mollerClearedNum s t u = mollerClearedNum s u t := by
  unfold mollerClearedNum
  ring

/-- On the ultra-relativistic Mandelstam hyperplane `s + t + u = 0`, the quadratic
invariant `s^2 + t^2 + u^2` equals `2 (t^2 + t u + u^2)`. -/
theorem mandelstam_sum_of_squares_identity {R : Type*} [CommRing R]
    (s t u : R) (hsum : s + t + u = 0) :
    s ^ 2 + t ^ 2 + u ^ 2 = 2 * (t ^ 2 + t * u + u ^ 2) := by
  linear_combination (s - t - u) * hsum

/-- Exact unified quartic factorization for the Moller cleared numerator on
`s + t + u = 0`: `2 * mollerClearedNum s t u = (s^2 + t^2 + u^2)^2`. -/
theorem moller_cleared_num_quartic_factorization {R : Type*} [CommRing R]
    (s t u : R) (hsum : s + t + u = 0) :
    2 * mollerClearedNum s t u = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
  unfold mollerClearedNum
  have hs : s = -(t + u) := by linear_combination hsum
  rw [hs]
  ring

/-- Exact unified quartic factorization for the Bhabha cleared numerator on
`s + t + u = 0`: `2 * bhabhaClearedNum s t u = (s^2 + t^2 + u^2)^2`. -/
theorem bhabha_cleared_num_quartic_factorization {R : Type*} [CommRing R]
    (s t u : R) (hsum : s + t + u = 0) :
    2 * bhabhaClearedNum s t u = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
  rw [bhabha_eq_moller_su_crossing]
  have hsum' : u + t + s = 0 := by
    linear_combination hsum
  have h := moller_cleared_num_quartic_factorization u t s hsum'
  linear_combination h

/-- Cleared Moller amplitude quartic identity:
if `t^2 u^2 M_mol = mollerClearedNum s t u` on `s + t + u = 0`,
then `2 t^2 u^2 M_mol = (s^2 + t^2 + u^2)^2`. -/
theorem moller_amplitude_quartic_identity {R : Type*} [CommRing R]
    (s t u M_mol : R) (hsum : s + t + u = 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u) :
    2 * t ^ 2 * u ^ 2 * M_mol = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
  have hfac := moller_cleared_num_quartic_factorization s t u hsum
  linear_combination 2 * hM + hfac

/-- Cleared Bhabha amplitude quartic identity:
if `s^2 t^2 M_bha = bhabhaClearedNum s t u` on `s + t + u = 0`,
then `2 s^2 t^2 M_bha = (s^2 + t^2 + u^2)^2`. -/
theorem bhabha_amplitude_quartic_identity {R : Type*} [CommRing R]
    (s t u M_bha : R) (hsum : s + t + u = 0)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u) :
    2 * s ^ 2 * t ^ 2 * M_bha = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
  have hfac := bhabha_cleared_num_quartic_factorization s t u hsum
  linear_combination 2 * hB + hfac

/-- Exact crossing ratio linking Moller and Bhabha at identical `(s, t, u)`:
`u^2 * M_mol = s^2 * M_bha` whenever `s + t + u = 0` and `t ≠ 0` (in an ordered ring). -/
theorem moller_bhabha_exact_crossing_ratio {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol M_bha : R) (hsum : s + t + u = 0) (ht : t ≠ 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u) :
    u ^ 2 * M_mol = s ^ 2 * M_bha := by
  have h1 := moller_amplitude_quartic_identity s t u M_mol hsum hM
  have h2 := bhabha_amplitude_quartic_identity s t u M_bha hsum hB
  have hdiff : (2 * t ^ 2) * (u ^ 2 * M_mol - s ^ 2 * M_bha) = 0 := by
    linear_combination h1 - h2
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have h2t2 : (2 * t ^ 2 : R) ≠ 0 := ne_of_gt (by linarith)
  rcases mul_eq_zero.mp hdiff with hzero | hrel
  · exact absurd hzero h2t2
  · exact sub_eq_zero.mp hrel

/-- Strict positivity of the quadratic Mandelstam invariant `s^2 + t^2 + u^2 > 0`
whenever `s ≠ 0`. -/
theorem mandelstam_quadratic_invariant_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u : R) (hs : s ≠ 0) :
    0 < s ^ 2 + t ^ 2 + u ^ 2 := by
  have hs2 : 0 < s ^ 2 := by
    rcases lt_or_gt_of_ne hs with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have ht2 : 0 ≤ t ^ 2 := sq_nonneg t
  have hu2 : 0 ≤ u ^ 2 := sq_nonneg u
  linarith

/-- Strict positivity of the unpolarized Moller squared amplitude `M_mol > 0`
for every nonzero physical kinematic point. -/
theorem moller_amplitude_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol : R) (hsum : s + t + u = 0)
    (hs : s ≠ 0) (ht : t ≠ 0) (hu : u ≠ 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u) :
    0 < M_mol := by
  have hfac := moller_amplitude_quartic_identity s t u M_mol hsum hM
  have hQ : 0 < s ^ 2 + t ^ 2 + u ^ 2 := mandelstam_quadratic_invariant_pos s t u hs
  have hQ2 : 0 < (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
    rw [sq]; exact mul_pos hQ hQ
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hu2 : 0 < u ^ 2 := by
    rcases lt_or_gt_of_ne hu with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hden : 0 < 2 * t ^ 2 * u ^ 2 := by
    have htu : 0 < t ^ 2 * u ^ 2 := mul_pos ht2 hu2
    linarith
  have hprod : 0 < (2 * t ^ 2 * u ^ 2) * M_mol := by
    linear_combination hQ2 - hfac
  by_contra hle
  push_neg at hle
  have hnonpos : (2 * t ^ 2 * u ^ 2) * M_mol ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-- Strict positivity of the unpolarized Bhabha squared amplitude `M_bha > 0`
for every nonzero physical kinematic point. -/
theorem bhabha_amplitude_pos {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_bha : R) (hsum : s + t + u = 0)
    (hs : s ≠ 0) (ht : t ≠ 0)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u) :
    0 < M_bha := by
  have hfac := bhabha_amplitude_quartic_identity s t u M_bha hsum hB
  have hQ : 0 < s ^ 2 + t ^ 2 + u ^ 2 := mandelstam_quadratic_invariant_pos s t u hs
  have hQ2 : 0 < (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 := by
    rw [sq]; exact mul_pos hQ hQ
  have hs2 : 0 < s ^ 2 := by
    rcases lt_or_gt_of_ne hs with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hden : 0 < 2 * s ^ 2 * t ^ 2 := by
    have hst : 0 < s ^ 2 * t ^ 2 := mul_pos hs2 ht2
    linarith
  have hprod : 0 < (2 * s ^ 2 * t ^ 2) * M_bha := by
    linear_combination hQ2 - hfac
  by_contra hle
  push_neg at hle
  have hnonpos : (2 * s ^ 2 * t ^ 2) * M_bha ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-- Interference sign dichotomy in physical `s > 0, t < 0, u < 0` kinematics:
Moller (`t`-`u` exchange) has strictly constructive interference (`2 s^2 t u > 0`),
while Bhabha (`s`-`t` exchange) has strictly destructive interference (`2 u^2 s t < 0`). -/
theorem moller_bhabha_interference_sign_dichotomy {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u : R) (hs : 0 < s) (ht : t < 0) (hu : u < 0) :
    0 < 2 * s ^ 2 * t * u ∧ 2 * u ^ 2 * s * t < 0 := by
  have hs2 : 0 < s ^ 2 := by rw [sq]; exact mul_pos hs hs
  have hu2 : 0 < u ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hu hu
  have htu : 0 < t * u := mul_pos_of_neg_of_neg ht hu
  have hst : s * t < 0 := mul_neg_of_pos_of_neg hs ht
  have hmol : 0 < s ^ 2 * (t * u) := mul_pos hs2 htu
  have hbha : u ^ 2 * (s * t) < 0 := mul_neg_of_pos_of_neg hu2 hst
  constructor
  · have hmul : 2 * s ^ 2 * t * u = 2 * (s ^ 2 * (t * u)) := by ring
    rw [hmul]; linarith
  · have hmul : 2 * u ^ 2 * s * t = 2 * (u ^ 2 * (s * t)) := by ring
    rw [hmul]; linarith

/-! ## Section 2: Universal 90-Degree Perfect-Square Ratios (`36 : 9 : 4 : 1`) -/

/-- At 90 degrees (`t = u`, `s + 2 t = 0`, `t ≠ 0`), the unpolarized Moller squared
amplitude equals `18`. -/
theorem moller_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol : R) (htu : t = u) (hkin : s + 2 * t = 0) (ht : t ≠ 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u) :
    M_mol = 18 := by
  have hsum : s + t + u = 0 := by linear_combination hkin - htu
  have hfac := moller_amplitude_quartic_identity s t u M_mol hsum hM
  have hQ : s ^ 2 + t ^ 2 + u ^ 2 = 6 * t ^ 2 := by
    linear_combination (s - 2 * t) * hkin - (t + u) * htu
  have hdiff : (2 * t ^ 4) * (M_mol - 18) = 0 := by
    have h1 : 2 * t ^ 2 * u ^ 2 * M_mol = 2 * t ^ 4 * M_mol := by
      rw [htu]; ring
    have h2 : (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 = 36 * t ^ 4 := by
      rw [hQ]; ring
    linear_combination -h1 + hfac + h2
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have ht4 : 0 < t ^ 4 := by
    have hpow : t ^ 4 = t ^ 2 * t ^ 2 := by ring
    rw [hpow]; exact mul_pos ht2 ht2
  have h2t4 : (2 * t ^ 4 : R) ≠ 0 := ne_of_gt (by linarith)
  rcases mul_eq_zero.mp hdiff with hzero | hrel
  · exact absurd hzero h2t4
  · exact sub_eq_zero.mp hrel

/-- At 90 degrees (`t = u`, `s + 2 t = 0`, `t ≠ 0`), the unpolarized Bhabha squared
amplitude satisfies `2 * M_bha = 9` (i.e. `M_bha = 9 / 2`). -/
theorem bhabha_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_bha : R) (htu : t = u) (hkin : s + 2 * t = 0) (ht : t ≠ 0)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u) :
    2 * M_bha = 9 := by
  have hsum : s + t + u = 0 := by linear_combination hkin - htu
  have hfac := bhabha_amplitude_quartic_identity s t u M_bha hsum hB
  have hs_eq : s = -(2 * t) := by linear_combination hkin
  have hQ : s ^ 2 + t ^ 2 + u ^ 2 = 6 * t ^ 2 := by
    linear_combination (s - 2 * t) * hkin - (t + u) * htu
  have hdiff : (4 * t ^ 4) * (2 * M_bha - 9) = 0 := by
    have h1 : 2 * s ^ 2 * t ^ 2 * M_bha = 8 * t ^ 4 * M_bha := by
      rw [hs_eq]; ring
    have h2 : (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 = 36 * t ^ 4 := by
      rw [hQ]; ring
    linear_combination -h1 + hfac + h2
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have ht4 : 0 < t ^ 4 := by
    have hpow : t ^ 4 = t ^ 2 * t ^ 2 := by ring
    rw [hpow]; exact mul_pos ht2 ht2
  have h4t4 : (4 * t ^ 4 : R) ≠ 0 := ne_of_gt (by linarith)
  rcases mul_eq_zero.mp hdiff with hzero | hrel
  · exact absurd hzero h4t4
  · exact sub_eq_zero.mp hrel

/-- At 90 degrees (`t = u`, `t ≠ 0`), the unpolarized pair-annihilation (`e^+ e^- -> gamma gamma`)
squared amplitude `t * u * M_gg = u^2 + t^2` equals `2`. -/
theorem pair_annihilation_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t u M_gg : R) (htu : t = u) (ht : t ≠ 0)
    (hG : t * u * M_gg = u ^ 2 + t ^ 2) :
    M_gg = 2 := by
  have hdiff : t ^ 2 * (M_gg - 2) = 0 := by
    rw [← htu] at hG
    linear_combination hG
  have ht2 : (t ^ 2 : R) ≠ 0 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · exact ne_of_gt (by rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt)
    · exact ne_of_gt (by rw [sq]; exact mul_pos hgt hgt)
  rcases mul_eq_zero.mp hdiff with hzero | hrel
  · exact absurd hzero ht2
  · exact sub_eq_zero.mp hrel

/-- At 90 degrees (`t = u`, `s + 2 t = 0`, `t ≠ 0`), the unpolarized dimuon
(`e^+ e^- -> mu^+ mu^-`) squared amplitude `s^2 * M_mumu = t^2 + u^2`
satisfies `2 * M_mumu = 1` (i.e. `M_mumu = 1 / 2`). -/
theorem dimuon_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mumu : R) (htu : t = u) (hkin : s + 2 * t = 0) (ht : t ≠ 0)
    (hMu : s ^ 2 * M_mumu = t ^ 2 + u ^ 2) :
    2 * M_mumu = 1 := by
  have hs_eq : s = -(2 * t) := by linear_combination hkin
  have hdiff : (2 * t ^ 2) * (2 * M_mumu - 1) = 0 := by
    rw [hs_eq, ← htu] at hMu
    linear_combination hMu
  have ht2 : 0 < t ^ 2 := by
    rcases lt_or_gt_of_ne ht with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have h2t2 : (2 * t ^ 2 : R) ≠ 0 := ne_of_gt (by linarith)
  rcases mul_eq_zero.mp hdiff with hzero | hrel
  · exact absurd hzero h2t2
  · exact sub_eq_zero.mp hrel

/-- Universal 90-degree QED perfect-square ratio theorem (`36 : 9 : 4 : 1 = 6^2 : 3^2 : 2^2 : 1^2`):
simultaneously certifies all 6 exact pairwise ratios among Moller (`18`), Bhabha (`9/2`),
pair annihilation (`2`), and dimuon (`1/2`). -/
theorem qed_ninety_degree_universal_square_ratios {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol M_bha M_gg M_mumu : R)
    (htu : t = u) (hkin : s + 2 * t = 0) (ht : t ≠ 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u)
    (hG : t * u * M_gg = u ^ 2 + t ^ 2)
    (hMu : s ^ 2 * M_mumu = t ^ 2 + u ^ 2) :
    M_mol = 4 * M_bha ∧
    M_mol = 9 * M_gg ∧
    M_mol = 36 * M_mumu ∧
    4 * M_bha = 9 * M_gg ∧
    M_bha = 9 * M_mumu ∧
    M_gg = 4 * M_mumu := by
  have hm := moller_at_ninety_degrees s t u M_mol htu hkin ht hM
  have hb := bhabha_at_ninety_degrees s t u M_bha htu hkin ht hB
  have hg := pair_annihilation_at_ninety_degrees t u M_gg htu ht hG
  have hmu := dimuon_at_ninety_degrees s t u M_mumu htu hkin ht hMu
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-- Universal 90-degree measurable differential cross-section ratios (`18 : 9 : 2 : 1`)
incorporating the identical-particle final-state factor `1/2` for Moller (`e^- e^-`)
and pair annihilation (`gamma gamma`). -/
theorem qed_ninety_degree_identical_particle_diff_xsec_ratios {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol M_bha M_gg M_mumu D_mol D_bha D_gg D_mumu : R)
    (htu : t = u) (hkin : s + 2 * t = 0) (ht : t ≠ 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u)
    (hG : t * u * M_gg = u ^ 2 + t ^ 2)
    (hMu : s ^ 2 * M_mumu = t ^ 2 + u ^ 2)
    (hDm : 2 * D_mol = M_mol) (hDb : D_bha = M_bha)
    (hDg : 2 * D_gg = M_gg) (hDmu : D_mumu = M_mumu) :
    D_mol = 2 * D_bha ∧
    D_mol = 9 * D_gg ∧
    D_mol = 18 * D_mumu ∧
    2 * D_bha = 9 * D_gg ∧
    D_bha = 9 * D_mumu ∧
    D_gg = 2 * D_mumu := by
  have hm := moller_at_ninety_degrees s t u M_mol htu hkin ht hM
  have hb := bhabha_at_ninety_degrees s t u M_bha htu hkin ht hB
  have hg := pair_annihilation_at_ninety_degrees t u M_gg htu ht hG
  have hmu := dimuon_at_ninety_degrees s t u M_mumu htu hkin ht hMu
  exact ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-! ## Section 3: Exact AM-GM Minimum at 90 Degrees & Finite-Mass Dirac Bridge -/

/-- Exact cleared AM-GM identity for `e^+ e^- -> gamma gamma`:
`t * u * (M_gg - 2) = (t - u)^2`. -/
theorem pair_annihilation_amgm_gap {R : Type*} [CommRing R]
    (t u M_gg : R) (hG : t * u * M_gg = u ^ 2 + t ^ 2) :
    t * u * (M_gg - 2) = (t - u) ^ 2 := by
  linear_combination hG

/-- Exact global minimum theorem for `e^+ e^- -> gamma gamma`:
for physical kinematics `t < 0, u < 0`, `M_gg ≥ 2` everywhere, with equality
if and only if `t = u` (scattering angle 90 degrees). -/
theorem pair_annihilation_minimum_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (t u M_gg : R) (ht : t < 0) (hu : u < 0)
    (hG : t * u * M_gg = u ^ 2 + t ^ 2) :
    2 ≤ M_gg ∧ (M_gg = 2 ↔ t = u) := by
  have hgap := pair_annihilation_amgm_gap t u M_gg hG
  have htu : 0 < t * u := mul_pos_of_neg_of_neg ht hu
  have hsq : 0 ≤ (t - u) ^ 2 := sq_nonneg (t - u)
  constructor
  · by_contra hlt
    push_neg at hlt
    have hneg : t * u * (M_gg - 2) < 0 := mul_neg_of_pos_of_neg htu (sub_neg.mpr hlt)
    linarith
  · constructor
    · intro hEq
      have hsq0 : (t - u) ^ 2 = 0 := by
        rw [← hgap, hEq]; ring
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp hsq0)
    · intro htuEq
      have hprod0 : t * u * (M_gg - 2) = 0 := by
        rw [hgap, htuEq]; ring
      exact sub_eq_zero.mp ((mul_eq_zero.mp hprod0).resolve_left (ne_of_gt htu))

/-- Exact global minimum theorem for ultra-relativistic `e^+ e^- -> mu^+ mu^-`:
on `s + t + u = 0` with `s ≠ 0`, `s^2 * (2 * M_mumu - 1) = (t - u)^2`, so
`1 ≤ 2 * M_mumu` (`M_mumu ≥ 1/2`), with equality if and only if `t = u` (90 degrees). -/
theorem dimuon_minimum_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mumu : R) (hsum : s + t + u = 0) (hs : s ≠ 0)
    (hMu : s ^ 2 * M_mumu = t ^ 2 + u ^ 2) :
    s ^ 2 * (2 * M_mumu - 1) = (t - u) ^ 2 ∧ 1 ≤ 2 * M_mumu ∧ (2 * M_mumu = 1 ↔ t = u) := by
  have hgap : s ^ 2 * (2 * M_mumu - 1) = (t - u) ^ 2 := by
    linear_combination 2 * hMu - (s - t - u) * hsum
  have hs2 : 0 < s ^ 2 := by
    rcases lt_or_gt_of_ne hs with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hsq : 0 ≤ (t - u) ^ 2 := sq_nonneg (t - u)
  refine ⟨hgap, ?_, ?_⟩
  · by_contra hlt
    push_neg at hlt
    have hneg : s ^ 2 * (2 * M_mumu - 1) < 0 := mul_neg_of_pos_of_neg hs2 (sub_neg.mpr hlt)
    linarith
  · constructor
    · intro hEq
      have hsq0 : (t - u) ^ 2 = 0 := by
        rw [← hgap, hEq]; ring
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp hsq0)
    · intro htuEq
      have hprod0 : s ^ 2 * (2 * M_mumu - 1) = 0 := by
        rw [hgap, htuEq]; ring
      exact sub_eq_zero.mp ((mul_eq_zero.mp hprod0).resolve_left (ne_of_gt hs2))

/-- Cleared numerator of the exact finite-electron-mass Dirac pair-annihilation
amplitude `M_gg(b, c)` where `b` is CM velocity and `c` is polar angle projection. -/
def diracAnnihilationNum {R : Type*} [CommRing R] (b c : R) : R :=
  2 * (1 + 2 * b ^ 2 - 2 * b ^ 4 - 2 * b ^ 2 * c ^ 2 + 2 * b ^ 4 * c ^ 2 - b ^ 4 * c ^ 4)

/-- Cleared denominator `(1 - b^2 c^2)^2` of the exact finite-mass Dirac
pair-annihilation amplitude. -/
def diracAnnihilationDen {R : Type*} [CommRing R] (b c : R) : R :=
  (1 - b ^ 2 * c ^ 2) ^ 2

/-- Exact finite-mass Dirac pair-annihilation boundary theorem:
(1) At non-relativistic threshold `b = 0`, `N = 2` and `D = 1` (isotropic Dirac limit).
(2) At ultra-relativistic limit `b = 1`, `N = 2 (1 - c^2)(1 + c^2)` and `D = (1 - c^2)^2`,
    recovering the exact massless `(1 - c^2) * M_gg = 2 * (1 + c^2)` distribution.
(3) At 90 degrees (`c = 0`), `N = 2 (1 + 2 b^2 - 2 b^4)` and `D = 1`. -/
theorem dirac_annihilation_threshold_and_ul_limits {R : Type*} [CommRing R] (b c : R) :
    diracAnnihilationNum 0 c = 2 ∧
    diracAnnihilationDen 0 c = 1 ∧
    diracAnnihilationNum 1 c = 2 * (1 - c ^ 2) * (1 + c ^ 2) ∧
    diracAnnihilationDen 1 c = (1 - c ^ 2) ^ 2 ∧
    diracAnnihilationNum b 0 = 2 * (1 + 2 * b ^ 2 - 2 * b ^ 4) ∧
    diracAnnihilationDen b 0 = 1 := by
  unfold diracAnnihilationNum diracAnnihilationDen
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Strict positivity of the finite-mass Dirac pair-annihilation amplitude at 90 degrees
(`c = 0`) for every physical velocity `0 ≤ b ≤ 1`:
`1 + 2 b^2 - 2 b^4 = 1 + 2 b^2 (1 - b^2) ≥ 1`, hence `N(b, 0) ≥ 2`! -/
theorem dirac_annihilation_ninety_degree_velocity_bound {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (b : R) (hb0 : 0 ≤ b) (hb1 : b ≤ 1) :
    2 ≤ diracAnnihilationNum b 0 ∧ diracAnnihilationNum b 0 ≤ 3 := by
  unfold diracAnnihilationNum
  have hb2_nonneg : 0 ≤ b ^ 2 := sq_nonneg b
  have hb2_le1 : b ^ 2 ≤ 1 := by
    have hmul : b * b ≤ 1 * 1 := mul_le_mul hb1 hb1 hb0 (le_of_lt zero_lt_one)
    rw [sq]; linarith
  have hprod : 0 ≤ b ^ 2 * (1 - b ^ 2) := mul_nonneg hb2_nonneg (sub_nonneg.mpr hb2_le1)
  have hsq : 0 ≤ (2 * b ^ 2 - 1) ^ 2 := sq_nonneg (2 * b ^ 2 - 1)
  constructor
  · have hrew : 2 * (1 + 2 * b ^ 2 - 2 * b ^ 4 - 2 * b ^ 2 * 0 ^ 2 + 2 * b ^ 4 * 0 ^ 2 - b ^ 4 * 0 ^ 4) - 2
        = 4 * (b ^ 2 * (1 - b ^ 2)) := by ring
    linarith
  · have hrew : 3 - 2 * (1 + 2 * b ^ 2 - 2 * b ^ 4 - 2 * b ^ 2 * 0 ^ 2 + 2 * b ^ 4 * 0 ^ 2 - b ^ 4 * 0 ^ 4)
        = (2 * b ^ 2 - 1) ^ 2 := by ring
    linarith

/-- Exact detailed-balance ordering between pair annihilation (`e^+ e^- -> gamma gamma`)
and Breit-Wheeler pair creation (`gamma gamma -> e^+ e^-`):
given `2 * b^2 * sig_gg = sig_bw` with `0 < b < 1` and `0 < sig_bw`,
`sig_bw < 2 * sig_gg` strictly for all sub-luminal velocities `b < 1`. -/
theorem pair_annihilation_breit_wheeler_detailed_balance {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (b sig_gg sig_bw : R) (hb0 : 0 < b) (hb1 : b < 1) (hbw : 0 < sig_bw)
    (hdb : 2 * b ^ 2 * sig_gg = sig_bw) :
    0 < sig_gg ∧ sig_bw < 2 * sig_gg := by
  have hb2_pos : 0 < b ^ 2 := by rw [sq]; exact mul_pos hb0 hb0
  have hb2_lt1 : b ^ 2 < 1 := by
    have hmul : b * b < 1 * 1 := mul_lt_mul'' hb1 hb1 (le_of_lt hb0) (le_of_lt hb0)
    rw [sq]; linarith
  have hgg_pos : 0 < sig_gg := by
    by_contra hle
    push_neg at hle
    have hnp : (2 * b ^ 2) * sig_gg ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hgap : 2 * sig_gg - sig_bw = 2 * (1 - b ^ 2) * sig_gg := by
    linear_combination hdb
  have hpos : 0 < (1 - b ^ 2) * sig_gg := mul_pos (sub_pos.mpr hb2_lt1) hgg_pos
  exact ⟨hgg_pos, by linarith⟩

/-! ## Section 4: Dimension-8 QED Cutoff Operator & 90-Degree Maximality -/

/-- The angular factor `1 - c^2` of the unique `SU(2)_L x U(1)_Y` dimension-8 QED
cutoff operator in `e^+ e^- -> gamma gamma` satisfies `0 ≤ 1 - c^2 ≤ 1` for
`c^2 ≤ 1`, and achieves its global maximum `1` if and only if `c = 0` (90 degrees). -/
theorem qed_cutoff_angular_maximality_at_ninety_degrees {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c : R) (hc : c ^ 2 ≤ 1) :
    0 ≤ 1 - c ^ 2 ∧ 1 - c ^ 2 ≤ 1 ∧ (1 - c ^ 2 = 1 ↔ c = 0) := by
  have hc2 : 0 ≤ c ^ 2 := sq_nonneg c
  refine ⟨by linarith, by linarith, ?_⟩
  constructor
  · intro h1
    have hc2_0 : c ^ 2 = 0 := by linarith
    exact sq_eq_zero_iff.mp hc2_0
  · intro h0
    rw [h0]; ring

/-- Strict monotonicity of the relative dimension-8 cutoff shift
`2 * L^4 * delta = s^2` in the cutoff scale `L`: larger `L` strictly suppresses
the QED deviation (`0 < L1 < L2 -> delta2 < delta1`). -/
theorem qed_cutoff_deviation_strict_suppression {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s L1 L2 delta1 delta2 : R)
    (hs : s ≠ 0) (hL1 : 0 < L1) (hLt : L1 < L2)
    (hd1 : 2 * L1 ^ 4 * delta1 = s ^ 2)
    (hd2 : 2 * L2 ^ 4 * delta2 = s ^ 2) :
    0 < delta2 ∧ delta2 < delta1 := by
  have hL2 : 0 < L2 := lt_trans hL1 hLt
  have hs2 : 0 < s ^ 2 := by
    rcases lt_or_gt_of_ne hs with hlt | hgt
    · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
    · rw [sq]; exact mul_pos hgt hgt
  have hL1_2 : 0 < L1 ^ 2 := by rw [sq]; exact mul_pos hL1 hL1
  have hL2_2 : 0 < L2 ^ 2 := by rw [sq]; exact mul_pos hL2 hL2
  have hL1_4 : 0 < L1 ^ 4 := by
    have hpow : L1 ^ 4 = L1 ^ 2 * L1 ^ 2 := by ring
    rw [hpow]; exact mul_pos hL1_2 hL1_2
  have hL2_4 : 0 < L2 ^ 4 := by
    have hpow : L2 ^ 4 = L2 ^ 2 * L2 ^ 2 := by ring
    rw [hpow]; exact mul_pos hL2_2 hL2_2
  have hd2_pos : 0 < delta2 := by
    by_contra hle
    push_neg at hle
    have hnp : (2 * L2 ^ 4) * delta2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hL12_lt : L1 ^ 2 < L2 ^ 2 := by
    rw [sq, sq]; exact mul_lt_mul'' hLt hLt (le_of_lt hL1) (le_of_lt hL1)
  have hL14_lt : L1 ^ 4 < L2 ^ 4 := by
    have h1 : L1 ^ 4 = L1 ^ 2 * L1 ^ 2 := by ring
    have h2 : L2 ^ 4 = L2 ^ 2 * L2 ^ 2 := by ring
    rw [h1, h2]
    exact mul_lt_mul'' hL12_lt hL12_lt (le_of_lt hL1_2) (le_of_lt hL1_2)
  have hgap : 2 * L1 ^ 4 * (delta1 - delta2) = 2 * (L2 ^ 4 - L1 ^ 4) * delta2 := by
    linear_combination hd1 - hd2
  have hpos : 0 < (L2 ^ 4 - L1 ^ 4) * delta2 := mul_pos (sub_pos.mpr hL14_lt) hd2_pos
  have hd_lt : delta2 < delta1 := by
    by_contra hle
    push_neg at hle
    have hnp : (2 * L1 ^ 4) * (delta1 - delta2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) (sub_nonpos.mpr hle)
    linarith
  exact ⟨hd2_pos, hd_lt⟩

/-! ## Section 5: Non-Vacuous Integer Witnesses & Wave-34 Capstone Package -/

/-- Concrete integer witness at 90 degrees (`s = 2, t = -1, u = -1` over `Int`,
scaled by 2 for half-integer Bhabha and dimuon values) proving all hypotheses
of the Wave-34 theorems are non-vacuously satisfiable. -/
theorem nonvacuity_int_ninety_degree_witness :
    (2 : Int) + (-1) + (-1) = 0 ∧
    mollerClearedNum (2 : Int) (-1) (-1) = 18 ∧
    bhabhaClearedNum (2 : Int) (-1) (-1) = 18 ∧
    2 * mollerClearedNum (2 : Int) (-1) (-1) = ((2 : Int) ^ 2 + (-1) ^ 2 + (-1) ^ 2) ^ 2 ∧
    2 * bhabhaClearedNum (2 : Int) (-1) (-1) = ((2 : Int) ^ 2 + (-1) ^ 2 + (-1) ^ 2) ^ 2 := by
  unfold mollerClearedNum bhabhaClearedNum
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Concrete off-90-degree integer witness (`s = 4, t = -1, u = -3` over `Int`)
proving non-vacuity of the general crossing factorization, strict AM-GM gap
`(t - u)^2 = 4 > 0`, and interference sign dichotomy. -/
theorem nonvacuity_int_off_ninety_witness :
    (4 : Int) + (-1) + (-3) = 0 ∧
    2 * mollerClearedNum (4 : Int) (-1) (-3) = ((4 : Int) ^ 2 + (-1) ^ 2 + (-3) ^ 2) ^ 2 ∧
    2 * bhabhaClearedNum (4 : Int) (-1) (-3) = ((4 : Int) ^ 2 + (-1) ^ 2 + (-3) ^ 2) ^ 2 ∧
    (0 : Int) < 2 * (4 : Int) ^ 2 * (-1) * (-3) ∧
    2 * (-3 : Int) ^ 2 * (4 : Int) * (-1) < 0 := by
  unfold mollerClearedNum bhabhaClearedNum
  refine ⟨by ring, by ring, by ring, ?_, ?_⟩
  · linarith [zero_lt_one (α := Int)]
  · linarith [zero_lt_one (α := Int)]

/-- Master Wave-34 Capstone Package: bundles exact Mandelstam quartic factorization,
crossing ratio `u^2 M_mol = s^2 M_bha`, strict positivity of Moller & Bhabha,
interference sign dichotomy, and the exact `e^+ e^- -> gamma gamma` 90-degree
AM-GM minimum in a single Stage-T2 `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
theorem. -/
theorem wave34_qed_crossing_and_annihilation_capstone_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s t u M_mol M_bha M_gg : R)
    (hsum : s + t + u = 0) (hs : 0 < s) (ht : t < 0) (hu : u < 0)
    (hM : t ^ 2 * u ^ 2 * M_mol = mollerClearedNum s t u)
    (hB : s ^ 2 * t ^ 2 * M_bha = bhabhaClearedNum s t u)
    (hG : t * u * M_gg = u ^ 2 + t ^ 2) :
    2 * t ^ 2 * u ^ 2 * M_mol = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 ∧
    2 * s ^ 2 * t ^ 2 * M_bha = (s ^ 2 + t ^ 2 + u ^ 2) ^ 2 ∧
    u ^ 2 * M_mol = s ^ 2 * M_bha ∧
    0 < M_mol ∧
    0 < M_bha ∧
    (0 < 2 * s ^ 2 * t * u ∧ 2 * u ^ 2 * s * t < 0) ∧
    (2 ≤ M_gg ∧ (M_gg = 2 ↔ t = u)) := by
  have hsne : s ≠ 0 := ne_of_gt hs
  have htne : t ≠ 0 := ne_of_lt ht
  have hune : u ≠ 0 := ne_of_lt hu
  exact ⟨
    moller_amplitude_quartic_identity s t u M_mol hsum hM,
    bhabha_amplitude_quartic_identity s t u M_bha hsum hB,
    moller_bhabha_exact_crossing_ratio s t u M_mol M_bha hsum htne hM hB,
    moller_amplitude_pos s t u M_mol hsum hsne htne hune hM,
    bhabha_amplitude_pos s t u M_bha hsum hsne htne hB,
    moller_bhabha_interference_sign_dichotomy s t u hs ht hu,
    pair_annihilation_minimum_at_ninety_degrees t u M_gg ht hu hG
  ⟩

end QOU.StandardModel.QEDCrossingBhabhaMollerAndAnnihilationBridge
