import QOU.Core.TrigStep
import MathlibExt.RangeEqIco

/-!
# QOU.Core.ExpCutAdd — `exp (x + y) = exp x · exp y` on cuts, from divided powers

Strangler shard S2 (2026-12-05), first step towards `log (ab) = log a + log b` on cuts over
`ℚ` (research card "Over ℚ, starting from exp"). The exponential cut at a rational point is
the cut of the divided-power partial sums `Eₘ(x) = Σ_{k<m} γₖ(x)` (`QOU.Core.ExpStep`).

* `expPartial_mul_sub`: **the divided-power binomial law at finite stage.**
  `Eₘ(x)·Eₘ(y) − Eₘ(x+y)` is exactly the sum of `γᵢ(x)γⱼ(y)` over `i, j < m` with
  `i + j ≥ m`. This is the axiom `dpow_add` (`γₙ(x+y) = Σ_{i+j=n} γᵢ(x)γⱼ(y)`) summed over
  `n < m`; no factorials and no division.
* `abs_expPartial_mul_sub_le`: that defect is at most
  `rate_x(⌊m/2⌋)·rate_y(0) + rate_x(0)·rate_y(⌊m/2⌋)`, since every pair with `i + j ≥ m`
  has `i ≥ ⌊m/2⌋` or `j ≥ ⌊m/2⌋`.
* `CutAgree c d`: neither cut has a lower probe above an upper probe of the other (equality
  of real points, stated on probes). `seqCut_agree_of_close`: sequences whose distance is
  eventually below every positive rational have agreeing cuts.
* `expCut_add` (**exponential addition on cuts**): the cut of `exp (x + y)` agrees with the
  cut of the stage-wise product `Eₘ(x)·Eₘ(y)`.

Over `ℚ`; no limit, no `ℝ`, no axiom.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ExpCutAdd

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep QOU.Core.ExpStep
open QOU.Core.TrigStep Finset

/-- The stage `Eₘ(x) = Σ_{k<m} γₖ(x)`. -/
noncomputable def E (m : ℕ) (x : ℚ) : ℚ := ∑ k ∈ range m, γ.dpow k x

/-- `Σ_{n<m} γₙ(x+y)` is the sum of `γᵢ(x)γⱼ(y)` over `i + j < m`. -/
theorem E_add (m : ℕ) (x y : ℚ) :
    E m (x + y) = ∑ p ∈ (range m ×ˢ range m).filter (fun p => p.1 + p.2 < m),
      γ.dpow p.1 x * γ.dpow p.2 y := by
  have h : ∀ n, γ.dpow n (x + y) = ∑ p ∈ antidiagonal n, γ.dpow p.1 x * γ.dpow p.2 y :=
    fun n => γ.dpow_add Submodule.mem_top Submodule.mem_top
  rw [E, sum_congr rfl (fun n _ => h n), sum_sigma']
  refine sum_bij' (fun p _ => p.2) (fun p _ => ⟨p.1 + p.2, p⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨n, i, j⟩ hp
    simp only [mem_sigma, mem_range, mem_antidiagonal] at hp
    simp only [mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨i, j⟩ hp
    simp only [mem_filter, mem_product, mem_range] at hp
    exact mem_sigma.mpr ⟨mem_range.mpr hp.2, mem_antidiagonal.mpr rfl⟩
  · rintro ⟨n, i, j⟩ hp
    simp only [mem_sigma, mem_range, mem_antidiagonal] at hp
    simp only [hp.2]
  · rintro ⟨i, j⟩ _
    rfl
  · rintro ⟨n, i, j⟩ _
    rfl

/-- **The divided-power binomial law at finite stage.** -/
theorem expPartial_mul_sub (m : ℕ) (x y : ℚ) :
    E m x * E m y - E m (x + y) = ∑ p ∈ (range m ×ˢ range m).filter (fun p => m ≤ p.1 + p.2),
      γ.dpow p.1 x * γ.dpow p.2 y := by
  rw [E_add, E, E, sum_mul_sum, ← sum_product']
  rw [← sum_filter_add_sum_filter_not (range m ×ˢ range m) (fun p => p.1 + p.2 < m)]
  have e : (range m ×ˢ range m).filter (fun p => ¬ p.1 + p.2 < m)
      = (range m ×ˢ range m).filter (fun p => m ≤ p.1 + p.2) :=
    filter_congr (fun p _ => by omega)
  rw [e]
  ring

/-- Partial sums of the absolute terms are bounded by the rate at `0`. -/
theorem sum_range_absTerm_le (x : ℚ) (m : ℕ) : ∑ k ∈ range m, absTerm x k ≤ expRate x 0 := by
  rw [range_eq_Ico_fun]
  exact sum_Ico_absTerm_le x (Nat.zero_le m)

/-- The defect bound in terms of absolute-term sums. -/
theorem abs_expPartial_mul_sub_le_sums (m : ℕ) (x y : ℚ) :
    |E m x * E m y - E m (x + y)| ≤
      (∑ i ∈ Ico (m / 2) m, absTerm x i) * (∑ j ∈ range m, absTerm y j) +
        (∑ i ∈ range m, absTerm x i) * (∑ j ∈ Ico (m / 2) m, absTerm y j) := by
  set h := m / 2
  set P := range m ×ˢ range m
  set f : ℕ × ℕ → ℚ := fun p => absTerm x p.1 * absTerm y p.2
  have hf : ∀ p, 0 ≤ f p := fun p => mul_nonneg (absTerm_nonneg x _) (absTerm_nonneg y _)
  rw [expPartial_mul_sub]
  calc |∑ p ∈ P.filter (fun p => m ≤ p.1 + p.2), γ.dpow p.1 x * γ.dpow p.2 y|
      ≤ ∑ p ∈ P.filter (fun p => m ≤ p.1 + p.2), f p := by
        refine (abs_sum_le_sum_abs _ _).trans (le_of_eq (sum_congr rfl fun p _ => ?_))
        rw [abs_mul, abs_γ, abs_γ]
    _ ≤ ∑ p ∈ P.filter (fun p => h ≤ p.1) ∪ P.filter (fun p => h ≤ p.2), f p := by
        refine sum_le_sum_of_subset_of_nonneg (fun p hp => ?_) (fun p _ _ => hf p)
        simp only [mem_filter, mem_union] at hp ⊢
        by_cases h1 : h ≤ p.1
        · exact Or.inl ⟨hp.1, h1⟩
        · exact Or.inr ⟨hp.1, by omega⟩
    _ ≤ ∑ p ∈ P.filter (fun p => h ≤ p.1), f p + ∑ p ∈ P.filter (fun p => h ≤ p.2), f p :=
        by
          rw [← sum_union_inter]
          exact le_add_of_nonneg_right (sum_nonneg fun p _ => hf p)
    _ = (∑ i ∈ Ico h m, absTerm x i) * (∑ j ∈ range m, absTerm y j) +
          (∑ i ∈ range m, absTerm x i) * (∑ j ∈ Ico h m, absTerm y j) := by
        have e1 : P.filter (fun p => h ≤ p.1) = Ico h m ×ˢ range m := by
          ext ⟨i, j⟩; simp only [P, mem_filter, mem_product, mem_range, mem_Ico]; omega
        have e2 : P.filter (fun p => h ≤ p.2) = range m ×ˢ Ico h m := by
          ext ⟨i, j⟩; simp only [P, mem_filter, mem_product, mem_range, mem_Ico]; omega
        rw [e1, e2, sum_mul_sum, sum_mul_sum, sum_product, sum_product]

/-- **The defect bound.** -/
theorem abs_expPartial_mul_sub_le (m : ℕ) (x y : ℚ) :
    |E m x * E m y - E m (x + y)| ≤
      expRate x (m / 2) * expRate y 0 + expRate x 0 * expRate y (m / 2) := by
  set h := m / 2
  refine (abs_expPartial_mul_sub_le_sums m x y).trans ?_
  have a1 := sum_Ico_absTerm_le x (show h ≤ m by omega)
  have a2 := sum_Ico_absTerm_le y (show h ≤ m by omega)
  have b1 := sum_range_absTerm_le x m
  have b2 := sum_range_absTerm_le y m
  have c1 : 0 ≤ ∑ i ∈ Ico h m, absTerm x i := sum_nonneg fun _ _ => absTerm_nonneg x _
  have c2 : 0 ≤ ∑ j ∈ range m, absTerm y j := sum_nonneg fun _ _ => absTerm_nonneg y _
  have c3 : 0 ≤ ∑ i ∈ range m, absTerm x i := sum_nonneg fun _ _ => absTerm_nonneg x _
  have c4 : 0 ≤ ∑ j ∈ Ico h m, absTerm y j := sum_nonneg fun _ _ => absTerm_nonneg y _
  have d1 : 0 ≤ expRate x h := c1.trans a1
  have d2 : 0 ≤ expRate y 0 := c2.trans b2
  have d3 : 0 ≤ expRate x 0 := c3.trans b1
  gcongr

/-- **Agreeing cuts.** No lower probe of either cut lies above an upper probe of the other:
the two cuts have the same real point, stated on probes. -/
def CutAgree (c d : Cut ℚ) : Prop :=
  (∀ a b, c.lower a → d.upper b → a ≤ b) ∧ (∀ a b, d.lower a → c.upper b → a ≤ b)

/-- Sequences that are eventually within every positive rational of each other have
agreeing cuts. -/
theorem seqCut_agree_of_close {s t : ℕ → ℚ}
    (h : ∀ ε : ℚ, 0 < ε → ∃ M, ∀ m, M ≤ m → |s m - t m| ≤ ε) :
    CutAgree (seqCut s) (seqCut t) := by
  constructor
  · rintro a b ⟨N, hN⟩ ⟨N', hN'⟩
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨M, hM⟩ := h ε hε
    set m := max (max N N') M
    have h1 := hN m (le_trans (le_max_left _ _) (le_max_left _ _))
    have h2 := hN' m (le_trans (le_max_right _ _) (le_max_left _ _))
    have h3 := (abs_le.mp (hM m (le_max_right _ _))).2
    linarith
  · rintro a b ⟨N, hN⟩ ⟨N', hN'⟩
    refine le_of_forall_pos_le_add fun ε hε => ?_
    obtain ⟨M, hM⟩ := h ε hε
    set m := max (max N N') M
    have h1 := hN m (le_trans (le_max_left _ _) (le_max_left _ _))
    have h2 := hN' m (le_trans (le_max_right _ _) (le_max_left _ _))
    have h3 := (abs_le.mp (hM m (le_max_right _ _))).1
    linarith

/-- **Exponential addition on cuts.** The cut of `exp (x + y)` agrees with the cut of the
stage-wise product `Eₘ(x)·Eₘ(y)`. -/
theorem expCut_add (x y : ℚ) :
    CutAgree (expStep (x + y)).realCut (seqCut fun m => E m x * E m y) := by
  have hs : (expStep (x + y)).realStage = fun m => E m (x + y) :=
    funext fun m => expStep_realStage (x + y) m
  show CutAgree (seqCut (expStep (x + y)).realStage) _
  rw [hs]
  apply seqCut_agree_of_close
  intro ε hε
  have hx0 : 0 ≤ expRate x 0 :=
    (sum_nonneg fun _ _ => absTerm_nonneg x _).trans (sum_range_absTerm_le x 0)
  have hy0 : 0 ≤ expRate y 0 :=
    (sum_nonneg fun _ _ => absTerm_nonneg y _).trans (sum_range_absTerm_le y 0)
  set C := expRate x 0 + expRate y 0 + 1
  have hC : 0 < C := by positivity
  obtain ⟨n₁, hn₁⟩ := expRate_small x (ε / (2 * C)) (by positivity)
  obtain ⟨n₂, hn₂⟩ := expRate_small y (ε / (2 * C)) (by positivity)
  refine ⟨2 * (n₁ + n₂), fun m hm => ?_⟩
  have k1 := expRate_anti x (show n₁ ≤ m / 2 by omega)
  have k2 := expRate_anti y (show n₂ ≤ m / 2 by omega)
  have hb := abs_expPartial_mul_sub_le m x y
  rw [abs_sub_comm]
  have r1 : 0 ≤ expRate x (m / 2) := (sum_nonneg fun _ _ => absTerm_nonneg x _).trans
    (sum_Ico_absTerm_le x (le_refl (m / 2)))
  have r2 : 0 ≤ expRate y (m / 2) := (sum_nonneg fun _ _ => absTerm_nonneg y _).trans
    (sum_Ico_absTerm_le y (le_refl (m / 2)))
  have e1 : expRate x (m / 2) * expRate y 0 ≤ ε / (2 * C) * C :=
    mul_le_mul (k1.trans hn₁.le) (by linarith) hy0 (by positivity)
  have e2 : expRate x 0 * expRate y (m / 2) ≤ C * (ε / (2 * C)) :=
    mul_le_mul (by linarith) (k2.trans hn₂.le) r2 hC.le
  have e3 : ε / (2 * C) * C = ε / 2 := by
    rw [div_mul_eq_mul_div, mul_div_mul_right ε 2 hC.ne']
  have e4 : C * (ε / (2 * C)) = ε / 2 := by rw [mul_comm, e3]
  linarith

end QOU.Core.ExpCutAdd
