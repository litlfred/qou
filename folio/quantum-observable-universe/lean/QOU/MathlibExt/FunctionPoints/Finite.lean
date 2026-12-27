/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.FunctionPoints.Basic
import Mathlib.FieldTheory.RatFunc.Basic
import Mathlib.RingTheory.AlgebraTower
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.RingTheory.Localization.Module

set_option autoImplicit false

/-!
# A field of functions is finite over `k(x)`

`finite_ratFunc`: let `x` have `d` poles. If `g₁, …, gₘ` are linearly independent over `k(x)`, then the products `xⁱ gⱼ` with `i ≤ n`
are `(n + 1) m` linearly independent functions with at most `n d + c` poles, so `(n + 1) m ≤ n d + c + 1` for every `n`. Hence `m ≤ d`.
-/

open Polynomial

namespace FunctionPoints.IsCurveOn

variable {k F X : Type*} [Field k] [Field F] [Algebra k F] {ν : X → F → ℤ} (h : IsCurveOn k ν)

/-- Linearly independent functions with poles bounded by `D` are at most `deg D + 1` many. -/
theorem card_le {ι : Type*} [Fintype ι] {v : ι → F} (hv : LinearIndependent k v) {D : X →₀ ℕ} (hD : ∀ i, v i ∈ h.space D) :
    Fintype.card ι ≤ D.degree + 1 := by
  obtain ⟨h1, h2⟩ := h.finrank_space_le D
  have h3 : LinearIndependent k fun i => (⟨v i, hD i⟩ : h.space D) :=
    LinearIndependent.of_comp (h.space D).subtype hv
  exact h3.fintype_card_le_finrank.trans h2

variable [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]

include h in
theorem card_le_pole_degree {D : X →₀ ℕ} (hx : algebraMap k[X] F Polynomial.X ∈ h.space D) {m : ℕ} {g : Fin m → F}
    (hg : LinearIndependent (RatFunc k) g) : m ≤ D.degree := by
  choose E hE using fun j => h.exists_mem_space (g j)
  set G := ∑ j, E j
  have hpow : ∀ i : ℕ, algebraMap k[X] F Polynomial.X ^ i ∈ h.space (i • D) := fun i => by
    induction i with
    | zero => rw [pow_zero]; exact h.one_mem_space _
    | succ i ih => rw [pow_succ, succ_nsmul]; exact h.mul_mem_space ih hx
  by_contra hlt
  push_neg at hlt
  set n := G.degree + 1
  have h1 : LinearIndependent k[X] g := hg.restrict_scalars (by
    intro a b hab
    simp only [Algebra.smul_def, mul_one] at hab
    exact IsFractionRing.injective k[X] (RatFunc k) hab)
  have h2 : LinearIndependent k fun i : Fin (n + 1) => (Polynomial.X : k[X]) ^ (i : ℕ) := by
    refine Fintype.linearIndependent_iff.2 fun a ha i => ?_
    have := congrArg (fun q => q.coeff (i : ℕ)) ha
    simpa [Polynomial.finset_sum_coeff, Polynomial.coeff_X_pow, Fin.val_inj] using this
  have h3 := linearIndependent_smul h2 h1
  have h4 := h.card_le h3 (D := n • D + G) fun p => by
    rw [Algebra.smul_def, map_pow]
    refine h.mul_mem_space (h.space_mono (nsmul_le_nsmul_left (zero_le D) (Nat.lt_succ_iff.1 p.1.2)) (hpow p.1)) ?_
    exact h.space_mono (Finset.single_le_sum (f := E) (fun _ _ => zero_le _) (Finset.mem_univ p.2)) (hE p.2)
  have h5 : (n • D).degree = n * D.degree := by
    generalize n = n
    induction n with
    | zero => rw [zero_nsmul, Finsupp.degree_zero, zero_mul]
    | succ n ih => rw [succ_nsmul, Finsupp.degree_add, ih, Nat.succ_mul]
  rw [Finsupp.degree_add, h5, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at h4
  have h6 : (n + 1) * (D.degree + 1) ≤ (n + 1) * m := Nat.mul_le_mul_left _ hlt
  have h7 : G.degree = n - 1 := rfl
  have h8 : 1 ≤ n := Nat.succ_le_succ (Nat.zero_le _)
  have h9 : (n + 1) * (D.degree + 1) = n * D.degree + D.degree + n + 1 := by ring
  omega

include h in
/-- **The field of functions is finite over `k(x)`,** of degree at most the number of poles of `x`. -/
theorem finite_ratFunc : Module.Finite (RatFunc k) F := by
  obtain ⟨D, hD⟩ := h.exists_mem_space (algebraMap k[X] F Polynomial.X)
  have hr : Module.rank (RatFunc k) F ≤ D.degree := rank_le fun s hs => by
    have := hs.comp _ s.equivFin.symm.injective
    exact h.card_le_pole_degree hD this
  exact Module.rank_lt_aleph0_iff.1 (hr.trans_lt (Cardinal.nat_lt_aleph0 _))

end FunctionPoints.IsCurveOn
