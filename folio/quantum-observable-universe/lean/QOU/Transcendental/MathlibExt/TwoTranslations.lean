import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Algebra.Order.Round
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.GroupWithZero.Action.Basic
import Mathlib.Data.Set.Finite.Range
import Mathlib.Tactic

/-!
# Two translations of one line in a discrete group

Let a group act on a metric space, let `V` be a geodesic line, and let only finitely many elements move `V 0` by a
bounded distance. If `α` and `β` act on the line as translations, then `α ^ m * β ^ n = 1` for some integers `m, n`
that are not both `0`.

**Why.** For each `m` there is an `n` such that `α ^ m * β ^ n` moves `V 0` by a bounded distance. So two of these
elements are equal.

Archimedean step: T3 exists_zpow_mul_zpow_eq_one
-/

set_option autoImplicit false

namespace MathlibExt.TwoTranslations

/-- **Two translations of one line in a discrete group satisfy a relation.** -/
theorem exists_zpow_mul_zpow_eq_one {Γ Y : Type*} [Group Γ] [MetricSpace Y] [MulAction Γ Y] {V : ℝ → Y}
    (hV : ∀ x y, dist (V x) (V y) = |x - y|) (hfin : ∀ r : ℝ, {g : Γ | dist (V 0) (g • V 0) ≤ r}.Finite)
    {α β : Γ} {a b : ℝ} (ha : ∀ x, α • V x = V (x + a)) (hb : ∀ x, β • V x = V (x + b)) :
    ∃ m n : ℤ, ¬ (m = 0 ∧ n = 0) ∧ α ^ m * β ^ n = 1 := by
  -- the powers of a translation of the line
  have hpow : ∀ {α : Γ} {a : ℝ}, (∀ x, α • V x = V (x + a)) → ∀ (m : ℤ) (x : ℝ),
      α ^ m • V x = V (x + m * a) := fun {α a} ha m => by
    have hinv : ∀ x, α⁻¹ • V x = V (x - a) := fun x => by
      rw [inv_smul_eq_iff, ha, sub_add_cancel]
    induction m using Int.induction_on with
    | zero => intro x; simp
    | succ n ih => intro x; rw [zpow_add_one, mul_smul, ha, ih]; congr 1; push_cast; ring
    | pred n ih => intro x; rw [zpow_sub_one, mul_smul, hinv, ih]; congr 1; push_cast; ring
  by_contra hno'
  have hno : ∀ m n : ℤ, ¬ (m = 0 ∧ n = 0) → α ^ m * β ^ n ≠ 1 := fun m n h e => hno' ⟨m, n, h, e⟩
  have hinj : ∀ m n m' n' : ℤ, α ^ m * β ^ n = α ^ m' * β ^ n' → m = m' ∧ n = n' := fun m n m' n' e => by
    by_contra hne
    refine hno (m - m') (n - n') (fun h => hne ⟨sub_eq_zero.1 h.1, sub_eq_zero.1 h.2⟩) ?_
    rw [sub_eq_neg_add, zpow_add, zpow_neg, zpow_sub, mul_assoc, ← mul_assoc (α ^ m), e]
    group
  have hd : ∀ m n : ℤ, dist (V 0) ((α ^ m * β ^ n) • V 0) = |m * a + n * b| := fun m n => by
    rw [mul_smul, hpow hb, hpow ha, hV, abs_sub_comm]; congr 1; ring
  obtain ⟨u, hu, hub⟩ : ∃ u : ℤ → ℤ × ℤ, Function.Injective u ∧ ∀ i, |(u i).1 * a + (u i).2 * b| ≤ |b| := by
    by_cases h0 : b = 0
    · exact ⟨fun i => (0, i), fun i j h => (Prod.ext_iff.1 h).2, fun i => by simp [h0]⟩
    · refine ⟨fun i => (i, round (-(i * a) / b)), fun i j h => (Prod.ext_iff.1 h).1, fun i => ?_⟩
      have h1 := abs_sub_round (-(i * a) / b)
      have h2 : (i * a + round (-(i * a) / b) * b : ℝ) = -(-(i * a) / b - round (-(i * a) / b)) * b := by
        field_simp; ring
      show |(i * a + round (-(i * a) / b) * b : ℝ)| ≤ |b|
      rw [h2, abs_mul, abs_neg]
      exact mul_le_of_le_one_left (abs_nonneg b) (h1.trans (by norm_num))
  refine Set.infinite_range_of_injective (f := fun i => α ^ (u i).1 * β ^ (u i).2)
    (fun i j h => hu (Prod.ext_iff.2 (hinj _ _ _ _ h))) ((hfin |b|).subset ?_)
  rintro _ ⟨i, rfl⟩
  exact (hd _ _).trans_le (hub i)

end MathlibExt.TwoTranslations
