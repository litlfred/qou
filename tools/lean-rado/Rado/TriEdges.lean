/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.Assembly
import Rado.FanEdges

/-!
# Each edge of the assembled triangulation lies in exactly two triangles

Bean `qou-eutb`: towards the Euler number of a closed surface from Radó's triangulation.

The triangles of a cell structure are the fan triangles of its cells, carried to the common
vertex set. If every segment occurs exactly twice among the boundary sectors of the cells, then
every edge lies in exactly two triangles. A spoke (centre to boundary vertex) belongs to one
cell, because the centre is in the open cell, and lies in two fan triangles of it. A rim edge
joins the two ends of a boundary sector, so it determines the segment of that sector (at most one
segment joins two points), and the triangles holding it are the fan triangles over the sectors
carrying that segment.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Complex

namespace CellStructure

open scoped Classical

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

/-- The fan triangle over sector `k` of cell `f`. -/
noncomputable def tri (f : C.F) (k : Fin (C.m f)) : Finset C.V :=
  (Fan.face (C.m f) (C.m_pos f) k).image (C.ιV f)

theorem K_eq : C.K = Finset.univ.image fun p : Σ f, Fin (C.m f) => C.tri p.1 p.2 := by
  ext t
  rw [mem_K, Finset.mem_image]
  constructor
  · rintro ⟨f, t', ht', rfl⟩
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht'
    exact ⟨⟨f, k⟩, Finset.mem_univ _, rfl⟩
  · rintro ⟨⟨f, k⟩, -, rfl⟩
    exact ⟨f, _, Finset.mem_image_of_mem _ (Finset.mem_univ k), rfl⟩

/-- A centre is the centre of one cell only, and is no boundary vertex. -/
theorem centre_eq {f g : C.F} {o : Option (Fin (C.m f))} (h : C.ι g none = C.ι f o) :
    g = f ∧ o = none := by
  obtain ⟨w, hw, hwo⟩ := C.ι_eq_Φ f o
  have hgf : g = f := C.open_disj g f 0 w (by simp) hw (h.trans hwo)
  subst hgf
  exact ⟨rfl, (C.ι_injective g h).symm⟩

theorem none_mem_face (f : C.F) (k : Fin (C.m f)) : none ∈ Fan.face (C.m f) (C.m_pos f) k := by
  simp [Fan.face]

theorem tri_injective : Function.Injective fun p : Σ f, Fin (C.m f) => C.tri p.1 p.2 := by
  rintro ⟨f, k⟩ ⟨g, l⟩ h
  simp only at h
  have hmem : C.ιV f none ∈ C.tri g l := h ▸ Finset.mem_image_of_mem _ (C.none_mem_face f k)
  obtain ⟨o, -, ho⟩ := Finset.mem_image.1 hmem
  obtain ⟨rfl, -⟩ := C.centre_eq (congrArg Subtype.val ho).symm
  have := Finset.image_injective (C.ιV_injective f) h
  rw [Fan.face_injective (C.three_le f) this]

theorem image_subset_tri_iff (f : C.F) (k : Fin (C.m f)) (s : Finset (Option (Fin (C.m f)))) :
    s.image (C.ιV f) ⊆ C.tri f k ↔ s ⊆ Fan.face (C.m f) (C.m_pos f) k :=
  Finset.image_subset_image_iff (C.ιV_injective f)

/-- Counting triangles through a set of vertices is counting sectors. -/
theorem card_K_filter (e : Finset C.V) :
    (C.K.filter fun t => e ⊆ t).card =
      (Finset.univ.filter fun p : Σ f, Fin (C.m f) => e ⊆ C.tri p.1 p.2).card := by
  rw [K_eq, Finset.filter_image, Finset.card_image_of_injective _ C.tri_injective]

/-- A spoke lies in exactly two triangles. -/
theorem card_spoke (f : C.F) (j : Fin (C.m f)) :
    (C.K.filter fun t => ({C.ιV f none, C.ιV f (some j)} : Finset C.V) ⊆ t).card = 2 := by
  rw [card_K_filter]
  have hs : ({C.ιV f none, C.ιV f (some j)} : Finset C.V) =
      ({none, some j} : Finset (Option (Fin (C.m f)))).image (C.ιV f) := by simp
  have h2 : (Finset.univ.filter fun l : Fin (C.m f) =>
      ({none, some j} : Finset (Option (Fin (C.m f)))) ⊆ Fan.face (C.m f) (C.m_pos f) l).card = 2 := by
    rw [← Fan.card_faces_filter (C.three_le f)]
    exact Fan.card_faces_spoke (C.three_le f) j
  rw [← h2]
  symm
  refine Finset.card_bij (fun l _ => (⟨f, l⟩ : Σ f, Fin (C.m f))) ?_ ?_ ?_
  · intro l hl
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
    rw [hs, image_subset_tri_iff]; exact hl
  · intro l _ l' _ h
    simpa using h
  · rintro ⟨g, l⟩ hgl
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hgl
    have hmem : C.ιV f none ∈ C.tri g l := hgl (by simp)
    obtain ⟨o, -, ho⟩ := Finset.mem_image.1 hmem
    obtain ⟨rfl, -⟩ := C.centre_eq (congrArg Subtype.val ho).symm
    refine ⟨l, ?_, rfl⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rw [← image_subset_tri_iff, ← hs]; exact hgl

theorem ι_succ_eq (f : C.F) (i : Fin (C.m f)) :
    C.ι f (some (Fan.succ (C.m_pos f) i)) = orient C.π (C.bd f i) 1 := by
  rw [← C.Φ_bd f i 1 ⟨zero_le_one, le_rfl⟩]
  show C.Φ f (cis (((Fan.succ (C.m_pos f) i : ℕ) : ℝ) * Fan.α (C.m f))) = _
  rw [cis_succ (C.m_pos f) i]

/-- The two ends of a boundary sector are the two ends of its segment. -/
theorem sector_ends (f : C.F) (i : Fin (C.m f)) :
    ({C.ι f (some i), C.ι f (some (Fan.succ (C.m_pos f) i))} : Set X) =
      {C.π (C.bd f i).1 0, C.π (C.bd f i).1 1} := by
  rw [C.ι_some_eq, C.ι_succ_eq]
  unfold orient
  split_ifs
  · rfl
  · simp only [sub_zero, sub_self]; exact Set.pair_comm _ _

omit [TopologicalSpace X] in
theorem pair_eq_of_mem {a b c d : X} (hab : a ≠ b) (ha : a = c ∨ a = d) (hb : b = c ∨ b = d) :
    ({a, b} : Set X) = {c, d} := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact absurd rfl hab
  · rfl
  · exact Set.pair_comm _ _
  · exact absurd rfl hab

/-- A rim edge lies in the fan triangles over exactly the sectors carrying its segment. -/
theorem rim_subset_tri_iff (f : C.F) (j : Fin (C.m f)) (g : C.F) (l : Fin (C.m g)) :
    ({C.ιV f (some j), C.ιV f (some (Fan.succ (C.m_pos f) j))} : Finset C.V) ⊆ C.tri g l ↔
      (C.bd g l).1 = (C.bd f j).1 := by
  have hface : ∀ o ∈ Fan.face (C.m g) (C.m_pos g) l, o ≠ none →
      o = some l ∨ o = some (Fan.succ (C.m_pos g) l) := by
    intro o ho hne
    simp only [Fan.face, Finset.mem_insert, Finset.mem_singleton] at ho
    rcases ho with h | h | h
    · exact absurd h hne
    · exact Or.inl h
    · exact Or.inr h
  constructor
  · intro h
    have hend : ∀ o' : Option (Fin (C.m f)), o' ≠ none → C.ιV f o' ∈ C.tri g l →
        C.ι f o' = C.ι g (some l) ∨ C.ι f o' = C.ι g (some (Fan.succ (C.m_pos g) l)) := by
      intro o' hne hmem
      obtain ⟨o, ho, heq⟩ := Finset.mem_image.1 hmem
      have heq' : C.ι g o = C.ι f o' := congrArg Subtype.val heq
      have hon : o ≠ none := by
        rintro rfl
        exact hne (C.centre_eq heq').2
      rcases hface o ho hon with rfl | rfl
      · exact Or.inl heq'.symm
      · exact Or.inr heq'.symm
    have h1 := hend (some j) (by simp) (h (by simp))
    have h2 := hend (some (Fan.succ (C.m_pos f) j)) (by simp) (h (by simp))
    have hne : C.ι f (some j) ≠ C.ι f (some (Fan.succ (C.m_pos f) j)) := fun e =>
      Fan.succ_ne_self (by linarith [C.three_le f]) j (Option.some.inj (C.ι_injective f e)).symm
    have hp := pair_eq_of_mem hne h1 h2
    rw [C.sector_ends f j, C.sector_ends g l] at hp
    exact C.nomulti _ _ hp.symm
  · intro h
    have hp := C.sector_ends g l
    rw [h, ← C.sector_ends f j] at hp
    have hin : ∀ o' : Option (Fin (C.m f)),
        C.ι f o' ∈ ({C.ι f (some j), C.ι f (some (Fan.succ (C.m_pos f) j))} : Set X) →
        C.ιV f o' ∈ C.tri g l := by
      intro o' ho'
      rw [← hp] at ho'
      rcases ho' with ho' | ho'
      · exact Finset.mem_image.2 ⟨some l, by simp [Fan.face], Subtype.ext ho'.symm⟩
      · rw [Set.mem_singleton_iff] at ho'
        exact Finset.mem_image.2 ⟨some (Fan.succ (C.m_pos g) l), by simp [Fan.face],
          Subtype.ext ho'.symm⟩
    intro v hv
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl
    · exact hin _ (Or.inl rfl)
    · exact hin _ (Or.inr rfl)

/-- A cell structure in which every segment borders exactly two cell sides. -/
def TwoSided : Prop :=
  ∀ σ : C.S, (Finset.univ.filter fun p : Σ f, Fin (C.m f) => (C.bd p.1 p.2).1 = σ).card = 2

/-- A rim edge lies in exactly two triangles. -/
theorem card_rim (h2 : C.TwoSided) (f : C.F) (j : Fin (C.m f)) :
    (C.K.filter fun t =>
      ({C.ιV f (some j), C.ιV f (some (Fan.succ (C.m_pos f) j))} : Finset C.V) ⊆ t).card = 2 := by
  rw [card_K_filter, ← h2 (C.bd f j).1]
  congr 1
  exact Finset.filter_congr fun p _ => C.rim_subset_tri_iff f j p.1 p.2

/-- **Every edge lies in exactly two triangles.** -/
theorem card_edge (h2 : C.TwoSided) {e : Finset C.V}
    (he : e ∈ C.K.biUnion fun t => t.powersetCard 2) :
    (C.K.filter fun t => e ⊆ t).card = 2 := by
  obtain ⟨t, ht, het⟩ := Finset.mem_biUnion.1 he
  rw [Finset.mem_powersetCard] at het
  rw [K_eq, Finset.mem_image] at ht
  obtain ⟨⟨f, k⟩, -, rfl⟩ := ht
  obtain ⟨hsub, hcard⟩ := het
  obtain ⟨s, hs, rfl⟩ := Finset.subset_image_iff.1 hsub
  rw [Finset.card_image_of_injective _ (C.ιV_injective f)] at hcard
  obtain ⟨x, y, hxy, rfl⟩ := Finset.card_eq_two.1 hcard
  have hx := hs (by simp : x ∈ ({x, y} : Finset _))
  have hy := hs (by simp : y ∈ ({x, y} : Finset _))
  simp only [Fan.face, Finset.mem_insert, Finset.mem_singleton] at hx hy
  simp only [Finset.image_insert, Finset.image_singleton]
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl
  · exact absurd rfl hxy
  · exact C.card_spoke f k
  · exact C.card_spoke f _
  · rw [Finset.pair_comm]; exact C.card_spoke f k
  · exact absurd rfl hxy
  · exact C.card_rim h2 f k
  · rw [Finset.pair_comm]; exact C.card_spoke f _
  · rw [Finset.pair_comm]; exact C.card_rim h2 f k
  · exact absurd rfl hxy

end CellStructure

end MathlibExt.Rado
