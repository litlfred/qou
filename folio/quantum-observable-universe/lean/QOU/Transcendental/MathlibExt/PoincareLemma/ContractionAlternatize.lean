import QOU.Transcendental.MathlibExt.PoincareLemma.ContractApply

/-!
# The Poincaré lemma on an open star-shaped set, step 4 of 18: `contraction_alternatize`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contraction_alternatize`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

/-- Contracting an alternatised map: `ι_e (alt f) = f(e) - alt (v ↦ ι_e f(v))`. -/
theorem contraction_alternatize (f : E →L[ℝ] E [⋀^Fin (n + 1)]→L[ℝ] F) (e : E) :
    (alternatizeUncurryFin f).curryLeft e =
      f e - alternatizeUncurryFin ((contract e).comp f) := by
  ext v
  rw [curryLeft_apply_apply, alternatizeUncurryFin_apply, Fin.sum_univ_succ]
  have h (i : Fin (n + 1)) : i.succ.removeNth (Matrix.vecCons e v) =
      (Matrix.vecCons e (i.removeNth v) : Fin (n + 1) → E) := by
    funext j
    refine Fin.cases ?_ (fun j => ?_) j
    · simp [Fin.removeNth, Matrix.vecCons]
    · simp [Fin.removeNth, Matrix.vecCons]
  have h₀ : Fin.tail (Matrix.vecCons e v) = v := rfl
  simp [alternatizeUncurryFin_apply, contract_apply, h, h₀, pow_succ, sub_eq_add_neg]

end MathlibExt.Poincare
