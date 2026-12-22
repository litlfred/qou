import QOU.Transcendental.MathlibExt.SummatoryContinuation.ExistsContinuation
import QOU.Transcendental.MathlibExt.SummatoryContinuation.NormLSeriesSubOneLe
import MathlibExt.PeriodicSummatory
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Analysis.Complex.Convex

/-!
# The factor `Z` of a Dirichlet `L`-function

For `χ ≠ 1` take `Z = L(s, χ)`, `P = 1`. For the trivial character take
`Z = (s - 1) L(s, χ)/(s + 1)`, `P = (s - 1)/(s + 1)`.

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 exists_factor
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- For every Dirichlet character: a holomorphic function `Z` on `Re s > 0` with the zeros of
`L(s, χ)`, of polynomial growth and close to `1` on the right, and the Dirichlet series of `χ μ`
as `P/Z` with `P` bounded. -/
theorem exists_factor {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) :
    ∃ Z P : ℂ → ℂ, DifferentiableOn ℂ Z {s | 0 < s.re} ∧ DifferentiableOn ℂ P {s | 0 < s.re} ∧
      (∀ s : ℂ, 0 < s.re → ‖P s‖ ≤ 1) ∧ (∀ s : ℂ, 0 < s.re → s ≠ 1 → P s ≠ 0) ∧
      (∀ s : ℂ, 0 < s.re → (Z s = 0 ↔ s ≠ 1 ∧ χ.LFunction s = 0)) ∧
      (∀ σ : ℝ, 0 < σ → ∃ C : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖Z s‖ ≤ C * (1 + |s.im|)) ∧
      (∀ s : ℂ, 20 < s.re → ‖Z s - 1‖ ≤ 1 / 2) ∧
      ∀ s : ℂ, 1 < s.re →
        Z s * LSeries (fun n => χ n * (ArithmeticFunction.moebius n : ℂ)) s = P s := by
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  obtain ⟨κ, B, hB⟩ : ∃ (κ : ℂ) (B : ℝ), ∀ n : ℕ,
      ‖∑ k ∈ Finset.Icc 1 n, χ k - κ * n‖ ≤ B := by
    have hκ : N • ((∑ k ∈ Finset.Icc 1 N, χ k) / (N : ℂ)) = ∑ k ∈ Finset.Icc 1 N, χ k := by
      rw [nsmul_eq_mul, mul_div_cancel₀ _ (Nat.cast_ne_zero.2 hN.ne')]
    obtain ⟨B, hB⟩ := exists_norm_sum_sub_nsmul_le hN (f := fun n : ℕ => χ n) (fun n => by simp) hκ
    exact ⟨_, B, fun n => by rw [mul_comm, ← nsmul_eq_mul]; exact hB n⟩
  obtain ⟨E, hE, hEb, hEL⟩ := exists_continuation hB
  have hopen : IsOpen {s : ℂ | 0 < s.re} := isOpen_lt continuous_const continuous_re
  -- `(s - 1) L(s, χ) = κ + (s - 1) E(s)`, by the identity theorem
  have hid : ∀ A : ℂ → ℂ, Differentiable ℂ A → (∀ s ≠ 1, A s = (s - 1) * χ.LFunction s) →
      ∀ s : ℂ, 0 < s.re → A s = κ + (s - 1) * E s := fun A hA hAL s hs => by
    refine (hA.differentiableOn.analyticOnNhd hopen).eqOn_of_preconnected_of_eventuallyEq
      (((differentiableOn_const _).add ((by fun_prop : DifferentiableOn ℂ (fun s : ℂ => s - 1)
        {s | 0 < s.re}).mul hE)).analyticOnNhd hopen)
      (convex_halfSpace_re_gt 0).isPreconnected (z₀ := 2) (by simp) ?_ hs
    have : {s : ℂ | 1 < s.re} ∈ 𝓝 (2 : ℂ) :=
      (isOpen_lt continuous_const continuous_re).mem_nhds (by simp)
    filter_upwards [this] with w hw
    have h1 : w ≠ 1 := fun h => by simp [h] at hw
    have h1' : w - 1 ≠ 0 := sub_ne_zero.2 h1
    rw [hAL w h1, DirichletCharacter.LFunction_eq_LSeries χ hw,
      hEL w hw (DirichletCharacter.LSeriesSummable_of_one_lt_re χ hw)]
    simp only [Pi.add_apply, Pi.mul_apply]
    field_simp
  have hmu : ∀ s : ℂ, 1 < s.re →
      χ.LFunction s * LSeries (fun n => χ n * (ArithmeticFunction.moebius n : ℂ)) s = 1 :=
    fun s hs => by
    rw [DirichletCharacter.LFunction_eq_LSeries χ hs]
    exact DirichletCharacter.LSeries.mul_mu_eq_one χ hs
  have hs1 : ∀ s : ℂ, 0 < s.re → s + 1 ≠ 0 := fun s hs h => by
    have := congrArg re h; simp at this; linarith
  by_cases hχ : χ = 1
  · subst hχ
    set A := DirichletCharacter.LFunctionTrivChar₁ N
    have hAL : ∀ s ≠ 1, A s = (s - 1) * (1 : DirichletCharacter ℂ N).LFunction s := fun s hs => by
      simp only [A, DirichletCharacter.LFunctionTrivChar₁, Function.update_of_ne hs]
    have hAd : Differentiable ℂ A := DirichletCharacter.differentiable_LFunctionTrivChar₁ N
    have hP : ∀ s : ℂ, 0 < s.re → ‖(s - 1) / (s + 1)‖ ≤ 1 := fun s hs => by
      rw [norm_div, div_le_one (norm_pos_iff.2 (hs1 s hs)), ← sq_le_sq₀ (norm_nonneg _)
        (norm_nonneg _), ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
      simp only [sub_re, one_re, sub_im, one_im, add_re, add_im]
      nlinarith
    refine ⟨fun s => A s / (s + 1), fun s => (s - 1) / (s + 1),
      hAd.differentiableOn.div (by fun_prop) hs1, DifferentiableOn.div (by fun_prop) (by fun_prop)
      hs1, hP, fun s hs h1 => div_ne_zero (sub_ne_zero.2 h1) (hs1 s hs), fun s hs => ?_,
      fun σ hσ => ?_, fun s hs => ?_, fun s hs => ?_⟩
    · rw [div_eq_zero_iff, or_iff_left (hs1 s hs)]
      rcases eq_or_ne s 1 with rfl | h1
      · simpa using (show A 1 ≠ 0 from DirichletCharacter.LFunctionTrivChar₁_apply_one_ne_zero N)
      · rw [hAL s h1, mul_eq_zero, or_iff_right (sub_ne_zero.2 h1)]; simp [h1]
    · obtain ⟨C, hC⟩ := hEb σ hσ
      refine ⟨‖κ‖ + C, fun s hs => ?_⟩
      have hs0 := hσ.trans_le hs
      have h1 : 1 ≤ ‖s + 1‖ := by
        have := (le_abs_self _).trans (abs_re_le_norm (s + 1)); simp at this; linarith
      have e : A s / (s + 1) = κ / (s + 1) + (s - 1) / (s + 1) * E s := by
        rw [hid A hAd hAL s hs0]; ring
      change ‖A s / (s + 1)‖ ≤ _
      rw [e, add_mul]
      refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
      · rw [norm_div]
        exact (div_le_self (norm_nonneg _) h1).trans
          (le_mul_of_one_le_right (norm_nonneg _) (by linarith [abs_nonneg s.im]))
      · rw [norm_mul]
        exact (mul_le_of_le_one_left (norm_nonneg _) (hP s hs0)).trans (hC s hs)
    · have hne : s ≠ 1 := fun h => by norm_num [h] at hs
      have h8 := norm_LSeries_sub_one_le (1 : DirichletCharacter ℂ N) (s := s) (by linarith)
      rw [← DirichletCharacter.LFunction_eq_LSeries _ (by linarith)] at h8
      set L := (1 : DirichletCharacter ℂ N).LFunction s
      have h3 := hs1 s (by linarith)
      have e : A s / (s + 1) - 1 = (s - 1) / (s + 1) * (L - 1) - 2 / (s + 1) := by
        rw [hAL s hne]; field_simp; ring
      have h4 : 20 ≤ ‖s + 1‖ := by
        have := (le_abs_self _).trans (abs_re_le_norm (s + 1)); simp at this; linarith
      have h5 : ‖(2 : ℂ) / (s + 1)‖ ≤ 1 / 10 := by
        rw [norm_div, div_le_iff₀ (by linarith)]; simp; linarith
      rw [e]
      refine (norm_sub_le _ _).trans ?_
      rw [norm_mul]
      have := mul_le_of_le_one_left (norm_nonneg (L - 1)) (hP s (by linarith))
      linarith
    · have hne : s ≠ 1 := fun h => by simp [h] at hs
      simp only [hAL s hne]
      rw [div_mul_eq_mul_div, mul_assoc, hmu s hs, mul_one]
  · have hLd := DirichletCharacter.differentiable_LFunction hχ
    have h := hid (fun s => (s - 1) * χ.LFunction s) ((by fun_prop : Differentiable ℂ
      (fun s : ℂ => s - 1)).mul hLd) fun s _ => rfl
    have hκ : κ = 0 := by simpa using (h 1 (by simp)).symm
    have hLE : ∀ s : ℂ, 0 < s.re → s ≠ 1 → χ.LFunction s = E s := fun s hs h1 => by
      have := h s hs
      rw [hκ, zero_add] at this
      exact mul_left_cancel₀ (sub_ne_zero.2 h1) this
    refine ⟨χ.LFunction, fun _ => 1, hLd.differentiableOn, differentiableOn_const _,
      fun _ _ => by simp, fun _ _ _ => one_ne_zero, fun s hs => ?_, fun σ hσ => ?_, fun s hs => ?_,
      hmu⟩
    · refine ⟨fun h0 => ⟨fun h1 => ?_, h0⟩, fun h => h.2⟩
      exact DirichletCharacter.LFunction_apply_one_ne_zero hχ (h1 ▸ h0)
    · obtain ⟨C, hC⟩ := hEb σ hσ
      refine ⟨C + ‖χ.LFunction 1‖, fun s hs => ?_⟩
      have h1 : 1 ≤ 1 + |s.im| := by linarith [abs_nonneg s.im]
      have hC0 : 0 ≤ C := by simpa using (norm_nonneg _).trans (hC σ (by simp))
      rcases eq_or_ne s 1 with rfl | hne
      · simp; linarith
      · rw [hLE s (hσ.trans_le hs) hne]
        refine (hC s hs).trans ?_
        gcongr
        linarith [norm_nonneg (χ.LFunction 1)]
    · rw [DirichletCharacter.LFunction_eq_LSeries χ (by linarith)]
      exact (norm_LSeries_sub_one_le χ (by linarith)).trans (by norm_num)

end SummatoryContinuation
