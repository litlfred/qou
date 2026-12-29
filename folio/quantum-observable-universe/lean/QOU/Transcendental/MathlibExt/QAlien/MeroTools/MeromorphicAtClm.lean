import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.Complex.Basic
import MathlibExt.QAlien.UnipotentLog


/-!
# Meromorphic functions with values in an algebra: `meromorphicAt_clm`

A step of `MeroTools`.

Archimedean step: T1 meromorphicAt_clm
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {B : Type*} [NormedRing B]
  [NormedAlgebra ℂ B]

/-- A linear map preserves meromorphic functions. -/
theorem meromorphicAt_clm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] (L : E →L[ℂ] F)
    {f : ℂ → E} {c : ℂ} (hf : MeromorphicAt f c) :
    MeromorphicAt (fun z => L (f z)) c := by
  obtain ⟨n, hn⟩ := hf
  exact ⟨n, ((L.analyticAt _).comp hn).congr (.of_forall fun z => L.map_smul _ _)⟩

end MathlibExt.QAlien
