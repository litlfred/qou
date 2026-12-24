import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith

/-!
# Edge share capped by the port budget (conjecture class, no instance)

Probe `computations/probes/edge_share_isolated_edges` (amendments 4-5, issue 12158). The
triangle-count share `base x` (`x = triangles/edges`; PR 12151 takes `zD ^ min 1 x`) is further
capped by the port budget `c` over the larger endpoint degree `d`. `EdgeShareCappedByDegree` is a
primary conjecture with NO instance: the corpus derives neither the cap form `c / d` nor that it
combines with the cell share by `min`. The cap `c = 6` was chosen after seeing the bulk data, so
any row using this class is Conditional and never Derived. Division-free throughout, over an ordered commutative ring (no fractions, owner ruling
2026-12-07); no archimedean construct beyond order.
-/

namespace QOU.Nuclear.EdgeShareCap

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the edge share is the smaller of the cell share and the
port budget spread over the larger endpoint degree. Stated with the denominator cleared,
`d · share = min (d · base) c` for `d > 0`; over an ordered field this is
`share = min base (c / d)`. -/
class EdgeShareCappedByDegree (share : K → K → K) (base : K → K) (c : K) : Prop where
  share_eq : ∀ x d : K, 0 < d → d * share x d = min (d * base x) c

section Conditional

variable {share : K → K → K} {base : K → K} {c : K} [h : EdgeShareCappedByDegree share base c]
include h

theorem share_le_base (x d : K) (hd : 0 < d) : share x d ≤ base x := by
  have h1 : d * share x d ≤ d * base x := by rw [h.share_eq x d hd]; exact min_le_left _ _
  exact le_of_mul_le_mul_left h1 hd

omit [IsStrictOrderedRing K] in
/-- The share is at most the port budget over the degree, in cleared form `d · share ≤ c`. -/
theorem share_le_cap (x d : K) (hd : 0 < d) : d * share x d ≤ c := by
  rw [h.share_eq x d hd]; exact min_le_right _ _

omit [IsStrictOrderedRing K] in
/-- A nucleon end of degree `d` hands out at most the port budget `c` in total: the surface
dependence that a flat share lacks. -/
theorem degree_mul_share_le (x d : K) (hd : 0 < d) : d * share x d ≤ c :=
  share_le_cap (share := share) (base := base) x d hd

end Conditional

end QOU.Nuclear.EdgeShareCap
