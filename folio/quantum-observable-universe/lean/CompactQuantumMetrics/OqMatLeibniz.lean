import CompactQuantumMetrics.OqMatCofactor
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.List.OfFn

/-!
# The quantum determinant as a sum over permutations

`qdet = Σ_σ (-q)^ℓ(σ) x_{0,σ(0)} x_{1,σ(1)} ⋯ x_{n-1,σ(n-1)}`, where `ℓ(σ)` is the number of
inversions (`qdet_eq_sum_perm`), and the same with the rows permuted (`qdet_eq_sum_perm'`). So the
matrix coefficient `qdet` of the quantum exterior algebra is the usual quantum determinant. For
`n = 2` it is `x₀₀ x₁₁ - q x₀₁ x₁₀` (`qdet_two`).
-/

namespace QOU.AlgebraicSubstrate.OqMat

open scoped TensorProduct
open QExterior

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {B : Type*} [Ring B] [Algebra R B]

/-- The number of inversions of a word. -/
def inversions {m : ℕ} (f : Fin m → Fin n) : ℕ :=
  (Finset.univ.filter fun x : Fin m × Fin m => x.1 < x.2 ∧ f x.2 < f x.1).card

theorem inversions_succ {m : ℕ} (f : Fin (m + 1) → Fin n) : inversions f =
    (Finset.univ.filter fun b : Fin m => f b.succ < f 0).card + inversions fun b => f b.succ := by
  simp only [inversions, Finset.card_filter, Fintype.sum_prod_type, Fin.sum_univ_succ,
    Fin.succ_lt_succ_iff, Fin.succ_pos, Fin.not_lt_zero, false_and, true_and, if_false,
    zero_add]

/-- A product of generators in any order. -/
theorem prod_gen (p : R) {m : ℕ} (f : Fin m → Fin n) :
    (List.ofFn fun k => gen R p (f k)).prod = if Function.Injective f then
      p ^ inversions f • basis (Fin n) R p (Finset.univ.image f) else 0 := by
  induction m with
  | zero =>
    have hf : Function.Injective f := fun a => a.elim0
    rw [if_pos hf, List.ofFn_zero, List.prod_nil, one_def]
    simp [inversions]
  | succ m ih =>
    rw [List.ofFn_succ, List.prod_cons, ih fun k => f k.succ]
    have himg : Finset.univ.image f = {f 0} ∪ Finset.univ.image fun k : Fin m => f k.succ := by
      ext a
      simp [Fin.exists_fin_succ, eq_comm]
    by_cases ht : Function.Injective fun k : Fin m => f k.succ
    · rw [if_pos ht, mul_smul_comm, gen, basis_mul]
      by_cases h0 : f 0 ∈ Finset.univ.image fun k : Fin m => f k.succ
      · rw [coeff_of_not_disjoint p (by simpa using h0), zero_smul, smul_zero, if_neg]
        intro hf
        obtain ⟨k, -, hk⟩ := Finset.mem_image.1 h0
        exact Fin.succ_ne_zero k (hf hk)
      · have hf : Function.Injective f := by
          intro a b hab
          refine Fin.cases (fun hab => ?_) (fun a hab => ?_) a hab <;>
            refine Fin.cases (fun hab => ?_) (fun b hab => ?_) b hab
          · rfl
          · exact absurd (Finset.mem_image.2 ⟨b, Finset.mem_univ _, hab.symm⟩) h0
          · exact absurd (Finset.mem_image.2 ⟨a, Finset.mem_univ _, hab⟩) h0
          · exact congrArg Fin.succ (ht hab)
        rw [if_pos hf, himg, coeff_of_disjoint p (by simpa using h0), smul_smul, ← pow_add,
          inversions_succ, add_comm, inv_singleton_left, Finset.filter_image,
          Finset.card_image_of_injective _ ht]
    · rw [if_neg ht, mul_zero, if_neg]
      exact fun hf => ht fun a b hab => Fin.succ_injective _ (hf hab)

/-- The product of the images of the generators, written out. -/
theorem prod_coactArray (y : Fin n → Fin n → B) {m : ℕ} (r : Fin m → Fin n) :
    (List.ofFn fun k => coactArray q y (r k)).prod =
      ∑ f : Fin m → Fin n, (List.ofFn fun k => y (r k) (f k)).prod ⊗ₜ[R]
        (List.ofFn fun k => gen R (-(q : R)) (f k)).prod := by
  induction m with
  | zero => simp [Algebra.TensorProduct.one_def]
  | succ m ih =>
    rw [← (Fin.consEquiv fun _ : Fin (m + 1) => Fin n).sum_comp, Fintype.sum_prod_type]
    rw [List.ofFn_succ, List.prod_cons, ih fun k => r k.succ, coactArray, Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun f _ => ?_
    simp [Fin.consEquiv, List.ofFn_succ, Algebra.TensorProduct.tmul_mul_tmul]

/-- **The Leibniz formula** for the determinant of an array. -/
theorem det_eq_sum_perm (y : Fin n → Fin n → B) :
    minor q y Finset.univ Finset.univ = ∑ σ : Equiv.Perm (Fin n),
      (-(q : R)) ^ inversions σ • (List.ofFn fun i => y i (σ i)).prod := by
  refine congrFun (coeff_unique (q := q) (c := fun J => minor q y Finset.univ J)
    (d := fun J => ∑ f : Fin n → Fin n, if Finset.univ.image f = J then
      (if Function.Injective f then (-(q : R)) ^ inversions f • (List.ofFn fun i => y i (f i)).prod
        else 0) else 0) ?_) Finset.univ |>.trans ?_
  · rw [← mon_coactArray, mon, Fin.sort_univ, ← List.ofFn_eq_map, prod_coactArray]
    simp only [TensorProduct.sum_tmul, TensorProduct.ite_tmul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun f _ => ?_
    rw [Finset.sum_ite_eq Finset.univ, if_pos (Finset.mem_univ _), prod_gen]
    split_ifs
    · rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul']
    · rw [TensorProduct.tmul_zero]
  · symm
    refine Finset.sum_of_injOn (fun σ => ⇑σ) (fun a _ b _ h => DFunLike.coe_injective h)
      (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)) ?_ ?_
    · intro f _ hf
      split_ifs with h1 h2
      · exact absurd ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 h2),
          Finset.mem_coe.2 (Finset.mem_univ _), rfl⟩ hf
      · rfl
      · rfl
    · intro σ _
      rw [if_pos (Finset.image_univ_equiv σ), if_pos σ.injective]

/-- **The quantum determinant** is the sum over permutations. -/
theorem qdet_eq_sum_perm : qdet R q n = ∑ σ : Equiv.Perm (Fin n),
    (-(q : R)) ^ inversions σ • (List.ofFn fun i => x R q n i (σ i)).prod := det_eq_sum_perm _

/-- The quantum determinant with the rows permuted. -/
theorem qdet_eq_sum_perm' : qdet R q n = ∑ σ : Equiv.Perm (Fin n),
    (-(q : R)) ^ inversions σ • (List.ofFn fun i => x R q n (σ i) i).prod := by
  rw [← det_eq_sum_perm fun i j => x R q n j i, minor_transpose (isFRT_x R q n)]
  rfl

theorem qdet_two : qdet R q 2 =
    x R q 2 0 0 * x R q 2 1 1 - (q : R) • (x R q 2 0 1 * x R q 2 1 0) := by
  have h0 : inversions (1 : Equiv.Perm (Fin 2)) = 0 := by decide
  have h1 : inversions (Equiv.swap (0 : Fin 2) 1) = 1 := by decide
  rw [qdet_eq_sum_perm, show (Finset.univ : Finset (Equiv.Perm (Fin 2))) =
    {1, Equiv.swap 0 1} by decide, Finset.sum_pair (by decide), h0, h1]
  simp [List.ofFn_succ, sub_eq_add_neg]

end QOU.AlgebraicSubstrate.OqMat
