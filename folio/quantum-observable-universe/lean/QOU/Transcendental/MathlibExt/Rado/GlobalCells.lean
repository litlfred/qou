/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells

/-!
# The cell structure of a good cover

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (assembly of the cell structure).

Take finitely many chart discs covering a Hausdorff surface, whose circles meet pairwise in
finitely many points and none of which lies inside another closed disc. The segments of the circles
and the cells of all the discs form a finite cell structure: distinct discs may give the same open
cell, and we keep each open cell once.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin in
/-- A cycle of the chart system has at least three edges. -/
theorem three_le_length (m : ι) {C : List (Em d hfin m × Bool)}
    (hC : Chain.IsCycle (pm d hfin m) C) : 3 ≤ C.length := by
  have hpair : ∀ dd : Em d hfin m × Bool,
      ({Chain.src (pm d hfin m) dd, Chain.tgt (pm d hfin m) dd} : Set Plane) =
        {pm d hfin m dd.1 0, pm d hfin m dd.1 1} := by
    rintro ⟨e, b⟩
    cases b <;> simp [Chain.src, Chain.tgt, pair_comm]
  have hzero : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have hone : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  match C, hC with
  | [], h => exact absurd h id
  | [_], h => exact absurd h.1 id
  | [d1, d2], h =>
    exfalso
    obtain ⟨⟨h1, h2⟩, hne⟩ := h
    have hset : ({pm d hfin m d1.1 0, pm d hfin m d1.1 1} : Set Plane) =
        {pm d hfin m d2.1 0, pm d hfin m d2.1 1} := by
      rw [← hpair, ← hpair, h1, h2, pair_comm]
    have hX := congrArg (g d m '' ·) hset
    simp only [image_insert_eq, image_singleton, g_pm d hfin m _ hzero,
      g_pm d hfin m _ hone] at hX
    exact hne (List.mem_singleton.2 (Subtype.ext (nomulti d hfin _ _ hX)))
  | _ :: _ :: _ :: _, _ => simp

variable [T2Space X]

include hfin in
theorem interior_γ_eq_empty (i : ι) : interior (d i).γ = ∅ := by
  by_contra hne
  obtain ⟨x, hx⟩ := nonempty_iff_ne_empty.2 hne
  have hsub : interior (d i).γ ⊆ (d i).φ.source :=
    interior_subset.trans ((d i).γ_subset_E.trans (E_subset_source d i))
  have hopen := (d i).φ.isOpen_image_of_subset_source isOpen_interior hsub
  have hsph : (d i).φ '' interior (d i).γ ⊆ sphere (d i).c (d i).ρ := by
    rintro _ ⟨y, hy, rfl⟩
    exact φ_mem_sphere d (interior_subset hy)
  have := interior_maximal hsph hopen
  rw [interior_sphere _ (d i).ρ_pos.ne'] at this
  exact this ⟨x, hx, rfl⟩

include hfin in
theorem dense_compl_Γ : Dense (Γ d)ᶜ := by
  haveI := Fintype.ofFinite ι
  have h : ∀ s : Finset ι, Dense (⋂ i ∈ s, (d i).γᶜ) := by
    intro s
    induction s using Finset.cons_induction with
    | empty => simp
    | cons a s _ ih =>
      simp only [Finset.mem_cons, iInter_iInter_eq_or_left]
      exact (interior_eq_empty_iff_dense_compl.1 (interior_γ_eq_empty d hfin a)).inter_of_isOpen_left
        ih (d a).isCompact_γ.isClosed.isOpen_compl
  have := h Finset.univ
  simp only [Finset.mem_univ, iInter_true] at this
  rwa [Γ, compl_iUnion]

include hfin in
/-- **The cell structure of a good cover.** -/
theorem exists_cellStructure (hnot : ∀ i j, i ≠ j → ¬ (d i).γ ⊆ (d j).E)
    (hcov : ⋃ i, (d i).E = univ) : Nonempty (CellStructure X) := by
  haveI := Fintype.ofFinite ι
  -- the cells of every disc
  have hcells := fun m => chart_cells d hfin m (fun j hj => hnot j m hj)
  choose 𝒞 h𝒞fin hcyc hdisj hunion using hcells
  have hin : ∀ m, ∀ C ∈ 𝒞 m, inside (Chain.pset (pm d hfin m) C) ⊆
      ball (cplx (d m).c) (d m).ρ \ inPts d hfin m := fun m C hC => by
    rw [← hunion m]; exact subset_biUnion_of_mem (u := fun C => inside (Chain.pset (pm d hfin m) C)) hC
  -- the faces: the distinct open cells
  set 𝒰 : Set (Set X) := ⋃ m, cellOpen d hfin m '' 𝒞 m with h𝒰
  have h𝒰fin : 𝒰.Finite := finite_iUnion fun m => (h𝒞fin m).image _
  haveI : Fintype 𝒰 := h𝒰fin.fintype
  have hrep : ∀ f : 𝒰, ∃ m, ∃ C ∈ 𝒞 m, f.1 = cellOpen d hfin m C := by
    rintro ⟨U, hU⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 hU
    obtain ⟨C, hC, rfl⟩ := hm
    exact ⟨m, C, hC, rfl⟩
  choose mF CF hCF hfeq using hrep
  have hcycF := fun f : 𝒰 => (hcyc (mF f) (CF f) (hCF f)).1
  have hinF := fun f : 𝒰 => hin (mF f) (CF f) (hCF f)
  have hdiscs := fun f : 𝒰 => (hcycF f).exists_disc (sys d hfin (mF f))
  choose Ψ hΨ using hdiscs
  have h0 : (0 : ℂ) ∈ closedBall (0 : ℂ) 1 := mem_closedBall_self zero_le_one
  have hΦex : ∀ (f : 𝒰) (w : ℂ),
      ∃ y, ∀ h : w ∈ closedBall (0 : ℂ) 1, y = g d (mF f) (Ψ f ⟨w, h⟩) := fun f w => by
    by_cases h : w ∈ closedBall (0 : ℂ) 1
    · exact ⟨g d (mF f) (Ψ f ⟨w, h⟩), fun _ => rfl⟩
    · exact ⟨g d (mF f) (Ψ f ⟨0, h0⟩), fun h' => absurd h' h⟩
  choose Φ hΦ using hΦex
  have hΨsub : ∀ f (w : closedBall (0 : ℂ) 1), (Ψ f w : Plane) ∈
      closedBall (cplx (d (mF f)).c) (d (mF f)).ρ := fun f w =>
    inside_union_subset d hfin _ (hcycF f) (hinF f) (union_comm _ _ ▸ (Ψ f w).2)
  -- interior points of the disc go to the inside
  have hint : ∀ f w (h : w ∈ closedBall (0 : ℂ) 1), ‖w‖ < 1 →
      (Ψ f ⟨w, h⟩ : Plane) ∈ inside (Chain.pset (pm d hfin (mF f)) (CF f)) := by
    intro f w h hw
    rcases (Ψ f ⟨w, h⟩).2 with hp | hi
    · exfalso
      obtain ⟨dd, hdd, hz⟩ := Chain.mem_pset.1 hp
      obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.1 hdd
      obtain ⟨s, hs, hs'⟩ := Chain.exists_orient _ hz
      rw [← hΨ f i hi s hs] at hs'
      have := congrArg Subtype.val ((Ψ f).injective (Subtype.ext hs'))
      simp only at this
      rw [← this, CellStructure.norm_cis] at hw
      exact lt_irrefl _ hw
    · exact hi
  have hΦin : ∀ f w, ‖w‖ < 1 → Φ f w ∈ f.1 := by
    intro f w hw
    have h : w ∈ closedBall (0 : ℂ) 1 := by rw [mem_closedBall_zero_iff]; exact hw.le
    rw [hΦ f w h, hfeq f]
    exact ⟨_, hint f w h hw, rfl⟩
  have hΦclosed : ∀ f w, ‖w‖ ≤ 1 → Φ f w ∈ f.1 ∪ Γ d := by
    intro f w hw
    have h : w ∈ closedBall (0 : ℂ) 1 := by rw [mem_closedBall_zero_iff]; exact hw
    rw [hΦ f w h, hfeq f]
    rcases (Ψ f ⟨w, h⟩).2 with hp | hi
    · exact Or.inr (g_pset_subset d hfin _ _ ⟨_, hp, rfl⟩)
    · exact Or.inl ⟨_, hi, rfl⟩
  have hfΓ : ∀ f : 𝒰, Disjoint f.1 (Γ d) := fun f => by
    rw [hfeq f]; exact disjoint_cellOpen_Γ d hfin _ (hinF f)
  have hsub : ∀ f f' : 𝒰, (f.1 ∩ f'.1).Nonempty → f.1 ⊆ f'.1 := by
    intro f f' hm
    have h1 : IsPreconnected f.1 := by rw [hfeq f]; exact isPreconnected_cellOpen d hfin _ (hcycF f) (hinF f)
    have h2 : IsOpen f'.1 := by rw [hfeq f']; exact isOpen_cellOpen d hfin _ (hcycF f') (hinF f')
    have h3 : closure f'.1 ⊆ f'.1 ∪ Γ d := by
      rw [hfeq f']; exact closure_cellOpen d hfin _ (hcycF f') (hinF f')
    exact subset_of_meet h1 (hfΓ f) h2 h3 hm
  have hΦcont : ∀ f, ContinuousOn (Φ f) (closedBall 0 1) := by
    intro f
    rw [continuousOn_iff_continuous_domRestrict]
    have : (closedBall (0 : ℂ) 1).domRestrict (Φ f) = fun w => g d (mF f) (Ψ f w) := by
      funext w; exact hΦ f w w.2
    rw [this]
    exact (g_continuousOn d (mF f)).comp_continuous
      (continuous_subtype_val.comp (Ψ f).continuous) (hΨsub f)
  have hΦinj : ∀ f, InjOn (Φ f) (closedBall 0 1) := by
    intro f w hw w' hw' h
    have := g_injOn d (mF f) (hΨsub f _) (hΨsub f _)
      ((hΦ f w hw).symm.trans (h.trans (hΦ f w' hw')))
    exact congrArg Subtype.val ((Ψ f).injective (Subtype.ext this))
  -- every closed cell is compact
  have hK : IsClosed (⋃ f, Φ f '' closedBall 0 1) :=
    isClosed_iUnion_of_finite fun f =>
      ((isCompact_closedBall _ _).image_of_continuousOn (hΦcont f)).isClosed
  have hcovΓ : (Γ d)ᶜ ⊆ ⋃ f, Φ f '' closedBall 0 1 := by
    intro x hx
    have hxE : x ∈ ⋃ i, (d i).E := hcov ▸ mem_univ x
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxE
    have hxD : x ∈ (d m).D := mem_D_of d hm fun h => hx (mem_iUnion.2 ⟨m, h⟩)
    have hsrc : x ∈ (d m).φ.source := E_subset_source d m hm
    have hz : cplx ((d m).φ x) ∈ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m := by
      refine ⟨cplx_mem_ball d hxD, ?_⟩
      rintro ⟨σ, hσ, hI, s, hs, he⟩
      have hσE := in_E d hfin m hσ hI ⟨s, hs, rfl⟩
      have := (d m).φ.injOn hsrc (E_subset_source d m hσE) (cplx.injective he)
      exact hx (mem_iUnion.2 ⟨σ.1, this ▸ π_mem_γ d hfin σ s⟩)
    rw [← hunion m] at hz
    obtain ⟨C, hC, hzC⟩ := mem_iUnion₂.1 hz
    have hxU : x ∈ cellOpen d hfin m C := by
      refine ⟨_, hzC, ?_⟩
      simp only [g, LinearIsometryEquiv.symm_apply_apply]
      exact (d m).φ.left_inv hsrc
    let f : 𝒰 := ⟨cellOpen d hfin m C, mem_iUnion.2 ⟨m, C, hC, rfl⟩⟩
    have hxf : x ∈ f.1 := hxU
    rw [hfeq f] at hxf
    obtain ⟨z, hz', rfl⟩ := hxf
    refine mem_iUnion.2 ⟨f, (Ψ f).symm ⟨z, Or.inr hz'⟩, ((Ψ f).symm _).2, ?_⟩
    rw [hΦ f _ ((Ψ f).symm _).2]
    simp
  refine ⟨{
    S := S d hfin
    π := π d hfin
    cont := cont d hfin
    injOn := injOn d hfin
    meet := meet d hfin
    nomulti := nomulti d hfin
    F := 𝒰
    m := fun f => (CF f).length
    three_le := fun f => three_le_length d hfin _ (hcycF f)
    bd := fun f i => ((CF f)[i].1.1, (CF f)[i].2)
    Φ := Φ
    Φ_cont := hΦcont
    Φ_inj := hΦinj
    Φ_bd := fun f i s hs => ?_
    open_disj := fun f f' z w hz hw he => ?_
    open_seg := fun f z σ s hz hs he => ?_
    cover := fun x => ?_ }⟩
  · rw [hΦ f _ (by rw [mem_closedBall_zero_iff, CellStructure.norm_cis]), ← g_orient d hfin _ _ hs]
    congr 1
    exact hΨ f i i.isLt s hs
  · have h1 := hΦin f z hz
    rcases hΦclosed f' w hw with h2 | h2
    · rw [he] at h1
      exact Subtype.ext ((hsub f f' ⟨_, h1, h2⟩).antisymm (hsub f' f ⟨_, h2, h1⟩))
    · rw [he] at h1
      exact absurd h2 ((hfΓ f).ne_of_mem h1 · rfl)
  · have h1 := hΦin f z hz
    rw [he] at h1
    exact (hfΓ f).ne_of_mem h1 (mem_iUnion.2 ⟨σ.1, π_mem_γ d hfin σ s⟩) rfl
  · have hx : x ∈ closure (Γ d)ᶜ := (dense_compl_Γ d hfin).closure_eq ▸ mem_univ x
    have := hK.closure_subset_iff.2 hcovΓ hx
    obtain ⟨f, hf⟩ := mem_iUnion.1 this
    obtain ⟨w, hw, rfl⟩ := hf
    exact ⟨f, w, mem_closedBall_zero_iff.1 hw, rfl⟩

end Segs

end MathlibExt.Rado
