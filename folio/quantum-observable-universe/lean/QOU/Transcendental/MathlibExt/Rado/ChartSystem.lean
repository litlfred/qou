/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments
import QOU.Transcendental.MathlibExt.Rado.ChainVertices
import QOU.Transcendental.MathlibExt.Rado.JordanFan

/-!
# The segments seen in one chart

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the chart edge system).

Fix a disc `m` of the family. A segment of another circle has its interior either in the open disc
`D m` or outside the closed disc `E m`; we call it *in* or *out*. An in segment lies in `E m`, an
out segment misses `D m`, so a point shared by an in and an out segment lies on the circle `γ m`.

The segments lying in `E m` form an edge system in the plane, through the chart at `m`. The
segments of circle `m` itself form a cycle there, whose points are a round circle, so whose inside
is the open disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem E_subset_source (m : ι) : (d m).E ⊆ (d m).φ.source := by
  rintro _ ⟨z, hz, rfl⟩
  exact (d m).φ.map_target ((d m).closedBall_subset_target hz)

theorem φ_mem_closedBall {m : ι} {x : X} (hx : x ∈ (d m).E) : (d m).φ x ∈ closedBall (d m).c (d m).ρ := by
  obtain ⟨z, hz, rfl⟩ := hx
  rwa [(d m).φ.right_inv ((d m).closedBall_subset_target hz)]

theorem φ_mem_ball {m : ι} {x : X} (hx : x ∈ (d m).D) : (d m).φ x ∈ ball (d m).c (d m).ρ := by
  obtain ⟨z, hz, rfl⟩ := hx
  rwa [(d m).φ.right_inv ((d m).ball_subset_target hz)]

theorem φ_mem_sphere {m : ι} {x : X} (hx : x ∈ (d m).γ) : (d m).φ x ∈ sphere (d m).c (d m).ρ := by
  obtain ⟨z, hz, rfl⟩ := hx
  rwa [(d m).φ.right_inv ((d m).sphere_subset_target hz)]

theorem φ_image_γ (m : ι) : (d m).φ '' (d m).γ = sphere (d m).c (d m).ρ := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    exact φ_mem_sphere d hx
  · intro z hz
    exact ⟨_, ⟨z, hz, rfl⟩, (d m).φ.right_inv ((d m).sphere_subset_target hz)⟩

theorem compl_γ_subset (m : ι) : (d m).γᶜ ⊆ (d m).D ∪ (d m).Eᶜ := by
  intro x hx
  by_cases h : x ∈ (d m).D
  · exact Or.inl h
  · right
    rw [(d m).E_eq_D_union_γ]
    rintro (h' | h') <;> contradiction

theorem disjoint_D_compl_E (m : ι) : Disjoint (d m).D (d m).Eᶜ :=
  disjoint_compl_right.mono_left (d m).D_subset_E

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]
include hfin

section Classify

variable [T2Space X] (m : ι)

/-- A segment is in the disc `m` when its midpoint is. -/
def In (σ : S d hfin) : Prop := π d hfin σ (1 / 2) ∈ (d m).D

theorem continuousOn_Ioo (σ : S d hfin) : ContinuousOn (π d hfin σ) (Ioo 0 1) :=
  (cont d hfin σ).mono Ioo_subset_Icc_self

theorem Ioo_avoid {σ : S d hfin} (hσ : σ.1 ≠ m) : π d hfin σ '' Ioo 0 1 ⊆ (d m).γᶜ := by
  rintro _ ⟨s, hs, rfl⟩ h
  rcases ends_of_cross d hfin σ (Ioo_subset_Icc_self hs) (Ne.symm hσ) h with h | h
  · exact hs.1.ne' h
  · exact hs.2.ne h

theorem in_Ioo {σ : S d hfin} (hσ : σ.1 ≠ m) (h : In d hfin m σ) :
    π d hfin σ '' Ioo 0 1 ⊆ (d m).D :=
  (isPreconnected_Ioo.image _ (continuousOn_Ioo d hfin σ)).subset_left_of_subset_union
    (d m).isOpen_D (d m).isClosed_E.isOpen_compl (disjoint_D_compl_E d m)
    ((Ioo_avoid d hfin m hσ).trans (compl_γ_subset d m))
    ⟨_, ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩, h⟩

theorem out_Ioo {σ : S d hfin} (hσ : σ.1 ≠ m) (h : ¬ In d hfin m σ) :
    π d hfin σ '' Ioo 0 1 ⊆ (d m).Eᶜ := by
  have hmid : π d hfin σ (1 / 2) ∈ (d m).Eᶜ := by
    rcases compl_γ_subset d m (Ioo_avoid d hfin m hσ ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩)
      with h' | h'
    · exact absurd h' h
    · exact h'
  exact (isPreconnected_Ioo.image _ (continuousOn_Ioo d hfin σ)).subset_right_of_subset_union
    (d m).isOpen_D (d m).isClosed_E.isOpen_compl (disjoint_D_compl_E d m)
    ((Ioo_avoid d hfin m hσ).trans (compl_γ_subset d m))
    ⟨_, ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩, hmid⟩

theorem Icc_subset_closure (σ : S d hfin) :
    π d hfin σ '' Icc 0 1 ⊆ closure (π d hfin σ '' Ioo 0 1) := by
  rw [← closure_Ioo (zero_ne_one' ℝ)]
  exact ContinuousOn.image_closure (by rw [closure_Ioo (zero_ne_one' ℝ)]; exact cont d hfin σ)

/-- An in segment lies in the closed disc. -/
theorem in_E {σ : S d hfin} (hσ : σ.1 ≠ m) (h : In d hfin m σ) :
    π d hfin σ '' Icc 0 1 ⊆ (d m).E :=
  (Icc_subset_closure d hfin σ).trans
    ((closure_mono ((in_Ioo d hfin m hσ h).trans (d m).D_subset_E)).trans
      (d m).isClosed_E.closure_subset)

/-- An out segment misses the open disc. -/
theorem out_not_D {σ : S d hfin} (hσ : σ.1 ≠ m) (h : ¬ In d hfin m σ) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) : π d hfin σ s ∉ (d m).D := by
  have h1 : π d hfin σ s ∈ closure (d m).Eᶜ :=
    closure_mono (out_Ioo d hfin m hσ h) (Icc_subset_closure d hfin σ ⟨s, hs, rfl⟩)
  have h2 : Disjoint (closure (d m).Eᶜ) (d m).D :=
    (disjoint_D_compl_E d m).symm.closure_left (d m).isOpen_D
  exact fun h3 => h2.ne_of_mem h1 h3 rfl

/-- A point shared by an in and an out segment lies on the circle. -/
theorem mixed_γ {σ σ' : S d hfin} (hσ : σ.1 ≠ m) (hσ' : σ'.1 ≠ m) (h : In d hfin m σ)
    (h' : ¬ In d hfin m σ') {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (he : π d hfin σ s = π d hfin σ' s') : π d hfin σ s ∈ (d m).γ := by
  have hE := in_E d hfin m hσ h ⟨s, hs, rfl⟩
  have hD := out_not_D d hfin m hσ' h' hs'
  rw [← he] at hD
  rw [(d m).E_eq_D_union_γ] at hE
  exact hE.resolve_left hD

end Classify

section System

variable (m : ι)

/-- The segments lying in the closed disc `m`. -/
abbrev Em := {σ : S d hfin // π d hfin σ '' Icc 0 1 ⊆ (d m).E}

/-- A segment seen in the plane through the chart at `m`. -/
noncomputable def pm (e : Em d hfin m) (s : ℝ) : Plane := cplx ((d m).φ (π d hfin e.1 s))

theorem pm_mem_source (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    π d hfin e.1 s ∈ (d m).φ.source :=
  E_subset_source d m (e.2 ⟨s, hs, rfl⟩)

theorem pm_eq_iff {e e' : Em d hfin m} {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) : pm d hfin m e s = pm d hfin m e' s' ↔
      π d hfin e.1 s = π d hfin e'.1 s' := by
  unfold pm
  constructor
  · intro h
    exact (d m).φ.injOn (pm_mem_source d hfin m e hs) (pm_mem_source d hfin m e' hs')
      (cplx.injective h)
  · intro h; rw [h]

/-- The chart edge system. -/
theorem sys : Chain.Sys (pm d hfin m) where
  cont e := cplx.continuous.comp_continuousOn
    (((d m).φ.continuousOn).comp (cont d hfin e.1) fun s hs => pm_mem_source d hfin m e hs)
  inj e s hs s' hs' h := injOn d hfin e.1 hs hs' ((pm_eq_iff d hfin m hs hs').1 h)
  meet e e' hne z hz hz' := by
    obtain ⟨s, hs, rfl⟩ := hz
    obtain ⟨s', hs', he⟩ := hz'
    rw [pm_eq_iff d hfin m hs' hs] at he
    rcases meet d hfin e'.1 e.1 s' s hs' hs he with h | ⟨-, h | h⟩
    · exact absurd (Subtype.ext h.1).symm hne
    · exact Or.inl (by rw [h])
    · exact Or.inr (by rw [h])

/-- A segment of circle `m`, as an edge of the chart system. -/
def cE (k : Fin (n d hfin m)) : Em d hfin m :=
  ⟨⟨m, k⟩, fun _ ⟨s, _, hs⟩ => hs ▸ (d m).γ_subset_E (π_mem_γ d hfin ⟨m, k⟩ s)⟩

/-- The boundary cycle: the segments of circle `m` in order. -/
noncomputable def J₀ : List (Em d hfin m × Bool) :=
  (List.finRange (n d hfin m)).map fun k => (cE d hfin m k, true)

/-- The vertices of circle `m` in the plane. -/
noncomputable def vJ (i : ℕ) : Plane := cplx ((d m).φ (pt d m (T d hfin m i)))

theorem J₀_length : (J₀ d hfin m).length = n d hfin m := by simp [J₀]

theorem pt_T_succ (i : ι) (k : ℕ) (hk : k < n d hfin i) :
    pt d i (T d hfin i (k + 1)) = pt d i (T d hfin i ((k + 1) % n d hfin i)) := by
  rcases Nat.lt_or_ge (k + 1) (n d hfin i) with h | h
  · rw [Nat.mod_eq_of_lt h]
  · have e : k + 1 = n d hfin i := by omega
    rw [e, Nat.mod_self, T_n, pt_eq_iff]
    exact ⟨1, by push_cast; ring⟩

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

theorem inside_J₀ :
    inside (Chain.pset (pm d hfin m) (J₀ d hfin m)) = ball (cplx (d m).c) (d m).ρ := by
  rw [pset_J₀, inside_sphere _ (d m).ρ_pos]

end System

end Segs

end MathlibExt.Rado
