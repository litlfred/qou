/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.J0Cycle
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The segments seen in one chart: `pset_J₀`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `pset_J₀`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

theorem pset_J₀ : Chain.pset (pm d hfin m) (J₀ d hfin m) = sphere (cplx (d m).c) (d m).ρ := by
  ext z
  simp only [Chain.mem_pset, J₀, List.mem_map, List.mem_finRange, true_and, Chain.dset]
  constructor
  · rintro ⟨_, ⟨k, rfl⟩, s, hs, rfl⟩
    have := φ_mem_sphere d (π_mem_γ d hfin ⟨m, k⟩ s)
    simp only [pm, cE, mem_sphere] at this ⊢
    rwa [← cplx.dist_map] at this
  · intro hz
    have hz' : cplx.symm z ∈ sphere (d m).c (d m).ρ := by
      simp only [mem_sphere] at hz ⊢
      have e := cplx.symm.dist_map z (cplx (d m).c)
      rw [cplx.symm_apply_apply] at e
      rw [e]; exact hz
    rw [← φ_image_γ d m, γ_eq d hfin m] at hz'
    obtain ⟨x, hx, hxz⟩ := hz'
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    obtain ⟨s, hs, rfl⟩ := hk
    refine ⟨_, ⟨k, rfl⟩, s, hs, ?_⟩
    simp only [pm, cE]
    rw [hxz, cplx.apply_symm_apply]

end System

end Segs

end MathlibExt.Rado
