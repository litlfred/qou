/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TwoStageWeinbergThreeStageRG
import QOU.StandardModel.HiggsPlancherelAndSpectralTrace

set_option autoImplicit false

/-!
# Two Selected choices: the rung `k_H` and the Higgs "midpoint"

Audit: `docs/audits/2027-01-01-selected-kH-higgs-midpoint.md` (preregistered in
`docs/audits/2027-01-01-selected-kH-higgs-midpoint/PREREGISTRATION.md`).

## (A) `k_H` is independent of the three-stage premises

The three-stage Weinberg row splits the infrared log-span at `M_{H₂} = M_Z s^{-k_H}`,
`M_R = M_Z s^{-k_R}`, `s = q² − 1`. In scaled log-steps this is `SweedlerRungSplit`:
`t_IR = k_H ℓ`, `t_mid = (k_R − k_H) ℓ`. We prove:

* `kH_triangle_rung_law`: with two doublets on `[M_{H₂}, M_R]` and one below, the coupling
  triangle is `−(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV − 1320 (k_R − k_H) ℓ`;
* `kH_triangle_rung_difference`: two rungs differ by `1320 (k_H − k_H') ℓ`, nonzero in a
  characteristic-zero domain when `ℓ ≠ 0` and `k_H ≠ k_H'`;
* `kH_weinberg_cross_ratio_law`: the projective pair `(𝒩, 𝒟)` at two rungs has cross
  difference `𝒩 𝒟' − 𝒩' 𝒟 = 15 ℓ (k_H − k_H') (2 𝒩₀ − 𝒟₀)`, so `sin² θ_W = 𝒩/𝒟` moves
  with the rung unless `2 𝒩₀ = 𝒟₀`;
* `kH_one_instance`, `kH_two_instance`, `kH_independent`: two integer instances of
  `ThreeStageWeinbergThresholdRGClass`, equal in every datum except the rung (`k_H = 1` versus
  `k_H = 2`, both in `1 ≤ k_H ≤ k_R = 4`), whose triangles and projective ratios differ;
* `hook_schur_no_s_power`: the (2,1)-hook Schur element `[3]_q` is not `s^k u` at `q = 1`
  for any `k ≥ 1`, so no identity `[3]_q = s^k u` holds in every ring with `q q⁻¹ = 1`; the
  hook block carries no rung (K1-kH no-go, 2026-12-26).

## (B) The Higgs midpoint is produced by no reading of the Plancherel premise

* `HiggsPlancherelReading`: the premise `6 m_Pl = [3]_q v`, `72 λ = [3]_q²`, and a reported
  mass `m` with `36 m² = (72 λ − d) v²` for a radiative shift `d` (`d = 0`: on-shell tree
  reading; `d ≠ 0`: an `MS`-bar reading at some matching scale and loop order);
* `higgs_reading_onShell_instance`, `higgs_reading_msbar_instance`, `higgs_reading_independent`:
  two integer models, equal in `q`, `v`, `m_Pl`, `λ`, differing only in `d`, report different
  masses: the premise does not fix its reading;
* `higgs_midpoint_neither_reading`: between two positive masses `m₀ < m₁` the midpoint `m`
  (`2 m = m₀ + m₁`) satisfies `4 m₀² < 4 m² < 4 m₁²`, so it solves neither the tree relation
  nor the one-loop relation.

Ring-first: `[CommRing R]`, ordered statements under `[LinearOrder R] [IsStrictOrderedRing R]`;
no division, no fractions, `0 sorry`, no new axioms, no `Matrix`, no `classical`. No measured
value enters any statement or proof.
-/

namespace QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence

open QOU.StandardModel.TwoStageWeinbergThresholdRG
open QOU.StandardModel.TwoStageWeinbergThreeStageRG
open QOU.StandardModel.HiggsPlancherelAndSpectralTrace

/-! ## (A) The rung `k_H` -/

section RungKH

/-- Sweedler-ladder split of the infrared log-span: `t_IR = k_H ℓ` on `[M_Z, M_{H₂}]` and
`t_mid = (k_R − k_H) ℓ` on `[M_{H₂}, M_R]`, one scaled log-step `ℓ` per rung. -/
def SweedlerRungSplit {R : Type*} [CommRing R] (kR kH ell t_mid t_IR : R) : Prop :=
  t_mid = (kR - kH) * ell ∧ t_IR = kH * ell

/-- Coupling triangle at rung `k_H` (two doublets above `M_{H₂}`, one below). -/
theorem kH_triangle_rung_law {R : Type*} [CommRing R]
    (inv_aU Ng NPhi Nchi NDelta t_UV kR kH ell : R) :
    sm1Triangle
        (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng 2 * ((kR - kH) * ell) + smBeta1Cleared30 Ng 1 * (kH * ell))
        (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng 2 * ((kR - kH) * ell) + smBeta2Cleared30 Ng 1 * (kH * ell))
        (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * ((kR - kH) * ell)
          + smBeta3Cleared30 Ng * (kH * ell)) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (kR - kH) * ell := by
  rw [three_stage_triangle_two_doublets_above_MH2]
  ring

/-- Two rungs, all other data equal: the triangles differ by `1320 (k_H − k_H') ℓ`. -/
theorem kH_triangle_rung_difference {R : Type*} [CommRing R]
    (NPhi Nchi NDelta t_UV kR kH kH' ell : R) :
    (-(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * (kR - kH) * ell)
      - (-(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
          - 1320 * (kR - kH') * ell) =
      1320 * (kH - kH') * ell := by
  ring

/-- In a characteristic-zero domain the rung difference is nonzero when `ℓ ≠ 0`, `k_H ≠ k_H'`. -/
theorem kH_triangle_rung_difference_ne_zero {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    (kH kH' ell : R) (hk : kH ≠ kH') (hl : ell ≠ 0) :
    1320 * (kH - kH') * ell ≠ 0 := by
  have h1320 : (1320 : R) ≠ 0 := by exact_mod_cast (by norm_num : (1320 : ℕ) ≠ 0)
  exact mul_ne_zero (mul_ne_zero h1320 (sub_ne_zero.mpr hk)) hl

/-- Projective Weinberg pair at rung `k`: `𝒩 = 𝒩₀ − 15 ℓ k`, `𝒟 = 𝒟₀ − 30 ℓ k` (the `k`-slopes
of `3 α₂⁻¹` and `5 α₁⁻¹ + 3 α₂⁻¹` when one doublet is removed below `M_{H₂}`). The cross
difference of two rungs is `15 ℓ (k − k') (2 𝒩₀ − 𝒟₀)`. -/
theorem kH_weinberg_cross_ratio_law {R : Type*} [CommRing R] (N0 D0 ell k k' : R) :
    (N0 - 15 * ell * k) * (D0 - 30 * ell * k') - (N0 - 15 * ell * k') * (D0 - 30 * ell * k) =
      15 * ell * (k - k') * (2 * N0 - D0) := by
  ring

/-- The `k`-slopes used in `kH_weinberg_cross_ratio_law` are those of the class fields: moving
one rung moves `3 α₂⁻¹` by `−15 ℓ` and `5 α₁⁻¹ + 3 α₂⁻¹` by `−30 ℓ`. -/
theorem kH_weinberg_slopes {R : Type*} [CommRing R]
    (inv_aU Ng NPhi Nchi NDelta t_UV kR kH ell : R) :
    threeStageWeinbergNum inv_aU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) t_UV
        (smBeta2Cleared30 Ng 2) ((kR - kH) * ell) (smBeta2Cleared30 Ng 1) (kH * ell) =
      threeStageWeinbergNum inv_aU (lrBeta2Cleared30 Ng NPhi Nchi NDelta) t_UV
        (smBeta2Cleared30 Ng 2) (kR * ell) (smBeta2Cleared30 Ng 1) 0 - 15 * ell * kH ∧
    threeStageWeinbergDen inv_aU (lrBeta1Cleared30 Ng NPhi Nchi NDelta)
        (lrBeta2Cleared30 Ng NPhi Nchi NDelta) t_UV
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) ((kR - kH) * ell)
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) (kH * ell) =
      threeStageWeinbergDen inv_aU (lrBeta1Cleared30 Ng NPhi Nchi NDelta)
        (lrBeta2Cleared30 Ng NPhi Nchi NDelta) t_UV
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) (kR * ell)
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) 0 - 30 * ell * kH := by
  unfold threeStageWeinbergNum threeStageWeinbergDen smBeta1Cleared30 smBeta2Cleared30
  constructor <;> ring

/-- **Model 1, `k_H = 1`.** Triplet-seesaw Left–Right stage (`N_g = 3, N_Φ = 1, N_χ = 0,
N_Δ = 1`, slopes `(42, −70, −210)`), `t_UV = 2`, `k_R = 4`, `ℓ = 1`, so `t_mid = 3`, `t_IR = 1`;
`inv_aU = 1290`. -/
theorem kH_one_instance :
    SweedlerRungSplit (4 : ℤ) 1 1 3 1 ∧
    ThreeStageWeinbergThresholdRGClass ℤ
      1290 42 (-70) 2 126 (-90) 3 123 (-95) 1 2355 11730
      3 1 0 1 2 3 2 3 3 1 1
      1875 785 30 3910
      1 1 1 1 1 1 2 4 :=
  ⟨⟨rfl, rfl⟩,
    { gqw_num := rfl, gqw_den := rfl, rg_a1 := rfl, rg_a2 := rfl, rg_a3 := rfl,
      em_sum := rfl, rate_00 := rfl, rate_n := rfl }⟩

/-- **Model 2, `k_H = 2`.** The same data as model 1 except the rung: `t_mid = 2`, `t_IR = 2`. -/
theorem kH_two_instance :
    SweedlerRungSplit (4 : ℤ) 2 1 2 2 ∧
    ThreeStageWeinbergThresholdRGClass ℤ
      1290 42 (-70) 2 126 (-90) 2 123 (-95) 2 2340 11700
      3 1 0 1 2 3 2 2 3 1 2
      1872 780 30 3900
      1 1 1 1 1 1 2 4 :=
  ⟨⟨rfl, rfl⟩,
    { gqw_num := rfl, gqw_den := rfl, rg_a1 := rfl, rg_a2 := rfl, rg_a3 := rfl,
      em_sum := rfl, rate_00 := rfl, rate_n := rfl }⟩

/-- **`k_H` is independent of the three-stage premises.** Models 1 and 2 satisfy every field of
`ThreeStageWeinbergThresholdRGClass` and the ladder split, agree on `inv_aU`, the Left–Right
content, `t_UV`, `k_R`, `ℓ` and the doublet counts, and differ only in `k_H ∈ {1, 2}`
(`1 ≤ k_H ≤ k_R`). Their coupling triangles differ (`−39240` versus `−37920`, difference
`1320`) and their projective ratios `sin2Num / sin2Den` differ (nonzero cross difference). -/
theorem kH_independent :
    (SweedlerRungSplit (4 : ℤ) 1 1 3 1 ∧
      ThreeStageWeinbergThresholdRGClass ℤ
        1290 42 (-70) 2 126 (-90) 3 123 (-95) 1 2355 11730
        3 1 0 1 2 3 2 3 3 1 1 1875 785 30 3910 1 1 1 1 1 1 2 4) ∧
    (SweedlerRungSplit (4 : ℤ) 2 1 2 2 ∧
      ThreeStageWeinbergThresholdRGClass ℤ
        1290 42 (-70) 2 126 (-90) 2 123 (-95) 2 2340 11700
        3 1 0 1 2 3 2 2 3 1 2 1872 780 30 3900 1 1 1 1 1 1 2 4) ∧
    sm1Triangle (1875 : ℤ) 785 30 = -39240 ∧
    sm1Triangle (1872 : ℤ) 780 30 = -37920 ∧
    (2355 : ℤ) * 11700 - 2340 * 11730 ≠ 0 := by
  refine ⟨kH_one_instance, kH_two_instance, ?_, ?_, ?_⟩
  · unfold sm1Triangle; decide
  · unfold sm1Triangle; decide
  · decide

/-- **The (2,1)-hook Schur element carries no rung.** At `q = q⁻¹ = 1` (a ring map from
`ℤ[q, q⁻¹]` to `ℤ`), `[3]_q = 3` while `s = q² − 1 = 0`; so `[3]_q = s^k u` fails for every
`k ≥ 1` and every `u`, and no such identity holds in every commutative ring with `q q⁻¹ = 1`. -/
theorem hook_schur_no_s_power (k : ℕ) (hk : 1 ≤ k) :
    ¬ ∃ u : ℤ, qDimSpin1 (1 : ℤ) 1 = ((1 : ℤ) ^ 2 - 1) ^ k * u := by
  rintro ⟨u, hu⟩
  have hk0 : k ≠ 0 := Nat.one_le_iff_ne_zero.mp hk
  unfold qDimSpin1 at hu
  rw [show (1 : ℤ) ^ 2 - 1 = 0 by norm_num, zero_pow hk0, zero_mul] at hu
  norm_num at hu

end RungKH

/-! ## (B) The Higgs midpoint -/

section HiggsMidpoint

/-- **Readings of the spin-one Plancherel premise.** `6 m_Pl = [3]_q v`, `72 λ = [3]_q²`
(`lam72 = 72 λ`), and a reported mass `m` with `36 m² = (72 λ − d) v²`, where `d = 72 δ` is the
cleared radiative shift: `d = 0` is the on-shell tree reading, `d ≠ 0` an `MS`-bar reading at
some matching scale and loop order. -/
structure HiggsPlancherelReading {R : Type*} [CommRing R]
    (q q_inv v mPl lam72 d m : R) : Prop where
  q_mul_inv : q * q_inv = 1
  six_mPl : 6 * mPl = qDimSpin1 q q_inv * v
  lam72_eq : lam72 = qDimSpin1 q q_inv ^ 2
  reported : 36 * m ^ 2 = (lam72 - d) * v ^ 2

/-- On-shell tree reading over `ℤ`: `q = 1`, `v = 6`, `m_Pl = 3`, `72 λ = 9`, `d = 0`, `m = 3`. -/
theorem higgs_reading_onShell_instance : HiggsPlancherelReading (1 : ℤ) 1 6 3 9 0 3 :=
  { q_mul_inv := rfl, six_mPl := rfl, lam72_eq := rfl, reported := rfl }

/-- An `MS`-bar reading over `ℤ` with the same `q, v, m_Pl, λ` and shift `d = −7`: `m = 4`. -/
theorem higgs_reading_msbar_instance : HiggsPlancherelReading (1 : ℤ) 1 6 3 9 (-7) 4 :=
  { q_mul_inv := rfl, six_mPl := rfl, lam72_eq := rfl, reported := rfl }

/-- **The premise does not fix its reading.** The two models agree on `q, q⁻¹, v, m_Pl, λ` and
differ only in the radiative shift `d`; the reported masses differ. -/
theorem higgs_reading_independent :
    HiggsPlancherelReading (1 : ℤ) 1 6 3 9 0 3 ∧
    HiggsPlancherelReading (1 : ℤ) 1 6 3 9 (-7) 4 ∧ (3 : ℤ) ≠ 4 :=
  ⟨higgs_reading_onShell_instance, higgs_reading_msbar_instance, by decide⟩

/-- Under any reading, `d = 0` forces the reported mass to square to the tree value:
`36 m² = 36 m_Pl²`. -/
theorem higgs_reading_tree_of_zero_shift {R : Type*} [CommRing R]
    (q q_inv v mPl lam72 m : R) (h : HiggsPlancherelReading q q_inv v mPl lam72 0 m) :
    36 * m ^ 2 = 36 * mPl ^ 2 := by
  have h1 := h.reported
  have h2 := h.six_mPl
  have h3 := h.lam72_eq
  rw [sub_zero, h3] at h1
  rw [h1]
  linear_combination (-(6 * mPl) - qDimSpin1 q q_inv * v) * h2

/-- **The midpoint solves neither relation.** For `0 < m₀ < m₁` and `2 m = m₀ + m₁`,
`4 m₀² < 4 m² < 4 m₁²`: the tree–one-loop midpoint is neither the tree mass nor the one-loop
mass, so it is the output of no reading. -/
theorem higgs_midpoint_neither_reading {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (m0 m1 m : R) (h0 : 0 < m0) (h01 : m0 < m1)
    (hm : 2 * m = m0 + m1) :
    4 * m0 ^ 2 < 4 * m ^ 2 ∧ 4 * m ^ 2 < 4 * m1 ^ 2 := by
  have hA : 0 < 2 * m - 2 * m0 := by linarith
  have hB : 0 < 2 * m + 2 * m0 := by linarith
  have hC : 0 < 2 * m1 - 2 * m := by linarith
  have hD : 0 < 2 * m1 + 2 * m := by linarith
  constructor
  · nlinarith [mul_pos hA hB]
  · nlinarith [mul_pos hC hD]

end HiggsMidpoint

end QOU.StandardModel.SelectedKHAndHiggsMidpointIndependence
