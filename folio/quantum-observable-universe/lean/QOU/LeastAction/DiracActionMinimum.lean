/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# When a stationary Dirac operator has least action

The part of the categorical action that depends on the connection is `τ(D²) + J(D)`: the trace of
the Dirac square, which is quadratic in `D`, and the coupling of a fixed state, which is linear.
Vary `D` by the elements `a` of an additive subgroup `W`.

* `action_add`: the change is `(2 τ(D a) + J a) + τ(a²)`, with nothing left over.
* `stationary_isLeast_iff`: a stationary `D` has the least action on `D + W` exactly when
  `τ(a²) ≥ 0` for every variation; `stationary_unique`: it is the only one if `τ(a²) > 0` for `a ≠ 0`.
* `one_stationary`: stationary does not mean `D² = 0`.
* `gauge_stationary_iff_flat`, `flat_least`: for the action `B(dA, dA)` with no current, stationary
  is the same as `dA = 0`, and then the action is least.

LaTeX label: `prop:dirac-action-minimum`.
-/

set_option autoImplicit false

namespace QOU.LeastAction.DiracActionMinimum

section Dirac
variable {A R : Type*} [Ring A] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Trace of the Dirac square plus the coupling of a fixed state. -/
def action (τ J : A →+ R) (D : A) : R := τ (D * D) + J D

/-- `D` is stationary for the variations in `W`. -/
def Stationary (τ J : A →+ R) (W : AddSubgroup A) (D : A) : Prop :=
  ∀ a ∈ W, 2 * τ (D * a) + J a = 0

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The exact change of the action. -/
theorem action_add {τ : A →+ R} (J : A →+ R) (cyc : ∀ x y, τ (x * y) = τ (y * x)) (D a : A) :
    action τ J (D + a) = action τ J D + (2 * τ (D * a) + J a) + τ (a * a) := by
  have e : (D + a) * (D + a) = D * D + D * a + a * D + a * a := by noncomm_ring
  simp only [action, e, map_add, cyc a D]; ring

/-- **A stationary Dirac operator has least action exactly when the trace form is nonnegative on
the variations.** -/
theorem stationary_isLeast_iff {τ J : A →+ R} (cyc : ∀ x y, τ (x * y) = τ (y * x))
    {W : AddSubgroup A} {D : A} (st : Stationary τ J W D) :
    (∀ a ∈ W, action τ J D ≤ action τ J (D + a)) ↔ ∀ a ∈ W, 0 ≤ τ (a * a) := by
  refine forall₂_congr fun a ha => ?_
  rw [action_add J cyc, st a ha, add_zero, le_add_iff_nonneg_right]

/-- If the trace form is positive on nonzero variations, the stationary point is the only one of
its action or less. -/
theorem stationary_unique {τ J : A →+ R} (cyc : ∀ x y, τ (x * y) = τ (y * x))
    {W : AddSubgroup A} {D : A} (st : Stationary τ J W D)
    (pos : ∀ a ∈ W, a ≠ 0 → 0 < τ (a * a)) {a : A} (ha : a ∈ W)
    (h : action τ J (D + a) ≤ action τ J D) : a = 0 := by
  by_contra k
  rw [action_add J cyc, st a ha, add_zero] at h
  exact absurd (pos a ha k) (not_lt.mpr (le_of_add_le_add_left (h.trans (add_zero _).ge)))

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Stationary does not mean square zero.** With no state and variations of trace zero the
identity is stationary, and its square is the identity. -/
theorem one_stationary (τ : A →+ R) : Stationary τ 0 τ.ker (1 : A) := by
  intro a ha
  rw [one_mul, AddMonoidHom.mem_ker.mp ha]; simp

end Dirac

section Gauge
variable {C₁ C₂ R : Type*} [AddCommGroup C₁] [AddCommGroup C₂]
  [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- With no current, a potential is stationary for `B(dA, dA)` exactly when it is flat. -/
theorem gauge_stationary_iff_flat (d : C₁ →+ C₂) (B : C₂ →+ C₂ →+ R)
    (definite : ∀ x, B x x = 0 → x = 0) (P : C₁) :
    (∀ a, B (d P) (d a) = 0) ↔ d P = 0 :=
  ⟨fun h => definite _ (h P), fun h a => by simp [h]⟩

omit [IsStrictOrderedRing R] in
/-- A flat potential has the least action. -/
theorem flat_least (d : C₁ →+ C₂) (B : C₂ →+ C₂ →+ R) (nonneg : ∀ x, 0 ≤ B x x) {P : C₁}
    (flat : d P = 0) (P' : C₁) : B (d P) (d P) ≤ B (d P') (d P') := by
  simpa [flat] using nonneg (d P')

end Gauge

/-- **Assembled**: the change of the action at a stationary point, the criterion for a minimum, its
uniqueness, a stationary point with square one, and the flat potentials. -/
theorem dirac_action_minimum {A R C₁ C₂ : Type*} [Ring A] [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [AddCommGroup C₁] [AddCommGroup C₂] {τ : A →+ R}
    (cyc : ∀ x y, τ (x * y) = τ (y * x)) :
    (∀ (J : A →+ R) (W : AddSubgroup A) (D : A), Stationary τ J W D →
      (∀ a ∈ W, action τ J (D + a) = action τ J D + τ (a * a)) ∧
      ((∀ a ∈ W, action τ J D ≤ action τ J (D + a)) ↔ ∀ a ∈ W, 0 ≤ τ (a * a)) ∧
      ((∀ a ∈ W, a ≠ 0 → 0 < τ (a * a)) →
        ∀ a ∈ W, action τ J (D + a) ≤ action τ J D → a = 0)) ∧
    (Stationary τ 0 τ.ker (1 : A) ∧ (1 : A) * 1 = 1) ∧
    (∀ (d : C₁ →+ C₂) (B : C₂ →+ C₂ →+ R), (∀ x, 0 ≤ B x x) → (∀ x, B x x = 0 → x = 0) →
      ∀ P : C₁, ((∀ a, B (d P) (d a) = 0) ↔ d P = 0) ∧
        (d P = 0 → ∀ P', B (d P) (d P) ≤ B (d P') (d P'))) :=
  ⟨fun J _ _ st => ⟨fun a ha => by rw [action_add J cyc, st a ha, add_zero],
      stationary_isLeast_iff cyc st, fun pos _ ha h => stationary_unique cyc st pos ha h⟩,
    ⟨one_stationary τ, one_mul 1⟩,
    fun d B nonneg definite P => ⟨gauge_stationary_iff_flat d B definite P,
      fun flat P' => flat_least d B nonneg flat P'⟩⟩

end QOU.LeastAction.DiracActionMinimum
