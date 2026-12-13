import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.Tactic.LinearCombination
import QOU.VariationalBicomplex.ObservabilityDualityH1

/-!
# Degree two vanishes iff every Haar-skew derivation is inner

`HelmholtzDegreeTwo` shows that observability and duality do not force the
degree-two group `H²(𝔤)` to vanish. This file gives the exact condition that
does.

Let `B` be a symmetric, invariant, non-degenerate form on a Lie algebra `L` over
a commutative ring. Then every alternating 2-cocycle is a coboundary if and only
if every `B`-skew derivation of `L` is inner. The correspondence sends a
derivation `D` to the cocycle `ω(x, y) = B(Dx, y)`. This is the classical result
of Medina and Revoy (1985) for quadratic Lie algebras, proved here with no
restriction on the characteristic.

So the Helmholtz step of the global inverse problem holds on a truncation
exactly when every infinitesimal symmetry of the adjoint that preserves the
Haar pairing is inner.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- An alternating Chevalley–Eilenberg 2-cocycle with trivial coefficients. -/
def IsAltCocycle2 (ω : L →ₗ[R] Module.Dual R L) : Prop :=
  (∀ x, ω x x = 0) ∧ ∀ x y z, ω ⁅x, y⁆ z + ω ⁅y, z⁆ x + ω ⁅z, x⁆ y = 0

/-- A 2-coboundary `ω(x, y) = μ([x, y])`. -/
def IsCoboundary2 (ω : L →ₗ[R] Module.Dual R L) : Prop :=
  ∃ μ : Module.Dual R L, ∀ x y, ω x y = μ ⁅x, y⁆

/-- A linear derivation of the bracket. -/
def IsLieDerivation (D : L →ₗ[R] L) : Prop :=
  ∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆

/-- `D` is skew for `B`: `B(Dx, x) = 0` for every `x`. -/
def IsSkewFor (B : L →ₗ[R] Module.Dual R L) (D : L →ₗ[R] L) : Prop :=
  ∀ x, B (D x) x = 0

/-- `D` is inner: `D = ad z` for some `z`. -/
def IsInnerDerivation (D : L →ₗ[R] L) : Prop :=
  ∃ z : L, ∀ x, D x = ⁅z, x⁆

/-- An alternating bilinear form is antisymmetric. -/
lemma antisymm_of_alt {β : L →ₗ[R] Module.Dual R L} (h : ∀ x, β x x = 0) (a b : L) :
    β a b = - β b a := by
  have := h (a + b)
  simp only [map_add, LinearMap.add_apply, h a, h b, zero_add, add_zero] at this
  linear_combination this

section Quadratic

variable (B : L ≃ₗ[R] Module.Dual R L) (hinv : IsAdInvariant (B : L →ₗ[R] Module.Dual R L))
  (hsym : ∀ x y, B x y = B y x)
include hinv hsym

omit hsym in
/-- Invariance in the associative form `B([a, b], c) = B(a, [b, c])`. -/
lemma assoc_form (a b c : L) : B ⁅a, b⁆ c = B a ⁅b, c⁆ := by
  have h1 := hinv b a c
  have h4 : ⁅b, a⁆ = -⁅a, b⁆ := neg_eq_iff_eq_neg.mp (lie_skew a b)
  simp only [LinearEquiv.coe_coe] at h1
  rw [h4, map_neg, LinearMap.neg_apply] at h1
  linear_combination -h1

/-- **Degree two vanishes iff every Haar-skew derivation is inner.** -/
theorem h2_vanishes_iff_skew_derivations_inner :
    (∀ ω : L →ₗ[R] Module.Dual R L, IsAltCocycle2 ω → IsCoboundary2 ω) ↔
    (∀ D : L →ₗ[R] L, IsLieDerivation D → IsSkewFor (B : L →ₗ[R] Module.Dual R L) D →
      IsInnerDerivation D) := by
  have assoc := assoc_form B hinv
  constructor
  · intro hH2 D hD hskew
    let ω : L →ₗ[R] Module.Dual R L := (B : L →ₗ[R] Module.Dual R L) ∘ₗ D
    have hωapp : ∀ a b, ω a b = B (D a) b := fun _ _ => rfl
    have halt : ∀ x, ω x x = 0 := fun x => hskew x
    have hanti := antisymm_of_alt halt
    have key : ∀ a b c, ω ⁅a, b⁆ c = ω a ⁅b, c⁆ + ω b ⁅c, a⁆ := by
      intro a b c
      rw [hωapp, hωapp, hωapp]
      have e1 : B (D ⁅a, b⁆) c = B ⁅D a, b⁆ c + B ⁅a, D b⁆ c := by
        rw [hD, map_add, LinearMap.add_apply]
      have e2 := assoc (D a) b c
      have e3 := assoc a (D b) c
      have e4 := hsym a ⁅D b, c⁆
      have e5 := assoc (D b) c a
      linear_combination e1 + e2 + e3 + e4 + e5
    have hcyc : ∀ x y z, ω ⁅x, y⁆ z + ω ⁅y, z⁆ x + ω ⁅z, x⁆ y = 0 := by
      intro x y z
      have k1 := key x y z
      have k2 := key y z x
      have k3 := key z x y
      have a2 := hanti ⁅y, z⁆ x
      linear_combination k1 - k2 + k3 + 2 * a2
    obtain ⟨μ, hμ⟩ := hH2 ω ⟨halt, hcyc⟩
    refine ⟨B.symm μ, fun x => B.injective (LinearMap.ext fun y => ?_)⟩
    rw [assoc, LinearEquiv.apply_symm_apply, ← hμ]
    rfl
  · intro hInner ω ⟨halt, hcyc⟩
    have hanti := antisymm_of_alt halt
    let D : L →ₗ[R] L := (B.symm : Module.Dual R L →ₗ[R] L) ∘ₗ ω
    have hBD : ∀ a, B (D a) = ω a := fun a => by simp [D]
    have hder : IsLieDerivation D := by
      intro x y
      apply B.injective
      refine LinearMap.ext fun z => ?_
      have f1 : B (D ⁅x, y⁆) z = ω ⁅x, y⁆ z := by rw [hBD]
      have f2 : B (⁅D x, y⁆ + ⁅x, D y⁆) z = B ⁅D x, y⁆ z + B ⁅x, D y⁆ z := by
        rw [map_add, LinearMap.add_apply]
      have f3 := assoc (D x) y z
      have f3b : B (D x) ⁅y, z⁆ = ω x ⁅y, z⁆ := by rw [hBD]
      have f4 := assoc x (D y) z
      have f5 := hsym x ⁅D y, z⁆
      have f6 := assoc (D y) z x
      have f7 : B (D y) ⁅z, x⁆ = ω y ⁅z, x⁆ := by rw [hBD]
      have c := hcyc x y z
      have a1 := hanti ⁅y, z⁆ x
      have a2 := hanti ⁅z, x⁆ y
      linear_combination f1 - f2 - f3 - f3b - f4 - f5 - f6 - f7 + c - a1 - a2
    obtain ⟨z0, hz0⟩ := hInner D hder (fun x => by
      show B (D x) x = 0
      rw [hBD]; exact halt x)
    refine ⟨B z0, fun x y => ?_⟩
    rw [← hBD, hz0, assoc]

end Quadratic

end QOU.VariationalBicomplex
