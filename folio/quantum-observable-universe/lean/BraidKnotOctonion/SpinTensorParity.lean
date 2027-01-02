/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The parity of the spins in a tensor product of spin modules

`V_{s/2}` is the free module with the basis `e_0, …, e_s` and `K e_i = q^(s - 2 i) e_i`. Let `R` be a domain and `q` a unit that is not a
root of unity.

* `parity_of_map`: if a nonzero linear map from `V_{j/2}` to `V_{s_1/2} ⊗ ⋯ ⊗ V_{s_k/2}` commutes with `K`, in particular if `V_{j/2}` is a
  summand, then `j` has the parity of `s_1 + ⋯ + s_k`.
* `twist_sign`: so `(-1)^j = (-1)^m` for `m` spinors and any integer spins.
-/

open TensorProduct Module

namespace BraidKnotOctonion.SpinTensorParity

universe u

variable {R : Type u} [CommRing R]

/-- The weight operator `K` on the module `V_{s/2}` with the basis `e_0, …, e_s`: `K e_i = q^(s - 2 i) e_i`. -/
noncomputable def spinK (q : Rˣ) (s : ℕ) : (Fin (s + 1) → R) →ₗ[R] (Fin (s + 1) → R) :=
  (Pi.basisFun R (Fin (s + 1))).constr R fun i => ((q ^ ((s : ℤ) - 2 * i) : Rˣ) : R) • Pi.basisFun R _ i

theorem spinK_basis (q : Rˣ) (s : ℕ) (i : Fin (s + 1)) :
    spinK q s (Pi.basisFun R _ i) = ((q ^ ((s : ℤ) - 2 * i) : Rˣ) : R) • Pi.basisFun R _ i :=
  (Pi.basisFun R (Fin (s + 1))).constr_basis R _ i

/-- `M` is the tensor product of the modules `V_{s/2}`, for `s` in the list, and `K` is the weight operator `K ⊗ ⋯ ⊗ K`. -/
inductive IsSpinTensor (q : Rˣ) : List ℕ → ∀ (M : Type u) [AddCommGroup M] [Module R M], (M →ₗ[R] M) → Prop
  | nil : IsSpinTensor q [] R LinearMap.id
  | cons (s : ℕ) {l : List ℕ} {M : Type u} [AddCommGroup M] [Module R M] {K : M →ₗ[R] M} (h : IsSpinTensor q l M K) :
      IsSpinTensor q (s :: l) ((Fin (s + 1) → R) ⊗[R] M) (TensorProduct.map (spinK q s) K)

/-- A tensor product of spin modules has a basis of weight vectors, and all weights have the parity of the sum of the spins. -/
theorem weight_basis {q : Rˣ} {l : List ℕ} {M : Type u} [AddCommGroup M] [Module R M] {K : M →ₗ[R] M}
    (h : IsSpinTensor q l M K) :
    ∃ (ι : Type) (b : Basis ι R M) (w : ι → ℤ), (∀ x, K (b x) = ((q ^ w x : Rˣ) : R) • b x) ∧
      ∀ x, w x ≡ (l.sum : ℕ) [ZMOD 2] := by
  induction h with
  | nil => exact ⟨Unit, Basis.singleton Unit R, fun _ => 0, fun x => by simp, fun x => by simp⟩
  | @cons s l M _ _ K _ ih =>
    obtain ⟨ι, b, w, hb, hw⟩ := ih
    refine ⟨Fin (s + 1) × ι, (Pi.basisFun R _).tensorProduct b, fun x => ((s : ℤ) - 2 * x.1) + w x.2, fun x => ?_, fun x => ?_⟩
    · rw [Basis.tensorProduct_apply, TensorProduct.map_tmul, spinK_basis, hb, TensorProduct.smul_tmul_smul, zpow_add,
        Units.val_mul]
    · have := hw x.2
      rw [Int.modEq_iff_dvd] at this ⊢
      obtain ⟨c, hc⟩ := this
      rw [List.sum_cons]
      push_cast at hc ⊢
      exact ⟨c + x.1, by linear_combination hc⟩

/-- The module `V_{j/2}` occurs in the tensor product of the modules `V_{s/2}`, `s ∈ l`: there is a nonzero linear map that commutes with
`K`. -/
def Occurs (q : Rˣ) (l : List ℕ) (j : ℕ) : Prop :=
  ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module R M) (K : M →ₗ[R] M) (f : (Fin (j + 1) → R) →ₗ[R] M),
    IsSpinTensor q l M K ∧ f ∘ₗ spinK q j = K ∘ₗ f ∧ f ≠ 0

/-- **Every spin that occurs in a tensor product of spins has the parity of the sum.** Let `R` be a domain and `q` not a root
of unity. If there is a nonzero linear map from `V_{j/2}` to the tensor product that commutes with `K`, in particular if
`V_{j/2}` is a summand, then `j` and the sum of the twice-spins have the same parity. -/
theorem parity_of_map [IsDomain R] {q : Rˣ} (hq : ∀ k : ℤ, q ^ k = 1 → k = 0) {l : List ℕ} {M : Type u} [AddCommGroup M]
    [Module R M] {K : M →ₗ[R] M} (h : IsSpinTensor q l M K) {j : ℕ} (f : (Fin (j + 1) → R) →ₗ[R] M)
    (hf : f ∘ₗ spinK q j = K ∘ₗ f) (h0 : f ≠ 0) : (j : ℤ) ≡ (l.sum : ℕ) [ZMOD 2] := by
  obtain ⟨ι, b, w, hb, hw⟩ := weight_basis h
  obtain ⟨i, hi⟩ : ∃ i, f (Pi.basisFun R _ i) ≠ 0 := by
    by_contra hn
    push_neg at hn
    exact h0 ((Pi.basisFun R _).ext fun i => by rw [hn i, LinearMap.zero_apply])
  obtain ⟨x, hx⟩ : ∃ x, b.repr (f (Pi.basisFun R _ i)) x ≠ 0 := by
    by_contra hn
    push_neg at hn
    exact hi (b.repr.map_eq_zero_iff.1 (Finsupp.ext hn))
  have key : ∀ m : M, b.repr (K m) x = ((q ^ w x : Rˣ) : R) * b.repr m x := by
    intro m
    have : (Finsupp.lapply x ∘ₗ b.repr.toLinearMap) ∘ₗ K =
        ((q ^ w x : Rˣ) : R) • (Finsupp.lapply x ∘ₗ b.repr.toLinearMap) := by
      refine b.ext fun y => ?_
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, hb, map_smul, LinearEquiv.coe_coe, Basis.repr_self,
        Finsupp.lapply_apply, smul_eq_mul]
      by_cases hy : y = x
      · rw [hy]
      · rw [Finsupp.single_eq_of_ne (fun h => hy h.symm), mul_zero, mul_zero]
    simpa using LinearMap.congr_fun this m
  have e := key (f (Pi.basisFun R _ i))
  rw [← LinearMap.comp_apply, ← hf, LinearMap.comp_apply, spinK_basis, map_smul, map_smul, Finsupp.smul_apply,
    smul_eq_mul] at e
  have e' := Units.ext (mul_right_cancel₀ hx e)
  have e2 := hq (((j : ℤ) - 2 * i) - w x) (by rw [zpow_sub, e', mul_inv_cancel])
  have := hw x
  rw [Int.modEq_iff_dvd] at this ⊢
  obtain ⟨c, hc⟩ := this
  exact ⟨c - i, by linear_combination hc - e2⟩

/-- The sign of the `2π` twist on every summand of `m` spinors and any integer spins is `(-1)^m`. -/
theorem twist_sign [IsDomain R] {q : Rˣ} (hq : ∀ k : ℤ, q ^ k = 1 → k = 0) (m : ℕ) (bosons : List ℕ) {j : ℕ}
    (h : Occurs q (List.replicate m 1 ++ bosons.map (2 * ·)) j) : (-1 : R) ^ j = (-1) ^ m := by
  obtain ⟨M, _, _, K, f, h, hf, h0⟩ := h
  have p := parity_of_map hq h f hf h0
  have e : (List.replicate m 1 ++ bosons.map (2 * ·)).sum = m + 2 * bosons.sum := by
    have h2 : (bosons.map (2 * ·)).sum = 2 * bosons.sum := by
      clear h p
      induction bosons with
      | nil => rfl
      | cons a t ih => rw [List.map_cons, List.sum_cons, List.sum_cons, ih, mul_add]
    rw [List.sum_append, List.sum_replicate, smul_eq_mul, mul_one, h2]
  rw [e] at p
  have p' : j % 2 = m % 2 := by
    have := p
    unfold Int.ModEq at this
    omega
  rw [neg_one_pow_eq_pow_mod_two (R := R), p', ← neg_one_pow_eq_pow_mod_two]

end BraidKnotOctonion.SpinTensorParity
