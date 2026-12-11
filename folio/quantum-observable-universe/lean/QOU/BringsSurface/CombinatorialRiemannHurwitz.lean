import Mathlib.GroupTheory.GroupAction.CardCommute
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
# `QOU.BringsSurface.CombinatorialRiemannHurwitz` — orbit counting for maps with a group action

Thread "Close the Bring surface gaps" (2026-12-03), bean `qou-gu23`, step (ii) of the several-orbit
plan in `docs/audits/2026-12-03-bring-gaps-status.md`.

A finite group `G` acts on the vertices, edges and faces of a map. Each cell set `X` satisfies the
class formula `|X| = Σ_{orbits} |G| / |Stab|`. Writing the **defect** of `X` as
`Σ_{orbits} (|G| − |G| / |Stab|)`, one gets `|X| = |G| · |X / G| − defect X`. Taking the
alternating sum over vertices, edges and faces gives the combinatorial Riemann–Hurwitz formula

`χ(map) = |G| · χ(quotient) − (defect V − defect E + defect F)`,

where `χ(quotient) = |V/G| − |E/G| + |F/G|`. No topology is used: the quotient Euler
characteristic is just the alternating orbit count. Identifying it with the Euler characteristic
of a quotient *surface* is the planarity input of step (iii), which stays open.

No `sorry`, no axiom, no `native_decide`.

Ref: [farkas-kra1992] §V.1 (Riemann–Hurwitz); Mathlib `MulAction.card_eq_sum_card_group_div_card_stabilizer`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.CombinatorialRiemannHurwitz

open MulAction

variable (G : Type*) [Group G] [Fintype G]

/-- The ramification defect of a finite `G`-set: `Σ_{orbits} (|G| − |G| / |Stab|)`. It is zero
exactly when the action on `X` is free. -/
noncomputable def defect (X : Type*) [MulAction G X] [Fintype (Quotient (orbitRel G X))]
    [∀ x : X, Fintype (stabilizer G x)] : ℤ :=
  ∑ ω : Quotient (orbitRel G X),
    ((Fintype.card G : ℤ) - ((Fintype.card G / Fintype.card (stabilizer G ω.out) : ℕ) : ℤ))

/-- Class formula in defect form: `|X| = |G| · |X / G| − defect X`. -/
theorem card_eq_mul_sub_defect (X : Type*) [MulAction G X] [Fintype X]
    [Fintype (Quotient (orbitRel G X))] [∀ x : X, Fintype (stabilizer G x)] :
    (Fintype.card X : ℤ) =
      (Fintype.card G : ℤ) * Fintype.card (Quotient (orbitRel G X)) - defect G X := by
  rw [card_eq_sum_card_group_div_card_stabilizer G X, defect, Nat.cast_sum,
    Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_comm]
  ring

/-- The defect vanishes for a free action (all stabilisers trivial). -/
theorem defect_eq_zero_of_free (X : Type*) [MulAction G X]
    [Fintype (Quotient (orbitRel G X))] [∀ x : X, Fintype (stabilizer G x)]
    (hfree : ∀ x : X, Fintype.card (stabilizer G x) = 1) : defect G X = 0 := by
  unfold defect
  refine Finset.sum_eq_zero fun ω _ => ?_
  rw [hfree, Nat.div_one, sub_self]

/-- **Combinatorial Riemann–Hurwitz.** For `G` acting on the vertices `V`, edges `E` and faces `F`
of a finite map, `V − E + F = |G| · (V/G − E/G + F/G) − (defect V − defect E + defect F)`. -/
theorem euler_eq (V E F : Type*) [MulAction G V] [MulAction G E] [MulAction G F]
    [Fintype V] [Fintype E] [Fintype F]
    [Fintype (Quotient (orbitRel G V))] [Fintype (Quotient (orbitRel G E))]
    [Fintype (Quotient (orbitRel G F))]
    [∀ x : V, Fintype (stabilizer G x)] [∀ x : E, Fintype (stabilizer G x)]
    [∀ x : F, Fintype (stabilizer G x)] :
    (Fintype.card V : ℤ) - Fintype.card E + Fintype.card F =
      (Fintype.card G : ℤ) * ((Fintype.card (Quotient (orbitRel G V)) : ℤ)
          - Fintype.card (Quotient (orbitRel G E)) + Fintype.card (Quotient (orbitRel G F)))
        - (defect G V - defect G E + defect G F) := by
  rw [card_eq_mul_sub_defect G V, card_eq_mul_sub_defect G E, card_eq_mul_sub_defect G F]
  ring

end QOU.BringsSurface.CombinatorialRiemannHurwitz
