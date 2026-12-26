import QOU.Transcendental.Knot.MilnorSmooth.LowerBound.HasDerivAtHeight

/-!
# Milnor's lower bound for smooth closed curves: `finite_crit`

Part of `QOU.Transcendental.Knot.MilnorSmooth.LowerBound`.

Archimedean step: T3 `finite_crit`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set InnerProductGeometry Filter Topology
open QOU.Transcendental.Knot.MilnorCrofton

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Count

variable {v : ℝ → V} {u : V}

/-- A Morse height has finitely many critical points in a bounded interval. -/
lemma finite_crit (hv : ContDiff ℝ 1 v) (hu : Morse v u) (a b : ℝ) :
    {t | t ∈ Icc a b ∧ ⟪u, v t⟫ = 0}.Finite := by
  by_contra hinf
  obtain ⟨t, _, ht⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf isCompact_Icc
    fun t ht => ht.1
  rw [accPt_iff_frequently_nhdsNE] at ht
  have hcont : Continuous fun s => ⟪u, v s⟫ := continuous_const.inner hv.continuous
  have h0 : ⟪u, v t⟫ = 0 := by
    have hcl : IsClosed {s | ⟪u, v s⟫ = 0} := isClosed_eq hcont continuous_const
    exact hcl.mem_of_frequently_of_tendsto (ht.mono fun s hs => hs.2) (tendsto_id.mono_left inf_le_left)
  exact ht (((hasDerivAt_height hv u t).eventually_ne (c := 0) (hu t h0)).mono
    fun s hs h => hs h.2)

end Count

end QOU.Transcendental.Knot.MilnorSmooth
