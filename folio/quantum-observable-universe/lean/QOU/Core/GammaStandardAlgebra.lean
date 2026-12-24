import QOU.Core.GammaLikeEvaluation

/-!
# The standard relations evaluated at an abstract Γ-like pair

The algebraic part of `QOU.Transcendental.Zeta.GammaStandardRelations`. For an arbitrary
`γ : ℚ → ℂ` and `s : ℂ`, the value `monoEval γ s` of each standard-relation generator
(translation, reflection, integer, multiplication) is written in terms of `γ` and `s`; the
finite product of single exponents is evaluated; and algebraicity of the value of every
standard generator follows from algebraicity of the four families of generator values. No value
of `Γ`, `π` or any archimedean function is named here: the archimedean module proves the four
hypotheses (recursion, Euler reflection, `Γ(n+1) = n!`, Gauss multiplication) for `Γ`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.GammaStandard

open GammaRational

noncomputable section

variable {γ : ℚ → ℂ} {s : ℂ}

theorem prod_single_add_eval {a c : ℚ} (k l : ℤ) (ha : γ a ≠ 0) (hc : γ c ≠ 0) :
    (Finsupp.single a k + Finsupp.single c l).prod (fun x k => γ x ^ k) =
      γ a ^ k * γ c ^ l := by
  rw [Finsupp.prod_add_index]
  · simp
  · intro x _; simp
  · intro x hx b₁ b₂
    have hx' : x = a ∨ x = c := by
      rcases Finset.mem_union.mp hx with h | h
      · left; exact Finset.mem_singleton.mp (Finsupp.support_single_subset h)
      · right; exact Finset.mem_singleton.mp (Finsupp.support_single_subset h)
    rcases hx' with rfl | rfl
    · exact zpow_add₀ ha _ _
    · exact zpow_add₀ hc _ _

theorem prod_sum_single_eval (b : ℕ → ℚ) (m : ℕ) (hb : ∀ k < m, γ (b k) ≠ 0) :
    (∑ k ∈ Finset.range m, Finsupp.single (b k) (1 : ℤ)).prod (fun x k => γ x ^ k) =
      ∏ k ∈ Finset.range m, γ (b k) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Finset.prod_range_succ, Finsupp.prod_add_index,
      ih fun k hk => hb k (by omega), Finsupp.prod_single_index (by simp), zpow_one]
    · intro x _; simp
    · intro x hx b₁ b₂
      refine zpow_add₀ ?_ _ _
      rcases Finset.mem_union.mp hx with h | h
      · obtain ⟨k, hk, hx⟩ := Finset.mem_biUnion.mp (Finsupp.support_finset_sum h)
        rw [Finsupp.support_single_subset hx |> Finset.mem_singleton.mp]
        exact hb k (by have := Finset.mem_range.mp hk; omega)
      · rw [Finsupp.support_single_subset h |> Finset.mem_singleton.mp]; exact hb m (by omega)

/-- Translation: `γ(a+1) / γ(a)`. -/
theorem monoEval_translationRel (a : ℚ) (h1 : γ (a + 1) ≠ 0) (h0 : γ a ≠ 0) :
    monoEval γ s (translationRel a) = γ (a + 1) / γ a := by
  simp only [monoEval, translationRel, zpow_zero, one_mul]
  rw [prod_single_add_eval 1 (-1) h1 h0, zpow_one, zpow_neg_one, div_eq_mul_inv]

/-- Reflection: `γ(a) γ(1−a) / s²`. -/
theorem monoEval_reflectionRel (a : ℚ) (h0 : γ a ≠ 0) (h1 : γ (1 - a) ≠ 0) :
    monoEval γ s (reflectionRel a) = γ a * γ (1 - a) / s ^ 2 := by
  simp only [monoEval, reflectionRel]
  rw [prod_single_add_eval 1 1 h0 h1, zpow_one, zpow_one, zpow_neg, zpow_ofNat]
  ring

/-- Integers: `γ(n+1)`. -/
theorem monoEval_integerRel (n : ℕ) : monoEval γ s (integerRel n) = γ ((n : ℚ) + 1) := by
  simp only [monoEval, integerRel, zpow_zero, one_mul]
  rw [Finsupp.prod_single_index (by simp), zpow_one]

/-- Multiplication: `s^{−(n−1)} ∏_{k<n} γ(a + k/n) / γ(n a)`. -/
theorem monoEval_multiplicationRel (n : ℕ) (a : ℚ) (hk : ∀ k < n, γ (a + k / n) ≠ 0)
    (hn : γ (n * a) ≠ 0) :
    monoEval γ s (multiplicationRel n a) =
      s ^ (-((n : ℤ) - 1)) * ((∏ k ∈ Finset.range n, γ (a + k / n)) / γ (n * a)) := by
  simp only [monoEval, multiplicationRel]
  have hsupp : ∀ x ∈ (∑ k ∈ Finset.range n, Finsupp.single (a + k / n) (1 : ℤ)).support ∪
      (Finsupp.single ((n : ℚ) * a) (-1 : ℤ)).support, γ x ≠ 0 := by
    intro x hx
    rcases Finset.mem_union.mp hx with h | h
    · obtain ⟨k, hk', hx⟩ := Finset.mem_biUnion.mp (Finsupp.support_finset_sum h)
      rw [Finsupp.support_single_subset hx |> Finset.mem_singleton.mp]
      exact hk k (Finset.mem_range.mp hk')
    · rw [Finsupp.support_single_subset h |> Finset.mem_singleton.mp]; exact hn
  rw [Finsupp.prod_add_index (fun x _ => by simp) (fun x hx b₁ b₂ => zpow_add₀ (hsupp x hx) _ _),
    prod_sum_single_eval (fun k => a + k / n) n hk, Finsupp.prod_single_index (by simp),
    zpow_neg_one, div_eq_mul_inv]

/-- The values of all four families of standard generators are algebraic. -/
theorem isAlgebraic_monoEval_of_standardGen
    (htr : ∀ a, Admissible a → IsAlgebraic ℚ (monoEval γ s (translationRel a)))
    (hrf : ∀ a, Admissible a → Admissible (1 - a) → IsAlgebraic ℚ (monoEval γ s (reflectionRel a)))
    (hmu : ∀ n : ℕ, 1 ≤ n → ∀ a : ℚ, Admissible (n * a) → (∀ k < n, Admissible (a + k / n)) →
      IsAlgebraic ℚ (monoEval γ s (multiplicationRel n a)))
    (hin : ∀ n : ℕ, IsAlgebraic ℚ (monoEval γ s (integerRel n))) {v : GammaMonomial}
    (hv : StandardGen v) : IsAlgebraic ℚ (monoEval γ s v) := by
  cases hv with
  | translation a ha => exact htr a ha
  | reflection a ha h1 => exact hrf a ha h1
  | multiplication n hn a ha hk => exact hmu n hn a ha hk
  | integer n => exact hin n

end

end QOU.Transcendental.Zeta.GammaStandard
