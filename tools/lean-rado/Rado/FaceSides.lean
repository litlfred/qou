/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.FaceCells
import Rado.TwoSides
import Rado.SphereSides

/-!
# Every segment borders exactly two cells

Bean `qou-eutb`: towards the Euler number of a closed surface from Radó's triangulation.

In the cell structure built from a good cover, each cell is the inside of a cycle of segments seen
in one chart. Here we show that every segment lies on the boundary cycle of exactly two cells.

The midpoint `x` of a segment `σ` lies on one chart circle and on no other segment. In the chart
of that circle, a small polar box around `x` meets the circles only along `σ`, and off `σ` it is
two connected pieces, one on each side (`exists_sphere_sides`). Each piece lies in one cell, and
the cells with `x` in their closure are exactly these two (`closure_face_iff`). The two are
different: a cell is the inside of a Jordan curve through `x`, and the outside of that curve
comes arbitrarily close to `x`, so the cell cannot contain a whole punctured neighbourhood of
`x` off `σ`. Finally, `x` is in the closure of a cell exactly when `σ` is on its boundary cycle,
and a cycle passes each segment at most once.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Topology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] [T2Space X]

theorem half_mem_Icc : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by norm_num, by norm_num⟩

/-- **The local picture at a midpoint.** Near the midpoint of a segment, the circles are the
segment alone, and off it a small neighbourhood is two connected pieces, each reaching the
midpoint. -/
theorem exists_local_sides (σ : S d hfin) :
    ∃ N N₁ N₂ : Set X, IsOpen N ∧ π d hfin σ (1 / 2) ∈ N ∧ N ∩ Γ d ⊆ π d hfin σ '' Icc 0 1 ∧
      N \ Γ d ⊆ N₁ ∪ N₂ ∧ N₁ ⊆ N \ Γ d ∧ N₂ ⊆ N \ Γ d ∧ IsPreconnected N₁ ∧
      IsPreconnected N₂ ∧ π d hfin σ (1 / 2) ∈ closure N₁ ∧
      π d hfin σ (1 / 2) ∈ closure N₂ := by
  set i := σ.1
  set x := π d hfin σ (1 / 2) with hx_def
  have hxγ : x ∈ (d i).γ := π_mem_γ d hfin σ _
  have hxs : x ∈ (d i).φ.source := E_subset_source d i ((d i).γ_subset_E hxγ)
  set z := (d i).φ x
  have hz : z ∈ sphere (d i).c (d i).ρ := φ_mem_sphere d hxγ
  have hzt : z ∈ (d i).φ.target := (d i).φ.map_source hxs
  have hzx : (d i).φ.symm z = x := (d i).φ.left_inv hxs
  -- the other segments, a closed set missing `x`
  set K : Set X := ⋃ τ ∈ ({σ}ᶜ : Set (S d hfin)), π d hfin τ '' Icc 0 1
  have hK : IsClosed K := by
    refine (Set.toFinite _).isClosed_biUnion fun τ _ => ?_
    exact (isCompact_Icc.image_of_continuousOn (cont d hfin τ)).isClosed
  have hxK : x ∉ K := by
    intro h
    obtain ⟨τ, hτ, s, hs, hsx⟩ := mem_iUnion₂.1 h
    rcases meet d hfin _ _ _ _ hs half_mem_Icc hsx with ⟨h, -⟩ | ⟨-, h⟩
    · exact hτ h
    · norm_num at h
  have hV : (d i).φ.target ∩ (d i).φ.symm ⁻¹' Kᶜ ∈ 𝓝 z :=
    Filter.inter_mem ((d i).φ.open_target.mem_nhds hzt)
      (((d i).φ.continuousAt_symm hzt).preimage_mem_nhds
        (hK.isOpen_compl.mem_nhds (hzx ▸ hxK)))
  obtain ⟨A, A₁, A₂, hA, hzA, hAV, hsplit, hA₁, hA₂, hc₁, hc₂, hcl₁, hcl₂⟩ :=
    exists_sphere_sides (d i).ρ_pos hz hV
  have hAt : A ⊆ (d i).φ.target := fun a ha => (hAV ha).1
  have hcon : ContinuousOn (d i).φ.symm A := (d i).φ.continuousOn_symm.mono hAt
  -- a point of `N` on the circles is on `σ`
  have hNΓ : (d i).φ.symm '' A ∩ Γ d ⊆ π d hfin σ '' Icc 0 1 := by
    rintro _ ⟨⟨a, ha, rfl⟩, hΓ⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hΓ
    rw [γ_eq d hfin j] at hj
    obtain ⟨k, hk⟩ := mem_iUnion.1 hj
    by_cases hτ : (⟨j, k⟩ : S d hfin) = σ
    · exact hτ ▸ hk
    · exact absurd (mem_iUnion₂.2 ⟨(⟨j, k⟩ : S d hfin), mem_compl_singleton_iff.2 hτ, hk⟩) (hAV ha).2
  -- a point of a piece is off the circles
  have hoff : ∀ a ∈ A, a ∉ sphere (d i).c (d i).ρ → (d i).φ.symm a ∉ Γ d := by
    intro a ha hna hΓ
    obtain ⟨s, hs, hseq⟩ := hNΓ ⟨⟨a, ha, rfl⟩, hΓ⟩
    obtain ⟨b, hb, hbe⟩ := π_mem_γ d hfin σ s
    rw [← hbe] at hseq
    have := (d i).φ.symm.injOn ((d i).sphere_subset_target hb) (hAt ha) hseq
    exact hna (this ▸ hb)
  refine ⟨(d i).φ.symm '' A, (d i).φ.symm '' A₁, (d i).φ.symm '' A₂,
    (d i).φ.isOpen_image_symm_of_subset_target hA hAt, ⟨z, hzA, hzx⟩, hNΓ, ?_, ?_, ?_,
    hc₁.image _ (hcon.mono fun a ha => (hA₁ ha).1),
    hc₂.image _ (hcon.mono fun a ha => (hA₂ ha).1), ?_, ?_⟩
  · rintro _ ⟨⟨a, ha, rfl⟩, hΓ⟩
    have hna : a ∉ sphere (d i).c (d i).ρ := fun h => hΓ (mem_iUnion.2 ⟨i, a, h, rfl⟩)
    rcases hsplit ⟨ha, hna⟩ with h | h
    · exact Or.inl ⟨a, h, rfl⟩
    · exact Or.inr ⟨a, h, rfl⟩
  · rintro _ ⟨a, ha, rfl⟩
    refine ⟨⟨a, (hA₁ ha).1, rfl⟩, hoff a (hA₁ ha).1 fun h => ?_⟩
    have := (hA₁ ha).2
    rw [mem_ball] at this; rw [mem_sphere] at h; linarith
  · rintro _ ⟨a, ha, rfl⟩
    refine ⟨⟨a, (hA₂ ha).1, rfl⟩, hoff a (hA₂ ha).1 fun h => ?_⟩
    have := (hA₂ ha).2
    rw [mem_closedBall] at this; rw [mem_sphere] at h; exact this h.le
  · rw [← hzx]
    exact (((d i).φ.continuousAt_symm hzt).continuousWithinAt).mem_closure_image hcl₁
  · rw [← hzx]
    exact (((d i).φ.continuousAt_symm hzt).continuousWithinAt).mem_closure_image hcl₂

section Cell

variable (m : ι) {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC hin in
/-- The midpoint of a segment is in the closure of a cell exactly when the segment is on the
cell's boundary cycle. -/
theorem mid_mem_closure_cellOpen_iff (σ : S d hfin) :
    π d hfin σ (1 / 2) ∈ closure (cellOpen d hfin m C) ↔ σ ∈ C.map fun dd => dd.1.1 := by
  have hKsub := (closure_inside_subset d hfin m hC hin).trans (inside_union_subset d hfin m hC hin)
  constructor
  · intro hx
    have hK : IsCompact (closure (inside (Chain.pset (pm d hfin m) C))) :=
      (sep d hfin m hC).isBounded_inside.isCompact_closure
    have hgK : IsCompact (g d m '' closure (inside (Chain.pset (pm d hfin m) C))) :=
      hK.image_of_continuousOn ((g_continuousOn d m).mono hKsub)
    have h1 := closure_minimal (image_mono subset_closure) hgK.isClosed hx
    obtain ⟨w, hw, hwx⟩ := image_mono (closure_inside_subset d hfin m hC hin) h1
    rcases hw with hw | hw
    · exact absurd (mem_iUnion.2 ⟨σ.1, π_mem_γ d hfin σ _⟩)
        ((disjoint_cellOpen_Γ d hfin m hin).notMem_of_mem_left ⟨w, hw, hwx⟩)
    · obtain ⟨dd, hdd, s, hs, rfl⟩ := Chain.mem_pset.1 hw
      rw [g_pm d hfin m dd.1 hs] at hwx
      rcases meet d hfin _ _ _ _ hs half_mem_Icc hwx with ⟨h, -⟩ | ⟨-, h⟩
      · exact List.mem_map.2 ⟨dd, hdd, h⟩
      · norm_num at h
  · intro h
    obtain ⟨dd, hdd, rfl⟩ := List.mem_map.1 h
    have hw : pm d hfin m dd.1 (1 / 2) ∈ Chain.pset (pm d hfin m) C :=
      Chain.mem_pset.2 ⟨dd, hdd, 1 / 2, half_mem_Icc, rfl⟩
    rw [← (sep d hfin m hC).frontier_inside] at hw
    rw [← g_pm d hfin m dd.1 half_mem_Icc]
    exact ((g_continuousOn d m).mono hKsub).image_closure ⟨_, frontier_subset_closure hw, rfl⟩

include hC hin in
/-- A cell holds no punctured neighbourhood of a point on its boundary segment. -/
theorem not_diff_subset_cellOpen {σ : S d hfin} (hσ : σ ∈ C.map fun dd => dd.1.1) {N : Set X}
    (hN : IsOpen N) (hxN : π d hfin σ (1 / 2) ∈ N) (hNΓ : N ∩ Γ d ⊆ π d hfin σ '' Icc 0 1) :
    ¬ N \ Γ d ⊆ cellOpen d hfin m C := by
  intro hsub
  obtain ⟨dd, hdd, rfl⟩ := List.mem_map.1 hσ
  have hwJ : pm d hfin m dd.1 (1 / 2) ∈ Chain.pset (pm d hfin m) C :=
    Chain.mem_pset.2 ⟨dd, hdd, 1 / 2, half_mem_Icc, rfl⟩
  have hwcl : pm d hfin m dd.1 (1 / 2) ∈ closure (outside (Chain.pset (pm d hfin m) C)) := by
    rw [← (sep d hfin m hC).frontier_outside] at hwJ; exact frontier_subset_closure hwJ
  have hwt : cplx.symm (pm d hfin m dd.1 (1 / 2)) ∈ (d m).φ.target :=
    (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m
      (pm_mem_closedBall d hfin m dd.1 half_mem_Icc))
  have hgw := g_pm d hfin m dd.1 half_mem_Icc
  have hcont : ContinuousAt (g d m) (pm d hfin m dd.1 (1 / 2)) :=
    ((d m).φ.continuousAt_symm hwt).comp cplx.symm.continuous.continuousAt
  have hT : cplx.symm ⁻¹' (d m).φ.target ∈ 𝓝 (pm d hfin m dd.1 (1 / 2)) :=
    cplx.symm.continuous.continuousAt.preimage_mem_nhds ((d m).φ.open_target.mem_nhds hwt)
  have hNw : g d m ⁻¹' N ∈ 𝓝 (pm d hfin m dd.1 (1 / 2)) :=
    hcont.preimage_mem_nhds (hN.mem_nhds (hgw ▸ hxN))
  obtain ⟨y, ⟨hyN, hyT⟩, hyo⟩ := mem_closure_iff_nhds.1 hwcl _ (Filter.inter_mem hNw hT)
  have hgyΓ : g d m y ∉ Γ d := by
    intro hΓ
    obtain ⟨s, hs, hseq⟩ := hNΓ ⟨hyN, hΓ⟩
    apply hyo.1
    have e1 : (d m).φ (g d m y) = cplx.symm y := (d m).φ.right_inv hyT
    have e2 : (d m).φ (π d hfin dd.1.1 s) = cplx.symm (pm d hfin m dd.1 s) := by
      simp [pm]
    have hy : y = pm d hfin m dd.1 s := cplx.symm.injective (by rw [← e1, ← e2, hseq])
    exact hy ▸ Chain.mem_pset.2 ⟨dd, hdd, s, hs, rfl⟩
  obtain ⟨v, hv, hvy⟩ := hsub ⟨hyN, hgyΓ⟩
  have hvt : cplx.symm v ∈ (d m).φ.target :=
    (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m
      (ball_subset_closedBall (hin hv).1))
  have hvy' : v = y := cplx.symm.injective ((d m).φ.symm.injOn hvt hyT hvy)
  exact disjoint_left.1 disjoint_inside_outside hv (hvy' ▸ hyo)

end Cell

omit [T2Space X] in
open Classical in
/-- A segment appears at most once on a boundary cycle. -/
theorem card_filter_mem {m : ι} {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
    (σ : S d hfin) :
    (Finset.univ.filter fun i : Fin C.length => C[i].1.1 = σ).card =
      if σ ∈ C.map (fun dd => dd.1.1) then 1 else 0 := by
  have hnd : (C.map fun dd => dd.1.1).Nodup := by
    have h := hC.nodup_fst
    have : (C.map fun dd => dd.1.1) = (C.map Prod.fst).map Subtype.val := by
      rw [List.map_map]; rfl
    rw [this]
    exact h.map Subtype.val_injective
  split_ifs with h
  · obtain ⟨dd, hdd, rfl⟩ := List.mem_map.1 h
    obtain ⟨k, hk, hkdd⟩ := List.mem_iff_getElem.1 hdd
    rw [Finset.card_eq_one]
    refine ⟨⟨k, hk⟩, Finset.eq_singleton_iff_unique_mem.2 ⟨by simp [hkdd], fun j hj => ?_⟩⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
    have h1 : (C.map fun dd => dd.1.1)[j.1]'(by simp) =
        (C.map fun dd => dd.1.1)[k]'(by simp [hk]) := by
      simp only [List.getElem_map, hkdd]; exact hj
    exact Fin.ext ((hnd.getElem_inj_iff).1 h1)
  · rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro j _ hj
    exact h (List.mem_map.2 ⟨C[j], List.getElem_mem _, hj⟩)

open Classical in
/-- **Every segment borders exactly two cells.** Take finitely many distinct cells, each the
inside of a boundary cycle in some chart, covering the complement of the circles. Then each
segment occurs exactly twice among all the boundary sectors. -/
theorem card_sectors {F : Type*} [Fintype F] (mF : F → ι)
    (CF : ∀ f, List (Em d hfin (mF f) × Bool))
    (hcyc : ∀ f, Chain.IsCycle (pm d hfin (mF f)) (CF f))
    (hin : ∀ f, inside (Chain.pset (pm d hfin (mF f)) (CF f)) ⊆
      ball (cplx (d (mF f)).c) (d (mF f)).ρ \ inPts d hfin (mF f))
    (hinj : Function.Injective fun f => cellOpen d hfin (mF f) (CF f))
    (hcov : (Γ d)ᶜ ⊆ ⋃ f, cellOpen d hfin (mF f) (CF f)) (σ : S d hfin) :
    (Finset.univ.filter fun p : Σ f, Fin (CF f).length => (CF p.1)[p.2].1.1 = σ).card = 2 := by
  set U := fun f => cellOpen d hfin (mF f) (CF f) with hU_def
  have hUo : ∀ f, IsOpen (U f) := fun f => isOpen_cellOpen d hfin _ (hcyc f) (hin f)
  have hUΓ : ∀ f, Disjoint (U f) (Γ d) := fun f => disjoint_cellOpen_Γ d hfin _ (hin f)
  have hsub : ∀ f f', (U f ∩ U f').Nonempty → U f ⊆ U f' := fun f f' hm =>
    subset_of_meet (isPreconnected_cellOpen d hfin _ (hcyc f) (hin f)) (hUΓ f) (hUo f')
      (closure_cellOpen d hfin _ (hcyc f') (hin f')) hm
  have hdisj : Pairwise fun f g => Disjoint (U f) (U g) := by
    intro f g hfg
    rw [Set.disjoint_iff_inter_eq_empty]
    by_contra h
    have hm := nonempty_iff_ne_empty.2 h
    exact hfg (hinj ((hsub f g hm).antisymm (hsub g f (by rwa [inter_comm]))))
  obtain ⟨N, N₁, N₂, hN, hxN, hNΓ, hsplit, h₁, h₂, hc₁, hc₂, hx₁, hx₂⟩ :=
    exists_local_sides d hfin σ
  obtain ⟨f₁, f₂, hf₁, hf₂, hiff⟩ := closure_face_iff U (Γ d) hUo hdisj hcov hUΓ hN hxN hsplit
    h₁ h₂ hc₁ hc₂ hx₁ hx₂
  have hmem : ∀ f, σ ∈ (CF f).map (fun dd => dd.1.1) ↔ f = f₁ ∨ f = f₂ := fun f => by
    rw [← hiff f]
    exact (mid_mem_closure_cellOpen_iff d hfin (mF f) (hcyc f) (hin f) σ).symm
  have hne : f₁ ≠ f₂ := by
    rintro rfl
    have hσ := (hmem f₁).2 (Or.inl rfl)
    refine not_diff_subset_cellOpen d hfin (mF f₁) (hcyc f₁) (hin f₁) hσ hN hxN hNΓ ?_
    intro y hy
    rcases hsplit hy with h | h
    · exact hf₁ h
    · exact hf₂ h
  rw [Finset.card_filter, Fintype.sum_sigma]
  simp_rw [← Finset.card_filter, card_filter_mem d hfin (hcyc _), hmem]
  rw [← Finset.card_filter]
  have : (Finset.univ.filter fun f => f = f₁ ∨ f = f₂) = {f₁, f₂} := by
    ext f; simp
  rw [this, Finset.card_pair hne]

end Segs

end MathlibExt.Rado
