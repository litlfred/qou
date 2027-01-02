import Mathlib.LinearAlgebra.ExteriorAlgebra.Grading
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.Basis.Defs

/-!
# The Schouten bracket on the exterior algebra of a Lie algebra

Left-invariant multivector fields on a Lie group are the exterior algebra `⋀ L` of its Lie
algebra `L`, and the Schouten bracket of [fothleitner2003, Prop. 3.2] restricts to them. On
products it is

`[x₁ ∧ … ∧ x_p, y₁ ∧ … ∧ y_q]
  = (-1)^{p-1} Σ_{i,j} (-1)^{i+j} [x_i, y_j] ∧ x₁ ∧ … x̂_i … ∧ y₁ ∧ … ŷ_j …`,

with the overall sign that the paper's identities (1) and (2) force.

Here `L` is a Lie algebra over a commutative ring with a finite basis `b`, and the bracket is
defined in one formula, `[P, Q] = Σ_{a,a'} [b_a, b_a'] ∧ (b^a ⌋ P)° ∧ (b^a' ⌋ Q)`,
where `x° = (-1)^k x` for `x ∈ ⋀ᵏ L`.

* `schouten_ιMulti`: the formula on products above;
* `schouten_basis_indep`: the bracket does not depend on the basis;
* `schouten_ι`: on vectors it is the Lie bracket;
* `schouten_symm`, `schouten_mul`: identities (1) (anti-symmetry) and (2) (Leibniz) of
  [fothleitner2003, Prop. 3.2];
* `schouten_ιMulti_self_four`: `[P, P] = 0` for a product `P` of four vectors.
-/

namespace FothLeitner2003.SchoutenLie

open CliffordAlgebra ExteriorAlgebra

section Field
variable {K : Type*} [CommRing K] {V : Type*} [AddCommGroup V] [Module K V]

/-- Left contraction by a covector on the exterior algebra. -/
noncomputable def cl (d : Module.Dual K V) : ExteriorAlgebra K V →ₗ[K] ExteriorAlgebra K V :=
  contractLeft (Q := (0 : QuadraticForm K V)) d

lemma cl_mul (d : Module.Dual K V) (a : V) (x : ExteriorAlgebra K V) :
    cl d (ι K a * x) = d a • x - ι K a * cl d x :=
  contractLeft_ι_mul (Q := (0 : QuadraticForm K V)) d a x

lemma cl_one (d : Module.Dual K V) : cl d (1 : ExteriorAlgebra K V) = 0 :=
  contractLeft_one (Q := (0 : QuadraticForm K V)) d

/-- Contraction of a product: `d ⌋ (x₀ ∧ … ∧ x_p) = Σ_i (-1)^i d(x_i) x₀ ∧ … x̂_i … ∧ x_p`. -/
theorem cl_ιMulti (d : Module.Dual K V) : ∀ (p : ℕ) (x : Fin (p + 1) → V),
    cl d (ιMulti K (p + 1) x) =
      ∑ i : Fin (p + 1), ((-1 : K) ^ (i : ℕ) * d (x i)) • ιMulti K p (x ∘ i.succAbove)
  | 0, x => by
    rw [ιMulti_succ_apply, cl_mul, ιMulti_zero_apply, cl_one]
    simp
  | p + 1, x => by
    rw [ιMulti_succ_apply, cl_mul, cl_ιMulti d p, Fin.sum_univ_succ (n := p + 1), Finset.mul_sum,
      sub_eq_add_neg, ← Finset.sum_neg_distrib]
    congr 1
    · simp [Matrix.vecTail, Function.comp_def]
    · refine Finset.sum_congr rfl fun i _ => ?_
      rw [ιMulti_succ_apply (x ∘ _), mul_smul_comm, ← neg_smul]
      congr 1
      · simp [Matrix.vecTail, pow_succ]
      · congr 1
        all_goals first
          | (congr 1; funext j; simp [Matrix.vecTail, Function.comp_def]; done)
          | simp

/-- The grade involution on a product of `p` vectors is multiplication by `(-1)^p`. -/
lemma involute_ιMulti : ∀ (p : ℕ) (x : Fin p → V),
    (involute (Q := (0 : QuadraticForm K V)) (ιMulti K p x) : ExteriorAlgebra K V) =
      (-1 : K) ^ p • ιMulti K p x
  | 0, x => by simp
  | p + 1, x => by
    have h : (involute (Q := (0 : QuadraticForm K V)) (ι K (x 0)) : ExteriorAlgebra K V) =
      -ι K (x 0) := involute_ι _
    rw [ιMulti_succ_apply, map_mul, h, involute_ιMulti p, pow_succ]
    simp

end Field

variable {K : Type*} [CommRing K] {L : Type*} [LieRing L] [LieAlgebra K L]
variable {β : Type*} [Fintype β] (b : Module.Basis β K L)

/-- The Schouten bracket on `⋀ L`. -/
noncomputable def schouten : ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L →ₗ[K] ExteriorAlgebra K L :=
  ∑ a, ∑ a', ((LinearMap.mul K (ExteriorAlgebra K L)).compl₁₂
      (involute.toLinearMap ∘ₗ cl (b.coord a)) (cl (b.coord a'))).compr₂
    (LinearMap.mulLeft K (ι K ⁅b a, b a'⁆))

lemma schouten_apply (P Q : ExteriorAlgebra K L) :
    schouten b P Q = ∑ a, ∑ a', ι K ⁅b a, b a'⁆ * (involute (cl (b.coord a) P) * cl (b.coord a') Q) := by
  simp [schouten]

lemma sum_coord_lie (x y : L) :
    ∑ a, ∑ a', (b.coord a x * b.coord a' y) • ⁅b a, b a'⁆ = ⁅x, y⁆ := by
  conv_rhs => rw [← b.sum_repr x, ← b.sum_repr y]
  simp only [sum_lie, lie_sum, smul_lie, lie_smul, Module.Basis.coord_apply, mul_smul,
    Finset.smul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => smul_comm _ _ _

lemma sum_swap {A B C D M : Type*} [Fintype A] [Fintype B] [Fintype C] [Fintype D]
    [AddCommMonoid M] (G : A → B → C → D → M) :
    ∑ a, ∑ b, ∑ c, ∑ d, G a b c d = ∑ c, ∑ d, ∑ a, ∑ b, G a b c d := by
  have h1 := Finset.sum_comm (s := (Finset.univ : Finset (A × B)))
    (t := (Finset.univ : Finset (C × D))) (f := fun u v => G u.1 u.2 v.1 v.2)
  simpa only [Fintype.sum_prod_type] using h1

/-- **The Schouten bracket of two products.** -/
theorem schouten_ιMulti (p q : ℕ) (x : Fin (p + 1) → L) (y : Fin (q + 1) → L) :
    schouten b (ιMulti K (p + 1) x) (ιMulti K (q + 1) y) =
      ∑ i : Fin (p + 1), ∑ j : Fin (q + 1), (-1 : K) ^ (p + i + j) •
        (ι K ⁅x i, y j⁆ * (ιMulti K p (x ∘ i.succAbove) * ιMulti K q (y ∘ j.succAbove))) := by
  simp only [schouten_apply, cl_ιMulti, map_sum, map_smul, involute_ιMulti, smul_smul]
  have key : ∀ (i : Fin (p + 1)) (j : Fin (q + 1)), (-1 : K) ^ (p + i + j) •
      (ι K ⁅x i, y j⁆ * (ιMulti K p (x ∘ i.succAbove) * ιMulti K q (y ∘ j.succAbove))) =
      ∑ a, ∑ a', ι K ⁅b a, b a'⁆ *
        ((((-1 : K) ^ (i : ℕ) * b.coord a (x i) * (-1) ^ p) • ιMulti K p (x ∘ i.succAbove)) *
          (((-1 : K) ^ (j : ℕ) * b.coord a' (y j)) • ιMulti K q (y ∘ j.succAbove))) := by
    intro i j
    rw [← sum_coord_lie b (x i) (y j)]
    simp only [map_sum, map_smul, Finset.sum_mul, smul_mul_assoc, mul_smul_comm, Finset.smul_sum,
      smul_smul]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun a' _ => ?_
    congr 1; ring
  simp only [key]
  rw [← sum_swap]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun a' _ => ?_
  rw [Finset.sum_mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _

/-- Two bilinear maps on `⋀ L` that agree on products agree. -/
lemma ext_ιMulti {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    {f g : ExteriorAlgebra K M →ₗ[K] N}
    (h : ∀ (p : ℕ) (x : Fin p → M), f (ιMulti K p x) = g (ιMulti K p x)) : f = g := by
  refine LinearMap.ext_on_range (v := fun z : Σ p, (Fin p → M) => ιMulti K z.1 z.2) ?_
    fun z => h z.1 z.2
  exact ExteriorAlgebra.ιMulti_span K M

/-- The Schouten bracket does not depend on the basis. -/
theorem schouten_basis_indep {β' : Type*} [Fintype β'] (b' : Module.Basis β' K L) :
    schouten b = schouten b' := by
  refine ext_ιMulti fun p x => ext_ιMulti fun q y => ?_
  rcases p with _ | p
  · simp [schouten_apply, cl_one]
  rcases q with _ | q
  · simp [schouten_apply, cl_one]
  rw [schouten_ιMulti, schouten_ιMulti]

/-- On vectors the Schouten bracket is the Lie bracket. -/
theorem schouten_ι (x y : L) : schouten b (ι K x) (ι K y) = ι K ⁅x, y⁆ := by
  have h := schouten_ιMulti b 0 0 ![x] ![y]
  simpa using h

/-- Moving a vector past a product of `q` vectors. -/
lemma ι_mul_ιMulti {M : Type*} [AddCommGroup M] [Module K M] (u : M) :
    ∀ (q : ℕ) (y : Fin q → M),
      ι K u * ιMulti K q y = (-1 : K) ^ q • (ιMulti K q y * ι K u)
  | 0, y => by simp
  | q + 1, y => by
    rw [ιMulti_succ_apply, ← mul_assoc, eq_neg_of_add_eq_zero_left (ι_add_mul_swap u (y 0)),
      neg_mul, mul_assoc, ι_mul_ιMulti u q, pow_succ, mul_assoc]
    simp

/-- Graded commutation of products. -/
lemma ιMulti_mul_ιMulti {M : Type*} [AddCommGroup M] [Module K M] :
    ∀ (p q : ℕ) (x : Fin p → M) (y : Fin q → M),
      ιMulti K p x * ιMulti K q y = (-1 : K) ^ (p * q) • (ιMulti K q y * ιMulti K p x)
  | 0, q, x, y => by simp
  | p + 1, q, x, y => by
    rw [ιMulti_succ_apply, mul_assoc, ιMulti_mul_ιMulti p q, mul_smul_comm, ← mul_assoc,
      ι_mul_ιMulti, smul_mul_assoc, smul_smul, mul_assoc]
    congr 1
    ring

/-- **Anti-symmetry** [fothleitner2003, Prop. 3.2 (1)]: `[P, Q] = (-1)^{pq} [Q, P]`. -/
theorem schouten_symm (p q : ℕ) (x : Fin p → L) (y : Fin q → L) :
    schouten b (ιMulti K p x) (ιMulti K q y) =
      (-1 : K) ^ (p * q) • schouten b (ιMulti K q y) (ιMulti K p x) := by
  rcases p with _ | p
  · simp [schouten_apply, cl_one]
  rcases q with _ | q
  · simp [schouten_apply, cl_one]
  rw [schouten_ιMulti, schouten_ιMulti, Finset.sum_comm, Finset.smul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.smul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [ιMulti_mul_ιMulti p q, ← lie_skew, map_neg]
  simp only [neg_mul, mul_smul_comm, smul_smul, smul_neg, ← neg_smul]
  congr 1
  have h1 : (-1 : K) ^ (2 * q) = 1 := by rw [pow_mul]; simp
  have h2 : (p + 1) * (q + 1) + (q + j + i) = p + i + j + p * q + 1 + 2 * q := by ring
  rw [← pow_add, h2, pow_add _ _ (2 * q), h1, pow_succ, pow_add _ _ (p * q)]
  ring

/-- Contraction is an antiderivation. -/
lemma cl_ιMulti_mul {M : Type*} [AddCommGroup M] [Module K M] (d : Module.Dual K M) :
    ∀ (q : ℕ) (y : Fin q → M) (R : ExteriorAlgebra K M),
      cl d (ιMulti K q y * R) =
        cl d (ιMulti K q y) * R + (-1 : K) ^ q • (ιMulti K q y * cl d R)
  | 0, y, R => by simp [cl_one]
  | q + 1, y, R => by
    rw [ιMulti_succ_apply, mul_assoc, cl_mul, cl_ιMulti_mul d q, cl_mul, pow_succ]
    simp only [mul_add, sub_mul, mul_assoc, smul_mul_assoc, mul_smul_comm, mul_neg, mul_one,
      neg_smul]
    abel

/-- **Leibniz rule** [fothleitner2003, Prop. 3.2 (2)]:
`[P, Q ∧ R] = [P, Q] ∧ R + (-1)^{pq+q} Q ∧ [P, R]`. -/
theorem schouten_mul (p q : ℕ) (x : Fin p → L) (y : Fin q → L) (R : ExteriorAlgebra K L) :
    schouten b (ιMulti K p x) (ιMulti K q y * R) =
      schouten b (ιMulti K p x) (ιMulti K q y) * R +
        (-1 : K) ^ (p * q + q) • (ιMulti K q y * schouten b (ιMulti K p x) R) := by
  rcases p with _ | p
  · simp [schouten_apply, cl_one]
  have key : ∀ (u : L) (i : Fin (p + 1)) (S : ExteriorAlgebra K L),
      ι K u * (ιMulti K p (x ∘ i.succAbove) * (ιMulti K q y * S)) =
        (-1 : K) ^ ((p + 1) * q) • (ιMulti K q y *
          (ι K u * (ιMulti K p (x ∘ i.succAbove) * S))) := by
    intro u i S
    rw [← mul_assoc (ιMulti K p _) (ιMulti K q y), ιMulti_mul_ιMulti p q, smul_mul_assoc,
      mul_smul_comm, mul_assoc, ← mul_assoc (ι K u), ι_mul_ιMulti, smul_mul_assoc, smul_smul,
      mul_assoc]
    congr 1
    ring
  simp only [schouten_apply, cl_ιMulti_mul, cl_ιMulti _ p, map_sum, map_smul, involute_ιMulti,
    mul_add, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum, smul_mul_assoc,
    mul_smul_comm, key, smul_smul, Finset.smul_sum, mul_assoc]
  congr 1
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun a' _ =>
    Finset.sum_congr rfl fun i _ => ?_
  congr 1
  ring

/-- A product of six vectors taken from four vanishes. -/
lemma hat_mul_hat (x : Fin 4 → L) (i j : Fin 4) :
    ιMulti K 3 (x ∘ i.succAbove) * ιMulti K 3 (x ∘ j.succAbove) = 0 := by
  have h : ιMulti K 3 (x ∘ i.succAbove) * ιMulti K 3 (x ∘ j.succAbove) =
      ιMulti K (3 + 3) (x ∘ Fin.append i.succAbove j.succAbove) := by
    simp only [ιMulti_apply, List.ofFn_add, List.prod_append]
    simp
    rfl
  rw [h]
  refine AlternatingMap.map_eq_zero_of_not_injective _ _ fun hinj => ?_
  have := Fintype.card_le_of_injective _ (Function.Injective.of_comp hinj)
  simp at this

/-- **`[P, P] = 0` for a product `P` of four vectors.** Every term contains six factors taken
from the four vectors. Nothing about the Lie algebra is used. -/
theorem schouten_ιMulti_self_four (x : Fin 4 → L) :
    schouten b (ιMulti K 4 x) (ιMulti K 4 x) = 0 := by
  rw [schouten_ιMulti b 3 3 x x]
  exact Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ => by
    rw [hat_mul_hat, mul_zero, smul_zero]

end FothLeitner2003.SchoutenLie
