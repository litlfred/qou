import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.Tactic

/-!
# The filtration of a ring by the weight of products

Let `v k` be a set of elements of weight `k`, for `k ≥ 1`, in an algebra `B` over `F`.
`weight F v n` is the `F`-span of the products of such elements of total weight at most `n`.

* `mem_weight_zero`: weight `0` is the image of `F`.
* `mem_weight`, `weight_mono`, `mul_mem_weight`: elements of weight `k` lie in step `k`, the steps grow,
  and they multiply.
* `not_sharp_of_image`: a map whose values all lie in step `0` reaches no step in a new element.
-/

set_option autoImplicit false

namespace MathlibExt.WeightFiltration

variable (F : Type*) {B : Type*} [CommRing F] [CommRing B] [Algebra F B] (v : ℕ → Set B)

/-- The products of elements of positive weights, with total weight `n`. -/
inductive Product : ℕ → B → Prop
  | one : Product 0 1
  | mul {k n : ℕ} {x y : B} : 1 ≤ k → x ∈ v k → Product n y → Product (k + n) (x * y)

/-- Step `n` of the filtration. -/
def weight (n : ℕ) : Submodule F B := Submodule.span F {y | ∃ m ≤ n, Product v m y}

variable {F v}

lemma Product.mul' {m n : ℕ} {x y : B} (hx : Product v m x) (hy : Product v n y) :
    Product v (m + n) (x * y) := by
  induction hx with
  | one => rwa [zero_add, one_mul]
  | mul h h' _ ih => rw [add_assoc, mul_assoc]; exact .mul h h' ih

lemma Product.eq_one {y : B} {n : ℕ} (h : Product v n y) (h0 : n = 0) : y = 1 := by
  cases h with
  | one => rfl
  | mul h _ _ => omega

lemma weight_mono {m n : ℕ} (h : m ≤ n) : weight F v m ≤ weight F v n :=
  Submodule.span_mono fun _ ⟨k, hk, hy⟩ => ⟨k, hk.trans h, hy⟩

lemma one_mem_weight (n : ℕ) : (1 : B) ∈ weight F v n :=
  Submodule.subset_span ⟨0, n.zero_le, .one⟩

lemma mem_weight {k : ℕ} (hk : 1 ≤ k) {x : B} (hx : x ∈ v k) : x ∈ weight F v k :=
  Submodule.subset_span ⟨k, le_rfl, by simpa using Product.mul hk hx .one⟩

lemma mul_mem_weight {m n : ℕ} {x y : B} (hx : x ∈ weight F v m) (hy : y ∈ weight F v n) :
    x * y ∈ weight F v (m + n) := by
  have h := Submodule.mul_mem_mul hx hy
  rw [weight, weight, Submodule.span_mul_span] at h
  refine Submodule.span_mono ?_ h
  rintro _ ⟨a, ⟨i, hi, ha⟩, b, ⟨j, hj, hb⟩, rfl⟩
  exact ⟨i + j, Nat.add_le_add hi hj, ha.mul' hb⟩

/-- Weight `0` is the image of the base ring. -/
lemma mem_weight_zero {x : B} : x ∈ weight F v 0 ↔ ∃ a : F, algebraMap F B a = x := by
  have h : {y : B | ∃ m ≤ 0, Product v m y} = {1} := by
    refine Set.ext fun y => ⟨fun ⟨m, hm, hy⟩ => hy.eq_one (by omega), ?_⟩
    rintro rfl; exact ⟨0, le_rfl, .one⟩
  rw [weight, h, Submodule.mem_span_singleton]
  simp only [Algebra.smul_def, mul_one]

/-- A map with values in the image of the base ring gives no new element in any step. -/
theorem not_sharp_of_image {G : Type*} {τ : G → B} (h : ∀ g, ∃ a : F, algebraMap F B a = τ g)
    (n : ℕ) : ¬ ∃ g, τ g ∈ weight F v n ∧ τ g ∉ weight F v (n - 1) := fun ⟨g, _, h'⟩ =>
  h' (weight_mono (Nat.zero_le _) (mem_weight_zero.2 (h g)))

end MathlibExt.WeightFiltration
