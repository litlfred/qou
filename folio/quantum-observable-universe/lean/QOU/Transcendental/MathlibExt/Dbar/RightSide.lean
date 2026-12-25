import Mathlib.Topology.PartitionOfUnity
import QOU.Transcendental.MathlibExt.Dbar.InChart

/-!
# The averaged right side is `C¹`

For a partition of unity `ρ` subordinate to `U` and functions `sₘ`, smooth on `Uₘ ∩ O`, the function
`Σₘ ρₘ ∂̄sₘ` on `O`, read in a chart `e`, is `C¹`: near each point it is a finite sum of terms that
are `C¹` or vanish.

Archimedean step: T3 contDiffAt_rightSide

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set Filter Topology
open scoped ContDiff

namespace MathlibExt.Dbar

/-- `Σₘ ρₘ ∂̄sₘ` is `C¹` in a chart. -/
theorem contDiffAt_rightSide {M I : Type*} [TopologicalSpace M] {U : I → Set M} {O : Set M}
    {e : OpenPartialHomeomorph M ℂ} (hOe : O ⊆ e.source) (ρ : PartitionOfUnity I M)
    (hρ : ρ.IsSubordinate U)
    (hρs : ∀ m, ∀ x ∈ O, ContDiffAt ℝ 1 (fun z => (ρ m (e.symm z) : ℂ)) (e x)) {s : I → M → ℂ}
    (hs : ∀ m x, x ∈ U m → x ∈ O → ContDiffAt ℝ 2 (fun z => s m (e.symm z)) (e x)) :
    ∀ x ∈ O, ContDiffAt ℝ 1
      (fun z => ∑ᶠ m, (ρ m (e.symm z) : ℂ) * dbarIn e (s m) (e.symm z)) (e x) := by
  intro x hx
  have hxe := hOe hx
  have hinv : e.symm (e x) = x := e.left_inv hxe
  have hcont : ContinuousAt e.symm (e x) := e.continuousAt_symm (e.map_source hxe)
  have hpull : ∀ N ∈ 𝓝 x, ∀ᶠ z in 𝓝 (e x), e.symm z ∈ N := fun N hN =>
    hcont.preimage_mem_nhds (by rwa [hinv])
  obtain ⟨N, hN, hfin⟩ := ρ.locallyFinite x
  have hsum : ContDiffAt ℝ 1 (fun z => ∑ m ∈ hfin.toFinset,
      (ρ m (e.symm z) : ℂ) * dbar (fun w => s m (e.symm w)) z) (e x) := by
    refine ContDiffAt.sum fun m _ => ?_
    by_cases hm : x ∈ tsupport (ρ m)
    · have hd : ContDiffAt ℝ 1 (fderiv ℝ fun w => s m (e.symm w)) (e x) :=
        (hs m x (hρ m hm) hx).fderiv_right (by norm_num)
      exact (hρs m x hx).mul ((hd.clm_apply contDiffAt_const).add
        (contDiffAt_const.mul (hd.clm_apply contDiffAt_const)))
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [hpull _ ((isClosed_tsupport (ρ m)).isOpen_compl.mem_nhds hm)] with z hz
      simp [image_eq_zero_of_notMem_tsupport hz]
  refine hsum.congr_of_eventuallyEq ?_
  filter_upwards [hpull N hN, e.open_target.mem_nhds (e.map_source hxe)] with z hz hzt
  rw [finsum_eq_sum_of_support_subset]
  · refine Finset.sum_congr rfl fun m _ => ?_
    rw [dbarIn, e.right_inv hzt]
  · intro m hm
    simp only [Finite.coe_toFinset, mem_setOf_eq]
    refine ⟨e.symm z, fun h => hm ?_, hz⟩
    simp [show ρ m (e.symm z) = 0 from h]

end MathlibExt.Dbar
