/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.BoundedNearF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `outer_boundF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

/-- the outer coefficients of the normalised recurrence are `1 + O(h²)` -/
theorem outer_boundF (hK : IsCompact K) (hKU : K ⊆ faceDom) : ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, |h| < δ →
    |gg (shift y h) / √(gg (shift y (2 * h)) * gg y) - 1| ≤ C * h ^ 2 := by
  have nearLabels : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, z ∈ faceDom := fun y hy => isOpen_faceDom.mem_nhds (hKU hy)
  refine quadratic_bound (Ψ := fun z : ℝ × EdgeSpace => gg (shift z.2 z.1) / √(gg (shift z.2 (2 * z.1)) * gg z.2) - 1)
    hK ?_ ?_ ?_
  · intro y hy
    have hg := contDiffAt_ggF (n := 2) (hKU hy)
    have pg := gg_posF (hKU hy)
    have s1 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => shift z.2 z.1) (0, y) := ContDiff.contDiffAt (by unfold shift; fun_prop)
    have s2 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => shift z.2 (2 * z.1)) (0, y) :=
      (ContDiff.comp (g := fun z : ℝ × (ℝ × _) => shift z.2 z.1) (by unfold shift; fun_prop) ((contDiff_const.mul contDiff_fst).prodMk contDiff_snd)).contDiffAt
    have c1 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => gg (shift z.2 z.1)) (0, y) :=
      ContDiffAt.comp (g := gg) (0, y) (by simpa using hg) s1
    have c2 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => gg (shift z.2 (2 * z.1))) (0, y) :=
      ContDiffAt.comp (g := gg) (0, y) (by simpa using hg) s2
    have c3 : ContDiffAt ℝ 2 (fun z : ℝ × EdgeSpace => gg z.2) (0, y) :=
      ContDiffAt.comp (g := gg) (0, y) hg contDiffAt_snd
    have p : gg (shift y (2 * 0)) * gg y ≠ 0 := by rw [mul_zero, shift_zero]; exact (mul_pos pg pg).ne'
    refine (c1.div ((c2.mul c3).sqrt p) ?_).sub contDiffAt_const
    exact (Real.sqrt_pos.2 (by rw [mul_zero, shift_zero]; exact mul_pos pg pg)).ne'
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    have pg := gg_posF hz
    simp [Real.sqrt_mul_self pg.le, pg.ne']
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    have pg := gg_posF hz
    have hd : DifferentiableAt ℝ gg z := (contDiffAt_ggF (n := 1) hz).differentiableAt (by norm_num)
    have d1 := hasDerivAt_shift (f := gg) (y := z) (s := 0) (by simpa using hd)
    have d2 : HasDerivAt (fun h : ℝ => gg (shift z (2 * h))) (dx gg z * 2) 0 := by
      have d2' := hasDerivAt_shift (f := gg) (y := z) (s := 2 * 0) (by simpa using hd)
      have := HasDerivAt.comp (h₂ := fun s => gg (shift z s)) 0 d2' ((hasDerivAt_id (0 : ℝ)).const_mul 2)
      simpa [Function.comp_def] using this
    have d3 := (d2.mul_const (gg z)).sqrt (by simpa using pg.ne')
    have d4 := (d1.div d3 (by simpa using (Real.sqrt_pos.2 (mul_pos pg pg)).ne')).sub_const 1
    refine d4.congr_deriv ?_
    simp only [shift_zero, mul_zero, Real.sqrt_mul_self pg.le]
    field_simp
    ring

end EdgeSpace

end

end QOU.TaylorWoodward
