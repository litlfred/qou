import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-!
# Algebraic core of the multiplicative-to-additive trace-to-energy bridge

Extracts the purely algebraic multiplicative-to-additive structure underlying
`QOU.Mass.ArchimedeanTraceBridge` over any strictly ordered commutative ring
`K` and commutative value ring `R`, without invoking `Real.log` or any analytic
completion.

Any map `L : PosMulAddHom K R` sending `1 ↦ 0` and turning products of strictly
positive amplitudes `0 < a`, `0 < b` into sums `L (a * b) = L a + L b` induces
an interaction binding functional `bindingFreeEnergy L x = - L x` that turns
products of positive interaction factors into bond sums:

* `PosMulAddHom.map_prod_pos` — finite products of positive amplitudes map to
  finite sums.
* `PosMulAddHom.binding_eq_bindingFreeEnergy` — the mass-deficit binding
  `(∑ i, L (T i)) - L ((∏ i, T i) * I)` equals `bindingFreeEnergy L I`.
* `PosMulAddHom.bindingFreeEnergy_mul` — `bindingFreeEnergy L (a * b) =
  bindingFreeEnergy L a + bindingFreeEnergy L b` for `0 < a`, `0 < b`.
* `PosMulAddHom.zero` — canonical zero instance witnessing non-vacuity over any
  ordered ring without transcendental imports.

-- Ref: [leitner2026] mass-theory; beans `qou-w6vh`, `qou-brng`, `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Mass.InteractionFactorAlgebraicCore

open Finset

/-- A multiplicative-to-additive homomorphism on the strictly positive cone of
`K` valued in a commutative ring `R`, abstracting the algebraic law satisfied by
the archimedean logarithm on positive categorical trace amplitudes. -/
structure PosMulAddHom (K R : Type*) [Preorder K] [Zero K] [One K] [Mul K] [CommRing R] where
  /-- Underlying amplitude-to-energy map. -/
  toFun : K → R
  /-- Unit amplitude carries zero free energy. -/
  map_one : toFun 1 = 0
  /-- Multiplicativity on strictly positive amplitudes becomes additivity. -/
  map_mul_pos : ∀ {a b : K}, 0 < a → 0 < b → toFun (a * b) = toFun a + toFun b

namespace PosMulAddHom

section Preorder

variable {K R : Type*} [Preorder K] [Zero K] [One K] [Mul K] [CommRing R]

/-- The trivial zero map is a valid `PosMulAddHom`, witnessing non-vacuity of
the algebraic interface over any ordered ring. -/
def zero : PosMulAddHom K R where
  toFun := fun _ => 0
  map_one := rfl
  map_mul_pos := fun _ _ => (add_zero 0).symm

/-- Interaction (connected) binding free energy `- L(I)` associated to `L`. -/
def bindingFreeEnergy (L : PosMulAddHom K R) (I : K) : R :=
  - L.toFun I

/-- At unit interaction factor `I = 1`, the binding free energy vanishes. -/
@[simp]
theorem bindingFreeEnergy_one (L : PosMulAddHom K R) :
    L.bindingFreeEnergy 1 = 0 := by
  simp [bindingFreeEnergy, L.map_one]

/-- Products of strictly positive interaction factors map to sums under
`bindingFreeEnergy`. -/
theorem bindingFreeEnergy_mul (L : PosMulAddHom K R) {a b : K}
    (ha : 0 < a) (hb : 0 < b) :
    L.bindingFreeEnergy (a * b) = L.bindingFreeEnergy a + L.bindingFreeEnergy b := by
  unfold bindingFreeEnergy
  rw [L.map_mul_pos ha hb]
  ring

end Preorder

section OrderedCommRing

variable {K R : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [CommRing R]

/-- A finite product of strictly positive elements in a nontrivial strictly
ordered commutative ring is strictly positive. -/
theorem finset_prod_pos {ι : Type*} [DecidableEq ι] (s : Finset ι) (T : ι → K)
    (hT : ∀ i ∈ s, 0 < T i) : 0 < ∏ i ∈ s, T i := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
      rw [Finset.prod_insert ha]
      exact mul_pos (hT a (Finset.mem_insert_self a s))
        (ih (fun i hi => hT i (Finset.mem_insert_of_mem hi)))

/-- Extensivity over finite products of strictly positive amplitudes. -/
theorem map_prod_pos {ι : Type*} [DecidableEq ι] (L : PosMulAddHom K R)
    (s : Finset ι) (T : ι → K) (hT : ∀ i ∈ s, 0 < T i) :
    L.toFun (∏ i ∈ s, T i) = ∑ i ∈ s, L.toFun (T i) := by
  induction s using Finset.induction_on with
  | empty =>
      simp [L.map_one]
  | @insert a s ha ih =>
      have ha_pos : 0 < T a := hT a (Finset.mem_insert_self a s)
      have hs_pos : ∀ i ∈ s, 0 < T i :=
        fun i hi => hT i (Finset.mem_insert_of_mem hi)
      have hprod_pos : 0 < ∏ i ∈ s, T i := finset_prod_pos s T hs_pos
      rw [Finset.prod_insert ha, L.map_mul_pos ha_pos hprod_pos,
          ih hs_pos, Finset.sum_insert ha]

/-- Algebraic self/mutual partition: when the composite amplitude factorises as
`(∏ i ∈ s, T i) * I` with positive factors, the constituent minus composite free
energy equals `L.bindingFreeEnergy I`. -/
theorem binding_eq_bindingFreeEnergy {ι : Type*} [DecidableEq ι]
    (L : PosMulAddHom K R) (s : Finset ι) (T : ι → K) (I : K)
    (hT : ∀ i ∈ s, 0 < T i) (hI : 0 < I) :
    (∑ i ∈ s, L.toFun (T i)) - L.toFun ((∏ i ∈ s, T i) * I) =
      L.bindingFreeEnergy I := by
  unfold bindingFreeEnergy
  rw [L.map_mul_pos (finset_prod_pos s T hT) hI, L.map_prod_pos s T hT]
  ring

end OrderedCommRing

end PosMulAddHom

end QOU.Mass.InteractionFactorAlgebraicCore
