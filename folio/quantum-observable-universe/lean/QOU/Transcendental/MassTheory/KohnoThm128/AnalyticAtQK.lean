import QOU.Transcendental.MassTheory.KohnoThm128

/-!
# `KohnoThm128`, step 2 of 6: `analyticAt_qK`

Split from `QOU.Transcendental.MassTheory.KohnoThm128` so that each module carries one
archimedean step (per-theorem strangler, issue #13939). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 analyticAt_qK
-/

namespace QOU.Mass.KohnoThm128

open Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid

variable {d : ℕ}

lemma analyticAt_qK (x : ℂ) : AnalyticAt ℂ qK x := by
  unfold qK; fun_prop

end QOU.Mass.KohnoThm128
