import BraidKnotOctonion.SL2DirectLimitAlgebra
import BraidKnotOctonion.SU2PeterWeylDecomposition
import Mathlib.RingTheory.TensorProduct.Free

/-!
# Operators that commute with the left translations by a separating set of points

* `lid_separates`: `M` free over a commutative ring `R`, and `e` a family of linear functionals of `A` that separates the elements of `A`.
  Then the maps `A ⊗ M → M`, `a ⊗ m ↦ e(a) m`, separate the elements of `A ⊗ M`.
  `lid_ext` is the same for two elements.
* `left_invariant_iff`: a linear operator on `O ℂ` that commutes with the left translations by `q g`, `g ∈ G`, is left invariant, if a
  function that vanishes at all points `q g` is zero.

*Proof.* Evaluate the first factor of `Δ(P f)` and of `(1 ⊗ P)Δ(f)` at `q g`: the results are `P f` and `f` translated by `q g`, the second
one followed by `P`. They agree for every `g`, so the two elements agree. ∎
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace QOU.BraidKnot.SL2DirectLimit

open SL2Coordinate hiding tower
open SU2PeterWeyl MathlibExt.TangentDerivations

theorem lid_separates {R A M ι : Type*} [CommRing R] [CommRing A] [Algebra R A] [AddCommGroup M] [Module R M] [Module.Free R M]
    (e : ι → A →ₗ[R] R) (he : ∀ a, (∀ i, e i a = 0) → a = 0) (z : A ⊗[R] M)
    (h : ∀ i, TensorProduct.lid R M ((e i).rTensor M z) = 0) : z = 0 := by
  let b := Module.Free.chooseBasis R M
  let B := Algebra.TensorProduct.basis A b
  refine B.repr.map_eq_zero_iff.1 (Finsupp.ext fun j => he _ fun i => ?_)
  have k : ∀ z : A ⊗[R] M, e i (B.repr z j) = b.repr (TensorProduct.lid R M ((e i).rTensor M z)) j := fun z => by
    induction z with
    | zero => simp
    | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
    | tmul a m =>
      rw [Algebra.TensorProduct.basis_repr_tmul, Finsupp.smul_apply, Finsupp.mapRange_apply, smul_eq_mul, mul_comm, ← Algebra.smul_def,
        map_smul, LinearMap.rTensor_tmul, lid_tmul, map_smul, Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm]
  rw [k, h, map_zero]; rfl

theorem lid_ext {R A M ι : Type*} [CommRing R] [CommRing A] [Algebra R A] [AddCommGroup M] [Module R M] [Module.Free R M]
    (e : ι → A →ₗ[R] R) (he : ∀ a, (∀ i, e i a = 0) → a = 0) (z z' : A ⊗[R] M)
    (h : ∀ i, TensorProduct.lid R M ((e i).rTensor M z) = TensorProduct.lid R M ((e i).rTensor M z')) : z = z' :=
  sub_eq_zero.1 (lid_separates e he _ fun i => by rw [map_sub, map_sub, h, sub_self])

/-- **An operator that commutes with the left translations by a separating set of points is left invariant**, and conversely. -/
theorem left_invariant_iff {G : Type*} [Group G] {q : G →* SL2 ℂ} (hi : Function.Injective (toFun q)) (P : Module.End ℂ (O ℂ)) :
    LeftInvariant (R := ℂ) P ↔ ∀ g f, P (bi (q g) 1 f) = bi (q g) 1 (P f) := by
  refine ⟨fun h g => comm_ltr h (q g), fun h => LinearMap.ext fun f => ?_⟩
  refine lid_ext (fun g => (ev (q g)).toLinearMap) (fun a ha => hi ?_) _ _ fun g => ?_
  · rw [map_zero]; exact funext ha
  · have k := h g f
    rw [ltr_eq, ltr_eq] at k
    have c : ∀ z : O ℂ ⊗[ℂ] O ℂ, TensorProduct.lid ℂ _ ((ev (q g)).toLinearMap.rTensor (O ℂ) (P.lTensor (O ℂ) z)) =
        P (TensorProduct.lid ℂ _ ((ev (q g)).toLinearMap.rTensor (O ℂ) z)) := fun z =>
      (LinearMap.congr_fun (f := P ∘ₗ (TensorProduct.lid ℂ (O ℂ)).toLinearMap ∘ₗ (ev (q g)).toLinearMap.rTensor (O ℂ))
        (g := (TensorProduct.lid ℂ (O ℂ)).toLinearMap ∘ₗ (ev (q g)).toLinearMap.rTensor (O ℂ) ∘ₗ P.lTensor (O ℂ))
        (TensorProduct.ext' fun a b => P.map_smul (ev (q g) a) b) z).symm
    exact k.symm.trans (c _).symm

end QOU.BraidKnot.SL2DirectLimit
