import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Star.BigOperators
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# Gram–Schmidt over a commutative star ring

Let `A` be a commutative ring with an involution `star`, and give `n → A` the `A`-valued
sesquilinear form `⟪x, y⟫ = ∑ i, star (x i) * y i`. The Gram–Schmidt process makes sense whenever
the squared lengths `⟪o, o⟫` that one divides by are units, which over a field means nonzero
and over a product of fields means nonzero in every factor.

For a sequence `v : ℕ → n → A` this file defines the orthogonal vectors `gs v j` and the
projections `proj v k`, which subtract from a vector its components along `gs v i` for `i < k`.
Assuming that the squared lengths of `gs v i` for `i < k` are units:

* `dot_gs_gs`: the vectors `gs v i`, `i < k`, are pairwise orthogonal;
* `dot_gs_proj`: `proj v k y` is orthogonal to every `gs v i` with `i < k`;
* `proj_v`: `proj v k` kills `v i` for `i < k`, so it depends only on `y` modulo their span;
* `proj_succ`, `dot_proj_proj_succ`: one more step subtracts the component along `gs v k`, and
  the squared length drops by `star μ * μ * ⟪gs v k, gs v k⟫`, with `μ` the coefficient.

The motivating case is `A = K ⊗ ℝ` for a number field `K`, the product of `ℝ` and `ℂ` over the
infinite places, where the process runs at all places at once. It is the algebra behind
reduction theory for `GL_N` of the ring of integers.
-/

namespace StarDot

variable {A : Type*} [CommRing A] [StarRing A] {n : Type*} [Fintype n]

/-- The `A`-valued form `⟪x, y⟫ = ∑ i, star (x i) * y i`. -/
def dot (x y : n → A) : A := ∑ i, star (x i) * y i

theorem dot_add_right (x y z : n → A) : dot x (y + z) = dot x y + dot x z := by
  simp only [dot, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem dot_sub_right (x y z : n → A) : dot x (y - z) = dot x y - dot x z := by
  simp only [dot, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]

theorem dot_smul_right (x y : n → A) (a : A) : dot x (a • y) = a * dot x y := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by ring

theorem dot_sum_right {ι : Type*} (s : Finset ι) (x : n → A) (y : ι → n → A) :
    dot x (∑ l ∈ s, y l) = ∑ l ∈ s, dot x (y l) := by
  simp only [dot, Finset.sum_apply, Finset.mul_sum]
  exact Finset.sum_comm

theorem dot_swap (x y : n → A) : dot y x = star (dot x y) := by
  simp only [dot, star_sum, star_mul, star_star, mul_comm]

theorem dot_add_left (x y z : n → A) : dot (x + y) z = dot x z + dot y z := by
  rw [dot_swap, dot_add_right, star_add, ← dot_swap, ← dot_swap]

theorem dot_smul_left (x y : n → A) (a : A) : dot (a • x) y = star a * dot x y := by
  rw [dot_swap, dot_smul_right, star_mul, ← dot_swap, mul_comm]

theorem star_dot_self (x : n → A) : star (dot x x) = dot x x := (dot_swap x x).symm

/-- The coefficient of `y` along `o`: `⟪o, o⟫⁻¹ ⟪o, y⟫`. -/
noncomputable def coef (o y : n → A) : A := Ring.inverse (dot o o) * dot o y

/-- The Gram–Schmidt vectors of a sequence. -/
noncomputable def gs (v : ℕ → n → A) : ℕ → n → A
  | j => v j - ∑ i : Fin j, coef (gs v i) (v j) • gs v i
termination_by j => j
decreasing_by exact i.2

/-- The projection removing the components along `gs v i` for `i < k`. -/
noncomputable def proj (v : ℕ → n → A) (k : ℕ) (y : n → A) : n → A :=
  y - ∑ i ∈ Finset.range k, coef (gs v i) y • gs v i

variable (v : ℕ → n → A)

theorem gs_eq_proj (j : ℕ) : gs v j = proj v j (v j) := by
  rw [gs, proj, ← Fin.sum_univ_eq_sum_range (fun i => coef (gs v i) (v j) • gs v i)]

theorem coef_add (o y z : n → A) : coef o (y + z) = coef o y + coef o z := by
  rw [coef, coef, coef, dot_add_right, mul_add]

theorem coef_smul (o y : n → A) (a : A) : coef o (a • y) = a * coef o y := by
  rw [coef, coef, dot_smul_right]
  ring

theorem proj_add (k : ℕ) (y z : n → A) : proj v k (y + z) = proj v k y + proj v k z := by
  simp only [proj, coef_add, add_smul, Finset.sum_add_distrib]
  abel

theorem proj_smul (k : ℕ) (y : n → A) (a : A) : proj v k (a • y) = a • proj v k y := by
  simp only [proj, coef_smul, smul_sub, Finset.smul_sum, smul_smul]

theorem proj_succ (k : ℕ) (y : n → A) :
    proj v (k + 1) y = proj v k y - coef (gs v k) y • gs v k := by
  rw [proj, proj, Finset.sum_range_succ]
  abel

/-- The defining property of the coefficient, when the squared length is a unit. -/
theorem coef_mul_dot {o : n → A} (h : IsUnit (dot o o)) (y : n → A) :
    coef o y * dot o o = dot o y := by
  rw [coef, mul_comm, ← mul_assoc, Ring.mul_inverse_cancel _ h, one_mul]

/-- Orthogonality of the Gram–Schmidt vectors, and of the projection, below `k`. -/
theorem dot_gs_gs_and_proj (k : ℕ) (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) :
    (∀ i < k, ∀ j < k, i ≠ j → dot (gs v i) (gs v j) = 0) ∧
      ∀ i < k, ∀ y, dot (gs v i) (proj v k y) = 0 := by
  induction k with
  | zero =>
    exact ⟨fun i hi => absurd hi (Nat.not_lt_zero _), fun i hi => absurd hi (Nat.not_lt_zero _)⟩
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih fun i hi => hu i (Nat.lt_succ_of_lt hi)
    -- `gs v k` is orthogonal to the earlier vectors
    have hk (i : ℕ) (hi : i < k) : dot (gs v i) (gs v k) = 0 := by
      rw [gs_eq_proj v k]
      exact h2 i hi _
    have hk' (i : ℕ) (hi : i < k) : dot (gs v k) (gs v i) = 0 := by
      rw [dot_swap, hk i hi, star_zero]
    have hort : ∀ i < k + 1, ∀ j < k + 1, i ≠ j → dot (gs v i) (gs v j) = 0 := by
      intro i hi j hj hij
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl <;>
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact h1 i hi j hj hij
      · exact hk i hi
      · exact hk' j hj
      · exact absurd rfl hij
    refine ⟨hort, fun i hi y => ?_⟩
    rw [proj, dot_sub_right, dot_sum_right, Finset.sum_eq_single i]
    · rw [dot_smul_right, coef_mul_dot (hu i hi), sub_self]
    · intro j hj hji
      rw [dot_smul_right, hort i hi j (Finset.mem_range.mp hj) (Ne.symm hji), mul_zero]
    · intro h
      exact absurd (Finset.mem_range.mpr hi) h

theorem dot_gs_gs {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) {i j : ℕ}
    (hi : i < k) (hj : j < k) (hij : i ≠ j) : dot (gs v i) (gs v j) = 0 :=
  (dot_gs_gs_and_proj v k hu).1 i hi j hj hij

theorem dot_gs_proj {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) {i : ℕ} (hi : i < k)
    (y : n → A) : dot (gs v i) (proj v k y) = 0 :=
  (dot_gs_gs_and_proj v k hu).2 i hi y

/-- The projection below `k` kills `gs v i` for `i < k`. -/
theorem proj_gs {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) {i : ℕ} (hi : i < k) :
    proj v k (gs v i) = 0 := by
  rw [proj, Finset.sum_eq_single i]
  · rw [coef, Ring.inverse_mul_cancel _ (hu i hi), one_smul, sub_self]
  · intro j hj hji
    rw [coef, dot_gs_gs v hu (Finset.mem_range.mp hj) hi hji, mul_zero, zero_smul]
  · intro h
    exact absurd (Finset.mem_range.mpr hi) h

/-- The projection below `k` fixes `gs v k`. -/
theorem proj_gs_self {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) :
    proj v k (gs v k) = gs v k := by
  rw [proj, Finset.sum_eq_zero, sub_zero]
  intro i hi
  rw [coef, gs_eq_proj v k, dot_gs_proj v hu (Finset.mem_range.mp hi), mul_zero, zero_smul]

/-- `v j` is `gs v j` plus a combination of the earlier `gs v i`. -/
theorem v_eq (j : ℕ) : v j = gs v j + ∑ i ∈ Finset.range j, coef (gs v i) (v j) • gs v i := by
  rw [gs_eq_proj, proj, sub_add_cancel]

/-- The projection below `k` kills `v i` for `i < k`. -/
theorem proj_v {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) {i : ℕ} (hi : i < k) :
    proj v k (v i) = 0 := by
  have hsum (s : Finset ℕ) (hs : ∀ l ∈ s, l < k) (c : ℕ → A) :
      proj v k (∑ l ∈ s, c l • gs v l) = 0 := by
    induction s using Finset.induction_on with
    | empty =>
      rw [Finset.sum_empty, proj, Finset.sum_eq_zero fun l _ => by simp [coef, dot], sub_zero]
    | insert a s ha ih =>
      rw [Finset.sum_insert ha, proj_add, proj_smul,
        proj_gs v hu (hs a (Finset.mem_insert_self _ _)), smul_zero, zero_add]
      exact ih fun l hl => hs l (Finset.mem_insert_of_mem hl)
  rw [v_eq v i, proj_add, proj_gs v hu hi, zero_add]
  exact hsum _ (fun l hl => (Finset.mem_range.mp hl).trans hi) _

/-- The coefficient along `gs v k` does not see the components already removed. -/
theorem coef_proj {k : ℕ} (hu : ∀ i < k, IsUnit (dot (gs v i) (gs v i))) (y : n → A) :
    coef (gs v k) (proj v k y) = coef (gs v k) y := by
  rw [coef, coef, proj, dot_sub_right, dot_sum_right, Finset.sum_eq_zero, sub_zero]
  intro i hi
  rw [dot_smul_right, dot_swap, gs_eq_proj v k, dot_gs_proj v hu (Finset.mem_range.mp hi),
    star_zero, mul_zero]

/-- One more projection step lowers the squared length by `star μ * μ * ⟪gs v k, gs v k⟫`. -/
theorem dot_proj_proj_succ {k : ℕ} (hu : ∀ i < k + 1, IsUnit (dot (gs v i) (gs v i)))
    (y : n → A) :
    dot (proj v k y) (proj v k y) = dot (proj v (k + 1) y) (proj v (k + 1) y) +
      star (coef (gs v k) y) * coef (gs v k) y * dot (gs v k) (gs v k) := by
  set p := proj v (k + 1) y
  set μ := coef (gs v k) y
  have hp : proj v k y = p + μ • gs v k := by
    simp only [p, μ]
    rw [proj_succ, sub_add_cancel]
  have h0 : dot (gs v k) p = 0 := dot_gs_proj v hu (Nat.lt_succ_self k) y
  have h0' : dot p (gs v k) = 0 := by rw [dot_swap, h0, star_zero]
  rw [hp, dot_add_left, dot_add_right, dot_add_right, dot_smul_left, dot_smul_left,
    dot_smul_right, dot_smul_right, h0, h0']
  ring

/-- `gs v j` differs from `v j` by a combination of the earlier `v i`. -/
theorem gs_sub_mem (j : ℕ) : gs v j - v j ∈ Submodule.span A (v '' Set.Iio j) := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    rw [gs_eq_proj, proj, sub_sub_cancel_left]
    refine Submodule.neg_mem _ (Submodule.sum_mem _ fun i hi => Submodule.smul_mem _ _ ?_)
    have hi := Finset.mem_range.mp hi
    have hmono : Submodule.span A (v '' Set.Iio i) ≤ Submodule.span A (v '' Set.Iio j) :=
      Submodule.span_mono (Set.image_mono fun l hl => lt_trans hl hi)
    have hv : v i ∈ Submodule.span A (v '' Set.Iio j) :=
      Submodule.subset_span ⟨i, hi, rfl⟩
    rw [← sub_add_cancel (gs v i) (v i)]
    exact Submodule.add_mem _ (hmono (ih i hi)) hv

/-- **The squared lengths are units.** Over a ring whose form is definite and whose non-units are
zero divisors (such as `ℝ^α × ℂ^β`), the squared length of `gs v j` is a unit as soon as no
nonzero multiple of `v j` is a combination of the earlier `v i`. -/
theorem isUnit_dot_gs (hpos : ∀ y : n → A, dot y y = 0 → y = 0)
    (hreg : ∀ e : A, ¬IsUnit e → ∃ f, f ≠ 0 ∧ f * e = 0) {j : ℕ}
    (hind : ∀ a : A, a • v j ∈ Submodule.span A (v '' Set.Iio j) → a = 0) :
    IsUnit (dot (gs v j) (gs v j)) := by
  by_contra h
  obtain ⟨f, hf, hfe⟩ := hreg _ h
  have h0 : f • gs v j = 0 := by
    refine hpos _ ?_
    rw [dot_smul_left, dot_smul_right, hfe, mul_zero]
  refine hf (hind f ?_)
  have : f • v j = -(f • (gs v j - v j)) := by rw [smul_sub, h0]; abel
  rw [this]
  exact Submodule.neg_mem _ (Submodule.smul_mem _ _ (gs_sub_mem v j))

end StarDot
