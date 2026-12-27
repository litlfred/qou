import QOU.Transcendental.MathlibExt.QAlien.RamisSauloyAlien.IsGenericNonResonant

/-!
# The `q`-alien derivations of Ramis and Sauloy: `isSummation_one`

A step of `RamisSauloyAlien`.

Archimedean step: T1 isSummation_one
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

/-- For a pure module the constant `1` is a summation. -/
theorem isSummation_one {A : QModule} (q c : ℂ) (hU : ∀ z, A.U z = 0) :
    A.IsSummation q c fun _ => 1 := by
  refine ⟨fun z => by rw [sub_self]; exact Up.zero _, fun μ ν hμν => ?_, fun z _ _ => ?_⟩
  · have h1 : (fun _ : ℂ => (A.σ.P μ).comp ((1 : A.E →L[ℂ] A.E).comp (A.σ.P ν))) = fun _ => 0 := by
      funext z
      ext x
      simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.one_apply]
      rw [P_apply, if_neg hμν.ne]; rfl
    rw [h1]
    refine ⟨fun z _ => MeromorphicAt.const _ _, fun z _ _ => analyticAt_const, fun n => ?_⟩
    rw [show meromorphicOrderAt (fun _ : ℂ => (0 : A.E →L[ℂ] A.E)) _ = ⊤ from
      meromorphicOrderAt_eq_top_iff.2 (.of_forall fun _ => rfl)]
    exact le_top
  · rw [mat, hU, add_zero, one_mul, mul_one]

end QModule

end MathlibExt.QAlien
