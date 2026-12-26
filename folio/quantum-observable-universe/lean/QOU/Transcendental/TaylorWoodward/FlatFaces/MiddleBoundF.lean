/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.OuterBoundF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `middle_boundF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

/-- the middle coefficient of the normalised recurrence is `2 cos θ + O(h²)` -/
theorem middle_boundF (hK : IsCompact K) (hKU : K ⊆ faceDom) : ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, |h| < δ →
    |2 * Real.sinh y.1 * angleTop h y / (Real.sinh (y.1 - h) * Real.sinh (y.1 + h)) / gg y - 2 * edgeCos y| ≤ C * h ^ 2 := by
  have nearLabels : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, z ∈ faceDom := fun y hy => isOpen_faceDom.mem_nhds (hKU hy)
  have smooth : ∀ y ∈ faceDom, ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => 2 * Real.sinh z.2.1 * angleTop z.1 z.2 /
      (Real.sinh (z.2.1 - z.1) * Real.sinh (z.2.1 + z.1)) / gg z.2 - 2 * edgeCos z.2) (0, y) := by
    intro y hy
    have x1 : ContDiff ℝ 2 fun z : ℝ × EdgeSpace => z.2.1 := contDiff_fst.comp contDiff_snd
    have c1 := Real.contDiff_sinh.comp x1
    have c2 := Real.contDiff_sinh.comp (x1.sub contDiff_fst)
    have c3 := Real.contDiff_sinh.comp (x1.add contDiff_fst)
    have c4 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => gg z.2) (0, y) :=
      ContDiffAt.comp (g := gg) (0, y) (contDiffAt_ggF (n := 2) hy) contDiffAt_snd
    have c5 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => edgeCos z.2) (0, y) :=
      ContDiffAt.comp (g := edgeCos) (0, y) (contDiffAt_csF (n := 2) hy) contDiffAt_snd
    have p := Real.sinh_pos_iff.2 hy.1
    refine ((((contDiff_const.mul c1).mul (contDiff_num (n := 2))).contDiffAt.div (c2.mul c3).contDiffAt ?_).div c4
      (gg_posF hy).ne').sub (contDiffAt_const.mul c5)
    simpa using p.ne'
  refine quadratic_bound (Ψ := fun z : ℝ × EdgeSpace => 2 * Real.sinh z.2.1 * angleTop z.1 z.2 /
      (Real.sinh (z.2.1 - z.1) * Real.sinh (z.2.1 + z.1)) / gg z.2 - 2 * edgeCos z.2) hK
    (fun y hy => smooth y (hKU hy)) ?_ ?_
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    have p := Real.sinh_pos_iff.2 hz.1
    have q := Real.sqrt_pos.2 (faceProd_posF hz)
    simp only [sub_zero, add_zero, gg, edgeCos]
    field_simp
    ring
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    set f : ℝ → ℝ := fun h => 2 * Real.sinh z.1 * angleTop h z /
      (Real.sinh (z.1 - h) * Real.sinh (z.1 + h)) / gg z - 2 * edgeCos z with hf
    have even : ∀ h, f (-h) = f h := by
      intro h
      simp only [hf, angleTop, angleNum, Real.cosh_neg, sub_neg_eq_add, ← sub_eq_add_neg,
        mul_comm (Real.sinh (z.1 + h))]
    have d : DifferentiableAt ℝ f 0 := by
      have e : DifferentiableAt ℝ (fun h : ℝ => (h, z)) 0 := differentiableAt_id.prodMk (differentiableAt_const z)
      exact DifferentiableAt.comp (0 : ℝ) ((smooth z hz).differentiableAt (by norm_num)) e
    have d1 := d.hasDerivAt
    have d2 : HasDerivAt f (-deriv f 0) 0 := by
      have d0 : HasDerivAt f (deriv f 0) (-(0 : ℝ)) := by rw [neg_zero]; exact d1
      have := HasDerivAt.comp (h₂ := f) (0 : ℝ) d0 (hasDerivAt_neg (0 : ℝ))
      refine (this.congr_deriv (by ring)).congr_of_eventuallyEq (.of_forall fun h => (even h).symm)
    have := d1.unique d2
    rw [show deriv f 0 = 0 by linarith] at d1
    exact d1

end EdgeSpace

end

end QOU.TaylorWoodward
