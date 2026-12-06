import Mathlib.Algebra.Order.Field.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Edge share capped by the port budget (conjecture class, no instance)

Probe `computations/probes/edge_share_isolated_edges` (amendments 4-5, issue 12158). The
triangle-count share `base x` (`x = triangles/edges`; PR 12151 takes `zD ^ min 1 x`) is further
capped by the port budget `c` over the larger endpoint degree `d`. `EdgeShareCappedByDegree` is a
primary conjecture with NO instance: the corpus derives neither the cap form `c / d` nor that it
combines with the cell share by `min`. The cap `c = 6` was chosen after seeing the bulk data, so
any row using this class is Conditional and never Derived. Division-free in the statement of the
conjecture; generic ordered field for the consequences (no archimedean construct beyond order).
-/

namespace QOU.Nuclear.EdgeShareCap

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (no instance): the edge share is the smaller of the cell share and the
port budget spread over the larger endpoint degree. -/
class EdgeShareCappedByDegree (share : K → K → K) (base : K → K) (c : K) : Prop where
  share_eq : ∀ x d : K, 0 < d → share x d = min (base x) (c / d)

section Conditional

variable {share : K → K → K} {base : K → K} {c : K} [h : EdgeShareCappedByDegree share base c]
include h

theorem share_le_base (x d : K) (hd : 0 < d) : share x d ≤ base x := by
  rw [h.share_eq x d hd]; exact min_le_left _ _

theorem share_le_cap (x d : K) (hd : 0 < d) : share x d ≤ c / d := by
  rw [h.share_eq x d hd]; exact min_le_right _ _

/-- A nucleon end of degree `d` hands out at most the port budget `c` in total: the surface
dependence that a flat share lacks. -/
theorem degree_mul_share_le (x d : K) (hd : 0 < d) : d * share x d ≤ c := by
  have h1 := share_le_cap (share := share) (base := base) (c := c) x d hd
  have h2 : d * (c / d) = c := mul_div_cancel₀ c hd.ne'
  calc d * share x d ≤ d * (c / d) := mul_le_mul_of_nonneg_left h1 hd.le
    _ = c := h2

end Conditional

end QOU.Nuclear.EdgeShareCap
