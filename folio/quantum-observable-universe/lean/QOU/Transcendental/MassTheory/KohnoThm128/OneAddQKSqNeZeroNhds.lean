import QOU.Transcendental.MassTheory.KohnoThm128.AnalyticAtQK

/-!
# `KohnoThm128`, step 3 of 6: `one_add_qK_sq_ne_zero_nhds`

Split from `QOU.Transcendental.MassTheory.KohnoThm128` so that each module carries one
archimedean step (per-theorem strangler, issue #13939). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 one_add_qK_sq_ne_zero_nhds
-/

namespace QOU.Mass.KohnoThm128

open Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid

variable {d : ℕ}

lemma one_add_qK_sq_ne_zero_nhds : ∀ᶠ κ in nhds (0 : ℂ), 1 + qK κ ^ 2 ≠ 0 := by
  have hc : ContinuousAt (fun κ => 1 + qK κ ^ 2) 0 :=
    ((analyticAt_qK 0).pow 2 |>.continuousAt).const_add 1
  have h0 : (1 + qK 0 ^ 2) ≠ 0 := by rw [qK_zero]; norm_num
  exact hc.eventually_ne h0

end QOU.Mass.KohnoThm128
