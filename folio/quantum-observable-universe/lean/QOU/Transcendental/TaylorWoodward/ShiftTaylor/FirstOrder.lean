/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShiftTaylor.EventuallyShiftMem

set_option autoImplicit false

/-!
# ShiftTaylor: `first_order`
-/

set_option linter.unusedSectionVars false

namespace MathlibExt

open Topology Filter Set

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- **First-order Taylor expansion in the first coordinate, uniformly near a compact set.** -/
theorem first_order {f : ℝ × P → ℝ} {K U : Set (ℝ × P)} (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U)
    (hf : ∀ y ∈ U, ContDiffAt ℝ 3 f y) :
    ∃ C ≥ 0, ∃ δ > 0, ∀ᶠ y in 𝓝ˢ K, ∀ s : ℝ, |s| < δ → |f (shift y s) - f y - s * dx f y| ≤ C * s ^ 2 := by
  have hs : ∀ y : ℝ × P, ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => shift z.2 z.1) (0, y) := fun y =>
    ContDiff.contDiffAt (by unfold shift; fun_prop)
  have hnear : ∀ y ∈ K, ∀ᶠ z in 𝓝 y, z ∈ U := fun y hy => hU.mem_nhds (hKU hy)
  refine quadratic_bound (Ψ := fun z : ℝ × (ℝ × P) => f (shift z.2 z.1) - f z.2 - z.1 * dx f z.2) hK ?_ ?_ ?_
  · intro y hy
    have f2 : ContDiffAt ℝ 2 f y := (hf y (hKU hy)).of_le (by norm_num)
    have c1 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => f (shift z.2 z.1)) (0, y) :=
      ContDiffAt.comp (g := f) (0, y) (by simpa using f2) (hs y)
    have c2 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => f z.2) (0, y) :=
      ContDiffAt.comp (g := f) (0, y) f2 contDiffAt_snd
    have c3 : ContDiffAt ℝ 2 (dx f) y :=
      ((hf y (hKU hy)).fderiv_right (m := 2) (by norm_num)).clm_apply contDiffAt_const
    have c4 : ContDiffAt ℝ 2 (fun z : ℝ × (ℝ × P) => dx f z.2) (0, y) :=
      ContDiffAt.comp (g := dx f) (0, y) c3 contDiffAt_snd
    exact (c1.sub c2).sub (contDiffAt_fst.mul c4)
  · intro y _; exact .of_forall fun z => by simp
  · intro y hy
    filter_upwards [hnear y hy] with z hz
    have d := hasDerivAt_shift (f := f) (y := z) (s := 0)
      (by simpa using (hf z hz).differentiableAt (by norm_num))
    have := (d.sub_const (f z)).sub ((hasDerivAt_id (0 : ℝ)).mul_const (dx f z))
    simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using this

end MathlibExt
