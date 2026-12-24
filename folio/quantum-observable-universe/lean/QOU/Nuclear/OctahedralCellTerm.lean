import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# The octahedral cell term (Conditional, no instance)

Issue qou#12738, PR 12741, audit `docs/audits/2026-12-07-octahedral-cells-extensive-term.md`.
Owner card 2026-12-07 06:46:55Z ("Both, as Conditional rows"): the term gets its own Conditional
row on the one-density Coulomb base; production is unchanged.

The FCC nearest-neighbour honeycomb is tiled by tetrahedra and octahedra; the production complex
carries no octahedra. The reading: every complete octahedron `o` carries a weight `w` times its
cap `cap o ≥ 0`, so the strong part gains `w · Σ_o cap o`. In the probe `w = b · ρ_q1⁴` (one factor
`ρ_q1` per extra vertex, continuing face `b ρ` and tetrahedron `b ρ²`), and `cap` is the sixth root
of the six vertex caps; here both stay abstract.

`OctahedralCellTerm` is a primary conjecture with **no instance**. Neither the weight nor the
inclusion of octahedra is derived. No measured value appears. Stated over an ordered commutative
ring, division-free.
-/

namespace QOU.Nuclear.OctahedralCellTerm

variable {K ι : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the strong part with octahedra is the base strong part
plus `w` times the summed caps of the complete octahedra. -/
class OctahedralCellTerm (strong base w : K) (octs : Finset ι) (cap : ι → K) : Prop where
  eq_add : strong = base + w * ∑ o ∈ octs, cap o

section Conditional

variable {strong base w : K} {octs : Finset ι} {cap : ι → K}
  [h : OctahedralCellTerm strong base w octs cap]
include h

/-- With a nonnegative weight and caps, octahedra only add binding. -/
theorem base_le (hw : 0 ≤ w) (hcap : ∀ o ∈ octs, 0 ≤ cap o) : base ≤ strong := by
  rw [h.eq_add]
  have : 0 ≤ ∑ o ∈ octs, cap o := Finset.sum_nonneg hcap
  nlinarith

/-- With every cap at most one, the added binding is at most `w` per octahedron: the term is
bounded by the octahedron count, so it is at most extensive. -/
theorem le_base_add_card (hw : 0 ≤ w) (hcap1 : ∀ o ∈ octs, cap o ≤ 1) :
    strong ≤ base + w * octs.card := by
  rw [h.eq_add]
  have : ∑ o ∈ octs, cap o ≤ octs.card := by
    calc ∑ o ∈ octs, cap o ≤ ∑ _o ∈ octs, (1 : K) := Finset.sum_le_sum hcap1
      _ = octs.card := by simp
  nlinarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- With no complete octahedron (every nucleus with `A ≤ 5`) the term vanishes. -/
theorem eq_base_of_empty (he : octs = ∅) : strong = base := by
  rw [h.eq_add, he]; simp

end Conditional

end QOU.Nuclear.OctahedralCellTerm
