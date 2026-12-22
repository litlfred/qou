import Mathlib.Algebra.Lie.Basic
import Mathlib.Tactic.LinearCombination
import QOU.VariationalBicomplex.ObservabilityDualityH1

/-!
# Degree two vanishes iff every Haar-skew derivation is inner

`HelmholtzDegreeTwo` shows that observability and duality do not force the
degree-two group `H²(𝔤)` to vanish. This file gives the exact condition that
does.

Let `B` be a symmetric, invariant, non-degenerate form on a Lie algebra `L` over
a commutative ring (a bilinear `B : L → L → R` with an explicit inverse
`Binv : (L → R) → L`, so that `x ↦ B x` is a bijection `L ≃ L^*`; forms,
functionals and derivations are plain functions with their linearity stated as
hypotheses). Then every alternating 2-cocycle is a coboundary if and only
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
def IsAltCocycle2 (ω : L → L → R) : Prop :=
  (∀ x, ω x x = 0) ∧ ∀ x y z, ω ⁅x, y⁆ z + ω ⁅y, z⁆ x + ω ⁅z, x⁆ y = 0

/-- A 2-coboundary `ω(x, y) = μ([x, y])` for a linear functional `μ`. -/
def IsCoboundary2 (ω : L → L → R) : Prop :=
  ∃ μ : L → R, IsLinearFunctional μ ∧ ∀ x y, ω x y = μ ⁅x, y⁆

/-- A derivation of the bracket. -/
def IsLieDerivation (D : L → L) : Prop :=
  ∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆

/-- `D` is skew for `B`: `B(Dx, x) = 0` for every `x`. -/
def IsSkewFor (B : L → L → R) (D : L → L) : Prop :=
  ∀ x, B (D x) x = 0

/-- `D` is inner: `D = ad z` for some `z`. -/
def IsInnerDerivation (D : L → L) : Prop :=
  ∃ z : L, ∀ x, D x = ⁅z, x⁆

/-- An alternating bilinear form is antisymmetric. -/
lemma antisymm_of_alt {β : L → L → R} (hβ : IsBilinear β) (h : ∀ x, β x x = 0) (a b : L) :
    β a b = - β b a := by
  have := h (a + b)
  rw [hβ.add_left, hβ.add_right, hβ.add_right, h a, h b, zero_add, add_zero] at this
  linear_combination this

/-- `x ↦ B (D x)` is bilinear when `B` is bilinear and `D` is linear. -/
lemma isBilinear_comp {B : L → L → R} (hB : IsBilinear B) {D : L → L} (hD : IsLinearEndo R D) :
    IsBilinear fun x => B (D x) := by
  refine ⟨fun y => ⟨fun a b => ?_, fun r a => ?_⟩, fun x => hB.2 (D x)⟩
  · show B (D (a + b)) y = B (D a) y + B (D b) y
    rw [hD.1, hB.add_left]
  · show B (D (r • a)) y = r * B (D a) y
    rw [hD.2, hB.smul_left]

section Quadratic

variable (B : L → L → R) (hB : IsBilinear B) (Binv : (L → R) → L)
  (hleft : ∀ x, Binv (B x) = x) (hright : ∀ f, IsLinearFunctional f → B (Binv f) = f)
  (hinv : IsAdInvariant B) (hsym : ∀ x y, B x y = B y x)
include hB hinv

/-- Invariance in the associative form `B([a, b], c) = B(a, [b, c])`. -/
lemma assoc_form (a b c : L) : B ⁅a, b⁆ c = B a ⁅b, c⁆ := by
  have h1 := hinv b a c
  have h4 : ⁅b, a⁆ = -⁅a, b⁆ := neg_eq_iff_eq_neg.mp (lie_skew a b)
  rw [h4, hB.neg_left] at h1
  linear_combination -h1

include hleft hright hsym

/-- **Degree two vanishes iff every Haar-skew derivation is inner.** Forms and
derivations are plain functions with their bilinearity and linearity as
hypotheses; the perfect pairing `L ≃ L^*` is `B` with its inverse `Binv`. -/
theorem h2_vanishes_iff_skew_derivations_inner :
    (∀ ω : L → L → R, IsBilinear ω → IsAltCocycle2 ω → IsCoboundary2 ω) ↔
    (∀ D : L → L, IsLinearEndo R D → IsLieDerivation D → IsSkewFor B D →
      IsInnerDerivation D) := by
  have assoc := assoc_form B hB hinv
  constructor
  · intro hH2 D hDlin hD hskew
    let ω : L → L → R := fun a => B (D a)
    have hωapp : ∀ a b, ω a b = B (D a) b := fun _ _ => rfl
    have hωbil : IsBilinear ω := isBilinear_comp hB hDlin
    have halt : ∀ x, ω x x = 0 := fun x => hskew x
    have hanti := antisymm_of_alt hωbil halt
    have key : ∀ a b c, ω ⁅a, b⁆ c = ω a ⁅b, c⁆ + ω b ⁅c, a⁆ := by
      intro a b c
      rw [hωapp, hωapp, hωapp]
      have e1 : B (D ⁅a, b⁆) c = B ⁅D a, b⁆ c + B ⁅a, D b⁆ c := by
        rw [hD, hB.add_left]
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
    obtain ⟨μ, hμlin, hμ⟩ := hH2 ω hωbil ⟨halt, hcyc⟩
    refine ⟨Binv μ, fun x => injective_of_leftInverse hleft (funext fun y => ?_)⟩
    rw [assoc, hright μ hμlin, ← hμ]
  · intro hInner ω hωbil ⟨halt, hcyc⟩
    have hanti := antisymm_of_alt hωbil halt
    let D : L → L := fun a => Binv (ω a)
    have hBD : ∀ a, B (D a) = ω a := fun a => hright _ (hωbil.2 a)
    have hDlin : IsLinearEndo R D := by
      refine ⟨fun a b => injective_of_leftInverse hleft ?_, fun r a => injective_of_leftInverse
        hleft ?_⟩
      · rw [hB.add_fun, hBD, hBD, hBD]
        funext c; exact (hωbil.1 c).1 a b
      · funext c
        rw [hBD, hB.smul_left, hBD]
        exact (hωbil.1 c).2 r a
    have hder : IsLieDerivation D := by
      intro x y
      apply injective_of_leftInverse hleft
      funext z
      have f1 : B (D ⁅x, y⁆) z = ω ⁅x, y⁆ z := by rw [hBD]
      have f2 : B (⁅D x, y⁆ + ⁅x, D y⁆) z = B ⁅D x, y⁆ z + B ⁅x, D y⁆ z := by
        rw [hB.add_left]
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
    obtain ⟨z0, hz0⟩ := hInner D hDlin hder (fun x => by
      show B (D x) x = 0
      rw [hBD]; exact halt x)
    refine ⟨B z0, hB.2 z0, fun x y => ?_⟩
    rw [← hBD, hz0, assoc]

end Quadratic

end QOU.VariationalBicomplex
