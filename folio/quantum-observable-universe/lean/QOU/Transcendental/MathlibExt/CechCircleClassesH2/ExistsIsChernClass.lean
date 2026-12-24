/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechCircleClassesH2

/-!
# `CechCircleClassesH2`, step 3 of 4: `exists_isChernClass`

One archimedean step per module. The overview is in the root file, which holds step 1.

Archimedean step: T3 exists_isChernClass
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- Every integer class is a Chern class. -/
theorem exists_isChernClass (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) :
    ∃ z, IsChernClass X z c := by
  induction c using Quot.ind with
  | mk x =>
    obtain ⟨K⟩ := nonempty_realContraction X x.cov x.adm
    obtain ⟨γ, ξ, hξ, h⟩ := Contraction.exists_obstruction_eq (expExtension X) K x.c
    refine ⟨cechH1Class x.cov x.adm γ, ?_⟩
    change IsChernOf X ⟨x.cov, x.adm, γ⟩ _
    refine isChernOf_of_lift X ⟨x.cov, x.adm, γ⟩ x.adm ⟨id, fun _ => 𝟙 _, fun _ => rfl⟩ ξ hξ ?_
    change cechClass x.cov x.adm x.c = cechClass x.cov x.adm _
    exact congrArg _ (twoCocycle_ext' fun i j k T a b d => (h i j k a b d).symm)

end CentralExtension.Cech
