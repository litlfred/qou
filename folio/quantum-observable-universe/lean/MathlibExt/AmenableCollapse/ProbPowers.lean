/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Mean
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Data.Real.Archimedean

/-!
# Almost invariant probability measures on a commutative group

For finitely many elements `s` of the group and a number `n`, take the product in the group
algebra of the averages `n⁻¹ (1 + s + ⋯ + sⁿ⁻¹)`. As the group is commutative, any one factor can be
put next to `s - 1`, and `(s - 1)` times this factor is `n⁻¹ (sⁿ - 1)`, which is small. A limit along an
ultrafilter is an invariant mean.

-- Ref: Day, Amenable semigroups (1957).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

variable {G : Type*} [CommGroup G]

/-- The sum of the values of `f`, with weights given by an element of the group algebra. -/
def pair (f : G → ℝ) : MonoidAlgebra ℝ G →ₗ[ℝ] ℝ :=
  Finsupp.linearCombination ℝ f ∘ₗ (MonoidAlgebra.coeffLinearEquiv ℝ).toLinearMap

theorem pair_single (f : G → ℝ) (g : G) (r : ℝ) : pair f (MonoidAlgebra.single g r) = r * f g := by
  simp [pair, MonoidAlgebra.coeffLinearEquiv_apply, smul_eq_mul]

theorem pair_mul (f : G → ℝ) (a b : MonoidAlgebra ℝ G) :
    pair f (a * b) = pair (fun g => pair (fun h => f (g * h)) b) a := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a a' ha ha' => rw [add_mul, map_add, map_add, ha, ha']
  | single g r =>
    rw [pair_single]
    induction b using MonoidAlgebra.induction_linear with
    | zero => simp
    | add b b' hb hb' => rw [mul_add, map_add, map_add, hb, hb', mul_add]
    | single h r' => rw [MonoidAlgebra.single_mul_single, pair_single, pair_single, mul_assoc]

theorem pair_add (f f' : G → ℝ) (a : MonoidAlgebra ℝ G) :
    pair (fun g => f g + f' g) a = pair f a + pair f' a := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a a' ha ha' => rw [map_add, map_add, map_add, ha, ha']; ring
  | single g r => simp only [pair_single]; ring

theorem pair_smul (r : ℝ) (f : G → ℝ) (a : MonoidAlgebra ℝ G) :
    pair (fun g => r * f g) a = r * pair f a := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a a' ha ha' => rw [map_add, map_add, ha, ha']; ring
  | single g r => simp only [pair_single]; ring

/-- Elements of the group algebra that are probability measures. -/
structure Prob (a : MonoidAlgebra ℝ G) : Prop where
  nonneg : ∀ f : G → ℝ, (∀ g, 0 ≤ f g) → 0 ≤ pair f a
  one : pair (fun _ => 1) a = 1

theorem Prob.mul {a b : MonoidAlgebra ℝ G} (ha : Prob a) (hb : Prob b) : Prob (a * b) where
  nonneg f h := by rw [pair_mul]; exact ha.nonneg _ fun g => hb.nonneg _ fun h' => h _
  one := by simp only [pair_mul, hb.one, ha.one]

theorem Prob.abs_le {a : MonoidAlgebra ℝ G} (ha : Prob a) {f : G → ℝ} {C : ℝ} (h : ∀ g, |f g| ≤ C) :
    |pair f a| ≤ C := by
  have h0 : pair (fun _ => C) a = C := by simpa [ha.one] using pair_smul C (fun _ => 1) a
  have h1 := ha.nonneg (fun g => C + -1 * f g) fun g => by linarith [(_root_.abs_le.1 (h g)).2]
  have h2 := ha.nonneg (fun g => C + f g) fun g => by linarith [(_root_.abs_le.1 (h g)).1]
  rw [pair_add, h0] at h1 h2
  rw [pair_smul] at h1
  exact _root_.abs_le.2 ⟨by linarith, by linarith⟩

theorem Prob.prod {ι : Type*} (s : Finset ι) {a : ι → MonoidAlgebra ℝ G} (h : ∀ i ∈ s, Prob (a i)) :
    Prob (∏ i ∈ s, a i) := by
  refine Finset.prod_induction a Prob (fun _ _ => Prob.mul) ⟨fun f h => ?_, ?_⟩ h <;>
    rw [MonoidAlgebra.one_def, pair_single]
  · rw [one_mul]; exact h 1
  · rw [one_mul]

/-- The average of the first powers of `s`. -/
def pows (n : ℕ) (s : G) : MonoidAlgebra ℝ G :=
  ((n : ℝ) + 1)⁻¹ • ∑ k ∈ Finset.range (n + 1), MonoidAlgebra.single s 1 ^ k

theorem prob_pows (n : ℕ) (s : G) : Prob (pows n s) := by
  have h : ∀ f : G → ℝ, pair f (pows n s) = ((n : ℝ) + 1)⁻¹ * ∑ k ∈ Finset.range (n + 1), f (s ^ k) :=
    fun f => by simp [pows, map_sum, MonoidAlgebra.single_pow, pair_single]
  refine ⟨fun f hf => ?_, ?_⟩
  · rw [h]; exact mul_nonneg (by positivity) (Finset.sum_nonneg fun k _ => hf _)
  · rw [h]; simp [inv_mul_cancel₀ (show (n : ℝ) + 1 ≠ 0 by positivity)]

theorem exists_prod_pows {F : Finset G} {s : G} (hs : s ∈ F) (n : ℕ) :
    ∃ P, Prob P ∧ ∏ t ∈ F, pows n t = pows n s * P := by
  induction F using Finset.cons_induction with
  | empty => simp at hs
  | cons t F ht ih =>
    rw [Finset.prod_cons]
    rcases Finset.mem_cons.1 hs with rfl | h
    · exact ⟨_, Prob.prod F fun t _ => prob_pows n t, rfl⟩
    · obtain ⟨P, hP, e⟩ := ih h
      exact ⟨_, (prob_pows n t).mul hP, by rw [e, mul_left_comm]⟩

/-- Moving `f` by an element `s` of `F` changes its average little. -/
theorem abs_pair_translate_le {F : Finset G} {s : G} (hs : s ∈ F) (n : ℕ) {f : G → ℝ}
    {C : ℝ} (h : ∀ g, |f g| ≤ C) :
    |pair (fun g => f (s * g)) (∏ t ∈ F, pows n t) - pair f (∏ t ∈ F, pows n t)| ≤
      2 * C / ((n : ℝ) + 1) := by
  obtain ⟨P, hP, e⟩ := exists_prod_pows hs n
  have h1 : pair (fun g => f (s * g)) (∏ t ∈ F, pows n t) =
      pair f (MonoidAlgebra.single s 1 * ∏ t ∈ F, pows n t) := by
    rw [pair_mul, pair_single, one_mul]
  have h2 : (MonoidAlgebra.single s 1 - 1) * pows n s =
      ((n : ℝ) + 1)⁻¹ • (MonoidAlgebra.single (s ^ (n + 1)) 1 - 1) := by
    rw [pows, mul_smul_comm, mul_comm, geom_sum_mul, MonoidAlgebra.single_pow, one_pow]
  have h3 : MonoidAlgebra.single s 1 * (pows n s * P) - pows n s * P =
      P * ((MonoidAlgebra.single s 1 - 1) * pows n s) := by ring
  rw [h1, ← map_sub, e, h3, h2, pair_mul]
  refine hP.abs_le fun g => ?_
  rw [map_smul, map_sub, pair_single, MonoidAlgebra.one_def, pair_single, one_mul, one_mul, smul_eq_mul,
    abs_mul, abs_of_pos (by positivity), inv_mul_eq_div]
  refine div_le_div_of_nonneg_right ?_ (by positivity)
  refine (abs_sub _ _).trans ?_
  linarith [h (g * s ^ (n + 1)), h (g * 1)]

end MathlibExt.AmenableCollapse
