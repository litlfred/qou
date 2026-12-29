/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.BoundedNear

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `outer_bound`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

/-- the outer coefficients of the normalised recurrence are `1 + O(h²)` -/
theorem outer_bound (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U)
    (hg : ∀ y ∈ U, ContDiffAt ℝ 2 g y) (hp : ∀ y ∈ U, 0 < g y) : ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ h : ℝ, |h| < δ →
    |g (shift y h) / √(g (shift y (2 * h)) * g y) - 1| ≤ C * h ^ 2 := by
  have nearLabels : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, z ∈ U := fun y hy => hU.mem_nhds (hKU hy)
  refine quadratic_bound (Ψ := fun z : ℝ × (ℝ × P) => g (shift z.2 z.1) / √(g (shift z.2 (2 * z.1)) * g z.2) - 1)
    hK ?_ ?_ ?_
  · intro y hy
    have hg := hg y (hKU hy)
    have pg := hp y (hKU hy)
    have s1 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => shift z.2 z.1) (0, y) := ContDiff.contDiffAt (by unfold shift; fun_prop)
    have s2 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => shift z.2 (2 * z.1)) (0, y) :=
      (ContDiff.comp (g := fun z : ℝ × (ℝ × _) => shift z.2 z.1) (by unfold shift; fun_prop) ((contDiff_const.mul contDiff_fst).prodMk contDiff_snd)).contDiffAt
    have c1 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => g (shift z.2 z.1)) (0, y) :=
      ContDiffAt.comp (g := g) (0, y) (by simpa using hg) s1
    have c2 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => g (shift z.2 (2 * z.1))) (0, y) :=
      ContDiffAt.comp (g := g) (0, y) (by simpa using hg) s2
    have c3 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => g z.2) (0, y) :=
      ContDiffAt.comp (g := g) (0, y) hg contDiffAt_snd
    have p : g (shift y (2 * 0)) * g y ≠ 0 := by rw [mul_zero, shift_zero]; exact (mul_pos pg pg).ne'
    refine (c1.div ((c2.mul c3).sqrt p) ?_).sub contDiffAt_const
    exact (Real.sqrt_pos.2 (by rw [mul_zero, shift_zero]; exact mul_pos pg pg)).ne'
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    have pg := hp z hz
    simp [Real.sqrt_mul_self pg.le, pg.ne']
  · intro y hy
    filter_upwards [nearLabels y hy] with z hz
    have pg := hp z hz
    have hd : DifferentiableAt ℝ g z := (hg z hz).differentiableAt (by norm_num)
    have d1 := hasDerivAt_shift (f := g) (y := z) (s := 0) (by simpa using hd)
    have d2 : HasDerivAt (fun h : ℝ => g (shift z (2 * h))) (dx g z * 2) 0 := by
      have d2' := hasDerivAt_shift (f := g) (y := z) (s := 2 * 0) (by simpa using hd)
      have := HasDerivAt.comp (h₂ := fun s => g (shift z s)) 0 d2' ((hasDerivAt_id (0 : ℝ)).const_mul 2)
      first | exact this | simpa [Function.comp_def] using this | (convert this using 2 <;> simp [Function.comp_def])
    have d3 := (d2.mul_const (g z)).sqrt (by simpa using pg.ne')
    have d4 := (d1.div d3 (by simpa using (Real.sqrt_pos.2 (mul_pos pg pg)).ne')).sub_const 1
    refine d4.congr_deriv ?_
    simp only [shift_zero, mul_zero, Real.sqrt_mul_self pg.le]
    field_simp
    ring

end

end MathlibExt.SlowOscillation
