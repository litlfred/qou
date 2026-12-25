import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace
import QOU.Core.AlternationSymmetricVanish

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Differential forms on manifolds: pullback, naturality of `d`, chart compatibility

Mathlib (`Mathlib/Analysis/Calculus/DifferentialForm/Basic.lean`) defines differential forms
`E → E [⋀^Fin n]→L[𝕜] F` and the exterior derivative `extDeriv` only on a normed space; its
TODO lists forms on manifolds as "not defined yet". This file builds the first tranche.

## What is built (all sorry-free, axioms `propext, Classical.choice, Quot.sound`)

* `pullback φ ω`: pullback of a normed-space form along `φ : E → E'`,
  `(φ^* ω) x = (ω (φ x)).compContinuousLinearMap (fderiv 𝕜 φ x)`.
* `sum_symm_vanish`: the combinatorial identity that the second-derivative contribution to
  `d (φ^* ω)` vanishes after alternation when the second derivative is symmetric. It is the
  algebraic `QOU.Core.AlternationSymmetricVanish.sum_symm_vanish` applied to the underlying
  alternating and linear maps.
* `differentiableAt_of_hasFDerivAt_toContinuousMultilinearMap`: an alternating-map-valued
  function is differentiable once its image in continuous multilinear maps is (closed range).
* `differentiableAt_pullback`, `fderiv_pullback_apply_apply`: differentiability of `φ^* ω`
  and an explicit formula for its derivative.
* **`extDeriv_pullback`** (naturality of `d`): for `φ` `ContDiffAt 𝕜 r` with
  `minSmoothness 𝕜 2 ≤ r` and `ω` differentiable at `φ x`,
  `extDeriv (pullback φ ω) x = pullback φ (extDeriv ω) x`.
* `extDeriv_eq_pullback_of_eventuallyEq`: the local (germ) version of naturality.
* `ManifoldForm I M F k := ∀ x : M, TangentSpace I x [⋀^Fin k]→L[𝕜] F` (pointwise forms, no
  regularity) and `ManifoldForm.inChart ω x₀`, its representation in the extended chart at `x₀`.
* `ManifoldForm.inChart_eq_pullback` (boundaryless, `C¹`): on a chart overlap the two local
  representations are related by pullback along the coordinate change.
* `ManifoldForm.extDeriv_inChart_eq_pullback` (boundaryless, `C^r`, `minSmoothness 𝕜 2 ≤ r`):
  the chartwise exterior derivatives are related by the same coordinate-change pullback, i.e.
  `d` computed chart by chart is chart-independent.

* `ManifoldForm.extDeriv ω` (`ManifoldForm I M F k → ManifoldForm I M F (k+1)`): at `x`, `d` of
  the chart-`x` representation at `extChartAt I x x`, transported to `TangentSpace I x` by the
  chart derivative.
* `ManifoldForm.IsSmoothForm ω s`: every chart representation is `C^s` on its chart target.
* **`ManifoldForm.inChart_extDeriv`** (boundaryless, `C^r`, `minSmoothness 𝕜 2 ≤ r`): at any point
  of any chart target where `ω.inChart x₀` is differentiable,
  `(ω.extDeriv).inChart x₀ y = extDeriv (ω.inChart x₀) y`; `inChart_extDeriv_eqOn` is the
  on-the-whole-target version for `C^s` forms, `1 ≤ s`.
* **`ManifoldForm.extDeriv_extDeriv`** (`d ∘ d = 0` on `M`): for a `C^s` form with
  `minSmoothness 𝕜 2 ≤ s` on a boundaryless `C^r` manifold with `minSmoothness 𝕜 2 ≤ r`.
* `IsSmoothForm.extDeriv`: `d` maps `C^s` forms to `C^m` forms when `m + 1 ≤ s`, `1 ≤ s`.
* `AddCommGroup` / `Module 𝕜` on `ManifoldForm`; `extDeriv_smul` (unconditional),
  `extDeriv_add_apply` (pointwise, differentiable charts), `extDeriv_add` (`C^s`, `1 ≤ s`).
* `ManifoldForm.extDeriv_modelSpace`: on `M = E` with model `𝓘(𝕜, E)`, `ManifoldForm.extDeriv`
  is Mathlib's `extDeriv`.

## What is NOT built

* No vector bundle with fibre `TangentSpace I x [⋀^Fin k]→L[𝕜] F`, hence no notion of a
  smooth (`ContMDiff`) section and no bundled `C^r` forms on `M`; smoothness is the chartwise
  predicate `IsSmoothForm` instead.
* `extDeriv_add` needs differentiability of both chart representations; there is no general
  additivity for arbitrary (non-differentiable) pointwise forms, as for Mathlib's `extDeriv`.
* Manifolds with boundary/corners are excluded (`I.Boundaryless`): `pullback` uses `fderiv`,
  not `fderivWithin` on `range I`.
* No pullback of manifold forms along smooth maps `M → N`, no wedge product, no integration,
  no Stokes.

Archimedean step: T3 `sum_symm_vanish`. The remaining 21 statement(s) of this file are one per module in the `ManifoldForms/` chain; import `QOU.Transcendental.MathlibExt.ManifoldForms.ManifoldFormExtDerivModelSpace` for all of them.

-/

open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- If `B` is symmetric, then the alternated "second-derivative" term
`∑ᵢ (-1)ⁱ ∑ⱼ ω₀ (L v₀, …, B (vᵢ) (vⱼ), …)` (with `vᵢ` removed) vanishes. -/
theorem sum_symm_vanish {n : ℕ} (ω₀ : E' [⋀^Fin n]→L[𝕜] F) (L : E →L[𝕜] E')
    (B : E →L[𝕜] E →L[𝕜] E') (hB : ∀ a b, B a b = B b a) (v : Fin (n + 1) → E) :
    ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      ∑ j : Fin n, ω₀ (Function.update (fun k ↦ L (i.removeNth v k)) j
        (B (v i) (i.removeNth v j))) = 0 := by
  -- The identity is algebraic (`QOU.Core.AlternationSymmetricVanish`); it is applied to the
  -- underlying alternating and linear maps, which have the same evaluations.
  exact QOU.Core.AlternationSymmetricVanish.sum_symm_vanish ω₀.toAlternatingMap L.toLinearMap
    (ContinuousLinearMap.coeLM 𝕜 ∘ₗ B.toLinearMap) hB v

private theorem toCML_sub {ι : Type*} [Fintype ι] (f g : E [⋀^ι]→L[𝕜] F) :
    (f - g).toContinuousMultilinearMap = f.toContinuousMultilinearMap - g.toContinuousMultilinearMap :=
  rfl

/-- A function into continuous alternating maps is differentiable as soon as its composition
with the (isometric, closed-range) inclusion into continuous multilinear maps is. -/
theorem differentiableAt_of_hasFDerivAt_toContinuousMultilinearMap
    {X : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X] {ι : Type*} [Fintype ι]
    {g : X → E [⋀^ι]→L[𝕜] F} {M : X →L[𝕜] ContinuousMultilinearMap 𝕜 (fun _ : ι ↦ E) F}
    {x : X} (h : HasFDerivAt (fun y ↦ (g y).toContinuousMultilinearMap) M x) :
    DifferentiableAt 𝕜 g x := by
  obtain ⟨c, hc⟩ := NormedField.exists_one_lt_norm 𝕜
  have hct : Tendsto (fun k : ℕ ↦ ‖c ^ k‖) atTop atTop := by
    simpa [norm_pow] using tendsto_pow_atTop_atTop_of_one_lt hc
  have hmem : ∀ u, M u ∈ Set.range (toContinuousMultilinearMap :
      (E [⋀^ι]→L[𝕜] F) → ContinuousMultilinearMap 𝕜 (fun _ : ι ↦ E) F) := by
    intro u
    refine isClosed_range_toContinuousMultilinearMap.mem_of_tendsto (h.lim u hct) ?_
    exact Eventually.of_forall fun k ↦
      ⟨c ^ k • (g (x + (c ^ k)⁻¹ • u) - g x), by simp [toCML_sub]⟩
  choose M'' hM'' using hmem
  have hadd : ∀ u v, M'' (u + v) = M'' u + M'' v := by
    intro u v; apply toContinuousMultilinearMap_injective; simp [hM'']
  have hsmul : ∀ (a : 𝕜) u, M'' (a • u) = a • M'' u := by
    intro a u; apply toContinuousMultilinearMap_injective; simp [hM'']
  let M' : X →L[𝕜] E [⋀^ι]→L[𝕜] F :=
    LinearMap.mkContinuous ⟨⟨M'', hadd⟩, hsmul⟩ ‖M‖ fun u ↦ by
      change ‖M'' u‖ ≤ ‖M‖ * ‖u‖
      rw [← norm_toContinuousMultilinearMap, hM'']
      exact M.le_opNorm u
  have hM' : ∀ u, (M' u).toContinuousMultilinearMap = M u := hM''
  refine ⟨M', ?_⟩
  rw [hasFDerivAt_iff_isLittleO_nhds_zero] at h ⊢
  refine (h.norm_left.congr_left fun k ↦ ?_).of_norm_left
  rw [← hM', ← norm_toContinuousMultilinearMap, toCML_sub, toCML_sub]

section Manifold

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}

namespace ManifoldForm

theorem mfderivWithin_range_eq [I.Boundaryless] {N : Type*} [TopologicalSpace N]
    [ChartedSpace H N] (g : E → N) (y : E) :
    mfderivWithin 𝓘(𝕜, E) I g (range I) y = mfderiv 𝓘(𝕜, E) I g y := by
  rw [ModelWithCorners.Boundaryless.range_eq_univ, mfderivWithin_univ]

end ManifoldForm

end Manifold

/-- Pullback of a differential form along a map of normed spaces. -/
noncomputable def pullback {n : ℕ} (φ : E → E') (ω : E' → E' [⋀^Fin n]→L[𝕜] F) (x : E) :
    E [⋀^Fin n]→L[𝕜] F :=
  (ω (φ x)).compContinuousLinearMap (fderiv 𝕜 φ x)


end ManifoldForms
    rfl
