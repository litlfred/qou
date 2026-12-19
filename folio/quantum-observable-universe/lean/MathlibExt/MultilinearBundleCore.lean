import Mathlib.Analysis.Calculus.ContDiff.CPolynomial
import Mathlib.Analysis.Normed.Module.Alternating.Basic
import Mathlib.Geometry.Manifold.VectorBundle.Basic

set_option autoImplicit false

/-!
# The bundle of continuous multilinear maps on the fibres of a vector bundle core

Given a vector bundle core `Z` over `B` with model fibre `E` (coordinate changes
`Z.coordChange i j x : E →L[𝕜] E`), a normed space `G` and a finite index type `k`,
`Z.multilinear G k` is the vector bundle core with model fibre
`ContinuousMultilinearMap 𝕜 (fun _ : k ↦ E) G` and coordinate changes `ω ↦ ω ∘ Z.coordChange j i x`
in every slot (the contravariant tensor power `(E^*)^{⊗ k} ⊗ G` of the bundle). It is `C^n`
whenever `Z` is (`VectorBundleCore.multilinear.isContMDiff`): the coordinate change of the new
bundle is the continuous multilinear map `ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear`
evaluated on the diagonal, hence `C^∞` in the old one (`contDiff_compContinuousLinearMapL_diag`).

The coordinate changes carry alternating maps to alternating maps
(`multilinear_coordChange_toContinuousMultilinearMap`), so the alternating maps form a sub-bundle;
a differential `k`-form on a manifold is a section of `(tangentBundleCore I M).multilinear F (Fin k)`
that is alternating in every fibre (`QOU.Transcendental.MathlibExt.ManifoldFormBundle`).

Why the multilinear bundle and not the alternating one directly: the smoothness of
`g ↦ (ω ↦ ω ∘ g)` on continuous *multilinear* maps is a continuous multilinear map on the diagonal,
which Mathlib proves smooth; on continuous *alternating* maps the same map takes values in a closed
subspace, and Mathlib (pin `f897ebc`) has no lemma that smoothness descends to a closed subspace.

TODO upstream: `Mathlib.Geometry.Manifold.VectorBundle` — tensor bundles of a vector bundle core
(bean qou-jvua).

No `sorry`, no axiom.
-/

open Set
open scoped Manifold

namespace VectorBundleCore

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (G : Type*) [NormedAddCommGroup G] [NormedSpace 𝕜 G]
  (k : Type*) [Fintype k]

/-- `g ↦ (ω ↦ ω ∘ g)` on continuous multilinear maps is `C^∞`: it is a continuous multilinear map
evaluated on the diagonal. -/
theorem contDiff_compContinuousLinearMapL_diag {n : WithTop ℕ∞} :
    ContDiff 𝕜 n (fun g : E →L[𝕜] E ↦
      ContinuousMultilinearMap.compContinuousLinearMapL (G := G) (fun _ : k ↦ g)) := by
  have h := (ContinuousMultilinearMap.contDiff (n := n) (𝕜 := 𝕜) (E := fun _ : k ↦ E →L[𝕜] E)
    (F := ContinuousMultilinearMap 𝕜 (fun _ : k ↦ E) G →L[𝕜]
      ContinuousMultilinearMap 𝕜 (fun _ : k ↦ E) G)
    (ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear 𝕜
      (fun _ : k ↦ E) (fun _ : k ↦ E) G)).comp
    (contDiff_pi.2 fun _ : k ↦ (contDiff_id : ContDiff 𝕜 n (id : (E →L[𝕜] E) → _)))
  exact h

variable {B : Type*} [TopologicalSpace B] {ι : Type*} (Z : VectorBundleCore 𝕜 B E ι)

/-- The vector bundle core of continuous multilinear maps `E^k → G` on the fibres of `Z`. -/
noncomputable def multilinear :
    VectorBundleCore 𝕜 B (ContinuousMultilinearMap 𝕜 (fun _ : k ↦ E) G) ι where
  baseSet := Z.baseSet
  isOpen_baseSet := Z.isOpen_baseSet
  indexAt := Z.indexAt
  mem_baseSet_at := Z.mem_baseSet_at
  coordChange i j x :=
    ContinuousMultilinearMap.compContinuousLinearMapL (fun _ : k ↦ Z.coordChange j i x)
  coordChange_self i x hx ω := by
    ext v
    simp only [ContinuousMultilinearMap.compContinuousLinearMapL_apply,
      ContinuousMultilinearMap.compContinuousLinearMap_apply, Z.coordChange_self i x hx]
  continuousOn_coordChange i j :=
    (contDiff_compContinuousLinearMapL_diag G k (n := 0)).continuous.comp_continuousOn
      ((Z.continuousOn_coordChange j i).mono (inter_comm _ _).subset)
  coordChange_comp i j l x hx ω := by
    ext v
    simp only [ContinuousMultilinearMap.compContinuousLinearMapL_apply,
      ContinuousMultilinearMap.compContinuousLinearMap_apply]
    congr 1
    funext t
    exact Z.coordChange_comp l j i x ⟨⟨hx.2, hx.1.2⟩, hx.1.1⟩ (v t)

@[simp] theorem multilinear_coordChange_apply (i j : ι) (x : B)
    (ω : ContinuousMultilinearMap 𝕜 (fun _ : k ↦ E) G) (v : k → E) :
    (Z.multilinear G k).coordChange i j x ω v = ω (fun t ↦ Z.coordChange j i x (v t)) :=
  rfl

/-- The coordinate changes of `Z.multilinear G k` carry alternating maps to alternating maps. -/
theorem multilinear_coordChange_toContinuousMultilinearMap (i j : ι) (x : B)
    (a : E [⋀^k]→L[𝕜] G) :
    (Z.multilinear G k).coordChange i j x a.toContinuousMultilinearMap =
      (a.compContinuousLinearMap (Z.coordChange j i x)).toContinuousMultilinearMap :=
  rfl

variable {EB : Type*} [NormedAddCommGroup EB] [NormedSpace 𝕜 EB] {HB : Type*}
  [TopologicalSpace HB] (IB : ModelWithCorners 𝕜 EB HB) [ChartedSpace HB B]

/-- If `Z` is a `C^n` vector bundle core, so is `Z.multilinear G k`. -/
instance multilinear.isContMDiff {n : WithTop ℕ∞} [Z.IsContMDiff IB n] :
    (Z.multilinear G k).IsContMDiff IB n where
  contMDiffOn_coordChange i j :=
    (contDiff_compContinuousLinearMapL_diag G k).contMDiff.comp_contMDiffOn
      ((Z.contMDiffOn_coordChange IB j i).mono (inter_comm _ _).subset)

end VectorBundleCore
