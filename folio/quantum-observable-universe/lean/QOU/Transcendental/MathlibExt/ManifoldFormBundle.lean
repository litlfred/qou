/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.ManifoldForms
import QOU.Transcendental.MathlibExt.ManifoldForms.ManifoldFormExtDerivModelSpace
import MathlibExt.MultilinearBundleCore
import Mathlib.Geometry.Manifold.VectorBundle.SmoothSection
import Mathlib.Geometry.Manifold.VectorBundle.Tangent

set_option autoImplicit false

/-!
# Smooth differential forms on a manifold, as sections of a vector bundle

`QOU.Transcendental.MathlibExt.ManifoldForms` defines a `k`-form on `M` pointwise
(`ManifoldForm I M F k := ∀ x, TangentSpace I x [⋀^Fin k]→L[𝕜] F`) and its smoothness chartwise
(`IsSmoothForm`), and lists "no vector bundle, no `ContMDiff` section" as not built (bean
qou-jvua). This file builds the bundle and the sections.

* `formCore I M F k`: the vector bundle core of covariant `k`-tensors with values in `F`,
  `(tangentBundleCore I M).multilinear F (Fin k)` (`MathlibExt/MultilinearBundleCore.lean`): model
  fibre `ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F`, coordinate change `ω ↦ ω ∘ D(φ_i ∘ φ_j⁻¹)`
  in every slot. On a `C^{n+1}` manifold it is a `C^n` vector bundle
  (`VectorBundleCore.multilinear.isContMDiff` with `tangentBundleCore.isContMDiff`). Its coordinate
  changes preserve alternating maps (`VectorBundleCore.multilinear_coordChange_toContinuousMultilinearMap`),
  so `Λ^k T^*M ⊗ F` is the sub-bundle of alternating fibres.
* `ManifoldForm.toTensor ω`: the section `x ↦ ω x` of that bundle (the alternating map read as a
  multilinear one).
* `ManifoldForm.IsContMDiffForm n ω`: `ω` is `C^n` as a section of the bundle (Mathlib's
  `ContMDiff` into the total space); `ManifoldForm.toSection` turns such a form into a Mathlib
  `ContMDiffSection`.
* **`IsSmoothForm.isContMDiffForm`**: a form whose chart representations are `C^n`
  (`ManifoldForm.IsSmoothForm`, the smoothness `ManifoldForm.extDeriv` is proved for) is a `C^n`
  section, on a boundaryless `C^n` manifold.
* `smoothForms I M F k n`: the `C^n` forms are a `𝕜`-submodule of `ManifoldForm I M F k`; its proofs
  are Mathlib's section arithmetic (`ContMDiffSection` is a module).

Archimedean step: T3 `IsSmoothForm.isContMDiffForm`   chartwise `C^n` forms are `C^n` sections
(geometric step: the tangent-bundle coordinate change is the derivative of the inverse chart).

## What is NOT built

* The converse of `IsSmoothForm.isContMDiffForm` (a `C^n` section has `C^n` chart
  representations): it needs smoothness to descend from multilinear to alternating maps (a closed
  subspace), which Mathlib does not have. So `d` maps `IsSmoothForm` `C^{n+1}` forms to `C^n`
  sections (`IsSmoothForm.extDeriv` then this theorem), but not yet sections to sections.
* The alternating sub-bundle as a bundle in its own right (its model fibre is a closed subspace
  of the multilinear one; Mathlib has no lemma that smoothness descends to a closed subspace).
* Wedge, integration, Stokes on sections; manifolds with boundary are allowed here, but `d` in
  `ManifoldForms` still assumes `I.Boundaryless`.
-/

open Bundle Set
open scoped Manifold

namespace ManifoldForms

variable {𝕜 E : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners 𝕜 E H)
  (M : Type*) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  (F : Type*) [NormedAddCommGroup F] [NormedSpace 𝕜 F] (k : ℕ)

/-- The vector bundle core of covariant `k`-tensors on `M` with values in `F`. -/
noncomputable abbrev formCore :
    VectorBundleCore 𝕜 M (ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F) (atlas H M) :=
  (tangentBundleCore I M).multilinear F (Fin k)

variable {I M F k}

namespace ManifoldForm

/-- The section of the `k`-tensor bundle underlying a manifold `k`-form. -/
def toTensor (ω : ManifoldForm I M F k) (x : M) : (formCore I M F k).Fiber x :=
  (ω x).toContinuousMultilinearMap

/-- `ω` is a `C^n` form: `C^n` as a section of the `k`-tensor bundle. -/
def IsContMDiffForm (n : WithTop ℕ∞) (ω : ManifoldForm I M F k) : Prop :=
  ContMDiff I (I.prod 𝓘(𝕜, ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F)) n
    (fun x ↦ (TotalSpace.mk' (ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F) x (ω.toTensor x) :
      TotalSpace _ (formCore I M F k).Fiber))

/-- A `C^n` form as a Mathlib `ContMDiffSection` of the `k`-tensor bundle. -/
def toSection {n : WithTop ℕ∞} (ω : ManifoldForm I M F k) (hω : ω.IsContMDiffForm n) :
    ContMDiffSection I (ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F) n
      (formCore I M F k).Fiber :=
  ⟨ω.toTensor, hω⟩

/-- **A form with `C^n` chart representations is a `C^n` section** of the `k`-tensor bundle
(boundaryless `C^n` manifold). In the trivialisation at `x₀`, the section is
`y ↦ (ω.inChart x₀) (φ y)` read as a multilinear map, `φ = extChartAt I x₀`: the tangent-bundle
coordinate change `achart x₀ → achart y` at `y` is the derivative of `φ⁻¹` at `φ y`
(`TangentBundle.symmL_trivializationAt`, `TangentBundle.symmL_trivializationAt_eq_core`). -/
theorem IsSmoothForm.isContMDiffForm [I.Boundaryless] {n : WithTop ℕ∞} [IsManifold I n M]
    {ω : ManifoldForm I M F k} (h : ω.IsSmoothForm n) : ω.IsContMDiffForm n := by
  intro x₀
  rw [contMDiffAt_section]
  have hG : ContDiffAt 𝕜 n (fun z ↦ (ω.inChart x₀ z).toContinuousMultilinearMap)
      (extChartAt I x₀ x₀) :=
    ((ContinuousAlternatingMap.toContinuousMultilinearMapLI (𝕜 := 𝕜) (E := E) (F := F)
      (ι := Fin k)).contDiff.comp_contDiffOn (h x₀)).contDiffAt
      ((isOpen_extChartAt_target x₀).mem_nhds (mem_extChartAt_target x₀))
  refine (hG.contMDiffAt.comp x₀ contMDiffAt_extChartAt).congr_of_eventuallyEq ?_
  filter_upwards [extChartAt_source_mem_nhds (I := I) x₀] with y hy
  have hy' : y ∈ (chartAt H x₀).source := by rwa [← extChartAt_source (I := I)]
  have hT : (tangentBundleCore I M).coordChange (achart H x₀) (achart H y) y =
      mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm (extChartAt I x₀ y) := by
    rw [← TangentBundle.symmL_trivializationAt_eq_core hy', TangentBundle.symmL_trivializationAt hy',
      mfderivWithin_range_eq]
  ext v
  simp only [Function.comp_apply, VectorBundleCore.trivializationAt, toTensor, inChart,
    ContinuousAlternatingMap.coe_toContinuousMultilinearMap]
  change ω y (fun t ↦ (tangentBundleCore I M).coordChange (achart H x₀) (achart H y) y (v t)) =
    ω ((extChartAt I x₀).symm (extChartAt I x₀ y))
      ((mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm (extChartAt I x₀ y)) ∘ v)
  rw [hT, (extChartAt I x₀).left_inv hy]
  rfl

end ManifoldForm

variable (I M F k)

/-- The `C^n` `k`-forms on a `C^{n+1}` manifold, as a `𝕜`-submodule of all pointwise forms. -/
noncomputable def smoothForms (n : WithTop ℕ∞) [IsManifold I (n + 1) M] :
    Submodule 𝕜 (ManifoldForm I M F k) :=
  haveI : (tangentBundleCore I M).IsContMDiff I n := tangentBundleCore.isContMDiff
  { carrier := {ω | ω.IsContMDiffForm n}
    zero_mem' := by
      show ManifoldForm.IsContMDiffForm n 0
      exact (0 : ContMDiffSection I (ContinuousMultilinearMap 𝕜 (fun _ : Fin k ↦ E) F) n
        (formCore I M F k).Fiber).contMDiff
    add_mem' := fun {ω η} hω hη ↦ ((ManifoldForm.toSection ω hω) +
      (ManifoldForm.toSection η hη)).contMDiff
    smul_mem' := fun c ω hω ↦ (c • ManifoldForm.toSection ω hω).contMDiff }

end ManifoldForms
