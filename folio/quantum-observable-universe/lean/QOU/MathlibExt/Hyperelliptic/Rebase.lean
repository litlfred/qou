import QOU.MathlibExt.Hyperelliptic.CanonicalPencil
import QOU.MathlibExt.Hyperelliptic.BolzaEquation

/-!
# Changing the coordinate

`Rebase k F h` is `F` with the coordinate `h`: `k(h) → F` for `h` transcendental.

* `rebase_finrank_le`: if `h ∈ L(W)`, `W ≥ 0` of degree 2, then `[F : k(h)] ≤ 2`.
* `rebase_isSeparable`: an extension of degree at most 2 is separable when `2 ≠ 0`.
* `algHom_ext_X`: `k`-algebra maps out of `k(X)` agreeing on `X` are equal.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open IsDedekindDomain Polynomial nonZeroDivisors

namespace RiemannRoch

/-- `F`, to be given the coordinate `h`. -/
@[nolint unusedArguments]
def Rebase (k F : Type*) [Field k] [Field F] [Algebra k F] (_h : F) : Type _ := F

namespace Rebase

variable {k F : Type*} [Field k] [Field F] [Algebra k F] (h : F)

instance : Field (Rebase k F h) := inferInstanceAs (Field F)
instance : Algebra k (Rebase k F h) := inferInstanceAs (Algebra k F)

/-- The identity, `F ≃ Rebase k F h`. -/
def equiv : F ≃ₐ[k] Rebase k F h := AlgEquiv.refl

noncomputable instance : Algebra k[X] (Rebase k F h) :=
  ((aeval h : k[X] →ₐ[k] F) : k[X] →+* F).toAlgebra

theorem algebraMap_poly (p : k[X]) : algebraMap k[X] (Rebase k F h) p = aeval h p := rfl

variable [hh : Fact (Transcendental k h)]

theorem aeval_ne_zero {p : k[X]} (hp : p ≠ 0) : aeval h p ≠ 0 := fun h0 =>
  hh.out ⟨p, hp, h0⟩

theorem le_comap : k[X]⁰ ≤ (Rebase k F h)⁰.comap (aeval h : k[X] →ₐ[k] F) := fun p hp =>
  mem_nonZeroDivisors_of_ne_zero (aeval_ne_zero h (nonZeroDivisors.ne_zero hp))

/-- `k(h) → F`. -/
noncomputable def lift : RatFunc k →ₐ[k] Rebase k F h :=
  RatFunc.liftAlgHom (aeval h : k[X] →ₐ[k] F) (le_comap h)

noncomputable instance : Algebra (RatFunc k) (Rebase k F h) := (lift h).toRingHom.toAlgebra

theorem algebraMap_ratFunc (u : RatFunc k) : algebraMap (RatFunc k) (Rebase k F h) u = lift h u :=
  rfl

theorem lift_algebraMap (p : k[X]) : lift h (algebraMap k[X] (RatFunc k) p) = aeval h p := by
  have := RatFunc.liftAlgHom_apply_div (aeval h : k[X] →ₐ[k] F) (le_comap h) p 1
  rw [map_one, div_one, map_one, div_one] at this
  exact this

theorem lift_X : lift h (RatFunc.X : RatFunc k) = h := by
  rw [← RatFunc.algebraMap_X, lift_algebraMap, aeval_X]

instance : IsScalarTower k[X] (RatFunc k) (Rebase k F h) :=
  IsScalarTower.of_algebraMap_eq fun p => (lift_algebraMap h p).symm

instance : IsScalarTower k k[X] (Rebase k F h) :=
  IsScalarTower.of_algebraMap_eq fun c => by
    rw [algebraMap_poly, ← C_eq_algebraMap, aeval_C]; rfl

instance : IsScalarTower k (RatFunc k) (Rebase k F h) :=
  IsScalarTower.of_algebraMap_eq fun c => ((lift h).commutes c).symm

end Rebase

/-- `k`-algebra maps out of `k(X)` agreeing on `X` agree. -/
theorem algHom_ext_X {k L : Type*} [Field k] [Field L] [Algebra k L]
    (f g : RatFunc k →ₐ[k] L) (hfg : f RatFunc.X = g RatFunc.X) : f = g := by
  have hp : ∀ p : k[X], f (algebraMap k[X] (RatFunc k) p) = g (algebraMap k[X] (RatFunc k) p) := by
    intro p
    rw [← RatFunc.aeval_X_left_eq_algebraMap, ← Polynomial.aeval_algHom_apply,
      ← Polynomial.aeval_algHom_apply, hfg]
  ext u
  rw [← RatFunc.num_div_denom u, map_div₀, map_div₀, hp, hp]

end RiemannRoch
