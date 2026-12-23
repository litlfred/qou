import Mathlib.LinearAlgebra.Lagrange
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Algebra.Algebra.Subalgebra.Lattice

/-!
# Projections to the joint eigenspaces of commuting operators

Let `H_i` be commuting elements of an algebra over a field `K` of characteristic `0`, killed by a product of factors `X − w` with distinct integers `w ∈ Z`.

`exists_weights`: there are elements `P_μ`, `μ ∈ ℤ^I`, almost all `0`, with sum `1`, with `H_i P_μ = μ_i P_μ`, and with `P_ν y = δ_{μν} y` if `H_i y = μ_i y` for all `i`.

*Proof.* `P_μ` is the product over `i` of the Lagrange polynomials for the points of `Z`, at `H_i`. ∎

Base ring: a field of characteristic `0`.
-/

set_option autoImplicit false

namespace WeightProjections

open Polynomial

variable {K 𝓔 I : Type*} [Field K] [CharZero K] [Ring 𝓔] [Algebra K 𝓔] [Fintype I] [DecidableEq I]

omit [CharZero K] in
theorem aeval_mul_eigen {H y : 𝓔} {c : K} (h : H * y = c • y) (F : K[X]) : aeval H F * y = eval c F • y := by
  have hp : ∀ n : ℕ, H ^ n * y = c ^ n • y := fun n => by
    induction n with
    | zero => rw [pow_zero, pow_zero, one_mul, one_smul]
    | succ n ih => rw [pow_succ, mul_assoc, h, mul_smul_comm, ih, smul_smul, pow_succ']
  induction F using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, add_mul, hp, hq, eval_add, add_smul]
  | monomial n a => rw [aeval_monomial, eval_monomial, mul_assoc, hp, ← Algebra.smul_def, smul_smul]

/-- The polynomial with the simple roots `w ∈ Z`. -/
noncomputable def nod (K : Type*) [CommRing K] (Z : Finset ℤ) : K[X] := ∏ w ∈ Z, (X - C (w : K))

/-- The Lagrange polynomial. -/
noncomputable def lag (K : Type*) [Field K] (Z : Finset ℤ) (z : ℤ) : K[X] := Lagrange.basis Z (fun w : ℤ => (w : K)) z

omit [CharZero K] in
theorem X_mul_lag {Z : Finset ℤ} {z : ℤ} (hz : z ∈ Z) : ∃ F : K[X], (X - C (z : K)) * lag K Z z = F * nod K Z := by
  refine ⟨∏ w ∈ Z.erase z, C ((z : K) - w)⁻¹, ?_⟩
  rw [lag, Lagrange.basis, nod, ← Finset.mul_prod_erase Z _ hz]
  simp only [Lagrange.basisDivisor, Finset.prod_mul_distrib]
  ring

theorem exists_weights (H : I → 𝓔) (hc : ∀ i j, H i * H j = H j * H i) (Z : Finset ℤ) (hne : Z.Nonempty) (hZ : ∀ i, aeval (H i) (nod K Z) = 0) :
    ∃ (S : Finset (I → ℤ)) (P : (I → ℤ) → 𝓔), ∑ μ ∈ S, P μ = 1 ∧ (∀ i μ, H i * P μ = (μ i : K) • P μ) ∧
      ∀ μ y, (∀ i, H i * y = (μ i : K) • y) → ∀ ν, P ν * y = if ν = μ then y else 0 := by
  letI : CommRing (Algebra.adjoin K (Set.range H)) := Algebra.adjoinCommRingOfComm K (by rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩; exact hc i j)
  let h : I → Algebra.adjoin K (Set.range H) := fun i => ⟨H i, Algebra.subset_adjoin ⟨i, rfl⟩⟩
  have hv : ∀ i (F : K[X]), ((aeval (h i) F : Algebra.adjoin K (Set.range H)) : 𝓔) = aeval (H i) F := fun i F =>
    (Polynomial.aeval_algHom_apply (Algebra.adjoin K (Set.range H)).val (h i) F).symm
  have hinj : Set.InjOn (fun w : ℤ => (w : K)) Z := fun a _ b _ e => Int.cast_injective e
  let P0 : (I → ℤ) → Algebra.adjoin K (Set.range H) := fun μ => ∏ i, aeval (h i) (lag K Z (μ i))
  let S : Finset (I → ℤ) := Fintype.piFinset fun _ => Z
  have h1 : ∀ i, ∀ z ∈ Z, h i * aeval (h i) (lag K Z z) = (z : K) • aeval (h i) (lag K Z z) := fun i z hz => by
    obtain ⟨F, hF⟩ := X_mul_lag (K := K) hz
    have h2 := congrArg (aeval (h i)) hF
    have h3 : aeval (h i) (nod K Z) = 0 := Subtype.ext ((hv i _).trans (hZ i))
    rw [map_mul, map_mul, h3, mul_zero, map_sub, aeval_X, aeval_C, sub_mul, sub_eq_zero] at h2
    rw [h2, Algebra.smul_def]
  have h4 : ∀ (T : Finset I) (F : I → K[X]) (μ : I → ℤ) (y : 𝓔), (∀ i, H i * y = (μ i : K) • y) →
      ((∏ i ∈ T, aeval (h i) (F i) : Algebra.adjoin K (Set.range H)) : 𝓔) * y = (∏ i ∈ T, eval (μ i : K) (F i)) • y := fun T F μ y hy => by
    induction T using Finset.induction_on with
    | empty => rw [Finset.prod_empty, Finset.prod_empty, one_smul]; exact one_mul y
    | insert i T hi ih =>
      rw [Finset.prod_insert hi, Finset.prod_insert hi]
      change ((aeval (h i) (F i) : Algebra.adjoin K (Set.range H)) : 𝓔) * _ * y = _
      rw [mul_assoc, ih, mul_smul_comm, hv, aeval_mul_eigen (hy i), smul_smul, mul_comm]
  refine ⟨S, fun μ => if μ ∈ S then (P0 μ : 𝓔) else 0, ?_, fun i μ => ?_, fun μ y hy ν => ?_⟩
  · rw [Finset.sum_congr rfl fun μ hμ => if_pos hμ, ← AddSubmonoidClass.coe_finset_sum]
    have h5 : ∑ μ ∈ S, P0 μ = 1 := by
      rw [← Finset.prod_univ_sum (fun _ : I => Z) fun i z => aeval (h i) (lag K Z z)]
      refine Finset.prod_eq_one fun i _ => ?_
      rw [← map_sum, show ∑ z ∈ Z, lag K Z z = 1 from Lagrange.sum_basis hinj hne, map_one]
    rw [h5]; rfl
  · beta_reduce
    split_ifs with hμ
    · have h5 : h i * P0 μ = (μ i : K) • P0 μ := by
        change h i * ∏ i, _ = _ • ∏ i, _
        rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), ← mul_assoc, h1 i _ (Fintype.mem_piFinset.1 hμ i), smul_mul_assoc]
      exact congrArg Subtype.val h5
    · rw [mul_zero, smul_zero]
  · beta_reduce
    by_cases hμ : ∀ i, μ i ∈ Z
    · have h5 : ∀ i, ν i ∈ Z → eval (μ i : K) (lag K Z (ν i)) = if ν i = μ i then 1 else 0 := fun i hi => by
        split_ifs with e
        · rw [e]; exact Lagrange.eval_basis_self hinj (hμ i)
        · exact Lagrange.eval_basis_of_ne e (hμ i)
      split_ifs with h6 h7 h7
      · refine (h4 _ _ μ y hy).trans ?_
        rw [Finset.prod_eq_one fun i _ => (h5 i (Fintype.mem_piFinset.1 h6 i)).trans (if_pos (congrFun h7 i)), one_smul]
      · obtain ⟨i, hi⟩ := Function.ne_iff.1 h7
        refine (h4 _ _ μ y hy).trans ?_
        rw [Finset.prod_eq_zero (Finset.mem_univ i) ((h5 i (Fintype.mem_piFinset.1 h6 i)).trans (if_neg hi)), zero_smul]
      · exact absurd (Fintype.mem_piFinset.2 fun i => by rw [h7]; exact hμ i) h6
      · exact zero_mul y
    · push_neg at hμ
      obtain ⟨i, hi⟩ := hμ
      have h5 := aeval_mul_eigen (hy i) (nod K Z)
      rw [hZ, zero_mul, nod, eval_prod] at h5
      have h6 : y = 0 := (smul_eq_zero.1 h5.symm).resolve_left (Finset.prod_ne_zero_iff.2 fun w hw => by
        rw [eval_sub, eval_X, eval_C, sub_ne_zero]
        exact fun e => hi (by rwa [Int.cast_injective e]))
      rw [h6, mul_zero, ite_self]

end WeightProjections
