/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.SectorDecomp
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `continuous_ψ`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `continuous_ψ`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

/-- The fan face over sector `k`: the centre and the two boundary vertices `k`, `k + 1`. -/
def face (hm : 0 < m) (k : Fin m) : Finset (Option (Fin m)) :=
  {none, some k, some (succ hm k)}

/-- The fan: the `m` faces round the centre. -/
def faces (hm : 0 < m) : Finset (Finset (Option (Fin m))) :=
  Finset.univ.image (face m hm)

/-- The fan coordinates of a point of the plane: weight `1 - ‖z‖` on the centre and
`‖z‖ ·` (tent weight) on each boundary vertex. -/
noncomputable def ψ (z : ℂ) : Option (Fin m) → ℝ := fun o =>
  Option.elim o (1 - ‖z‖) (fun v => ‖z‖ * wt v (Complex.arg z : Real.Angle))

variable {m}

theorem continuous_ψ : Continuous (ψ m) := by
  refine continuous_pi fun o => ?_
  cases o with
  | none => exact continuous_const.sub continuous_norm
  | some v =>
    show Continuous fun z : ℂ => ‖z‖ * wt v (Complex.arg z : Real.Angle)
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z = 0
    · subst hz
      rw [ContinuousAt, norm_zero, zero_mul]
      refine squeeze_zero_norm' (Filter.Eventually.of_forall fun w => ?_) tendsto_norm_zero
      rw [Real.norm_eq_abs, abs_mul, abs_norm, abs_of_nonneg (wt_nonneg v _)]
      have hm : 0 < m := Fin.pos v
      exact mul_le_of_le_one_right (norm_nonneg _) (wt_le_one hm v _)
    · exact continuous_norm.continuousAt.mul
        ((continuous_wt v).continuousAt.comp (Complex.continuousAt_arg_coe_angle hz))

end Fan

end MathlibExt.Rado
