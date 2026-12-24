/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechCircleClassesH2

/-!
# `CechCircleClassesH2`, step 2 of 4: `cechH1_real_eq_one`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 cechH1_real_eq_one
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- `Ȟ¹(X; ℝ)` is trivial, for the sheaf of continuous real functions. -/
theorem cechH1_real_eq_one (w : CechH1 (contPresheaf X (Multiplicative ℝ)) (IsOpenCover X)) :
    w = 1 := by
  induction w using Quot.ind with
  | mk x =>
    obtain ⟨K⟩ := nonempty_realContraction X x.cov x.adm
    exact (cechH1Class_eq_of_rel x.cov x.adm (K.oneCocycleRel_one x.c)).symm.trans
      (cechH1Class_one_eq x.cov x.adm)

end CentralExtension.Cech
