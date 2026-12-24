import QOU.Transcendental.MassTheory.KohnoThm128.OneAddQKSqNeZeroNhds

/-!
# `KohnoThm128`, step 4 of 6: `analyticAt_U2`

Split from `QOU.Transcendental.MassTheory.KohnoThm128` so that each module carries one
archimedean step (per-theorem strangler, issue #13939). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 analyticAt_U2
-/

namespace QOU.Mass.KohnoThm128

open Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid

variable {d : ℕ}

lemma analyticAt_U2 {κ : ℂ} (hκ : 1 + qK κ ^ 2 ≠ 0) : AnalyticAt ℂ (U2 d) κ := by
  have hq := analyticAt_qK κ
  have hT : AnalyticAt ℂ (fun κ => Tsite (d := d) 1 0 (qK κ)) κ := by
    simp_rw [Tsite_lin]
    exact ((analyticAt_const.add (hq.smul analyticAt_const)).add
      ((analyticAt_const.sub (hq.pow 2)).smul analyticAt_const))
  have hinv : AnalyticAt ℂ (fun κ => (1 + qK κ ^ 2)⁻¹) κ :=
    (analyticAt_const.add (hq.pow 2)).inv hκ
  have hP' : AnalyticAt ℂ (fun κ => invol (qK κ) (Tsite (d := d) 1 0 (qK κ))) κ := by
    unfold invol
    -- `invol` is stated over any `ℂ`-algebra (`QOU.Core.KohnoThm128Algebra`); the analytic
    -- lemmas use the normed structure, whose operations agree with it by definition.
    have h2 := ((analyticAt_const (v := (2 : ℂ))).smul hT).sub
      (((analyticAt_const (v := (1 : ℂ))).sub (hq.pow 2)).smul
        (analyticAt_const (v := (1 : MatN d 1))))
    convert hinv.smul h2 using 1
  exact analyticAt_const.add (hP'.mul analyticAt_const)

end QOU.Mass.KohnoThm128
