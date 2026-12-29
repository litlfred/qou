import QOU.Transcendental.MathlibExt.KhesinClosed.CurveRegularity.RegClosedCurve

/-!
# Curves with a bounded derivative off a countable set, and their straightening: `Reg.add`

One step towards `exists_straight`; see `CurveRegularity.lean`.

Archimedean step: T1 Reg.add
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {a : ℝ} {η η' : ℝ → E3}

lemma Reg.add (h : Reg a η) (h' : Reg a η') : Reg a fun t => η t + η' t := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨h2, C', hC', B', hB'⟩ := h'
  refine ⟨h1.add h2, C ∪ C', hC.union hC', B + B', fun t ht => ?_⟩
  obtain ⟨d1, b1⟩ := hB t ⟨ht.1, fun h => ht.2 (Or.inl h)⟩
  obtain ⟨d2, b2⟩ := hB' t ⟨ht.1, fun h => ht.2 (Or.inr h)⟩
  have h3 := d1.hasDerivAt.add d2.hasDerivAt
  exact ⟨h3.differentiableAt, h3.deriv ▸ (norm_add_le _ _).trans (add_le_add b1 b2)⟩

end MathlibExt.KhesinClosed
