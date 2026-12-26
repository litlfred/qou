import Mathlib.Algebra.Order.Ring.Defs

/-!
# QOU.Core.FoldedProduct — a pinched product with both ends folded

`Folded h r₀ r₁` is the part `0 ≤ s ≤ h z` of `Z × R`, with points of the bottom `s = 0` identified by the
relation `r₀` on `Z`, and points of the top `s = h z` by `r₁`.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

variable {R : Type*} [CommRing R] [LinearOrder R] {Z : Type*}

/-- The part `0 ≤ s ≤ h z` of `Z × R`. -/
abbrev Under (h : Z → R) : Type _ := {x : Z × R // 0 ≤ x.2 ∧ x.2 ≤ h x.1}

/-- The identifications at the bottom and at the top. -/
def FoldRel (h : Z → R) (r₀ r₁ : Z → Z → Prop) (x y : Under h) : Prop :=
  (r₀ x.1.1 y.1.1 ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨ (r₁ x.1.1 y.1.1 ∧ x.1.2 = h x.1.1 ∧ y.1.2 = h y.1.1)

/-- **A pinched product with both ends folded.** -/
abbrev Folded (h : Z → R) (r₀ r₁ : Z → Z → Prop) : Type _ := Quot (FoldRel h r₀ r₁)

/-- The folding given by pairs of pieces: the point `a` of the piece `s` goes to the point `τ s a` of the piece
`φ s`. -/
def foldOf {S K : Type*} (ν : S → K → Z) (φ : S → S) (τ : S → K → K) (z z' : Z) : Prop :=
  ∃ s a, z = ν s a ∧ z' = ν (φ s) (τ s a)

end QOU.Core.SimplexGluing
