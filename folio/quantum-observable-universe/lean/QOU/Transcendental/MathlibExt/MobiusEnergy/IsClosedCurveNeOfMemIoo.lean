import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs

/-!
# The Möbius energy of a closed curve: `ne_of_mem_Ioo`

Archimedean step: T3 `ne_of_mem_Ioo`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsClosedCurve
variable {p : ℝ} {γ : ℝ → E} (h : IsClosedCurve p γ)
include h

theorem ne_of_mem_Ioo {s t : ℝ} (hs : s ∈ Ioo t (t + p)) : γ s ≠ γ t := by
  intro e
  have hs' := toIcoMod_mem_Ico h.pos 0 s
  have ht' := toIcoMod_mem_Ico h.pos 0 t
  rw [zero_add] at hs' ht'
  have h1 (x : ℝ) : γ (toIcoMod h.pos 0 x) = γ x := h.periodic.sub_zsmul_eq _
  have h2 := h.injOn hs' ht' ((h1 s).trans (e.trans (h1 t).symm))
  obtain ⟨n, hn⟩ := (toIcoMod_eq_toIcoMod h.pos).1 h2
  rw [zsmul_eq_mul] at hn
  have h3 : (-1 : ℝ) < n := by by_contra hc; push_neg at hc; nlinarith [hs.1, hs.2, h.pos]
  have h4 : (n : ℝ) < 0 := by by_contra hc; push_neg at hc; nlinarith [hs.1, hs.2, h.pos]
  have h5 : (-1 : ℤ) < n := by exact_mod_cast h3
  have h6 : n < 0 := by exact_mod_cast h4
  omega

end IsClosedCurve
end MobiusEnergy
