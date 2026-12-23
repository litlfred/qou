import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ShiftedSymbol
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.SymbolLower
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The two heat multipliers differ by `t⁻¹` times a Gaussian

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 pointwise
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

theorem norm_exp_sub_le {a b : ℂ} {m : ℝ} (ha : a.re ≤ m) (hb : b.re ≤ m) :
    ‖Complex.exp a - Complex.exp b‖ ≤ exp m * ‖a - b‖ := by
  refine (convex_halfSpace_re_le m).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := Complex.exp) (f' := Complex.exp) (fun x _ => (Complex.hasDerivAt_exp x).hasDerivWithinAt)
    (fun x hx => ?_) hb ha
  rw [Complex.norm_exp]; exact exp_le_exp.2 hx

/-- `(x + 1)² e^{-c x} ≤ (16/c² + 2) e^{-c x / 2}`. -/
theorem poly_exp_le {c x : ℝ} (hc : 0 < c) (hx : 0 ≤ x) :
    (x + 1) ^ 2 * exp (-(c * x)) ≤ (16 / c ^ 2 + 2) * exp (-(c / 2 * x)) := by
  have hy : 0 ≤ c / 2 * x := by positivity
  have h1 := quadratic_le_exp_of_nonneg hy
  have h2 : x ^ 2 = 4 / c ^ 2 * (c / 2 * x) ^ 2 := by field_simp; ring
  have h3 : (x + 1) ^ 2 ≤ (16 / c ^ 2 + 2) * exp (c / 2 * x) := by
    have h4 : 4 / c ^ 2 * (c / 2 * x) ^ 2 ≤ 4 / c ^ 2 * (2 * exp (c / 2 * x)) := by
      gcongr; linarith
    have h5 : 4 / c ^ 2 * (2 * exp (c / 2 * x)) = 1 / 2 * (16 / c ^ 2 * exp (c / 2 * x)) := by ring
    nlinarith [_root_.sq_nonneg (x - 1), one_le_exp hy]
  calc (x + 1) ^ 2 * exp (-(c * x)) ≤ (16 / c ^ 2 + 2) * exp (c / 2 * x) * exp (-(c * x)) := by
        gcongr
    _ = _ := by rw [mul_assoc, ← exp_add]; congr 2; ring

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem pointwise {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {m : ℝ} (hm : 0 < m)
    (hM : ∀ k, m * sq k ≤ ∑ e ∈ S, w e * dot e k ^ 2) :
    ∃ c C, 0 < c ∧ 0 < C ∧ ∀ t : ℝ, 1 ≤ t → ∀ η : ι → ℝ, t * sq η ≤ 1 →
      (∀ k : ι → ℝ, (∀ i, |k i| ≤ 1 / 2) →
        ‖Complex.exp (-(t * latticeSym S w k η)) - Complex.exp (-(t * gaussSym S w k η))‖
          ≤ C * t⁻¹ * exp (-(c * t * sq k))) ∧
      (∀ k : ι → ℝ, 1 / 4 ≤ sq k →
        ‖Complex.exp (-(t * gaussSym S w k η))‖ ≤ C * t⁻¹ * exp (-(c * t * sq k))) := by
  obtain ⟨c₀, hc₀, h0⟩ := symbol_lower hw hgen hm hM
  obtain ⟨C₁, hC₁, h1⟩ := latticeSym_re_ge hw hS
  obtain ⟨C₂, hC₂, h2⟩ := sym_sub_le hw hS (Fintype.card ι + 1)
  set M := ∑ e ∈ S, w e * sq fun i => (e i : ℝ)
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun e he => mul_nonneg (hw e he) (sq_nonneg' _)
  set a := min c₀ (2 * π ^ 2 * m)
  have ha : 0 < a := by positivity
  set B := C₁ + 2 * π ^ 2 * M
  have hB : 0 < B := by positivity
  -- lower bounds of the real parts
  have hlat : ∀ k η : ι → ℝ, sq η ≤ 1 → (∀ i, |k i| ≤ 1 / 2) →
      a * sq k - B * sq η ≤ (latticeSym S w k η).re := fun k η hη hk => by
    have := h1 k η hη
    have h3 := h0 k hk
    have h4 : a * sq k ≤ c₀ * sq k := mul_le_mul_of_nonneg_right (min_le_left _ _) (sq_nonneg' k)
    have h5 : 0 ≤ 2 * π ^ 2 * M * sq η := mul_nonneg (by positivity) (sq_nonneg' η)
    simp only [B]; linarith
  have hgau : ∀ k η : ι → ℝ, a * sq k - B * sq η ≤ (gaussSym S w k η).re := fun k η => by
    rw [gaussSym_re]
    have h3 : ∑ e ∈ S, w e * dot e η ^ 2 ≤ M * sq η := by
      rw [Finset.sum_mul]
      exact Finset.sum_le_sum fun e he => by
        rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (dot_sq_le e η) (hw e he)
    have h4 : a * sq k ≤ 2 * π ^ 2 * m * sq k :=
      mul_le_mul_of_nonneg_right (min_le_right _ _) (sq_nonneg' k)
    have h5 : 0 ≤ C₁ * sq η := mul_nonneg hC₁.le (sq_nonneg' η)
    have h6 := mul_le_mul_of_nonneg_left (hM k) (by positivity : (0 : ℝ) ≤ 2 * π ^ 2)
    have h7 := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℝ) ≤ 2 * π ^ 2)
    simp only [B]; linarith
  set K := 16 / a ^ 2 + 2
  have hK : 0 < K := by positivity
  refine ⟨a / 2, exp B * (C₂ + 4) * K, by positivity, by positivity, fun t ht η hη => ?_⟩
  have ht0 : 0 < t := by linarith
  have hη0 := sq_nonneg' η
  have hη1 : sq η ≤ 1 := by nlinarith
  have re_le : ∀ (k : ι → ℝ) (z : ℂ), a * sq k - B * sq η ≤ z.re →
      (-(t * z)).re ≤ B + -(a * (t * sq k)) := fun k z hz => by
    rw [Complex.neg_re, Complex.re_ofReal_mul]
    nlinarith [mul_le_mul_of_nonneg_left hz ht0.le, mul_le_mul_of_nonneg_left hη hB.le]
  have fin : ∀ k : ι → ℝ, exp (B + -(a * (t * sq k))) * (t * sq k + 1) ^ 2
      ≤ exp B * K * exp (-(a / 2 * t * sq k)) := fun k => by
    have := poly_exp_le ha (mul_nonneg ht0.le (sq_nonneg' k))
    rw [exp_add]
    calc _ = exp B * ((t * sq k + 1) ^ 2 * exp (-(a * (t * sq k)))) := by ring
      _ ≤ exp B * (K * exp (-(a / 2 * (t * sq k)))) := by gcongr
      _ = _ := by rw [mul_assoc (a / 2)]; ring
  refine ⟨fun k hk => ?_, fun k hk => ?_⟩
  · have hk0 := sq_nonneg' k
    have hE : sq k + sq η ≤ Fintype.card ι + 1 := by
      have : sq k ≤ Fintype.card ι := by
        calc sq k ≤ ∑ _i : ι, (1 : ℝ) := Finset.sum_le_sum fun i _ => by
              rw [← sq_abs]; nlinarith [hk i, abs_nonneg (k i)]
          _ = _ := by simp
      linarith
    refine (norm_exp_sub_le (re_le k _ (hlat k η hη1 hk)) (re_le k _ (hgau k η))).trans ?_
    have h3 : ‖-(t * latticeSym S w k η) - -(t * gaussSym S w k η)‖
        ≤ C₂ * t⁻¹ * (t * sq k + 1) ^ 2 := by
      have e : -((t : ℂ) * latticeSym S w k η) - -(t * gaussSym S w k η)
          = -(t * (latticeSym S w k η - gaussSym S w k η)) := by ring
      rw [e, norm_neg, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht0.le]
      calc t * ‖latticeSym S w k η - gaussSym S w k η‖ ≤ t * (C₂ * (sq k + sq η) ^ 2) := by
            gcongr; exact h2 k η hE
        _ = C₂ * t⁻¹ * (t * sq k + t * sq η) ^ 2 := by field_simp
        _ ≤ _ := by gcongr
    calc _ ≤ exp (B + -(a * (t * sq k))) * (C₂ * t⁻¹ * (t * sq k + 1) ^ 2) := by gcongr
      _ = C₂ * t⁻¹ * (exp (B + -(a * (t * sq k))) * (t * sq k + 1) ^ 2) := by ring
      _ ≤ (C₂ + 4) * t⁻¹ * (exp B * K * exp (-(a / 2 * t * sq k))) := by
          have := fin k
          gcongr
          linarith
      _ = _ := by ring
  · rw [Complex.norm_exp]
    have h3 : (1 : ℝ) ≤ 4 * t⁻¹ * (t * sq k + 1) ^ 2 := by
      have h4 : 1 ≤ 4 * sq k := by linarith
      have h5 : 4 * t⁻¹ * (t * sq k) = 4 * sq k := by field_simp
      have h6 : t * sq k ≤ (t * sq k + 1) ^ 2 := by
        have := mul_nonneg ht0.le (sq_nonneg' k); nlinarith
      calc (1 : ℝ) ≤ 4 * t⁻¹ * (t * sq k) := by rw [h5]; exact h4
        _ ≤ _ := by gcongr
    calc _ ≤ exp (B + -(a * (t * sq k))) * 1 := by
          rw [mul_one]; exact exp_le_exp.2 (re_le k _ (hgau k η))
      _ ≤ exp (B + -(a * (t * sq k))) * (4 * t⁻¹ * (t * sq k + 1) ^ 2) := by gcongr
      _ = 4 * t⁻¹ * (exp (B + -(a * (t * sq k))) * (t * sq k + 1) ^ 2) := by ring
      _ ≤ (C₂ + 4) * t⁻¹ * (exp B * K * exp (-(a / 2 * t * sq k))) := by
          have := fin k
          gcongr
          linarith
      _ = _ := by ring

end LatticeGreenDecay
