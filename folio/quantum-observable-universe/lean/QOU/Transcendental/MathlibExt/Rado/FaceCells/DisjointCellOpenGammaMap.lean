/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.CellOpenSubsetD

/-!
# A chart cell, back on the surface: `disjoint_cellOpen_Γ`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `disjoint_cellOpen_Γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hin in
theorem disjoint_cellOpen_Γ : Disjoint (cellOpen d hfin m C) (Γ d) := by
  rw [Set.disjoint_left]
  rintro x hx hxΓ
  have hD := cellOpen_subset_D d hfin m hin hx
  obtain ⟨z, hz, rfl⟩ := hx
  obtain ⟨j, hj⟩ := mem_iUnion.1 hxΓ
  by_cases hjm : j = m
  · subst hjm
    exact (d j).disjoint_D_γ.ne_of_mem hD hj rfl
  rw [γ_eq d hfin j] at hj
  obtain ⟨k, hk⟩ := mem_iUnion.1 hj
  obtain ⟨s, hs, hks⟩ := hk
  by_cases hI : In d hfin m ⟨j, k⟩
  · apply (hin hz).2
    refine ⟨⟨j, k⟩, hjm, hI, s, hs, ?_⟩
    rw [hks]
    have hzt : cplx.symm z ∈ (d m).φ.target :=
      (d m).ball_subset_target (by
        have := (hin hz).1
        rw [mem_ball] at this ⊢
        have e := cplx.symm.dist_map z (cplx (d m).c)
        rw [cplx.symm_apply_apply] at e
        rwa [e])
    simp only [g]
    rw [(d m).φ.right_inv hzt, LinearIsometryEquiv.apply_symm_apply]
  · exact out_not_D d hfin m (σ := ⟨j, k⟩) hjm hI hs (hks ▸ hD)

end Segs

end MathlibExt.Rado
