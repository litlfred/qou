import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.LocalForm

/-!
# Finitely many branch points

A holomorphic map with finite multiplicities on a compact Riemann surface has multiplicity one at all but
finitely many points (`finite_support_mult`).

Archimedean step: T3 finite_support_mult
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Topology Filter Manifold

/-- Only finitely many points have multiplicity other than one. -/
theorem finite_support_mult {S Y : Type*} [TopologicalSpace S] [ChartedSpace ℂ S]
    [TopologicalSpace Y] [ChartedSpace ℂ Y] [IsManifold 𝓘(ℂ) 1 S] [IsManifold 𝓘(ℂ) 1 Y]
    [CompactSpace S] {π : S → Y} (hπ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π)
    (hfin : ∀ x, analyticOrderAt (coord π x) (chartAt ℂ x x) ≠ ⊤) :
    (Function.support fun x => mult π x - 1).Finite := by
  choose he α hxα _ hα0 hα using fun x => exists_local_form hπ x (hfin x) univ_mem
  obtain ⟨t, -, htc⟩ := isCompact_univ.elim_nhds_subcover (fun x => (α x).source)
    fun x _ => (α x).open_source.mem_nhds (hxα x)
  refine t.finite_toSet.subset fun z hz => ?_
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (htc (mem_univ z))
  by_contra hzt
  exact hz (by
    change mult π z - 1 = 0
    rw [(hα x z hzx).2.2 fun e => hzt (e ▸ hxt)])

end MathlibExt.RiemannHurwitzHolomorphic
