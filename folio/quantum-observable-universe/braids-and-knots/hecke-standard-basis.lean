import HeckeTemperleyLieb.PresTwBasis

/-!
# The standard basis of the Hecke algebra (`prop:hecke-standard-basis`)

For every commutative ring `R ≠ 0`, every `a b : R` and every `N`, the algebra `Pres N a b` with
generators `σ₁, …, σ_N`, the braid relations and `σᵢ² = a σᵢ + b` is free on elements `T_w`,
`w ∈ S_{N+1}`. The product of the generators along any reduced word for `w` is `T_w`, and right
multiplication by a generator follows the two rules of the statement.

`ninv w` is the number of inversions of `w`; `w i.castSucc < w i.succ` is the ascent of `w` at the
`i`-th place. The hypothesis `[Nontrivial R]` only excludes the zero ring, over which every module
is zero.
-/

namespace QOU.BraidsAndKnots.HeckeStandardBasis

open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.PresTwBasis QOU.SchurWeyl
  QOU.SchurWeyl.HeckeCoset Equiv

/-- **Proposition (`prop:hecke-standard-basis`).** -/
theorem hecke_standard_basis {R : Type*} [CommRing R] [Nontrivial R] (N : ℕ) (a b : R) :
    (∀ w : Perm (Fin (N + 1)), ∃ u : List (Fin N),
      (u.map adjT).prod = w ∧ u.length = ninv w) ∧
    ∃ T : Module.Basis (Perm (Fin (N + 1))) R (Pres N a b),
      (∀ u : List (Fin N), u.length = ninv ((u.map adjT).prod) →
        (u.map fun i : Fin N => pgen N a b i).prod = T ((u.map adjT).prod)) ∧
      (∀ (w : Perm (Fin (N + 1))) (i : Fin N), w i.castSucc < w i.succ →
        T w * pgen N a b i = T (w * adjT i)) ∧
      (∀ (w : Perm (Fin (N + 1))) (i : Fin N), ¬ w i.castSucc < w i.succ →
        T w * pgen N a b i = a • T w + b • T (w * adjT i)) ∧
      Module.finrank R (Pres N a b) = (N + 1).factorial := by
  refine ⟨fun w => ⟨stdWord N w, stdWord_prod_eq N w, ?_⟩, twBasis N a b, ?_, ?_, ?_,
    finrank_pres N a b⟩
  · rw [stdWord_reduced' N w, stdWord_prod_eq]
  · intro u hu
    rw [twBasis_apply]
    exact prod_pgen_of_reduced N a b u hu
  · intro w i h
    simp only [twBasis_apply, Tw_mul_pgen, if_pos h]
  · intro w i h
    simp only [twBasis_apply, Tw_mul_pgen, if_neg h]

end QOU.BraidsAndKnots.HeckeStandardBasis
