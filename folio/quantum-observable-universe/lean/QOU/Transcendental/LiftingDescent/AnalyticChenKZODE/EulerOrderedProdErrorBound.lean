import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.NormIsFundSolStepTruncationLe

/-!
# `AnalyticChenKZODE`, step 7 of 12: `eulerOrderedProd_error_bound`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T3 eulerOrderedProd_error_bound
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- **Explicit Discrete Grönwall `O(1/N)` Error Bound for `N`-Step Ordered Products:**
    for any continuous `X : ℝ → A` on `[0, 1]` with `‖X(t)‖ ≤ M` (`M ≥ 0`) and fundamental
    solution `U` of `U'(t) = X(t) U(t)`, `U(0) = 1`, every `N ≥ 1` satisfies
    `‖U 1 - eulerOrderedProd X N‖ ≤ M² exp(2M) / N`. -/
theorem eulerOrderedProd_error_bound {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) {M : ℝ} (hM0 : 0 ≤ M) (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M)
    {N : ℕ} (hN : 1 ≤ N) :
    ‖U 1 - eulerOrderedProd X N‖ ≤ M ^ 2 * Real.exp (2 * M) / (N : ℝ) := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr (Nat.lt_of_lt_of_le Nat.zero_lt_one hN)
  set α := Real.exp (M / (N : ℝ))
  set τ := M ^ 2 * Real.exp M / (N : ℝ) ^ 2
  have hα1 : 1 ≤ α := Real.one_le_exp (by positivity)
  have hτ0 : 0 ≤ τ := by positivity
  have hstep_norm : ∀ k < N, ‖(1 : A) + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s‖ ≤ α := by
    intro k hk
    set a := meshPt N k
    set b := meshPt N (k + 1)
    have hab_eq : b - a = 1 / (N : ℝ) := by simp only [a, b, meshPt]; push_cast; ring
    have hab : a ≤ b := by
      have hba : (0 : ℝ) ≤ b - a := by rw [hab_eq]; positivity
      linarith
    have ha0 : 0 ≤ a := by simp only [a, meshPt]; positivity
    have hb1 : b ≤ 1 := by
      simp only [b, meshPt]; rw [div_le_one hNpos]; exact_mod_cast Nat.succ_le_of_lt hk
    have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc ha0 hb1
    have hbd : ∀ s ∈ uIoc a b, ‖X s‖ ≤ M := fun s hs => by
      rw [uIoc_of_le hab] at hs; exact hX s (hsub ⟨hs.1.le, hs.2⟩)
    calc ‖(1 : A) + ∫ s in a..b, X s‖
        ≤ ‖(1 : A)‖ + ‖∫ s in a..b, X s‖ := norm_add_le _ _
      _ ≤ 1 + M * |b - a| := by
          rw [norm_one]
          exact add_le_add_right (intervalIntegral.norm_integral_le_of_norm_le_const hbd) 1
      _ = 1 + M / (N : ℝ) := by rw [hab_eq, abs_of_pos (by positivity)]; ring
      _ ≤ α := by linarith [Real.add_one_le_exp (M / (N : ℝ))]
  have hrec : ∀ k ≤ N, ‖U (meshPt N k) - eulerOrderedStep X N k‖ ≤ (k : ℝ) * α ^ k * τ := by
    intro k
    induction k with
    | zero =>
      intro _
      simp [meshPt, eulerOrderedStep, hU.1]
    | succ k ih =>
      intro hkN
      have hk : k < N := Nat.lt_of_succ_le hkN
      set S := (1 : A) + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s
      have hsplit : U (meshPt N (k + 1)) - eulerOrderedStep X N (k + 1) =
          (U (meshPt N (k + 1)) - S * U (meshPt N k)) +
            S * (U (meshPt N k) - eulerOrderedStep X N k) := by
        simp only [eulerOrderedStep, S, mul_sub]
        abel
      have hα_pow : 1 ≤ α ^ (k + 1) := one_le_pow₀ hα1
      calc ‖U (meshPt N (k + 1)) - eulerOrderedStep X N (k + 1)‖
          ≤ ‖U (meshPt N (k + 1)) - S * U (meshPt N k)‖ +
              ‖S * (U (meshPt N k) - eulerOrderedStep X N k)‖ := by
            rw [hsplit]; exact norm_add_le _ _
        _ ≤ τ + ‖S‖ * ‖U (meshPt N k) - eulerOrderedStep X N k‖ :=
            add_le_add (norm_isFundSol_step_truncation_le hXc hU hM0 hX hk) (norm_mul_le _ _)
        _ ≤ τ + α * ((k : ℝ) * α ^ k * τ) :=
            add_le_add_right (mul_le_mul (hstep_norm k hk) (ih hk.le) (norm_nonneg _)
              (by positivity)) τ
        _ = 1 * τ + (k : ℝ) * α ^ (k + 1) * τ := by rw [pow_succ']; ring
        _ ≤ α ^ (k + 1) * τ + (k : ℝ) * α ^ (k + 1) * τ :=
            add_le_add_left (mul_le_mul_of_nonneg_right hα_pow hτ0) _
        _ = ((k + 1 : ℕ) : ℝ) * α ^ (k + 1) * τ := by push_cast; ring
  have hN_step := hrec N le_rfl
  have hmN : meshPt N N = 1 := div_self hNpos.ne'
  have hαN : α ^ N = Real.exp M := by
    simp only [α, ← Real.exp_nat_mul]
    congr 1; field_simp
  rw [hmN] at hN_step
  calc ‖U 1 - eulerOrderedProd X N‖
      ≤ (N : ℝ) * α ^ N * τ := hN_step
    _ = (N : ℝ) * Real.exp M * (M ^ 2 * Real.exp M / (N : ℝ) ^ 2) := by rw [hαN]
    _ = M ^ 2 * (Real.exp M * Real.exp M) / (N : ℝ) := by field_simp
    _ = M ^ 2 * Real.exp (2 * M) / (N : ℝ) := by rw [← Real.exp_add, two_mul]

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
