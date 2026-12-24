/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.IcSqLt

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `middle`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {y : IsoSpace} {K : Set IsoSpace}

/-- the middle coefficient is `2 cos θ + O(h²)` -/
theorem middle (hK : IsCompact K) (hKU : K ⊆ isoDom) : ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, |h| < δ →
    |2 * (iN h y / iG y) - 2 * ic y| ≤ C * h ^ 2 := by
  have nearLabels : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, z ∈ isoDom := fun y hy => isOpen_isoDom.mem_nhds (hKU hy)
  refine quadratic_bound (Ψ := fun z : ℝ × IsoSpace => 2 * (iN z.1 z.2 / iG z.2) - 2 * ic z.2) hK ?_ ?_ ?_
  · intro y hy
    have c4 : ContDiffAt ℝ 2 (fun z : ℝ × IsoSpace => iG z.2) (0, y) :=
      ContDiffAt.comp (g := iG) (0, y) (contDiffAt_iG (n := 2) (hKU hy)) contDiffAt_snd
    have c5 : ContDiffAt ℝ 2 (fun z : ℝ × IsoSpace => ic z.2) (0, y) :=
      ContDiffAt.comp (g := ic) (0, y) (contDiffAt_ic (n := 2) (hKU hy)) contDiffAt_snd
    exact (contDiffAt_const.mul ((contDiff_iN (n := 2)).contDiffAt.div c4 (iG_pos (hKU hy)).ne')).sub
      (contDiffAt_const.mul c5)
  · intro y _; exact .of_forall fun z => by simp [ic]
  · intro y _
    refine .of_forall fun z => ?_
    have d := ((((((Real.hasDerivAt_cosh 0).const_add (Real.cosh z.1)).mul_const (Real.cosh z.2.1)).sub_const
      (2 * Real.cosh z.2.2.1 * Real.cosh z.2.2.2)).div_const (iG z)).const_mul 2).sub_const (2 * ic z)
    simpa [iN] using d

end IsoSpace

end

end QOU.TaylorWoodward
