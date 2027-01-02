import QOU.MathlibExt.BringGenus.WeierstrassLocal
import QOU.MathlibExt.BringGenus.WeierstrassPoints
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.RingTheory.AdjoinRoot

/-! # Every point of a plane model is the image of a place

Let `y` generate `E` over `k(x)` with the minimal polynomial `q(x, Y)`, monic in `Y` with
coefficients in `k[x]`. For every point `(a, b)` with `q(a, b) = 0` there is a place of `E` at
which `x` has the value `a` and `y` the value `b` (`exists_place_over`). The point may be singular.

Proof: evaluation at `(a, b)` is a ring map from `k[x, y] = k[x][Y] / (q)` to `k`, and the integral
closure of `k[x]` in `E` is integral over `k[x, y]`, so a maximal ideal lies over its kernel. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [Algebra k[X] E] [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E]
  [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **A place over a point of the plane model.** -/
theorem exists_place_over {y : E} {q : k[X][X]} (hq : q.Monic)
    (hqy : eval₂ (algebraMap k[X] E) y q = 0)
    (hmin : minpoly (RatFunc k) y = q.map (algebraMap k[X] (RatFunc k))) {a b : k}
    (hab : eval₂ (evalRingHom a) b q = 0) :
    ∃ ν ∈ curvePoints k E, Near ν 1 (algebraMap k[X] E X - algebraMap k E a) ∧
      Near ν 1 (y - algebraMap k E b) := by
  have hyi : IsIntegral k[X] y := ⟨q, hq, hqy⟩
  let y' : chart₁ k E := ⟨y, hyi⟩
  have hy' : algebraMap (chart₁ k E) E y' = y := rfl
  have hinj : Function.Injective (algebraMap (chart₁ k E) E) := Subtype.val_injective
  have hqy' : eval₂ (algebraMap k[X] (chart₁ k E)) y' q = 0 := by
    apply hinj
    rw [hom_eval₂, ← IsScalarTower.algebraMap_eq, map_zero]
    exact hqy
  letI : Algebra (AdjoinRoot q) (chart₁ k E) :=
    (AdjoinRoot.lift (algebraMap k[X] (chart₁ k E)) y' hqy').toAlgebra
  have hroot : algebraMap (AdjoinRoot q) (chart₁ k E) (AdjoinRoot.root q) = y' :=
    AdjoinRoot.lift_root hqy'
  have hof : ∀ p, algebraMap (AdjoinRoot q) (chart₁ k E) (AdjoinRoot.of q p) =
      algebraMap k[X] (chart₁ k E) p := fun p => AdjoinRoot.lift_of hqy'
  haveI : IsScalarTower k[X] (AdjoinRoot q) (chart₁ k E) :=
    IsScalarTower.of_algebraMap_eq fun p => (hof p).symm
  haveI : Algebra.IsIntegral (AdjoinRoot q) (chart₁ k E) :=
    Algebra.IsIntegral.tower_top (R := k[X])
  let φ : AdjoinRoot q →+* k := AdjoinRoot.lift (evalRingHom a) b hab
  have hφ : Function.Surjective φ := fun c => ⟨AdjoinRoot.of q (C c), by
    change AdjoinRoot.lift _ _ _ _ = _
    rw [AdjoinRoot.lift_of, coe_evalRingHom, eval_C]⟩
  haveI : (RingHom.ker φ).IsMaximal := RingHom.ker_isMaximal_of_surjective φ hφ
  have hker : RingHom.ker (algebraMap (AdjoinRoot q) (chart₁ k E)) ≤ RingHom.ker φ := by
    intro r hr
    obtain ⟨g, rfl⟩ := AdjoinRoot.mk_surjective r
    have h1 : eval₂ (algebraMap k[X] E) y g = 0 := by
      have h2 : eval₂ (algebraMap k[X] (chart₁ k E)) y' g = 0 := by
        have h3 := RingHom.mem_ker.1 hr
        rwa [RingHom.algebraMap_toAlgebra, AdjoinRoot.lift_mk] at h3
      have h3 := congrArg (algebraMap (chart₁ k E) E) h2
      rwa [hom_eval₂, ← IsScalarTower.algebraMap_eq, map_zero] at h3
    have h2 : minpoly (RatFunc k) y ∣ g.map (algebraMap k[X] (RatFunc k)) := by
      refine minpoly.dvd _ _ ?_
      rw [aeval_def, eval₂_map, ← IsScalarTower.algebraMap_eq]
      exact h1
    rw [hmin, map_dvd_map _ (IsFractionRing.injective k[X] (RatFunc k)) hq] at h2
    rw [AdjoinRoot.mk_eq_zero.2 h2]
    exact zero_mem _
  obtain ⟨Q, hQ, hQc⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := chart₁ k E)
    (RingHom.ker φ) hker
  have hxQ : algebraMap k[X] (chart₁ k E) (X - C a) ∈ Q := by
    rw [← hof]
    change AdjoinRoot.of q (X - C a) ∈ Q.comap _
    rw [show Q.comap (algebraMap (AdjoinRoot q) (chart₁ k E)) = _ from hQc, RingHom.mem_ker]
    change AdjoinRoot.lift _ _ _ _ = _
    rw [AdjoinRoot.lift_of, coe_evalRingHom]; simp
  have hyQ : y' - algebraMap k[X] (chart₁ k E) (C b) ∈ Q := by
    rw [← hof, ← hroot, ← map_sub]
    change AdjoinRoot.root q - AdjoinRoot.of q (C b) ∈ Q.comap _
    rw [show Q.comap (algebraMap (AdjoinRoot q) (chart₁ k E)) = _ from hQc, RingHom.mem_ker,
      map_sub]
    change AdjoinRoot.lift _ _ _ _ - AdjoinRoot.lift _ _ _ _ = _
    rw [AdjoinRoot.lift_of, AdjoinRoot.lift_root, coe_evalRingHom, eval_C, sub_self]
  have hne : algebraMap k[X] (chart₁ k E) (X - C a) ≠ 0 := fun h => by
    have := congrArg (algebraMap (chart₁ k E) E) h
    rw [← IsScalarTower.algebraMap_apply, map_zero] at this
    exact algebraMap_poly_ne_zero (X_sub_C_ne_zero a) this
  let v : HeightOneSpectrum (chart₁ k E) :=
    ⟨Q, hQ.isPrime, fun h => hne (by simpa [h] using hxQ)⟩
  have hc : ∀ c : k, algebraMap (chart₁ k E) E (algebraMap k[X] (chart₁ k E) (C c)) =
      algebraMap k E c := fun c => by
    rw [← IsScalarTower.algebraMap_apply, ← algebraMap_eq, ← IsScalarTower.algebraMap_apply]
  refine ⟨pord (Sum.inl v), pord_mem_curvePoints _, ?_, ?_⟩
  · have h := near_of_mem (F := E) v hxQ
    rwa [map_sub, map_sub, hc, ← IsScalarTower.algebraMap_apply] at h
  · have h := near_of_mem (F := E) v hyQ
    rwa [map_sub, hc] at h

end RiemannRoch
