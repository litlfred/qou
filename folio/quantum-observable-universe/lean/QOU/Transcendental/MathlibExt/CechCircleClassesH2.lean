/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.CechRealContraction
import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernClassOneIff
import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.IsChernOfOfLift

/-!
# Circle bundles are classified by `Ȟ²(X; ℤ)`

On a paracompact Hausdorff space `X` the connecting map `c₁ : Ȟ¹(X; U(1)) → Ȟ²(X; ℤ)` of the
exponential sequence `ℤ → ℝ → U(1)` is a bijection (`existsUnique_isChernClass`). It is a
homomorphism by `isChernClass_hom`. The reason is that continuous real functions are fine: a
partition of unity makes `Ȟ¹(X; ℝ)` trivial (injectivity) and splits every real 2-cocycle
(surjectivity).

The steps are one per module in `CechCircleClassesH2/`; import `ExistsUniqueIsChernClass` for all.

Archimedean step: T3 nonempty_realContraction

No `sorry`, no axiom, no empirical input.

-- Ref: [leitner2026] lifting-and-descent, thm:qu-to-qou item 2 (bean qou-tx5g)
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- On a paracompact Hausdorff space every open cover contracts `C(-, ℝ)`. -/
theorem nonempty_realContraction (𝒰 : Cover.{0} (⊤ : Opens X)) (h𝒰 : IsOpenCover X 𝒰) :
    Nonempty (Contraction (contPresheaf X (Multiplicative ℝ)) 𝒰.obj) := by
  obtain ⟨r, hr⟩ := PartitionOfUnity.exists_isSubordinate (X := X) isClosed_univ
    (fun i => (𝒰.obj i : Set X)) (fun i => (𝒰.obj i).2) fun x _ => Set.mem_iUnion.2 (h𝒰 x)
  exact ⟨realContraction r hr⟩

end CentralExtension.Cech
