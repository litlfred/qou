/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import Mathlib.RingTheory.Algebraic.Integral

/-!
# Rational expressions in one element are algebraically dependent

`QOU.Core.not_algebraicIndependent_of_rational`: in a domain `K` over a commutative ring `R`, two or
more elements `v r` with `B r (u) * v r = A r (u)`, `B r (u) ≠ 0`, for one `u`, are algebraically
dependent over `R`. Each `v r` is algebraic over `R[u]`, and the elements algebraic over `R[u]` form
a ring of transcendence degree at most `1` over `R`.
-/

set_option autoImplicit false

namespace QOU.Core

open Polynomial Algebra

theorem trdeg_adjoin_singleton_le_one {R K : Type*} [CommRing R] [CommRing K] [IsDomain K]
    [Algebra R K] (u : K) : Algebra.trdeg R (adjoin R ({u} : Set K)) ≤ 1 := by
  let w : adjoin R ({u} : Set K) := ⟨u, self_mem_adjoin_singleton R u⟩
  have htop : adjoin R ({w} : Set (adjoin R ({u} : Set K))) = ⊤ := by
    refine Algebra.eq_top_iff.2 fun x => ?_
    obtain ⟨p, hp⟩ : ∃ p : R[X], aeval u p = x := by
      simpa [adjoin_singleton_eq_range_aeval] using (show (x : K) ∈ adjoin R {u} from x.2)
    have : aeval w p = x := Subtype.ext (by
      rw [← hp]; exact (aeval_algHom_apply (adjoin R ({u} : Set K)).val w p).symm)
    exact this ▸ aeval_mem_adjoin_singleton R w
  haveI : Algebra.IsAlgebraic (adjoin R ({w} : Set (adjoin R ({u} : Set K))))
      (adjoin R ({u} : Set K)) :=
    ⟨fun x => isAlgebraic_algebraMap
      (⟨x, htop ▸ Algebra.mem_top⟩ : adjoin R ({w} : Set (adjoin R ({u} : Set K))))⟩
  simpa using Algebra.IsAlgebraic.trdeg_le_cardinalMk R ({w} : Set (adjoin R ({u} : Set K)))

theorem not_algebraicIndependent_of_rational {R K ι : Type*} [CommRing R] [CommRing K] [IsDomain K]
    [Algebra R K] [Nontrivial ι] (u : K) (v : ι → K) (A B : ι → R[X])
    (hB : ∀ r, aeval u (B r) ≠ 0) (h : ∀ r, aeval u (B r) * v r = aeval u (A r)) :
    ¬ AlgebraicIndependent R v := by
  intro hv
  have hinj := hv.algebraMap_injective
  haveI : Nontrivial R := (algebraMap R K).domain_nontrivial
  haveI : FaithfulSMul R K := (faithfulSMul_iff_algebraMap_injective R K).2 hinj
  let Ru := adjoin R ({u} : Set K)
  let S := Subalgebra.algebraicClosure Ru K
  -- each `v r` is a root of `B r (u) X - A r (u)`
  have hS (r : ι) : v r ∈ S := by
    refine ⟨C ⟨_, aeval_mem_adjoin_singleton R u (p := B r)⟩ * X -
      C ⟨_, aeval_mem_adjoin_singleton R u (p := A r)⟩, fun h0 => hB r ?_, ?_⟩
    · simpa using congrArg (fun p => ((p.coeff 1 : Ru) : K)) h0
    · simp [Algebra.algebraMap_eq_smul_one, Subalgebra.smul_def, h r]
  have hv' : AlgebraicIndependent R (fun r => (⟨v r, hS r⟩ : S)) :=
    AlgebraicIndependent.of_comp (S.val.restrictScalars R) hv
  haveI : FaithfulSMul Ru S := (faithfulSMul_iff_algebraMap_injective Ru S).2 fun a b hab =>
    Subtype.ext (congrArg (fun s : S => (s : K)) hab)
  haveI : IsScalarTower R Ru S := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : FaithfulSMul R Ru := (faithfulSMul_iff_algebraMap_injective R Ru).2 fun a b hab =>
    hinj (congrArg (fun x : Ru => (x : K)) hab)
  have hdeg : Algebra.trdeg R S ≤ 1 := by
    rw [← trdeg_add_eq R Ru (A := S), trdeg_eq_zero (R := Ru) (A := S), add_zero]
    exact trdeg_adjoin_singleton_le_one u
  have h2 := hv'.lift_cardinalMk_le_trdeg
  have h3 : Cardinal.mk ι ≤ 1 := by simpa using h2.trans (Cardinal.lift_le.2 hdeg)
  exact not_subsingleton ι (Cardinal.le_one_iff_subsingleton.mp h3)

end QOU.Core
