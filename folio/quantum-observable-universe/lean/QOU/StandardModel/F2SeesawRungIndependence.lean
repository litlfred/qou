/-
Copyright (c) 2027 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.F2F6SeesawCeilingAndMultipletUniquenessBridge

/-!
# The seesaw rung `k_R = 14` (named choice `F2`) is independent of the other premises

`F2F6SeesawCeilingAndMultipletPremise` fixes `k_R = 14` (theorem
`f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone`). The rung comes from exactly one of its
fields, `maximal_even_termination`: the rung is the largest even `k` with `0 < D_k`.

This file shows that no other field constrains the rung beyond `k_R ∈ {0, 2, …, 14}`. From any
instance of the premise we build, for every `m ≤ 7`, data at rung `k_R = 2m` that satisfy every
field except `maximal_even_termination` (collected in `F2SeesawPremiseWithoutMaximality`), and
`maximal_even_termination` holds at rung `2m` exactly when `m = 7`. So the premise set without that
field has models at rung `12` and at rung `14` that differ only in the rung and the masses tied to
it: the choice of `14` is the maximality field and nothing else.

Nothing is adopted and no value is compared with data. The masses at rung `2m` are
`A_R' = A_R w^{7-m}` and `M_R' = M_R w^{14-2m}` with `w = q² - 1`; no division is needed.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F2SeesawRungIndependence

open QOU.StandardModel.F2F6SeesawCeilingAndMultipletUniquenessBridge

/-- Every field of `F2F6SeesawCeilingAndMultipletPremise` except `maximal_even_termination`. -/
structure F2SeesawPremiseWithoutMaximality
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi z zbar MZ AR MR MMark M11 M12 : R)
    (kR m NH NPhi Nchi NDel : ℕ) : Prop where
  hinv : q * qi = 1
  hz : (q ^ 2 + 1) * z = q ^ 3
  hzbar : (qi ^ 2 + 1) * zbar = qi ^ 3
  hq1 : 1 < q
  bring_rung15 : (q ^ 2 - 1) * q ^ 14 < 1
  bring_rung16 : 1 < (q ^ 2 - 1) * q ^ 15
  hMZ : 0 < MZ
  half_rung_amp : AR * sweedlerStep q ^ m = MZ
  majorana_bilinear : MR * MZ = AR ^ 2
  rung_lock : MR * sweedlerStep q ^ kR = MZ
  markov_lock : MMark * typeBMarkovTraceP1 q qi z ^ 2 = MZ
  rung11_lock : M11 * sweedlerStep q ^ 11 = MZ
  rung12_lock : M12 * sweedlerStep q ^ 12 = MZ
  n70_pole_safe : 0 < bringDenom q qi kR
  ir_ewsb : 1 ≤ NH
  flat_weinberg_triangle : 1320 * (NH - 1) = 0
  dirac_yukawa : 1 ≤ NPhi
  bl_breaking : 1 ≤ Nchi + NDel
  minimal_rg_det : 13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel ≤ 17130

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Dropping the maximality field from the full premise. -/
theorem without_maximality_of_premise
    {q qi z zbar MZ AR MR MMark M11 M12 : R} {kR m NH NPhi Nchi NDel : ℕ}
    (P : F2F6SeesawCeilingAndMultipletPremise R q qi z zbar MZ AR MR MMark M11 M12
      kR m NH NPhi Nchi NDel) :
    F2SeesawPremiseWithoutMaximality R q qi z zbar MZ AR MR MMark M11 M12 kR m NH NPhi Nchi NDel :=
  { hinv := P.hinv, hz := P.hz, hzbar := P.hzbar, hq1 := P.hq1,
    bring_rung15 := P.bring_rung15, bring_rung16 := P.bring_rung16, hMZ := P.hMZ,
    half_rung_amp := P.half_rung_amp, majorana_bilinear := P.majorana_bilinear,
    rung_lock := P.rung_lock, markov_lock := P.markov_lock, rung11_lock := P.rung11_lock,
    rung12_lock := P.rung12_lock, n70_pole_safe := P.n70_pole_safe, ir_ewsb := P.ir_ewsb,
    flat_weinberg_triangle := P.flat_weinberg_triangle, dirac_yukawa := P.dirac_yukawa,
    bl_breaking := P.bl_breaking, minimal_rg_det := P.minimal_rg_det }

/-- **Independence of the rung.** From any instance of the full premise, for every `j ≤ 7` the data
`(A_R w^{7-j}, M_R w^{14-2j})` at rung `2j` satisfy every field except maximality; and maximality at
rung `2j` holds exactly when `j = 7`. -/
theorem rung_free_without_maximality
    {q qi z zbar MZ AR MR MMark M11 M12 : R} {kR m NH NPhi Nchi NDel : ℕ}
    (P : F2F6SeesawCeilingAndMultipletPremise R q qi z zbar MZ AR MR MMark M11 M12
      kR m NH NPhi Nchi NDel)
    (j : ℕ) (hj : j ≤ 7) :
    F2SeesawPremiseWithoutMaximality R q qi z zbar MZ
        (AR * sweedlerStep q ^ (7 - j)) (MR * sweedlerStep q ^ (14 - 2 * j)) MMark M11 M12
        (2 * j) j NH NPhi Nchi NDel ∧
      ((∀ i : ℕ, 0 < bringDenom q qi (2 * i) → 2 * i ≤ 2 * j) ↔ j = 7) := by
  have hcap := f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone P
  obtain ⟨hk, hm⟩ := hcap.1
  subst hk hm
  have hf2 := f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7 P.hinv P.hq1
    P.bring_rung15 P.bring_rung16
  have hAR : AR * sweedlerStep q ^ 7 = MZ := P.half_rung_amp
  have hMR : MR * sweedlerStep q ^ 14 = MZ := P.rung_lock
  have e1 : 7 - j + j = 7 := by omega
  have e2 : 14 - 2 * j + 2 * j = 14 := by omega
  refine ⟨?_, ?_⟩
  · refine
      { hinv := P.hinv, hz := P.hz, hzbar := P.hzbar, hq1 := P.hq1,
        bring_rung15 := P.bring_rung15, bring_rung16 := P.bring_rung16, hMZ := P.hMZ,
        half_rung_amp := ?_, majorana_bilinear := ?_, rung_lock := ?_,
        markov_lock := P.markov_lock, rung11_lock := P.rung11_lock,
        rung12_lock := P.rung12_lock, n70_pole_safe := ?_, ir_ewsb := P.ir_ewsb,
        flat_weinberg_triangle := P.flat_weinberg_triangle, dirac_yukawa := P.dirac_yukawa,
        bl_breaking := P.bl_breaking, minimal_rg_det := P.minimal_rg_det }
    · rw [mul_assoc, ← pow_add, e1, hAR]
    · have hb : MR * MZ = AR ^ 2 := P.majorana_bilinear
      have e3 : 14 - 2 * j = 2 * (7 - j) := by omega
      rw [e3, pow_mul]
      calc MR * (sweedlerStep q ^ 2) ^ (7 - j) * MZ
          = (MR * MZ) * (sweedlerStep q ^ (7 - j)) ^ 2 := by ring
        _ = (AR * sweedlerStep q ^ (7 - j)) ^ 2 := by rw [hb]; ring
    · rw [mul_assoc, ← pow_add, e2, hMR]
    · exact (hf2.2.2.1 j).mpr hj
  · constructor
    · intro hmax
      have := hmax 7 ((hf2.2.2.1 7).mpr le_rfl)
      omega
    · rintro rfl i hi
      have := (hf2.2.2.1 i).mp hi
      omega

/-- **Two models that differ only in the rung.** From any instance of the full premise there are
data at rung `12` and at rung `14` satisfying every field except maximality, and maximality holds at
rung `14` but fails at rung `12`. -/
theorem two_models_rung_twelve_and_fourteen
    {q qi z zbar MZ AR MR MMark M11 M12 : R} {kR m NH NPhi Nchi NDel : ℕ}
    (P : F2F6SeesawCeilingAndMultipletPremise R q qi z zbar MZ AR MR MMark M11 M12
      kR m NH NPhi Nchi NDel) :
    (∃ AR' MR' : R,
        F2SeesawPremiseWithoutMaximality R q qi z zbar MZ AR' MR' MMark M11 M12 12 6
          NH NPhi Nchi NDel ∧
        ¬ ∀ i : ℕ, 0 < bringDenom q qi (2 * i) → 2 * i ≤ 12) ∧
      (∃ AR' MR' : R,
        F2SeesawPremiseWithoutMaximality R q qi z zbar MZ AR' MR' MMark M11 M12 14 7
          NH NPhi Nchi NDel ∧
        ∀ i : ℕ, 0 < bringDenom q qi (2 * i) → 2 * i ≤ 14) := by
  obtain ⟨h6, h6m⟩ := rung_free_without_maximality P 6 (by norm_num)
  obtain ⟨h7, h7m⟩ := rung_free_without_maximality P 7 le_rfl
  exact ⟨⟨_, _, h6, fun h => absurd (h6m.mp h) (by norm_num)⟩, ⟨_, _, h7, h7m.mpr rfl⟩⟩

/-! ### The premise has a model

So the independence above is not vacuous: over `ℚ`, with `q = 11099/10000` (a rational point with
`(q² - 1) q¹⁴ < 1 < (q² - 1) q¹⁵`, the Bring window; it is a test point only, not the pinned `q₀`),
the full premise holds at rung `14`. -/

section Model

/-- The rational test point. -/
def qT : ℚ := 11099 / 10000
/-- Its inverse. -/
def qiT : ℚ := 10000 / 11099
/-- The Markov weight `z = q³ / (q² + 1)` at the test point. -/
def zT : ℚ := qT ^ 3 / (qT ^ 2 + 1)
/-- The bar image `z̄ = qi³ / (qi² + 1)`. -/
def zbarT : ℚ := qiT ^ 3 / (qiT ^ 2 + 1)
/-- The step `w = q² - 1` at the test point. -/
def wT : ℚ := qT ^ 2 - 1

theorem model_premise :
    F2F6SeesawCeilingAndMultipletPremise ℚ qT qiT zT zbarT 1 (1 / wT ^ 7) (1 / wT ^ 14)
      (1 / typeBMarkovTraceP1 qT qiT zT ^ 2) (1 / wT ^ 11) (1 / wT ^ 12) 14 7 1 1 1 0 := by
  have hinv : qT * qiT = 1 := by norm_num [qT, qiT]
  have hq1 : (1 : ℚ) < qT := by norm_num [qT]
  have h15 : (qT ^ 2 - 1) * qT ^ 14 < 1 := by norm_num [qT]
  have h16 : 1 < (qT ^ 2 - 1) * qT ^ 15 := by norm_num [qT]
  have hf2 := f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7 hinv hq1 h15 h16
  have hw : wT ≠ 0 := by norm_num [wT, qT]
  have hs : sweedlerStep qT = wT := rfl
  have ht : typeBMarkovTraceP1 qT qiT zT ≠ 0 := by
    norm_num [typeBMarkovTraceP1, zT, qT, qiT]
  exact
    { hinv := hinv
      hz := by
        have : qT ^ 2 + 1 ≠ 0 := by norm_num [qT]
        simp only [zT]; rw [mul_comm]; exact div_mul_cancel₀ _ this
      hzbar := by
        have : qiT ^ 2 + 1 ≠ 0 := by norm_num [qiT]
        simp only [zbarT]; rw [mul_comm]; exact div_mul_cancel₀ _ this
      hq1 := hq1
      bring_rung15 := h15
      bring_rung16 := h16
      hMZ := one_pos
      half_rung_amp := by rw [hs]; exact one_div_mul_cancel (pow_ne_zero 7 hw)
      majorana_bilinear := by rw [mul_one, div_pow, one_pow, ← pow_mul]
      rung_lock := by rw [hs]; exact one_div_mul_cancel (pow_ne_zero 14 hw)
      markov_lock := one_div_mul_cancel (pow_ne_zero 2 ht)
      rung11_lock := by rw [hs]; exact one_div_mul_cancel (pow_ne_zero 11 hw)
      rung12_lock := by rw [hs]; exact one_div_mul_cancel (pow_ne_zero 12 hw)
      n70_pole_safe := hf2.1.1
      maximal_even_termination := fun j hj => by have := (hf2.2.2.1 j).mp hj; omega
      ir_ewsb := le_rfl
      flat_weinberg_triangle := by norm_num
      dirac_yukawa := le_rfl
      bl_breaking := by norm_num
      minimal_rg_det := by norm_num }

/-- Concretely: at the test point there are models of every premise except maximality at rung `12`
and at rung `14`, and maximality separates them. -/
theorem model_two_rungs :
    (∃ AR' MR' : ℚ,
        F2SeesawPremiseWithoutMaximality ℚ qT qiT zT zbarT 1 AR' MR'
          (1 / typeBMarkovTraceP1 qT qiT zT ^ 2) (1 / wT ^ 11) (1 / wT ^ 12) 12 6 1 1 1 0 ∧
        ¬ ∀ i : ℕ, 0 < bringDenom qT qiT (2 * i) → 2 * i ≤ 12) ∧
      (∃ AR' MR' : ℚ,
        F2SeesawPremiseWithoutMaximality ℚ qT qiT zT zbarT 1 AR' MR'
          (1 / typeBMarkovTraceP1 qT qiT zT ^ 2) (1 / wT ^ 11) (1 / wT ^ 12) 14 7 1 1 1 0 ∧
        ∀ i : ℕ, 0 < bringDenom qT qiT (2 * i) → 2 * i ≤ 14) :=
  two_models_rung_twelve_and_fourteen model_premise

end Model

end QOU.StandardModel.F2SeesawRungIndependence
