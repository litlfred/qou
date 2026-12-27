import QOU.Transcendental.MathlibExt.KhesinClosed.ChartChange.ContDiffAtChangeTwo

/-!
# The change of two smooth charts

The change of two charts that differ from extended charts by smooth maps is of class `C²`
(`contDiffAt_change₂`). So the estimates for the change of charts hold on compact sets
(`exists_change`).

Archimedean step: T2 exists_change
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **The change of charts on compact sets.** -/
theorem exists_change {k l : OpenPartialHomeomorph M R3} (hks : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hk : InChart I k x₀) (hx : InChart I l x₁) {K : Set R3}
    (hK : IsCompact K) (hKl : ∀ z ∈ K, k.symm z ∈ l.source) :
    ∃ C : ℝ, ∀ x ∈ K, ∀ y ∈ K, Change C x y (l (k.symm x)) (l (k.symm y))
      (fderiv ℝ (fun z => l (k.symm z)) x) (fderiv ℝ (fun z => l (k.symm z)) y) := by
  let f : R3 → R3 := fun z => l (k.symm z)
  let g : R3 → R3 := fun z => k (l.symm z)
  have hf : ∀ x ∈ K, ContDiffAt ℝ 2 f x := fun x h =>
    contDiffAt_change₂ hl hk hx (hKl x h) hks.smooth_symm.continuous
  have hgf : ∀ x ∈ K, g (f x) = x := fun x h => by
    change k (l.symm (l (k.symm x))) = x
    rw [l.left_inv (hKl x h), hks.right_inv]
  have hfK : IsCompact (f '' K) := hK.image_of_continuousOn fun x h =>
    (hf x h).continuousAt.continuousWithinAt
  have hg : ∀ y ∈ f '' K, ContDiffAt ℝ 2 g y := by
    rintro _ ⟨x, h, rfl⟩
    refine contDiffAt_change₂ hks hx hk ?_ hl.smooth_symm.continuous
    change l.symm (l (k.symm x)) ∈ _
    rw [l.left_inv (hKl x h)]; exact hks.symm_mem x
  obtain ⟨C, h0, hC⟩ := exists_pair_estimates hK hf
  obtain ⟨D, h0', hD⟩ := exists_pair_estimates hfK hg
  refine ⟨C + D, fun x h y h' => ?_⟩
  obtain ⟨a1, a2, a3, a4⟩ := (hC x h y h').mono (by linarith : C ≤ C + D)
  have b1 := ((hD _ (mem_image_of_mem f h) _ (mem_image_of_mem f h')).mono
    (by linarith : D ≤ C + D)).1
  rw [hgf x h, hgf y h'] at b1
  exact ⟨by positivity, b1, a2, ((hC y h' y h').mono (by linarith : C ≤ C + D)).2.1, a3, a4⟩

end MathlibExt.KhesinClosed
