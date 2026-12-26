import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.UnitInterval

/-!
# PathGeneration: `unitInterval.seg`

* `unitInterval.seg`: the straight path in the interval.
-/

open unitInterval Topology

universe u

/-- The straight path in the interval. -/
def unitInterval.seg (a b : I) : Path a b where
  toFun t := ⟨(1 - (t : ℝ)) * a + t * b, by
    have ht := t.2.1; have ht' := t.2.2; have ha := a.2.1; have ha' := a.2.2
    have hb := b.2.1; have hb' := b.2.2
    constructor
    · have := mul_nonneg (sub_nonneg.mpr ht') ha; have := mul_nonneg ht hb; linarith
    · nlinarith⟩
  continuous_toFun := by fun_prop
  source' := by ext; simp
  target' := by ext; simp
