import Mathlib.GroupTheory.Index
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum

/-!
# The counting step of Riemann–Hurwitz

Let a finite group `G` act on the vertices `V`, edges `E` and faces `F` of a finite cell
structure, freely on edges and faces. Then (`euler_count`)

  `V − E + F = |G| · (V/G − E/G + F/G) − Σ_{O ∈ V/G} (|G| − |O|)`.

Each orbit of a free action has `|G|` elements, so `E = |G| · E/G` and `F = |G| · F/G`, while
`V` is the sum of the sizes of its orbits. This is the combinatorial core of the Riemann–Hurwitz
formula: when the cells are those of a branched `G`-cover lifted from a triangulation of the
quotient with every branch value a vertex, the left side is `χ` of the cover, `V/G − E/G + F/G`
is `χ` of the quotient, and `|G| − |O|` is the ramification defect `|G| − |G|/e` at a branch value
whose points have stabilisers of order `e`.
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzCount

open MulAction

universe u v

/-- **Riemann–Hurwitz counting.** For a finite group acting on finite vertex, edge and face sets,
freely on edges and faces, `V − E + F = |G| (V/G − E/G + F/G) − Σ_O (|G| − |O|)` over the vertex
orbits `O`. -/
theorem euler_count (G : Type u) (V E F : Type v) [Group G] [Finite G]
    [MulAction G V] [MulAction G E] [MulAction G F] [Finite V] [Finite E] [Finite F]
    [Fintype (orbitRel.Quotient G V)] [Fintype (orbitRel.Quotient G E)]
    [Fintype (orbitRel.Quotient G F)]
    (hE : ∀ (g : G) (e : E), g • e = e → g = 1) (hF : ∀ (g : G) (f : F), g • f = f → g = 1) :
    (Nat.card V : ℤ) - Nat.card E + Nat.card F =
      Nat.card G * ((Fintype.card (orbitRel.Quotient G V) : ℤ) -
        Fintype.card (orbitRel.Quotient G E) + Fintype.card (orbitRel.Quotient G F)) -
      ∑ ω : orbitRel.Quotient G V, ((Nat.card G : ℤ) - Nat.card (orbit G ω.out)) := by
  -- a finite set is the disjoint union of its orbits
  have hsum : ∀ (X : Type _) [MulAction G X] [Finite X] [Fintype (orbitRel.Quotient G X)],
      Nat.card X = ∑ ω : orbitRel.Quotient G X, Nat.card (orbit G ω.out) := by
    intro X _ _ _
    rw [Nat.card_congr (selfEquivSigmaOrbits G X), Nat.card_sigma]
  -- an orbit of a free action has `|G|` elements
  have hfree : ∀ (X : Type _) [MulAction G X], (∀ (g : G) (x : X), g • x = x → g = 1) →
      ∀ x : X, Nat.card (orbit G x) = Nat.card G := by
    intro X _ h x
    rw [Nat.card_coe_set_eq, ← index_stabilizer]
    have : stabilizer G x = ⊥ := (Subgroup.eq_bot_iff_forall _).2 fun g hg => h g x hg
    rw [this, Subgroup.index_bot]
  have hE' : Nat.card E = Fintype.card (orbitRel.Quotient G E) * Nat.card G := by
    rw [hsum E, Finset.sum_congr rfl fun ω _ => hfree E hE _, Finset.sum_const, Finset.card_univ,
      smul_eq_mul]
  have hF' : Nat.card F = Fintype.card (orbitRel.Quotient G F) * Nat.card G := by
    rw [hsum F, Finset.sum_congr rfl fun ω _ => hfree F hF _, Finset.sum_const, Finset.card_univ,
      smul_eq_mul]
  rw [hE', hF', hsum V, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [Nat.cast_sum]
  push_cast
  ring

end MathlibExt.RiemannHurwitzCount
