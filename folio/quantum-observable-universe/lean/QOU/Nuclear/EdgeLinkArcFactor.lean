import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The per-cell factor `q^(−1/2)` from link-locality (follow-up to qou#12781)

Preregistration `computations/probes/edge_link_closure/PREREGISTRATION-arc-factor.md`; audit
`docs/audits/2026-12-07-tf-arc-factor.md`.

An FCC edge's link is a 4-cycle whose four arcs are its two tetrahedra and two octahedra
(alternating). Gluing (`QOU.Nuclear.EdgeShareGluing.CellGluing`) makes the log share additive
over the present arcs but leaves the factor of each arc free; closing the link fixes only their
sum.

`EdgeLinkLocal L a x` says the log share depends only on which arcs of the abstract link are
present, additively (`x i` per arc `i`), and is unchanged by the rotation of the 4-cycle. It is a
**hypothesis class with no instance**: the honeycomb's own symmetry does not supply it (an
isometry fixing the edge maps tetrahedra to tetrahedra), and Turaev–Viro edge weights (one label
per edge, boundary or interior) give the step rule, not per-arc factors. Under the class:

* every arc carries the same factor (`arcs_equal`), so the log share is affine in the number of
  present arcs, `4 (L S − a) = |S| (L univ − a)` (`count_form`);
* multiplicatively, in an ordered commutative ring, a positive per-arc factor `w` with
  `w⁴ · q² = 1` is `s⁻¹` for the positive square root `s` of `q`, i.e. `w = q^(−1/2)`
  (`arc_factor_eq`), when the closed/open ratio is `q⁻²` (the mirror endpoint
  `1/[2]_q ÷ z_D`, which is also the KMS twist of one full transport of the lowering vertex in
  `QOU.Nuclear.PivotVertex.lower_kms`).

Over a commutative ring, division-free; no measured value.
-/

namespace QOU.Nuclear.EdgeLinkArcFactor

open Finset

/-- Rotation of the 4-cycle of arcs around an edge. -/
def rot (i : Fin 4) : Fin 4 := i + 1

section Additive

variable {K : Type*} [CommRing K]

/-- **Link-locality (hypothesis class, no instance).** The log edge share of a presence pattern
`S` of the four link arcs is `a + Σ_{i ∈ S} x i`, and it is unchanged when the pattern is rotated
around the link. -/
class EdgeLinkLocal (L : Finset (Fin 4) → K) (a : K) (x : Fin 4 → K) : Prop where
  additive : ∀ S, L S = a + ∑ i ∈ S, x i
  rotation_invariant : ∀ S, L (S.map ⟨rot, by unfold rot; decide⟩) = L S

variable {L : Finset (Fin 4) → K} {a : K} {x : Fin 4 → K}

theorem single_eq (h : EdgeLinkLocal L a x) (i : Fin 4) : L {i} = a + x i := by
  rw [h.additive]; simp

/-- **Every arc carries the same factor.** -/
theorem arcs_equal (h : EdgeLinkLocal L a x) (i j : Fin 4) : x i = x j := by
  have step : ∀ i : Fin 4, x (rot i) = x i := by
    intro i
    have := h.rotation_invariant {i}
    simp only [Finset.map_singleton, Function.Embedding.coeFn_mk] at this
    rw [single_eq h, single_eq h] at this
    linear_combination this
  have h0 : ∀ i : Fin 4, x i = x 0 := by
    intro i
    fin_cases i
    · rfl
    · simpa [rot] using step 0
    · have := step 1; have := step 0; simp_all [rot]
    · have := step 2; have := step 1; have := step 0; simp_all [rot]
  rw [h0 i, h0 j]

/-- **Count form.** The log share is affine in the number of present arcs:
`4 (L S − a) = |S| (L univ − a)`. -/
theorem count_form (h : EdgeLinkLocal L a x) (S : Finset (Fin 4)) :
    4 * (L S - a) = (S.card : K) * (L univ - a) := by
  have hx : ∀ i, x i = x 0 := fun i => arcs_equal h i 0
  rw [h.additive, h.additive]
  simp only [hx, sum_const, nsmul_eq_mul, card_univ, Fintype.card_fin]
  push_cast
  ring

end Additive

section Multiplicative

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The per-arc factor is `q^(−1/2)`.** If the four equal positive arc factors `w` multiply the
open share to the closed one with ratio `q⁻²` (`w⁴ q² = 1`), and `s > 0` with `s² = q`, then
`w s = 1`. -/
theorem arc_factor_eq {w q s : K} (hw : 0 < w) (hs : 0 < s) (hsq : s ^ 2 = q)
    (h4 : w ^ 4 * q ^ 2 = 1) : w * s = 1 := by
  have hpos : 0 < w * s := mul_pos hw hs
  have h4' : (w * s) ^ 4 = 1 := by rw [mul_pow, show s ^ 4 = q ^ 2 by rw [← hsq]; ring]; exact h4
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have : (w * s) ^ 4 < 1 := pow_lt_one₀ hpos.le hlt (by norm_num)
    linarith
  · have : 1 < (w * s) ^ 4 := one_lt_pow₀ hgt (by norm_num)
    linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The share of a link with `k` of its four arcs present: open value times `w^k`. With
`w s = 1`, `s² = q`, the closed link (`k = 4`) carries `q⁻²` times the open value, and the open
value `q² g` (`z_D = q²/[2]_q`, `g = 1/[2]_q`) goes to `g`: the mirror endpoint. -/
theorem closed_is_mirror {w q s g : K} (hws : w * s = 1) (hsq : s ^ 2 = q) :
    (q ^ 2 * g) * w ^ 4 = g := by
  have : (w * s) ^ 4 = 1 := by rw [hws]; ring
  calc (q ^ 2 * g) * w ^ 4 = g * (w * s) ^ 4 := by rw [← hsq]; ring
    _ = g := by rw [this, mul_one]

end Multiplicative

end QOU.Nuclear.EdgeLinkArcFactor
