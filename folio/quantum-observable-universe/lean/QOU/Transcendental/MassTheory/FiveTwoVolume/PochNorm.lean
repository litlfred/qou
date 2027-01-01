import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.RingTheory.RootsOfUnity.Lemmas
import QCalculus.FiveTwoSingleSum

/-!
# The absolute values of `(q)_l` at `e^{2πi/N}`

Archimedean step: T3 norm_poch_root
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset QCalculus.Rogers QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist

/-- Let `a_l = |(q)_l|` at `q = e^{2πi/N}`. The factor `|1 - q^j| = 2 sin (πj/N)` is at least `1` exactly for `N/6 ≤ j ≤ 5N/6`. So `a` decreases
up to `N/6`, increases up to `5N/6` and decreases afterwards. Moreover `a_l a_{N-1-l} = N`. -/
theorem norm_poch_root {N : ℕ} (hN : N ≠ 0) {q : ℂ} (hq : q = cexp (2 * Real.pi * I / N)) :
    (∀ i j, i ≤ j → 6 * j ≤ N → ‖poch q q j‖ ≤ ‖poch q q i‖) ∧ (∀ i j, i ≤ j → N ≤ 6 * (i + 1) → 6 * j ≤ 5 * N → ‖poch q q i‖ ≤ ‖poch q q j‖) ∧
      poch q q (N - 1) = N ∧ ∀ i j, i + j + 1 = N → ‖poch q q i‖ * ‖poch q q j‖ = N := by
  have hπ := Real.pi_pos
  have hNr : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hprim : IsPrimitiveRoot q N := hq ▸ isPrimitiveRoot_exp N hN
  have hf : ∀ j : ℕ, ‖1 - q ^ j‖ ^ 2 = 2 - 2 * Real.cos (2 * Real.pi * j / N) := fun j => by
    have e : q ^ j = cexp (((2 * Real.pi * j / N : ℝ) : ℂ) * I) := by
      rw [hq, ← exp_nat_mul]; congr 1; push_cast; ring
    rw [e, ← normSq_eq_norm_sq, normSq_apply]
    simp only [sub_re, one_re, sub_im, one_im, exp_ofReal_mul_I_re, exp_ofReal_mul_I_im]
    nlinarith [Real.sin_sq_add_cos_sq (2 * Real.pi * j / N)]
  have lo : ∀ j : ℕ, 6 * j ≤ N → ‖1 - q ^ j‖ ≤ 1 := fun j hj => by
    have hj' : (6 : ℝ) * j ≤ N := by exact_mod_cast hj
    have h1 : Real.cos (Real.pi / 3) ≤ Real.cos (2 * Real.pi * j / N) := by
      refine Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by linarith) ?_
      rw [div_le_iff₀ hNr]; nlinarith
    rw [Real.cos_pi_div_three] at h1
    exact (sq_le_one_iff₀ (norm_nonneg _)).1 (by rw [hf]; linarith)
  have hi : ∀ j : ℕ, N ≤ 6 * j → 6 * j ≤ 5 * N → 1 ≤ ‖1 - q ^ j‖ := fun j h1 h2 => by
    have h1' : (N : ℝ) ≤ 6 * j := by exact_mod_cast h1
    have h2' : (6 : ℝ) * j ≤ 5 * N := by exact_mod_cast h2
    have h3 : Real.cos (2 * Real.pi * j / N) ≤ Real.cos (Real.pi / 3) := by
      rcases le_total (2 * j : ℝ) N with h | h
      · refine Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) ?_ ?_
        · rw [div_le_iff₀ hNr]; nlinarith
        · rw [le_div_iff₀ hNr]; nlinarith
      · rw [← Real.cos_two_pi_sub (2 * Real.pi * j / N)]
        refine Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) ?_ ?_
        · rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ hNr]; nlinarith
        · rw [le_sub_iff_add_le, ← le_sub_iff_add_le', div_le_iff₀ hNr]; nlinarith
    rw [Real.cos_pi_div_three] at h3
    exact (one_le_sq_iff₀ (norm_nonneg _)).1 (by rw [hf]; linarith)
  have hs : ∀ j, ‖poch q q (j + 1)‖ = ‖poch q q j‖ * ‖1 - q ^ (j + 1)‖ := fun j => by rw [poch_succ, norm_mul, ← pow_succ']
  have hqn : ‖q‖ = 1 := hprim.norm'_eq_one hN
  have hp : q * (starRingEnd ℂ) q = 1 := by rw [mul_conj, normSq_eq_norm_sq, hqn]; norm_num
  have hl : poch q q (N - 1) = N := by
    obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    have := hprim.prod_one_sub_pow_eq_order
    rw [Nat.add_sub_cancel, poch]; push_cast
    rw [← this]; exact prod_congr rfl fun k _ => by rw [pow_succ']
  refine ⟨fun i j hij => ?_, fun i j hij hN' => ?_, hl, fun i j hij => ?_⟩
  · induction j, hij using Nat.le_induction with
    | base => exact fun _ => le_rfl
    | succ j _ ih => intro h; rw [hs]; exact (mul_le_of_le_one_right (norm_nonneg _) (lo _ h)).trans (ih (by omega))
  · induction j, hij using Nat.le_induction with
    | base => exact fun _ => le_rfl
    | succ j _ ih => intro h; rw [hs]; exact (ih (by omega)).trans (le_mul_of_one_le_right (norm_nonneg _) (hi _ (by omega) h))
  · have h1 := poch_reflect hprim.pow_eq_one hp (k := i) (b := j) (by omega)
    have h2 : poch ((starRingEnd ℂ) q) ((starRingEnd ℂ) q) i = (starRingEnd ℂ) (poch q q i) := by simp [poch, map_prod]
    rw [hl, h2] at h1
    rw [← RCLike.norm_conj (poch q q i), ← norm_mul, h1, Complex.norm_natCast]

end QOU.Mass.FiveTwoVolume
