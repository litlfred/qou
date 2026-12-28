/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartCells

/-!
# A chart cell, back on the surface

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the faces).

Carry a cell of the disc `m` back to the surface through the chart. Its open part is open and
connected, misses every circle, and its closure adds only points of the circles. So two such open
cells, from any two discs, either coincide or are disjoint.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

/-- Two connected open sets missing a closed set `Γ`, whose closures add only points of `Γ`,
coincide as soon as they meet. -/
theorem subset_of_meet {X : Type*} [TopologicalSpace X] {U V Γ : Set X} (hU : IsPreconnected U)
    (hUΓ : Disjoint U Γ) (hV : IsOpen V) (hVc : closure V ⊆ V ∪ Γ) (hm : (U ∩ V).Nonempty) :
    U ⊆ V := by
  refine hU.subset_left_of_subset_union hV isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_right (compl_subset_compl.2 subset_closure)) (fun x hx => ?_) hm
  by_cases h : x ∈ closure V
  · rcases hVc h with h' | h'
    · exact Or.inl h'
    · exact absurd h' (hUΓ.ne_of_mem hx · rfl)
  · exact Or.inr h

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

/-- All the circles. -/
def Γ : Set X := ⋃ i, (d i).γ

/-- Back from the plane to the surface through the chart at `m`. -/
noncomputable def g (z : Plane) : X := (d m).φ.symm (cplx.symm z)

theorem cplx_symm_mem_closedBall {z : Plane} (hz : z ∈ closedBall (cplx (d m).c) (d m).ρ) :
    cplx.symm z ∈ closedBall (d m).c (d m).ρ := by
  rw [mem_closedBall] at hz ⊢
  have e := cplx.symm.dist_map z (cplx (d m).c)
  rw [cplx.symm_apply_apply] at e
  rwa [e]

theorem g_continuousOn : ContinuousOn (g d m) (closedBall (cplx (d m).c) (d m).ρ) :=
  (d m).φ.continuousOn_symm.comp cplx.symm.continuous.continuousOn fun _ hz =>
    (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m hz)

theorem g_injOn : InjOn (g d m) (closedBall (cplx (d m).c) (d m).ρ) := fun z hz w hw h =>
  cplx.symm.injective ((d m).φ.symm.injOn
    ((d m).closedBall_subset_target (cplx_symm_mem_closedBall d m hz))
    ((d m).closedBall_subset_target (cplx_symm_mem_closedBall d m hw)) h)

theorem pm_mem_closedBall (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    pm d hfin m e s ∈ closedBall (cplx (d m).c) (d m).ρ := by
  have := φ_mem_closedBall d (e.2 ⟨s, hs, rfl⟩)
  rw [mem_closedBall] at this ⊢
  simp only [pm]
  rwa [cplx.dist_map]

theorem g_pm (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    g d m (pm d hfin m e s) = π d hfin e.1 s := by
  simp only [g, pm, LinearIsometryEquiv.symm_apply_apply]
  exact (d m).φ.left_inv (pm_mem_source d hfin m e hs)

theorem g_orient (dd : Em d hfin m × Bool) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    g d m (orient (pm d hfin m) dd s) = orient (π d hfin) (dd.1.1, dd.2) s := by
  have hs' : 1 - s ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.2], by linarith [hs.1]⟩
  unfold orient
  split_ifs
  · exact g_pm d hfin m dd.1 hs
  · exact g_pm d hfin m dd.1 hs'

theorem pset_subset_closedBall (C : List (Em d hfin m × Bool)) :
    Chain.pset (pm d hfin m) C ⊆ closedBall (cplx (d m).c) (d m).ρ := by
  intro z hz
  obtain ⟨dd, -, s, hs, rfl⟩ := Chain.mem_pset.1 hz
  exact pm_mem_closedBall d hfin m dd.1 hs

theorem g_pset_subset (C : List (Em d hfin m × Bool)) :
    g d m '' Chain.pset (pm d hfin m) C ⊆ Γ d := by
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨dd, -, s, hs, rfl⟩ := Chain.mem_pset.1 hz
  rw [g_pm d hfin m dd.1 hs]
  exact mem_iUnion.2 ⟨_, π_mem_γ d hfin _ s⟩

/-- The open cell on the surface. -/
def cellOpen (C : List (Em d hfin m × Bool)) : Set X :=
  g d m '' inside (Chain.pset (pm d hfin m) C)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC in
theorem sep : IsSeparating (Chain.pset (pm d hfin m) C) :=
  jordan_curve_theorem (hC.jordan (sys d hfin m))

include hin in
theorem cellOpen_subset_D : cellOpen d hfin m C ⊆ (d m).D := by
  rintro _ ⟨z, hz, rfl⟩
  have hz' := (hin hz).1
  refine ⟨cplx.symm z, ?_, rfl⟩
  rw [mem_ball] at hz' ⊢
  have e := cplx.symm.dist_map z (cplx (d m).c)
  rw [cplx.symm_apply_apply] at e
  rwa [e]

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

include hC hin in
theorem isOpen_cellOpen : IsOpen (cellOpen d hfin m C) := by
  have h1 : IsOpen (cplx.symm '' inside (Chain.pset (pm d hfin m) C)) :=
    cplx.symm.toHomeomorph.isOpenMap _ (sep d hfin m hC).isOpen_inside
  have h2 : cplx.symm '' inside (Chain.pset (pm d hfin m) C) ⊆ (d m).φ.target := by
    rintro _ ⟨z, hz, rfl⟩
    exact (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m
      (ball_subset_closedBall (hin hz).1))
  have := (d m).φ.isOpen_image_symm_of_subset_target h1 h2
  rwa [image_image] at this

include hC hin in
theorem isPreconnected_cellOpen : IsPreconnected (cellOpen d hfin m C) :=
  (sep d hfin m hC).isConnected_inside.isPreconnected.image _
    ((g_continuousOn d m).mono fun z hz => ball_subset_closedBall (hin hz).1)

include hC hin in
theorem closure_inside_subset :
    closure (inside (Chain.pset (pm d hfin m) C)) ⊆
      inside (Chain.pset (pm d hfin m) C) ∪ Chain.pset (pm d hfin m) C := by
  rw [closure_eq_self_union_frontier, (sep d hfin m hC).frontier_inside]

include hC hin in
theorem inside_union_subset :
    inside (Chain.pset (pm d hfin m) C) ∪ Chain.pset (pm d hfin m) C ⊆
      closedBall (cplx (d m).c) (d m).ρ :=
  union_subset (fun z hz => ball_subset_closedBall (hin hz).1) (pset_subset_closedBall d hfin m C)

include hC hin in
theorem closure_cellOpen : closure (cellOpen d hfin m C) ⊆ cellOpen d hfin m C ∪ Γ d := by
  have hK : IsCompact (closure (inside (Chain.pset (pm d hfin m) C))) :=
    (sep d hfin m hC).isBounded_inside.isCompact_closure
  have hKsub := (closure_inside_subset d hfin m hC hin).trans (inside_union_subset d hfin m hC hin)
  have hgK : IsCompact (g d m '' closure (inside (Chain.pset (pm d hfin m) C))) :=
    hK.image_of_continuousOn ((g_continuousOn d m).mono hKsub)
  refine (closure_minimal (image_mono subset_closure) hgK.isClosed).trans ?_
  refine (image_mono (closure_inside_subset d hfin m hC hin)).trans ?_
  rw [image_union]
  exact union_subset_union le_rfl (g_pset_subset d hfin m C)

end Segs

end MathlibExt.Rado
