import QOU.Transcendental.MathlibExt.QAlien.Joint
import MathlibExt.QAlien.Diagonal


/-!
# The operators `t^μ` and conjugation by them: `blk_low`

A step of `Twist`.

Archimedean step: T1 blk_low
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

namespace Slopes

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E''] [NormedSpace ℂ E'']

/-- The operator `t^μ` on the part of slope `μ`. -/
noncomputable abbrev w (σ : Slopes ℂ E) (t : ℂ) : E →L[ℂ] E := σ.dg fun μ => t ^ μ

/-- The block of `X` from slope `ν` to slope `μ`, times `t^(ν - μ)`. -/
noncomputable def low (σ : Slopes ℂ E) (τ : Slopes ℂ E') (t : ℂ) (X : E →L[ℂ] E') : E →L[ℂ] E' :=
  ∑ μ ∈ τ.s, ∑ ν ∈ σ.s, t ^ (ν - μ).toNat • (τ.P μ).comp (X.comp (σ.P ν))

end Slopes

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Finset

namespace Slopes

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E''] [NormedSpace ℂ E'']

variable (σ : Slopes ℂ E) (τ : Slopes ℂ E') (ρ : Slopes ℂ E'')

/-- The blocks of `low t X`. -/
theorem blk_low (t : ℂ) (X : E →L[ℂ] E') (μ ν : ℤ) (x : E) :
    τ.P μ (low σ τ t X (σ.P ν x)) = t ^ (ν - μ).toNat • τ.P μ (X (σ.P ν x)) := by
  simp only [low, ContinuousLinearMap.sum_apply, map_sum, ContinuousLinearMap.comp_apply, P_apply,
    ContinuousLinearMap.smul_apply, map_smul]
  by_cases hμ : μ ∈ τ.s
  · rw [sum_eq_single_of_mem μ hμ fun κ _ hκ => sum_eq_zero fun i _ => by
      rw [if_neg hκ.symm, smul_zero]]
    by_cases hν : ν ∈ σ.s
    · rw [sum_eq_single_of_mem ν hν fun κ _ hκ => by
        rw [if_neg hκ, map_zero, map_zero, if_pos rfl, smul_zero], if_pos rfl, if_pos rfl]
    · rw [σ.P_eq_zero hν, ContinuousLinearMap.zero_apply, map_zero, map_zero, smul_zero]
      refine sum_eq_zero fun i hi => ?_
      rw [if_neg (show ¬ i = ν from fun h => hν (h ▸ hi)), map_zero, map_zero, if_pos rfl,
        smul_zero]
  · rw [τ.P_eq_zero hμ]
    simp

end Slopes

end MathlibExt.QAlien
