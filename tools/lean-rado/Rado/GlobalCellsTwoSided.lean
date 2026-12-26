/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.GlobalCells
import Rado.FaceSides

/-!
# A two-sided cell structure of a good cover

Bean `qou-eutb`: towards the Euler number of a closed surface from Radó's triangulation.

The cell structure of `exists_cellStructure`, built the same way, together with the fact that
every segment occurs exactly twice among the boundary sectors of the cells
(`Segs.card_sectors`). This is the edge half of the statement that Radó's triangulation is a
combinatorial surface. The construction is repeated rather than reused because
`exists_cellStructure` only asserts that some cell structure exists.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] [T2Space X]

include hfin in
open Classical in
/-- **The cell structure of a good cover, two-sided.** As `exists_cellStructure`, and every
segment occurs exactly twice among the boundary sectors of the cells. -/
theorem exists_cellStructure_twoSided (hnot : ∀ i j, i ≠ j → ¬ (d i).γ ⊆ (d j).E)
    (hcov : ⋃ i, (d i).E = univ) :
    ∃ C : CellStructure X, ∀ σ : C.S,
      (Finset.univ.filter fun p : Σ f, Fin (C.m f) => (C.bd p.1 p.2).1 = σ).card = 2 := by
  classical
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
  let Φ : 𝒰 → ℂ → X := fun f w =>
    if h : w ∈ closedBall (0 : ℂ) 1 then g d (mF f) (Ψ f ⟨w, h⟩) else g d (mF f) (Ψ f ⟨0, h0⟩)
  have hΦ : ∀ f w (h : w ∈ closedBall (0 : ℂ) 1), Φ f w = g d (mF f) (Ψ f ⟨w, h⟩) :=
    fun f w h => dif_pos h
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
    rw [continuousOn_iff_continuous_restrict]
    have : (closedBall (0 : ℂ) 1).restrict (Φ f) = fun w => g d (mF f) (Ψ f w) := by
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
  have hcovU : (Γ d)ᶜ ⊆ ⋃ f : 𝒰, cellOpen d hfin (mF f) (CF f) := by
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
    exact mem_iUnion.2 ⟨f, by rw [← hfeq f]; exact hxU⟩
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
    cover := fun x => ?_ }, fun σ => ?_⟩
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
  · convert card_sectors d hfin mF CF hcycF hinF
      (fun f f' h => Subtype.ext ((hfeq f).trans (h.trans (hfeq f').symm))) hcovU σ

end Segs

end MathlibExt.Rado
