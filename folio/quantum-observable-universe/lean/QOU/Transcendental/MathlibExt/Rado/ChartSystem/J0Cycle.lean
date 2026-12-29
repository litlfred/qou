/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PtTSucc
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments seen in one chart: `J₀_cycle`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `J₀_cycle`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

theorem J₀_cycle : Chain.IsCycle (pm d hfin m) (J₀ d hfin m) := by
  have hn := six_le d hfin m
  refine Chain.isCycle_of_vertices (sys d hfin m) _ (vJ d hfin m) (by rw [J₀_length]; omega)
    (fun i hi => ?_) ?_ (fun i j hi hj he => ?_) ?_
  · rw [J₀_length] at hi
    simp only [J₀, List.getElem_map, List.getElem_finRange, Chain.src, Chain.tgt, if_true, vJ, pm,
      cE]
    exact ⟨by rw [π_zero]; rfl, by rw [π_one]; rfl⟩
  · simp only [J₀_length, vJ]
    congr 2
    rw [T_n, pt_eq_iff]
    exact ⟨1, by push_cast; ring⟩
  · rw [J₀_length] at hi hj
    have hsrc : ∀ k, pt d m (T d hfin m k) ∈ (d m).φ.source := fun k =>
      E_subset_source d m ((d m).γ_subset_E (pt_mem_γ d m _))
    have h1 := (d m).φ.injOn (hsrc i) (hsrc j) (cplx.injective he)
    rcases idx_of_pt_eq d hfin m hi.le hj.le h1 with h | h | h
    · exact h
    · omega
    · omega
  · simp only [J₀, List.map_map]
    refine (List.nodup_finRange _).map fun a b h => ?_
    simp only [Function.comp_apply, cE] at h
    exact eq_of_heq (Sigma.mk.inj (Subtype.mk.inj h)).2

end System

end Segs

end MathlibExt.Rado
