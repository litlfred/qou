/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# SM-36 row 1 (`ymU1Kinetic`): discrete field strength and Yang-Mills functional

Abelian (`U(1)`) gauge theory on an arbitrary vertex type `V`, as cochains: a potential is a
function `A : V → V → R` on oriented edges, the field strength is its discrete exterior
derivative `F A x y z = A y z - A x z + A x y` on oriented triangles, and the Yang-Mills
functional of a finite set `T` of triangles is `∑ t ∈ T, (F A t)²`.

Proved: `d ∘ d = 0` (Bianchi identity), gauge invariance of `F` and of the functional under
`A ↦ A + dφ`, and non-negativity over an ordered ring. Rows 2-4 (`SU(2)`, `SU(3)`, theta) are not
covered: they need a non-abelian bracket and a 4-cochain wedge, and stay labels.

`[CommRing R]` throughout; no `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sm36YangMillsU1

variable {V : Type*} {R : Type*} [CommRing R]

/-- Gauge transformation of a potential by a 0-cochain `φ`: the pure-gauge edge field. -/
def dZero (φ : V → R) (x y : V) : R := φ y - φ x

/-- Field strength (curvature) of an abelian potential on an oriented triangle. -/
def F (A : V → V → R) (x y z : V) : R := A y z - A x z + A x y

/-- Yang-Mills functional on a finite set of oriented triangles. -/
def ymAction [DecidableEq V] (T : Finset (V × V × V)) (A : V → V → R) : R :=
  ∑ t ∈ T, F A t.1 t.2.1 t.2.2 ^ 2

/-- `d d φ = 0`: a pure gauge has zero field strength. -/
theorem F_dZero (φ : V → R) (x y z : V) : F (dZero φ) x y z = 0 := by
  simp only [F, dZero]; ring

/-- The field strength is gauge invariant. -/
theorem F_gauge (A : V → V → R) (φ : V → R) (x y z : V) :
    F (fun a b => A a b + dZero φ a b) x y z = F A x y z := by
  simp only [F, dZero]; ring

/-- Bianchi identity: the coboundary of the field strength vanishes on every oriented tetrahedron. -/
theorem bianchi (A : V → V → R) (w x y z : V) :
    F A x y z - F A w y z + F A w x z - F A w x y = 0 := by
  simp only [F]; ring

/-- The Yang-Mills functional is gauge invariant. -/
theorem ymAction_gauge [DecidableEq V] (T : Finset (V × V × V)) (A : V → V → R) (φ : V → R) :
    ymAction T (fun a b => A a b + dZero φ a b) = ymAction T A := by
  unfold ymAction
  exact Finset.sum_congr rfl fun t _ => by rw [F_gauge]

/-- Pure gauge fields have vanishing action. -/
theorem ymAction_dZero [DecidableEq V] (T : Finset (V × V × V)) (φ : V → R) :
    ymAction T (dZero φ) = 0 := by
  unfold ymAction
  exact Finset.sum_eq_zero fun t _ => by rw [F_dZero]; ring

/-- Non-negativity over an ordered ring. -/
theorem ymAction_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {V : Type*} [DecidableEq V] (T : Finset (V × V × V)) (A : V → V → R) :
    0 ≤ ymAction T A :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

end QOU.StandardModel.Sm36YangMillsU1
