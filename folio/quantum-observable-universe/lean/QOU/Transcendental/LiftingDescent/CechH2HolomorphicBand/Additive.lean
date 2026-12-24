import Mathlib.Geometry.Manifold.PartitionOfUnity
import MathlibExt.CechGermBand
import MathlibExt.ManifoldRestrictScalars
import QOU.Transcendental.LiftingDescent.CechH2SmoothBand
import QOU.Transcendental.MathlibExt.Dbar.ChartCorrection

/-!
# Every additive holomorphic 2-cochain on a curve has a primitive on a shrunk cover

Let `U` be an open cover of a complex curve by sets inside charts, no four distinct members of which
meet, and `V` a cover with each `Vᵢ` in a compact subset of `Uᵢ`. The alternating 2-cochain of any
family of holomorphic functions on the triple intersections of `U` is the coboundary of a
holomorphic 1-cochain on `V`: a partition of unity gives a smooth primitive, and
`exists_holomorphic_correction` makes it holomorphic. This is `H²(𝒪) = 0` in Čech form.

Archimedean step: T3 exists_holomorphic_primitive

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech NerveNormalize
open MathlibExt MathlibExt.Dbar
open scoped Manifold ContDiff

namespace QOU.Transcendental.LiftingDescent.CechBand

variable {M : Type} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- Functions `M → ℂ` holomorphic at a point. -/
def holomorphicGerm : GermClass M ℂ where
  At f x := ContMDiffAt 𝓘(ℂ) 𝓘(ℂ) ω f x
  congr hf h := hf.congr_of_eventuallyEq h.symm
  zero _ := contMDiffAt_const
  add hf hg := hf.add hg
  neg hf := hf.neg

/-- **`H²(𝒪) = 0` in Čech form.** -/
theorem exists_holomorphic_primitive [IsManifold 𝓘(ℂ) ω M] [T2Space M] [SigmaCompactSpace M]
    {J : Type} [LinearOrder J] {U V : J → Opens M} (hU : ∀ x, ∃ i, x ∈ U i)
    (hchart : ∀ i, ∃ e ∈ atlas ℂ M, (U i : Set M) ⊆ e.source)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    (hV : ∀ i, ∃ K, IsCompact K ∧ (V i : Set M) ⊆ K ∧ K ⊆ U i) (l : J → J → J → M → ℂ)
    (hl : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → holomorphicGerm.At (l i j k) x) :
    ∃ a : J → J → M → ℂ, (∀ i j x, x ∈ V i → x ∈ V j → holomorphicGerm.At (a i j) x) ∧
      ∀ i j k x, x ∈ V i → x ∈ V j → x ∈ V k →
        cob (fun b c => a b c x) i j k = altExtend (fun b c d => l b c d x) i j k := by
  haveI : IsManifold 𝓘(ℝ, ℂ) ω M := isManifold_restrictScalars ℝ ℂ ℂ M
  haveI : IsManifold 𝓘(ℝ, ℂ) ∞ M := IsManifold.of_le (n := ω) (by simp)
  choose e he hUe using hchart
  choose K hK hVK hKU using hV
  obtain ⟨ρ, hρ⟩ := SmoothPartitionOfUnity.exists_isSubordinate 𝓘(ℝ, ℂ) isClosed_univ
    (fun i => (U i : Set M)) (fun i => (U i).isOpen) fun x _ => Set.mem_iUnion.mpr (hU x)
  have hρs : ∀ m x, ContMDiffAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) ∞ (fun y => (ρ m y : ℂ)) x := fun m x =>
    (Complex.ofRealCLM.contDiff.contDiffAt.contMDiffAt).comp x (ρ m).contMDiff.contMDiffAt
  have hs : ∀ i j x, x ∈ U i → x ∈ U j →
      (smoothGerm 𝓘(ℝ, ℂ) ⊤).At (average ρ.toPartitionOfUnity l i j) x := fun i j x hi hj =>
    (smoothGerm 𝓘(ℝ, ℂ) ⊤).average ρ.toPartitionOfUnity hρ
      (fun m L x hL => ((ρ m).contMDiff.contMDiffAt).smul hL)
      (fun a b d ha hb hd => (contMDiffAt_restrictScalars ℝ (hl a b d x ha hb hd)).of_le (by simp)) hi hj
  have hcob : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k → _ := fun i j k x hi hj hk =>
    cob_average ρ.toPartitionOfUnity hρ h4 l hi hj hk
  obtain ⟨u, hu⟩ := exists_holomorphic_correction (fun i => (U i).isOpen) e he hUe hK hKU
    ρ.toPartitionOfUnity hρ (fun m x => (hρs m x).of_le (by exact_mod_cast le_top)) hs
    (fun i j k x hi hj hk => by
      refine (holomorphicGerm.altExtend (fun a b d => hl a b d x) hi hj hk).congr_of_eventuallyEq ?_
      filter_upwards [(U i).isOpen.mem_nhds hi, (U j).isOpen.mem_nhds hj,
        (U k).isOpen.mem_nhds hk] with y hyi hyj hyk using hcob i j k y hyi hyj hyk)
  refine ⟨fun i j y => average ρ.toPartitionOfUnity l i j y + u i y - u j y,
    fun i j x hi hj => hu i j x (interior_maximal (hVK i) (V i).isOpen hi)
      (interior_maximal (hVK j) (V j).isOpen hj), fun i j k x hi hj hk => ?_⟩
  rw [← hcob i j k x (hKU i (hVK i hi)) (hKU j (hVK j hj)) (hKU k (hVK k hk))]
  simp only [cob]
  ring

end QOU.Transcendental.LiftingDescent.CechBand
