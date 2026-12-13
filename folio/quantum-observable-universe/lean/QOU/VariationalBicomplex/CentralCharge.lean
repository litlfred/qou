import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.Tactic.LinearCombination
import QOU.VariationalBicomplex.HelmholtzSkewDerivations

/-!
# Central charges: when a Haar-skew derivation can be removed

A Haar-skew derivation `D` of the adjoint gives the 2-cocycle
`ω(x, y) = B(Dx, y)`, and with it a central extension `L ⊕ R` with bracket
`[(x, a), (y, b)] = ([x, y], ω(x, y))`. The extra direction is a central
charge.

This file proves the following.

* `CentralExt.lie_central`: the charge `(0, 1)` is central.
* `CentralExt.splits_iff_coboundary`: the extension splits by a Lie section
  exactly when `ω` is a coboundary. Splitting means the charge can be
  absorbed by redefining the generators.
* `skewDerivation_splits_iff_inner`: for a symmetric, invariant,
  non-degenerate `B`, the central charge of a `B`-skew derivation `D` can be
  absorbed exactly when `D` is inner.

So an outer Haar-skew derivation is the same thing as a central charge in the
adjoint that no change of generators removes.

Every proof is complete and uses no axiom beyond Mathlib's.
-/

namespace QOU.VariationalBicomplex

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- An alternating 2-cocycle, bundled with its two defining properties. -/
structure AltCocycle2 (R L : Type*) [CommRing R] [LieRing L] [LieAlgebra R L] where
  ω : L →ₗ[R] Module.Dual R L
  alt : ∀ x, ω x x = 0
  cyc : ∀ x y z, ω ⁅x, y⁆ z + ω ⁅y, z⁆ x + ω ⁅z, x⁆ y = 0

/-- The central extension `L ⊕ R` determined by a 2-cocycle. -/
def CentralExt (_c : AltCocycle2 R L) : Type _ := L × R

namespace CentralExt

variable (c : AltCocycle2 R L)

instance : AddCommGroup (CentralExt c) := inferInstanceAs (AddCommGroup (L × R))
instance : Module R (CentralExt c) := inferInstanceAs (Module R (L × R))

/-- Build an element from its two components. -/
def mk (x : L) (a : R) : CentralExt c := (x, a)
/-- The `L` component. -/
def fst (v : CentralExt c) : L := Prod.fst (α := L) (β := R) v
/-- The central (`R`) component. -/
def snd (v : CentralExt c) : R := Prod.snd (α := L) (β := R) v

variable {c}

@[simp] lemma fst_mk (x : L) (a : R) : fst c (mk c x a) = x := rfl
@[simp] lemma snd_mk (x : L) (a : R) : snd c (mk c x a) = a := rfl
@[simp] lemma fst_add (v w : CentralExt c) : fst c (v + w) = fst c v + fst c w := rfl
@[simp] lemma snd_add (v w : CentralExt c) : snd c (v + w) = snd c v + snd c w := rfl
@[simp] lemma fst_smul (r : R) (v : CentralExt c) : fst c (r • v) = r • fst c v := rfl
@[simp] lemma snd_smul (r : R) (v : CentralExt c) : snd c (r • v) = r • snd c v := rfl
@[simp] lemma fst_zero : fst c (0 : CentralExt c) = 0 := rfl
@[simp] lemma snd_zero : snd c (0 : CentralExt c) = 0 := rfl

lemma ext' {v w : CentralExt c} (h1 : fst c v = fst c w) (h2 : snd c v = snd c w) :
    v = w := Prod.ext h1 h2

instance : Bracket (CentralExt c) (CentralExt c) where
  bracket v w := mk c ⁅fst c v, fst c w⁆ (c.ω (fst c v) (fst c w))

@[simp] lemma fst_lie (v w : CentralExt c) : fst c ⁅v, w⁆ = ⁅fst c v, fst c w⁆ := rfl
@[simp] lemma snd_lie (v w : CentralExt c) : snd c ⁅v, w⁆ = c.ω (fst c v) (fst c w) := rfl

lemma anti (a b : L) : c.ω a b = - c.ω b a := antisymm_of_alt c.alt a b

instance : LieRing (CentralExt c) where
  add_lie u v w := ext' (by simp [add_lie]) (by simp)
  lie_add u v w := ext' (by simp [lie_add]) (by simp)
  lie_self v := ext' (by simp) (by simp [c.alt])
  leibniz_lie u v w := ext' (by simp only [fst_lie, fst_add]; exact leibniz_lie _ _ _) (by
    simp only [snd_lie, fst_lie, snd_add]
    have h := c.cyc (fst c u) (fst c v) (fst c w)
    have a1 := anti (c := c) (fst c u) ⁅fst c v, fst c w⁆
    have a2 := anti (c := c) (fst c v) ⁅fst c u, fst c w⁆
    have a4 : c.ω ⁅fst c u, fst c w⁆ (fst c v) = - c.ω ⁅fst c w, fst c u⁆ (fst c v) := by
      rw [← lie_skew (fst c w) (fst c u), map_neg, LinearMap.neg_apply, neg_neg]
    linear_combination a1 - a2 + a4 - h)

instance : LieAlgebra R (CentralExt c) where
  lie_smul r v w := ext' (by simp only [fst_lie, fst_smul]; exact lie_smul _ _ _)
    (by simp only [snd_lie, fst_smul, snd_smul, map_smul])

/-- The central charge `(0, 1)`. -/
def charge (c : AltCocycle2 R L) : CentralExt c := mk c 0 1

theorem lie_central (v : CentralExt c) : ⁅v, charge c⁆ = 0 :=
  ext' (by simp [charge]) (by simp [charge])

/-- The extension splits by a Lie section exactly when `ω` is a coboundary. -/
theorem splits_iff_coboundary :
    IsCoboundary2 c.ω ↔ ∃ s : L →ₗ⁅R⁆ CentralExt c, ∀ x, fst c (s x) = x := by
  constructor
  · rintro ⟨μ, hμ⟩
    refine ⟨{ toFun := fun x => mk c x (μ x)
              map_add' := fun x y => ext' (by simp) (by simp)
              map_smul' := fun r x => ext' (by simp) (by simp)
              map_lie' := fun {x y} => ext' (by simp) (by simp [hμ]) }, fun x => rfl⟩
  · rintro ⟨s, hs⟩
    let μ : Module.Dual R L :=
      { toFun := fun x => snd c (s x)
        map_add' := fun x y => by simp
        map_smul' := fun r x => by simp }
    refine ⟨μ, fun x y => ?_⟩
    have := congrArg (snd c) (s.map_lie x y)
    simp only [snd_lie, hs] at this
    exact this.symm

end CentralExt

section SkewDerivation

variable (B : L ≃ₗ[R] Module.Dual R L) (hinv : IsAdInvariant (B : L →ₗ[R] Module.Dual R L))
  (hsym : ∀ x y, B x y = B y x) {D : L →ₗ[R] L} (hD : IsLieDerivation D)
  (hskew : IsSkewFor (B : L →ₗ[R] Module.Dual R L) D)
include hinv hsym hD hskew

/-- The 2-cocycle `ω(x, y) = B(Dx, y)` of a `B`-skew derivation. -/
def skewDerivationCocycle : AltCocycle2 R L where
  ω := (B : L →ₗ[R] Module.Dual R L) ∘ₗ D
  alt x := hskew x
  cyc x y z := by
    have assoc := assoc_form B hinv
    have key : ∀ a b c, B (D ⁅a, b⁆) c = B (D a) ⁅b, c⁆ + B (D b) ⁅c, a⁆ := by
      intro a b c
      have e1 : B (D ⁅a, b⁆) c = B ⁅D a, b⁆ c + B ⁅a, D b⁆ c := by
        rw [hD, map_add, LinearMap.add_apply]
      have e2 := assoc (D a) b c
      have e3 := assoc a (D b) c
      have e4 := hsym a ⁅D b, c⁆
      have e5 := assoc (D b) c a
      linear_combination e1 + e2 + e3 + e4 + e5
    have hanti := antisymm_of_alt (β := (B : L →ₗ[R] Module.Dual R L) ∘ₗ D) hskew
    have k1 := key x y z
    have k2 := key y z x
    have k3 := key z x y
    have a2 := hanti ⁅y, z⁆ x
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hanti a2 ⊢
    linear_combination k1 - k2 + k3 + 2 * a2

/-- **The central charge of a Haar-skew derivation can be absorbed exactly when
the derivation is inner.** -/
theorem skewDerivation_splits_iff_inner :
    (∃ s : L →ₗ⁅R⁆ CentralExt (skewDerivationCocycle B hinv hsym hD hskew),
        ∀ x, CentralExt.fst _ (s x) = x) ↔ IsInnerDerivation D := by
  rw [← CentralExt.splits_iff_coboundary]
  have assoc := assoc_form B hinv
  constructor
  · rintro ⟨μ, hμ⟩
    refine ⟨B.symm μ, fun x => B.injective (LinearMap.ext fun y => ?_)⟩
    rw [assoc, LinearEquiv.apply_symm_apply, ← hμ]
    rfl
  · rintro ⟨z0, hz0⟩
    refine ⟨B z0, fun x y => ?_⟩
    show B (D x) y = _
    rw [hz0, assoc]

end SkewDerivation

end QOU.VariationalBicomplex
