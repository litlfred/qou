/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains

/-!
# Cutting a cycle of arcs along paths of arcs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S7.

This is `cut_arcs` with the combinatorics kept. The inside of a cycle `J₀` of arcs of an edge
system is cut along finitely many paths of arcs of the same system, each path running, apart from
its ends, through the part not yet cut, with its ends on `J₀` or on earlier paths. Then the uncut
part is the disjoint union of the insides of finitely many cycles, each made of edges of `J₀` and
of the paths.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

/-- The points of a list of paths. -/
def cutsUnion (L : List (List (E × Bool))) : Set Plane := {z | ∃ P ∈ L, z ∈ pset p P}

/-- A list of cuts of the inside of `J`, the head being the last cut: each path runs, apart from
its ends, through the part not cut by the paths after it in the list, and its ends lie on `J` or
on those paths. -/
def ValidChainCuts (J : Set Plane) : List (List (E × Bool)) → Prop
  | [] => True
  | P :: L => ValidChainCuts J L ∧ ∃ a b, IsPath p P a b ∧
      pset p P \ {a, b} ⊆ inside J \ cutsUnion p L ∧
      a ∈ J ∪ cutsUnion p L ∧ b ∈ J ∪ cutsUnion p L

variable {p}

@[simp] theorem cutsUnion_nil : cutsUnion p [] = ∅ := by simp [cutsUnion]

theorem cutsUnion_cons (P : List (E × Bool)) (L : List (List (E × Bool))) :
    cutsUnion p (P :: L) = cutsUnion p L ∪ pset p P := by
  ext z; simp [cutsUnion, or_comm]

theorem dset_subset_pset {ds : List (E × Bool)} {e : E} (he : e ∈ ds.map Prod.fst) (b : Bool) :
    dset p (e, b) ⊆ pset p ds := by
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 he
  intro z hz
  exact mem_pset.2 ⟨x, hx, hz⟩

variable (hs : Sys p)
include hs

/-- Two paths `a → b` and `b → a` meeting only at `a` and `b`, with no common edge, make a
cycle. -/
theorem IsPath.cycle_of_append : ∀ {ds es : List (E × Bool)} {a b : Plane}, IsPath p ds a b →
    IsPath p es b a → (∀ z ∈ pset p ds, z ∈ pset p es → z = a ∨ z = b) →
    (∀ e ∈ ds.map Prod.fst, e ∉ es.map Prod.fst) → IsCycle p (ds ++ es)
  | [], _, _, _, h, _, _, _ => h.elim
  | [d], es, a, b, ⟨ha, hb⟩, h2, _, hdisj => by
    refine ⟨by rw [ha, hb]; exact h2, hdisj _ (by simp)⟩
  | d :: d' :: r, es, a, b, ⟨ha, hr, hapath, hd⟩, h2, hmeet, hdisj => by
    show IsCycle p (d :: ((d' :: r) ++ es))
    refine ⟨IsPath.append hs (d' :: r) es (tgt p d) b (src p d) hr (by rw [ha]; exact h2)
      (fun z hz hz' => ?_) (fun e he => hdisj e (List.mem_cons_of_mem _ he)), ?_⟩
    · rcases hmeet z (Or.inr hz) hz' with h | h
      · exact absurd (h ▸ hz) hapath
      · exact h
    · rw [List.map_append, List.mem_append, not_or]
      exact ⟨hd, hdisj _ List.mem_cons_self⟩

omit hs in
theorem IsPath.exists_end : ∀ {ds : List (E × Bool)} {a b : Plane}, IsPath p ds a b →
    (∃ e, a = p e 0 ∨ a = p e 1)
  | [], _, _, h => h.elim
  | d :: r, a, b, h => by
    refine ⟨d.1, ?_⟩
    rw [← h.src_head]
    unfold src; split_ifs <;> simp

/-- **Chain-tracked cutting.** -/
theorem chain_cut_arcs {J₀ : List (E × Bool)} (hJ : IsCycle p J₀) :
    ∀ L : List (List (E × Bool)), ValidChainCuts p (pset p J₀) L →
      ∃ 𝒞 : Set (List (E × Bool)), 𝒞.Finite ∧
        (∀ C ∈ 𝒞, IsCycle p C ∧
          ∀ e ∈ C.map Prod.fst, e ∈ J₀.map Prod.fst ∨ ∃ Q ∈ L, e ∈ Q.map Prod.fst) ∧
        𝒞.PairwiseDisjoint (fun C => inside (pset p C)) ∧
        ⋃ C ∈ 𝒞, inside (pset p C) = inside (pset p J₀) \ cutsUnion p L
  | [], _ => ⟨{J₀}, finite_singleton _, by simp [hJ], pairwiseDisjoint_singleton _ _, by simp⟩
  | P :: L, ⟨hL, a, b, hPpath, hPin, ha, hb⟩ => by
    obtain ⟨𝒞, h𝒞, hjc, hdisj, hcov⟩ := chain_cut_arcs hJ L hL
    set J := pset p J₀
    set U := cutsUnion p L
    have hP := hPpath.arc hs
    -- every cycle of the family lies in `J ∪ U`
    have hCJU : ∀ C ∈ 𝒞, pset p C ⊆ J ∪ U := by
      intro C hC z hz
      obtain ⟨x, hx, hzx⟩ := mem_pset.1 hz
      rcases (hjc C hC).2 x.1 (List.mem_map_of_mem hx) with h | ⟨Q, hQ, h⟩
      · exact Or.inl (dset_subset_pset h x.2 hzx)
      · exact Or.inr ⟨Q, hQ, dset_subset_pset h x.2 hzx⟩
    have hopen : ∀ C ∈ 𝒞, IsOpen (inside (pset p C)) := fun C hC =>
      (jordan_curve_theorem ((hjc C hC).1.jordan hs)).isOpen_inside
    obtain ⟨C₀, hC₀, hIC₀⟩ := subset_of_pairwiseDisjoint_open hP.isPreconnected_diff hopen hdisj
      (hcov ▸ hPin) hP.nonempty_diff.some_mem
    have hC₀cyc := (hjc C₀ hC₀).1
    have hsep₀ := jordan_curve_theorem (hC₀cyc.jordan hs)
    have hcl : closure (inside (pset p C₀)) = inside (pset p C₀) ∪ pset p C₀ :=
      (IsRegionOf.inside _).closure_eq hsep₀
    have hin₀ : inside (pset p C₀) ⊆ inside J \ U := fun z hz => hcov.subset (mem_biUnion hC₀ hz)
    have hJU : ∀ z ∈ J ∪ U, z ∉ inside (pset p C₀) := by
      rintro z (hz | hz) hzin
      · exact inside_subset_compl (hin₀ hzin).1 hz
      · exact (hin₀ hzin).2 hz
    have hend : ∀ z ∈ J ∪ U, z ∈ closure (pset p P \ {a, b}) → z ∈ pset p C₀ := by
      intro z hz hzc
      rcases (hcl ▸ closure_mono hIC₀ hzc : z ∈ inside (pset p C₀) ∪ pset p C₀) with h | h
      · exact absurd h (hJU z hz)
      · exact h
    have haC := hend a ha hP.left_mem_closure_diff
    have hbC := hend b hb hP.right_mem_closure_diff
    -- `a` and `b` are vertices of `C₀`
    have haV := hC₀cyc.mem_src hs hPpath.exists_end haC
    obtain ⟨d, r, hcyc, hda, hpset, hfst⟩ := hC₀cyc.exists_rotate hs haV
    have hbV : b ∈ (d :: r).map (src p) := by
      rw [← hpset] at hbC
      exact hcyc.mem_src hs (hPpath.rev hs _ _ _).exists_end hbC
    obtain ⟨P₁, P₂, hP₁, hP₂, hcut, hf₁, hf₂⟩ := hcyc.cutPair hs hbV (by rw [hda]; exact hP.ne.symm)
    rw [hda, hpset] at hcut
    rw [hda] at hP₁ hP₂
    obtain ⟨hpart, hdis12, -, -⟩ := crosscut_theorem_general hP hIC₀ hcut
    -- the path meets `C₀` only at its ends, and shares no edge with it
    have hmeet : ∀ z ∈ pset p C₀, z ∈ pset p P → z = a ∨ z = b := by
      intro z hzC hzP
      by_contra h
      push_neg at h
      exact inside_subset_compl (hIC₀ ⟨hzP, by simp [h.1, h.2]⟩) hzC
    have hedge : ∀ e ∈ C₀.map Prod.fst, e ∉ P.map Prod.fst := by
      intro e he heP
      have hsub : dset p (e, true) ⊆ {a, b} := fun z hz =>
        hmeet z (dset_subset_pset he true hz) (dset_subset_pset heP true hz)
      exact (dset_infinite hs (e, true)) ((toFinite _).subset hsub)
    have hA₁ : pset p P₁ ⊆ pset p C₀ := hcut.fst_subset
    have hA₂ : pset p P₂ ⊆ pset p C₀ := by rw [← hcut.union_eq]; exact subset_union_right
    have hf₁' : ∀ e ∈ P₁.map Prod.fst, e ∈ C₀.map Prod.fst := fun e he => (hfst e).1 (hf₁ e he)
    have hf₂' : ∀ e ∈ P₂.map Prod.fst, e ∈ C₀.map Prod.fst := fun e he => (hfst e).1 (hf₂ e he)
    -- the two new cycles
    have hN₁ : IsCycle p (P₁ ++ Chain.rev P) := by
      refine IsPath.cycle_of_append hs hP₁ (hPpath.rev hs _ _ _) (fun z hz hz' => ?_)
        (fun e he he' => hedge e (hf₁' e he) ?_)
      · rw [pset_rev] at hz'; exact hmeet z (hA₁ hz) hz'
      · rw [map_fst_rev, List.mem_reverse] at he'; exact he'
    have hN₂ : IsCycle p (P₂ ++ P) := by
      refine IsPath.cycle_of_append hs hP₂ hPpath (fun z hz hz' => ?_)
        (fun e he he' => hedge e (hf₂' e he) he')
      exact (hmeet z (hA₂ hz) hz').symm
    have hps₁ : pset p (P₁ ++ Chain.rev P) = pset p P₁ ∪ pset p P := by
      rw [pset_append, pset_rev]
    have hps₂ : pset p (P₂ ++ P) = pset p P₂ ∪ pset p P := pset_append _ _
    have hsub₁ : inside (pset p (P₁ ++ Chain.rev P)) ⊆ inside (pset p C₀) := fun z hz =>
      (hpart.symm.subset (Or.inl (hps₁ ▸ hz))).1
    have hsub₂ : inside (pset p (P₂ ++ P)) ⊆ inside (pset p C₀) := fun z hz =>
      (hpart.symm.subset (Or.inr (hps₂ ▸ hz))).1
    set 𝒞' : Set (List (E × Bool)) := insert (P₁ ++ Chain.rev P) (insert (P₂ ++ P) (𝒞 \ {C₀}))
    have hold : ∀ C ∈ 𝒞 \ {C₀}, Disjoint (inside (pset p C)) (inside (pset p C₀)) :=
      fun C hC => hdisj hC.1 hC₀ hC.2
    have hold_edge : ∀ e ∈ C₀.map Prod.fst,
        e ∈ J₀.map Prod.fst ∨ ∃ Q ∈ P :: L, e ∈ Q.map Prod.fst := fun e he =>
      ((hjc C₀ hC₀).2 e he).imp id fun ⟨Q, hQ, h⟩ => ⟨Q, List.mem_cons_of_mem _ hQ, h⟩
    refine ⟨𝒞', ((h𝒞.diff).insert _).insert _, ?_, ?_, ?_⟩
    · rintro C (rfl | rfl | ⟨hC, -⟩)
      · refine ⟨hN₁, fun e he => ?_⟩
        rw [List.map_append, List.mem_append] at he
        rcases he with he | he
        · exact hold_edge e (hf₁' e he)
        · rw [map_fst_rev, List.mem_reverse] at he
          exact Or.inr ⟨P, List.mem_cons_self, he⟩
      · refine ⟨hN₂, fun e he => ?_⟩
        rw [List.map_append, List.mem_append] at he
        rcases he with he | he
        · exact hold_edge e (hf₂' e he)
        · exact Or.inr ⟨P, List.mem_cons_self, he⟩
      · exact ⟨(hjc C hC).1, fun e he => ((hjc C hC).2 e he).imp id
          fun ⟨Q, hQ, h⟩ => ⟨Q, List.mem_cons_of_mem _ hQ, h⟩⟩
    · have key : ∀ C ∈ 𝒞 \ {C₀}, ∀ D : List (E × Bool), inside (pset p D) ⊆ inside (pset p C₀) →
          Disjoint (inside (pset p C)) (inside (pset p D)) :=
        fun C hC D hD => (hold C hC).mono_right hD
      have h12 : Disjoint (inside (pset p (P₁ ++ Chain.rev P))) (inside (pset p (P₂ ++ P))) := by
        rw [hps₁, hps₂]; exact hdis12
      rintro X hX Y hY hXY
      rcases hX with rfl | rfl | hX <;> rcases hY with rfl | rfl | hY
      · exact absurd rfl hXY
      · exact h12
      · exact (key Y hY _ hsub₁).symm
      · exact h12.symm
      · exact absurd rfl hXY
      · exact (key Y hY _ hsub₂).symm
      · exact key X hX _ hsub₁
      · exact key X hX _ hsub₂
      · exact hdisj hX.1 hY.1 hXY
    · rw [cutsUnion_cons]
      ext z
      simp only [𝒞', mem_iUnion, mem_insert_iff, exists_prop, mem_diff, mem_singleton_iff,
        mem_union, not_or]
      constructor
      · rintro ⟨C, hC, hzC⟩
        rcases hC with rfl | rfl | ⟨hC, hCne⟩
        · have := hpart.symm.subset (Or.inl (hps₁ ▸ hzC))
          exact ⟨(hin₀ this.1).1, (hin₀ this.1).2, this.2⟩
        · have := hpart.symm.subset (Or.inr (hps₂ ▸ hzC))
          exact ⟨(hin₀ this.1).1, (hin₀ this.1).2, this.2⟩
        · have hz : z ∈ inside J \ U := hcov.subset (mem_biUnion hC hzC)
          refine ⟨hz.1, hz.2, fun hzP => ?_⟩
          by_cases hzab : z ∈ ({a, b} : Set Plane)
          · rcases hzab with rfl | rfl
            · exact ha.elim (fun h => inside_subset_compl hz.1 h) hz.2
            · exact hb.elim (fun h => inside_subset_compl hz.1 h) hz.2
          · exact disjoint_left.1 (hold C ⟨hC, hCne⟩) hzC (hIC₀ ⟨hzP, hzab⟩)
      · rintro ⟨hzJ, hzU, hzP⟩
        obtain ⟨C, hC, hzC⟩ := mem_iUnion₂.1 (hcov.symm.subset (⟨hzJ, hzU⟩ : z ∈ inside J \ U))
        by_cases hCC : C = C₀
        · subst hCC
          rcases hpart.subset (⟨hzC, hzP⟩ : z ∈ inside (pset p C) \ pset p P) with h | h
          · exact ⟨_, Or.inl rfl, hps₁ ▸ h⟩
          · exact ⟨_, Or.inr (Or.inl rfl), hps₂ ▸ h⟩
        · exact ⟨C, Or.inr (Or.inr ⟨hC, hCC⟩), hzC⟩

end Chain

end MathlibExt.Rado
