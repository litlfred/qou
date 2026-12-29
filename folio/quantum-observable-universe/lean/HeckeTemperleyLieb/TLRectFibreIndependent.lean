import HeckeTemperleyLieb.TLRectFibreBasis
import HeckeTemperleyLieb.TLRectFibreStrands
import MathlibExt.LinearTensorFibre
import Mathlib.Algebra.TrivSqZeroExt.Basic

/-!
# The images of the diagrams are independent for coefficients in every module

Let `A` be a unit of a commutative ring `K` and `N` a `K`-module. If `∑ ρ(d)(x, y) • n_d = 0` for all words `x` and `y`, then all
the elements `n_d` of `N` are zero (`rho_independent`). The proof applies the faithfulness of the fibre functor over the ring
`K ⊕ N` in which the product of two elements of `N` is zero.
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory MonoidalCategory RTL
open QOU.HeckeTemperleyLieb.TLRect

variable {K : Type u} [CommRing K]

theorem rho_map {K' : Type u} [CommRing K'] (φ : K →+* K') {q : K} (hq : IsUnit q) {n m : ℕ} (d : TLDiagram n m) (x : Fin m → Fin 2)
    (y : Fin n → Fin 2) : φ (rho q d x y) = rho (φ q) d x y := by
  have hi : φ (Ring.inverse q) = Ring.inverse (φ q) := by
    obtain ⟨u, rfl⟩ := hq
    rw [Ring.inverse_unit]
    exact (Ring.inverse_unit (Units.map φ.toMonoidHom u)).symm
  rw [rho_eq_Wt, rho_eq_Wt]
  simp only [Wt, map_prod]
  refine Finset.prod_congr rfl fun p _ => ?_
  split_ifs
  · have h1 : ∀ a b, φ (capE q a b) = capE (φ q) a b := fun a b => by fin_cases a <;> fin_cases b <;> simp [capE, hi]
    have h2 : ∀ a b, φ (cupX q a b) = cupX (φ q) a b := fun a b => by fin_cases a <;> fin_cases b <;> simp [cupX]
    simp only [arcW, apply_ite φ, map_one, map_zero, h1, h2]
  · exact map_one φ

theorem rho_independent {q : K} (hq : IsUnit q) {n m : ℕ} (N : Type u) [AddCommGroup N] [Module K N] (c : TLDiagram n m → N)
    (h : ∀ (x : Fin m → Fin 2) (y : Fin n → Fin 2), ∑ d, rho q d x y • c d = 0) : c = 0 := by
  letI : Module Kᵐᵒᵖ N := Module.compHom N ((RingHom.id K).fromOpposite fun _ _ => mul_comm _ _)
  haveI : IsCentralScalar K N := ⟨fun _ _ => rfl⟩
  let φ : K →+* TrivSqZeroExt K N := TrivSqZeroExt.inlHom K N
  have hq' : IsUnit (φ q) := hq.map φ
  have key := Fintype.linearIndependent_iff.1 (rhoL_linearIndependent hq' n m) (fun d => TrivSqZeroExt.inr (c d)) (by
    refine ext_coeff fun x y => ?_
    rw [coeff_sum]
    have h1 := congrArg (TrivSqZeroExt.inr (R := K)) (h x y)
    rw [TrivSqZeroExt.inr_zero, ← TrivSqZeroExt.inrHom_apply, map_sum] at h1
    refine Eq.trans (Finset.sum_congr rfl fun d _ => ?_) h1
    rw [coeff_smul, coeff_rhoL, ← rho_map φ hq, mul_comm]
    exact TrivSqZeroExt.inl_mul_inr _ _)
  exact funext fun d => TrivSqZeroExt.inr_injective (key d)

/-- **The images of the diagrams are independent**, for coefficients in every module. -/
theorem strandFibre_independent (A : Kˣ) {δ : K} (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2)) :
    MathlibExt.LinTensor.Independent (strandFibre A hδ) := fun X Y => by
  refine ⟨TLDiagram X.n Y.n, inferInstance, (Pi.basisFun K (TLDiagram X.n Y.n) : Module.Basis _ K (TLDiagram X.n Y.n → K)),
    fun N _ _ c h => rho_independent (A.isUnit.pow 2) N c fun x y => ?_⟩
  refine Eq.trans (Finset.sum_congr rfl fun d _ => ?_) (h (Pi.single y 1 : (Fin X.n → Fin 2) → K) (LinearMap.proj x))
  congr 1
  change _ = coeff (rhoM ((A : K) ^ 2) _) x y
  rw [coeff_rhoM, Finset.sum_eq_single d]
  · exact ((congrArg (· * _) ((congrFun (Pi.basisFun_apply K _ d) d).trans (Pi.single_eq_same d 1))).trans (one_mul _)).symm
  · intro e _ he
    exact (congrArg (· * _) ((congrFun (Pi.basisFun_apply K _ d) e).trans (Pi.single_eq_of_ne he 1))).trans (zero_mul _)
  · exact fun hd => (hd (Finset.mem_univ d)).elim

end QOU.HeckeTemperleyLieb.TLRectFibre
