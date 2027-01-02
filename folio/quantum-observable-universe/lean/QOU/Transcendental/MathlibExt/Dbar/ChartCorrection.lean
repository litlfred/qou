import MathlibExt.ManifoldRestrictScalars
import Mathlib.Topology.PartitionOfUnity
import QOU.Transcendental.MathlibExt.Dbar.AddSub
import QOU.Transcendental.MathlibExt.Dbar.Analytic
import QOU.Transcendental.MathlibExt.Dbar.ChangeOfChart
import QOU.Transcendental.MathlibExt.Dbar.RightSide

/-!
# A smooth cochain with holomorphic coboundary becomes holomorphic after shrinking the cover

Let `M` be a complex curve with an open cover `U`, each `Uᵢ` inside a chart, and let `sᵢⱼ` be smooth
functions on `Uᵢ ∩ Uⱼ` such that `sᵢⱼ + sⱼₖ - sᵢₖ` is holomorphic on `Uᵢ ∩ Uⱼ ∩ Uₖ`. For compact sets
`Kᵢ ⊆ Uᵢ` there are functions `uᵢ` such that `sᵢⱼ + uᵢ - uⱼ` is holomorphic on the interior of
`Kᵢ ∩ Kⱼ`. This is the vanishing of `H²` of the sheaf of holomorphic functions, in Čech form.

**Why.** The forms `∂̄sᵢⱼ` are a cocycle, so `tᵢ = Σₘ ρₘ ∂̄sₘᵢ` for a partition of unity `ρ` satisfies
`tⱼ - tᵢ = ∂̄sᵢⱼ`. On `Kᵢ` the equation `∂̄uᵢ = tᵢ` has a solution, and `∂̄(sᵢⱼ + uᵢ - uⱼ) = 0`.

Archimedean step: T3 exists_holomorphic_correction

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set Filter Topology MathlibExt
open scoped Manifold ContDiff

namespace MathlibExt.Dbar

variable {M I : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- **`H²` of the holomorphic functions, in Čech form.** A smooth 1-cochain with holomorphic
coboundary becomes holomorphic on compact subsets of the cover after subtracting the coboundary of
a 0-cochain. -/
theorem exists_holomorphic_correction [IsManifold 𝓘(ℂ) ω M] {U : I → Set M}
    (hU : ∀ i, IsOpen (U i)) (e : I → OpenPartialHomeomorph M ℂ) (he : ∀ i, e i ∈ atlas ℂ M)
    (hUe : ∀ i, U i ⊆ (e i).source) {K : I → Set M} (hK : ∀ i, IsCompact (K i))
    (hKU : ∀ i, K i ⊆ U i) (ρ : PartitionOfUnity I M) (hρ : ρ.IsSubordinate U)
    (hρs : ∀ m x, ContMDiffAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) 1 (fun y => (ρ m y : ℂ)) x)
    {s : I → I → M → ℂ}
    (hs : ∀ i j x, x ∈ U i → x ∈ U j → ContMDiffAt 𝓘(ℝ, ℂ) 𝓘(ℝ, ℂ) ∞ (s i j) x)
    (hhol : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k →
      ContMDiffAt 𝓘(ℂ) 𝓘(ℂ) ω (fun y => s i j y + s j k y - s i k y) x) :
    ∃ u : I → M → ℂ, ∀ i j x, x ∈ interior (K i) → x ∈ interior (K j) →
      ContMDiffAt 𝓘(ℂ) 𝓘(ℂ) ω (fun y => s i j y + u i y - u j y) x := by
  haveI : IsManifold 𝓘(ℝ, ℂ) ω M := isManifold_restrictScalars ℝ ℂ ℂ M
  haveI : IsManifold 𝓘(ℝ, ℂ) ∞ M := IsManifold.of_le (n := ω) (by simp)
  haveI : IsManifold 𝓘(ℝ, ℂ) 1 M := IsManifold.of_le (n := ω) (by simp)
  -- everything read in charts
  have hsc : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k →
      ContDiffAt ℝ ∞ (fun z => s i j ((e k).symm z)) (e k x) := fun i j k x hi hj hk =>
    (contMDiffAt_iff_chart (he k) (hUe k hk)).1 (hs i j x hi hj)
  have hdc : ∀ i j k l x, x ∈ U i → x ∈ U j → x ∈ U k → x ∈ U l →
      dbarIn (e l) (s i j) x + dbarIn (e l) (s j k) x = dbarIn (e l) (s i k) x := by
    intro i j k l x hi hj hk hl
    have h1 := (contMDiffAt_iff_chart (he l) (hUe l hl)).1 (hhol i j k x hi hj hk)
    have h2 := (analyticAt_iff_dbar_eq_zero.1 h1.analyticAt).self_of_nhds.2
    rw [dbar_add_sub ((hsc i j l x hi hj hl).differentiableAt (by simp))
      ((hsc j k l x hj hk hl).differentiableAt (by simp))
      ((hsc i k l x hi hk hl).differentiableAt (by simp))] at h2
    exact sub_eq_zero.1 h2
  let t : I → M → ℂ := fun i x => ∑ᶠ m, (ρ m x : ℂ) * dbarIn (e i) (s m i) x
  have ht : ∀ i, ∀ x ∈ U i, ContDiffAt ℝ 1 (fun z => t i ((e i).symm z)) (e i x) := fun i =>
    contDiffAt_rightSide (hUe i) ρ hρ
      (fun m x hx => (contMDiffAt_iff_chart (he i) (hUe i hx)).1 (hρs m x))
      fun m x hm hi => (hsc m i i x hm hi hi).of_le (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
  have hsum : ∀ i j x, x ∈ U i → x ∈ U j → ∀ k, x ∈ U k →
      (∑ᶠ m, (ρ m x : ℂ) * dbarIn (e k) (s m j) x) -
        ∑ᶠ m, (ρ m x : ℂ) * dbarIn (e k) (s m i) x = dbarIn (e k) (s i j) x := by
    intro i j x hi hj k hk
    have hfin : (Function.support fun m => ρ m x).Finite := ρ.locallyFinite.point_finite x
    have hf : ∀ c : I → ℂ, (Function.support fun m => (ρ m x : ℂ) * c m).Finite := fun c =>
      hfin.subset fun m hm h => hm (by simp [show ρ m x = 0 from h])
    rw [← finsum_sub_distrib (hf _) (hf _)]
    have h1 : ∀ m, (ρ m x : ℂ) * dbarIn (e k) (s m j) x - (ρ m x : ℂ) * dbarIn (e k) (s m i) x =
        (ρ m x : ℂ) * dbarIn (e k) (s i j) x := fun m => by
      by_cases hm : x ∈ tsupport (ρ m)
      · rw [← hdc m i j k x (hρ m hm) hi hj hk]; ring
      · simp [image_eq_zero_of_notMem_tsupport hm]
    rw [finsum_congr h1, ← finsum_mul]
    have h2 : (∑ᶠ m, (ρ m x : ℂ)) = 1 := by
      have := ρ.sum_eq_one (mem_univ x)
      have h3 := (Complex.ofRealHom : ℝ →+* ℂ).toAddMonoidHom.map_finsum hfin
      simp only [RingHom.toAddMonoidHom_eq_coe, AddMonoidHom.coe_coe, Complex.ofRealHom_eq_coe,
        this, Complex.ofReal_one] at h3
      exact h3.symm
    rw [h2, one_mul]
  choose u hu hut using fun i => exists_dbarIn_eq (e i) (hK i) (hU i) (hKU i) (hUe i) (ht i)
  refine ⟨u, fun i j x hi hj => ?_⟩
  have hiU : x ∈ U i := hKU i (interior_subset hi)
  rw [contMDiffAt_iff_chart (he i) (hUe i hiU)]
  refine AnalyticAt.contDiffAt (analyticAt_iff_dbar_eq_zero.2 ?_)
  have hcont : ContinuousAt (e i).symm (e i x) :=
    (e i).continuousAt_symm ((e i).map_source (hUe i hiU))
  have hinv : (e i).symm (e i x) = x := (e i).left_inv (hUe i hiU)
  have hnhds : interior (K i) ∩ interior (K j) ∈ 𝓝 ((e i).symm (e i x)) := by
    rw [hinv]; exact (isOpen_interior.inter isOpen_interior).mem_nhds ⟨hi, hj⟩
  filter_upwards [hcont.preimage_mem_nhds hnhds,
    (e i).open_target.mem_nhds ((e i).map_source (hUe i hiU))] with z hz hzt
  obtain ⟨y, hy⟩ : ∃ y, y = (e i).symm z := ⟨_, rfl⟩
  have hzy : z = e i y := by rw [hy, (e i).right_inv hzt]
  subst hzy
  replace hz : y ∈ interior (K i) ∩ interior (K j) := by
    have : (e i).symm (e i y) ∈ interior (K i) ∩ interior (K j) := hz
    rwa [← hy] at this
  have hyKi := interior_subset hz.1
  have hyKj := interior_subset hz.2
  have hyi := hKU i hyKi
  have hyj := hKU j hyKj
  obtain ⟨a, ha⟩ := exists_dbarIn_eq_mul (he j) (he i) (hUe j hyj) (hUe i hyi)
  have h1 : DifferentiableAt ℝ (fun z => s i j ((e i).symm z)) (e i y) :=
    (hsc i j i y hyi hyj hyi).differentiableAt (by simp)
  have h2 : DifferentiableAt ℝ (fun z => u i ((e i).symm z)) (e i y) :=
    (hu i y (hUe i hyi)).differentiableAt one_ne_zero
  have h3 : DifferentiableAt ℝ (fun z => u j ((e i).symm z)) (e i y) :=
    ((contMDiffAt_iff_chart (n := 1) (he i) (hUe i hyi)).1
      ((contMDiffAt_iff_chart (n := 1) (he j) (hUe j hyj)).2
        (hu j y (hUe j hyj)))).differentiableAt one_ne_zero
  refine ⟨(h1.add h2).sub h3, ?_⟩
  have h4 : dbarIn (e i) (u j) y = ∑ᶠ m, (ρ m y : ℂ) * dbarIn (e i) (s m j) y := by
    rw [ha _ ((hu j y (hUe j hyj)).differentiableAt one_ne_zero), hut j y hyKj, mul_finsum]
    refine finsum_congr fun m => ?_
    by_cases hm : y ∈ tsupport (ρ m)
    · rw [ha _ ((hsc m j j y (hρ m hm) hyj hyj).differentiableAt (by simp))]; ring
    · simp [image_eq_zero_of_notMem_tsupport hm]
  rw [dbar_add_sub h1 h2 h3]
  change dbarIn (e i) (s i j) y + dbarIn (e i) (u i) y - dbarIn (e i) (u j) y = 0
  rw [h4, hut i y hyKi, ← hsum i j y hyi hyj i hyi]
  ring

end MathlibExt.Dbar
