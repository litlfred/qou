import QOU.Transcendental.QCalculus.FiveTwoResurgence.Quad
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagRest
import QOU.Transcendental.QCalculus.FiveTwoResurgence.RealAxis

/-!
# All six integrals in the closed first quadrant

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 quad_all
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FigureEightResurgence (csq) in
/-- **All six integrals in the closed first quadrant**: each is `e^{w/b²}` times a function with at most a power growth at `0`. Here
`e₀ = expo z` and `s = thirdExpo c`. -/
theorem quad_all {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') :
    ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ σ : ℂ, σ ≠ 0 → 0 ≤ σ.re → 0 ≤ σ.im → ‖σ‖ ≤ r →
      ‖σ ^ 10 * (st G' 0 (csq σ) * exp (-expo z / σ))‖ ≤ C ∧
      ‖σ ^ 10 * (st G 0 (csq σ) * exp (-(starRingEnd ℂ) (expo z) / σ))‖ ≤ C ∧
      ‖σ ^ 10 * (st G (-1) (csq σ) * exp (-(I * thirdExpo c) / σ))‖ ≤ C ∧
      ‖σ ^ 10 * (st G' 1 (csq σ) * exp ((I * thirdExpo c) / σ))‖ ≤ C ∧
      ‖σ ^ 10 * (st G' (-1) (csq σ) * exp ((starRingEnd ℂ) (expo z) / σ))‖ ≤ C ∧
      ‖σ ^ 10 * (st G 1 (csq σ) * exp (expo z / σ))‖ ≤ C := by
  obtain ⟨R, hR⟩ := real_axis h hG hG'
  obtain ⟨M, hM⟩ := imag_axis h hG hG'
  obtain ⟨r, N, r0, r1, hN⟩ := imag_rest h hG hG'
  obtain ⟨B, hB⟩ : ∃ B, B = max R (max M N) := ⟨_, rfl⟩
  have B1 : R ≤ B := hB ▸ le_max_left _ _
  have B2 : M ≤ B := hB ▸ (le_max_left _ _).trans (le_max_right _ _)
  have B3 : N ≤ B := hB ▸ (le_max_right _ _).trans (le_max_right _ _)
  have r2 : r < 1 := by linarith
  have nz : ∀ m : ℤ, ∀ t : ℝ, 0 < t → t ≤ r → ‖st G m (√t : ℝ)‖ = ‖st G' (-m) (√t : ℝ)‖ := fun m t t0 t1 => by
    have := (hR t t0 (t1.trans r1)).2.2.2.1 (-m); rwa [neg_neg] at this
  obtain ⟨C₁, h₁⟩ := quad (by norm_num) one_ne_zero two_ne_zero hG' hG (m := 0) (by norm_num) (-expo z) (C := B) (N := 10) r0 r2
    (fun t t0 t1 => (by simpa using (hR t t0 (t1.trans r1)).1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hM t b t0 (t1.trans r1) hr hb).1 : _ ≤ M).trans B2)
  obtain ⟨C₂, h₂⟩ := quad (by norm_num) two_ne_zero one_ne_zero hG hG' (m := 0) (by norm_num) (-(starRingEnd ℂ) (expo z)) (C := B)
    (N := 10) r0 r2
    (fun t t0 t1 => (by rw [nz 0 t t0 t1]; simpa using (hR t t0 (t1.trans r1)).1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hM t b t0 (t1.trans r1) hr hb).2.1 : _ ≤ M).trans B2)
  obtain ⟨C₃, h₃⟩ := quad (by norm_num) two_ne_zero one_ne_zero hG hG' (m := -1) (by norm_num) (-(I * thirdExpo c)) (C := B)
    (N := 10) r0 r2
    (fun t t0 t1 => (by simpa using (hR t t0 (t1.trans r1)).2.2.1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hM t b t0 (t1.trans r1) hr hb).2.2.1 : _ ≤ M).trans B2)
  obtain ⟨C₄, h₄⟩ := quad (by norm_num) one_ne_zero two_ne_zero hG' hG (m := 1) (by norm_num) (I * thirdExpo c) (C := B)
    (N := 10) r0 r2
    (fun t t0 t1 => (by
      rw [show (1 : ℤ) = -(-1) by norm_num, ← nz (-1) t t0 t1]; simpa using (hR t t0 (t1.trans r1)).2.2.1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hM t b t0 (t1.trans r1) hr hb).2.2.2 : _ ≤ M).trans B2)
  obtain ⟨C₅, h₅⟩ := quad (by norm_num) one_ne_zero two_ne_zero hG' hG (m := -1) (by norm_num) ((starRingEnd ℂ) (expo z)) (C := B)
    (N := 10) r0 r2
    (fun t t0 t1 => (by simpa using (hR t t0 (t1.trans r1)).2.1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hN t b t0 t1 hr hb).1 : _ ≤ N).trans B3)
  obtain ⟨C₆, h₆⟩ := quad (by norm_num) two_ne_zero one_ne_zero hG hG' (m := 1) (by norm_num) (expo z) (C := B) (N := 10) r0 r2
    (fun t t0 t1 => (by rw [nz 1 t t0 t1]; simpa using (hR t t0 (t1.trans r1)).2.1 : _ ≤ R).trans B1)
    (fun t b t0 t1 hr hb => (by simpa using (hN t b t0 t1 hr hb).2 : _ ≤ N).trans B3)
  refine ⟨r / 4, |C₁| + |C₂| + |C₃| + |C₄| + |C₅| + |C₆|, by linarith, by linarith, fun σ s0 sr si sn => ?_⟩
  have a1 := abs_nonneg C₁
  have a2 := abs_nonneg C₂
  have a3 := abs_nonneg C₃
  have a4 := abs_nonneg C₄
  have a5 := abs_nonneg C₅
  have a6 := abs_nonneg C₆
  refine ⟨(h₁ σ s0 sr si sn).trans ?_, (h₂ σ s0 sr si sn).trans ?_, (h₃ σ s0 sr si sn).trans ?_, (h₄ σ s0 sr si sn).trans ?_,
    (h₅ σ s0 sr si sn).trans ?_, (h₆ σ s0 sr si sn).trans ?_⟩
  · linarith [le_abs_self C₁]
  · linarith [le_abs_self C₂]
  · linarith [le_abs_self C₃]
  · linarith [le_abs_self C₄]
  · linarith [le_abs_self C₅]
  · linarith [le_abs_self C₆]

end QOU.QCalculus.FiveTwoResurgence
