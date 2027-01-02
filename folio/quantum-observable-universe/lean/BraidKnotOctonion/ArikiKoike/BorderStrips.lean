import BraidKnotOctonion.ArikiKoike.SkewResidues
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite

/-!
# The connected components of a skew shape

Two boxes of a skew shape `P` are adjacent if they share an edge. `strip P K` is the set of boxes of the
connected component `K`. A connected component has exactly one box with no box above it and none to its right,
its last box in the first row (`card_ends`). If `P` contains no `2 × 2` block, a component is a border strip:
the boxes of `K` with a box to the left number one less than the columns of `K` (`card_hasLeft`), and those with a
box above number one less than the rows of `K` (`card_hasUp`).
-/

set_option autoImplicit false

namespace ArikiKoike

variable {ι : Type*}

/-- The box below. -/
def Box.down (b : Box ι) : Box ι := ⟨b.comp, b.row + 1, b.col⟩

/-- Two boxes are adjacent if they share an edge. -/
def boxGraph (P : Finset (Box ι)) : SimpleGraph P :=
  SimpleGraph.fromRel fun a b => (b : Box ι) = (a : Box ι).right ∨ (b : Box ι) = (a : Box ι).down

/-- The boxes with no box above and none to the right. -/
def IsEnd (P : Finset (Box ι)) (b : Box ι) : Prop := ¬ HasUp P b ∧ b.right ∉ P

variable [DecidableEq ι]

instance (P : Finset (Box ι)) : DecidableRel (boxGraph P).Adj := fun a b =>
  decidable_of_iff _ (SimpleGraph.fromRel_adj _ a b).symm

instance (P : Finset (Box ι)) : DecidablePred (IsEnd P) := fun _ => instDecidableAnd

/-- **The boxes of a connected component.** -/
def strip (P : Finset (Box ι)) (K : (boxGraph P).ConnectedComponent) : Finset (Box ι) :=
  (P.attach.filter fun b => b ∈ K.supp).map (Function.Embedding.subtype _)

variable {P : Finset (Box ι)} {K : (boxGraph P).ConnectedComponent}

theorem mem_strip {b : Box ι} :
    b ∈ strip P K ↔ ∃ h : b ∈ P, (boxGraph P).connectedComponentMk ⟨b, h⟩ = K := by
  simp [strip, SimpleGraph.ConnectedComponent.mem_supp_iff]

theorem mem_of_mem_strip {b : Box ι} (h : b ∈ strip P K) : b ∈ P := (mem_strip.1 h).1

omit [DecidableEq ι] in
theorem adj_left {b : Box ι} (hb : b ∈ P) (h : HasLeft P b) : (boxGraph P).Adj ⟨b.left, h.2⟩ ⟨b, hb⟩ := by
  have e : b = b.left.right := Box.ext rfl rfl (by have := h.1; simp only [Box.left, Box.right]; omega)
  refine (SimpleGraph.fromRel_adj _ _ _).2 ⟨fun h' => ?_, Or.inl (Or.inl e)⟩
  have := congrArg (fun x : P => x.1.col) h'
  have := h.1
  simp only [Box.left] at *; omega

omit [DecidableEq ι] in
theorem adj_up {b : Box ι} (hb : b ∈ P) (h : HasUp P b) : (boxGraph P).Adj ⟨b.up, h.2⟩ ⟨b, hb⟩ := by
  have e : b = b.up.down := Box.ext rfl (by have := h.1; simp only [Box.up, Box.down]; omega) rfl
  refine (SimpleGraph.fromRel_adj _ _ _).2 ⟨fun h' => ?_, Or.inl (Or.inr e)⟩
  have := congrArg (fun x : P => x.1.row) h'
  have := h.1
  simp only [Box.up] at *; omega

omit [DecidableEq ι] in
/-- Comparable boxes of a skew shape are connected. -/
theorem reachable_of_le (hP : IsSkew P) {a : Box ι} (ha : a ∈ P) :
    ∀ (N : ℕ) (b : Box ι) (hb : b ∈ P), a ≤ b → b.row + b.col ≤ a.row + a.col + N →
      (boxGraph P).Reachable ⟨a, ha⟩ ⟨b, hb⟩ := by
  intro N
  induction N with
  | zero =>
    intro b hb h hN
    have : a = b := Box.ext h.1 (by have := h.2.1; have := h.2.2; omega)
      (by have := h.2.1; have := h.2.2; omega)
    subst this; exact SimpleGraph.Reachable.refl _
  | succ N ih =>
    intro b hb h hN
    obtain ⟨h1, h2, h3⟩ := h
    by_cases hr : a.row < b.row
    · have hle : a ≤ b.up := ⟨h1, by change a.row ≤ b.row - 1; omega, h3⟩
      have hu : HasUp P b := ⟨by omega, hP a ha b hb _ hle ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩
      exact (ih _ hu.2 hle (by simp only [Box.up]; omega)).trans (adj_up hb hu).reachable
    by_cases hc : a.col < b.col
    · have hle : a ≤ b.left := ⟨h1, h2, by change a.col ≤ b.col - 1; omega⟩
      have hu : HasLeft P b := ⟨by omega, hP a ha b hb _ hle ⟨rfl, le_rfl, Nat.sub_le _ _⟩⟩
      exact (ih _ hu.2 hle (by simp only [Box.left]; omega)).trans (adj_left hb hu).reachable
    · have : a = b := Box.ext h1 (by omega) (by omega)
      subst this; exact SimpleGraph.Reachable.refl _

theorem mem_strip_of_le (hP : IsSkew P) {a b : Box ι} (ha : a ∈ P) (hb : b ∈ P) (h : a ≤ b) :
    a ∈ strip P K ↔ b ∈ strip P K := by
  have e : (boxGraph P).connectedComponentMk ⟨a, ha⟩ = (boxGraph P).connectedComponentMk ⟨b, hb⟩ :=
    SimpleGraph.ConnectedComponent.sound (reachable_of_le hP ha _ b hb h (Nat.le_add_left _ _))
  rw [mem_strip, mem_strip]
  exact ⟨fun ⟨_, h⟩ => ⟨hb, e ▸ h⟩, fun ⟨_, h⟩ => ⟨ha, e.trans h⟩⟩

omit [DecidableEq ι] in
/-- What is preserved by each step holds along a path. -/
theorem of_reachable {Φ : Box ι → Prop} (h : ∀ a b : P, (boxGraph P).Adj a b → Φ a → Φ b) {a b : P}
    (hab : (boxGraph P).Reachable a b) (ha : Φ a) : Φ b := by
  obtain ⟨w⟩ := hab
  induction w with
  | nil => exact ha
  | cons e _ ih => exact ih (h _ _ e ha)

theorem reachable_strip {a b : Box ι} (ha : a ∈ strip P K) (hb : b ∈ strip P K) :
    (boxGraph P).Reachable ⟨a, mem_of_mem_strip ha⟩ ⟨b, mem_of_mem_strip hb⟩ := by
  obtain ⟨_, ha⟩ := mem_strip.1 ha
  obtain ⟨_, hb⟩ := mem_strip.1 hb
  exact SimpleGraph.ConnectedComponent.exact (ha.trans hb.symm)

theorem comp_eq {a b : Box ι} (ha : a ∈ strip P K) (hb : b ∈ strip P K) : a.comp = b.comp := by
  refine (of_reachable (Φ := fun x => a.comp = x.comp) (fun x y h e => e.trans ?_)
    (reachable_strip ha hb) rfl)
  rcases ((SimpleGraph.fromRel_adj _ _ _).1 h).2 with (h | h) | (h | h) <;> rw [h] <;> rfl

omit [DecidableEq ι] in
/-- To the right of an end there is no box of its component. -/
theorem col_le_step (hP : IsSkew P) {x : Box ι} (hx : x ∈ P) (he : IsEnd P x) (a b : P)
    (h : (boxGraph P).Adj a b) (ha : x.comp = a.1.comp ∧ a.1.col ≤ x.col) :
    x.comp = b.1.comp ∧ b.1.col ≤ x.col := by
  obtain ⟨a, haP⟩ := a
  obtain ⟨b, hbP⟩ := b
  rcases ((SimpleGraph.fromRel_adj _ _ _).1 h).2 with (h | h) | (h | h) <;> simp only at h ha ⊢
  · subst h
    refine ⟨ha.1, ?_⟩
    by_contra hc
    have hc : a.col = x.col := by simp only [Box.right] at hc; omega
    have hr : x.row ≤ a.row := by
      by_contra hr
      exact he.1 ⟨by omega, hP a haP x hx _ ⟨ha.1.symm, by change a.row ≤ x.row - 1; omega, hc.le⟩
        ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩
    exact he.2 (hP x hx _ hbP _ ⟨rfl, le_rfl, Nat.le_succ _⟩
      ⟨ha.1, hr, by change x.col + 1 ≤ a.col + 1; omega⟩)
  · subst h; exact ha
  · subst h; exact ⟨ha.1, (Nat.le_succ _).trans ha.2⟩
  · subst h; exact ha

omit [DecidableEq ι] in
/-- A column of a skew shape has one box with no box above it. -/
theorem top_unique (hP : IsSkew P) {x y : Box ι} (hx : x ∈ P) (hy : y ∈ P) (hux : ¬ HasUp P x)
    (huy : ¬ HasUp P y) (hc : x.comp = y.comp) (h : x.col = y.col) : x = y := by
  have key : ∀ {x y : Box ι}, x ∈ P → y ∈ P → ¬ HasUp P y → x.comp = y.comp → x.col = y.col →
      ¬ x.row < y.row := fun {x y} hx hy hu hc h hr => hu ⟨by omega, hP x hx y hy _
    ⟨hc, by change x.row ≤ y.row - 1; omega, h.le⟩ ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩
  exact Box.ext hc (le_antisymm (not_lt.1 (key hy hx hux hc.symm h.symm)) (not_lt.1 (key hx hy huy hc h))) h

omit [DecidableEq ι] in
/-- A row of a skew shape has one box with no box to its left. -/
theorem first_unique (hP : IsSkew P) {x y : Box ι} (hx : x ∈ P) (hy : y ∈ P) (hux : ¬ HasLeft P x)
    (huy : ¬ HasLeft P y) (hc : x.comp = y.comp) (h : x.row = y.row) : x = y := by
  have key : ∀ {x y : Box ι}, x ∈ P → y ∈ P → ¬ HasLeft P y → x.comp = y.comp → x.row = y.row →
      ¬ x.col < y.col := fun {x y} hx hy hu hc h hr => hu ⟨by omega, hP x hx y hy _
    ⟨hc, h.le, by change x.col ≤ y.col - 1; omega⟩ ⟨rfl, le_rfl, Nat.sub_le _ _⟩⟩
  exact Box.ext hc h (le_antisymm (not_lt.1 (key hy hx hux hc.symm h.symm)) (not_lt.1 (key hx hy huy hc h)))

/-- A component has one end. -/
theorem end_unique (hP : IsSkew P) {x y : Box ι} (hx : x ∈ strip P K) (hy : y ∈ strip P K)
    (hex : IsEnd P x) (hey : IsEnd P y) : x = y := by
  have h1 := of_reachable (Φ := fun b => x.comp = b.comp ∧ b.col ≤ x.col) (col_le_step hP (mem_of_mem_strip hx) hex) (reachable_strip hx hy) ⟨rfl, le_rfl⟩
  have h2 := of_reachable (Φ := fun b => y.comp = b.comp ∧ b.col ≤ y.col) (col_le_step hP (mem_of_mem_strip hy) hey) (reachable_strip hy hx) ⟨rfl, le_rfl⟩
  exact top_unique hP (mem_of_mem_strip hx) (mem_of_mem_strip hy) hex.1 hey.1 h1.1 (le_antisymm h2.2 h1.2)

theorem strip_nonempty (K : (boxGraph P).ConnectedComponent) : (strip P K).Nonempty := by
  induction K using SimpleGraph.ConnectedComponent.ind with
  | h v => exact ⟨v.1, mem_strip.2 ⟨v.2, rfl⟩⟩

theorem exists_end (hP : IsSkew P) (K : (boxGraph P).ConnectedComponent) : ∃ x ∈ strip P K, IsEnd P x := by
  obtain ⟨a, ha, hmin⟩ := (strip P K).exists_min_image Box.row (strip_nonempty K)
  obtain ⟨b, hb, hmax⟩ := ((strip P K).filter fun b => b.row = a.row).exists_max_image Box.col
    ⟨a, by simp [ha]⟩
  obtain ⟨hbK, hbr⟩ := Finset.mem_filter.1 hb
  refine ⟨b, hbK, fun h => ?_, fun h => ?_⟩
  · have := hmin _ ((mem_strip_of_le hP h.2 (mem_of_mem_strip hbK) ⟨rfl, Nat.sub_le _ _, le_rfl⟩).2 hbK)
    have := h.1
    simp only [Box.up] at *; omega
  · have := hmax b.right (Finset.mem_filter.2 ⟨(mem_strip_of_le hP (mem_of_mem_strip hbK) h
      ⟨rfl, le_rfl, Nat.le_succ _⟩).1 hbK, hbr⟩)
    simp only [Box.right] at this; omega

/-- **The ends of a skew shape number its connected components.** -/
theorem card_ends (hP : IsSkew P) :
    (P.filter (IsEnd P)).card = Fintype.card (boxGraph P).ConnectedComponent := by
  rw [← Finset.card_univ]
  refine Finset.card_bij (fun b hb => (boxGraph P).connectedComponentMk ⟨b, (Finset.mem_filter.1 hb).1⟩)
    (fun _ _ => Finset.mem_univ _) (fun x hx y hy h => ?_) (fun K _ => ?_)
  · exact end_unique hP (mem_strip.2 ⟨_, h⟩) (mem_strip.2 ⟨_, rfl⟩) (Finset.mem_filter.1 hx).2
      (Finset.mem_filter.1 hy).2
  · obtain ⟨x, hx, he⟩ := exists_end hP K
    obtain ⟨h, e⟩ := mem_strip.1 hx
    exact ⟨x, Finset.mem_filter.2 ⟨h, he⟩, e⟩

/-- The columns of a component: one box with no box above it in each. -/
theorem card_cols (hP : IsSkew P) (K : (boxGraph P).ConnectedComponent) :
    ((strip P K).filter fun b => ¬ HasUp P b).card = ((strip P K).image Box.col).card := by
  rw [← Finset.card_image_of_injOn (f := Box.col) (s := (strip P K).filter fun b => ¬ HasUp P b)]
  · congr 1
    refine Finset.Subset.antisymm (Finset.image_subset_image (Finset.filter_subset _ _)) fun c hc => ?_
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hc
    obtain ⟨a, ha, hmin⟩ := ((strip P K).filter fun a => a.col = b.col).exists_min_image Box.row
      ⟨b, by simp [hb]⟩
    obtain ⟨haK, hac⟩ := Finset.mem_filter.1 ha
    refine Finset.mem_image.2 ⟨a, Finset.mem_filter.2 ⟨haK, fun h => ?_⟩, hac⟩
    have := hmin a.up (Finset.mem_filter.2 ⟨(mem_strip_of_le hP h.2 (mem_of_mem_strip haK)
      ⟨rfl, Nat.sub_le _ _, le_rfl⟩).2 haK, hac⟩)
    have := h.1
    simp only [Box.up] at *; omega
  · intro x hx y hy h
    obtain ⟨hx, hx'⟩ := Finset.mem_filter.1 hx
    obtain ⟨hy, hy'⟩ := Finset.mem_filter.1 hy
    exact top_unique hP (mem_of_mem_strip hx) (mem_of_mem_strip hy) hx' hy' (comp_eq hx hy) h

/-- The rows of a component: one box with no box to its left in each. -/
theorem card_rows (hP : IsSkew P) (K : (boxGraph P).ConnectedComponent) :
    ((strip P K).filter fun b => ¬ HasLeft P b).card = ((strip P K).image Box.row).card := by
  rw [← Finset.card_image_of_injOn (f := Box.row) (s := (strip P K).filter fun b => ¬ HasLeft P b)]
  · congr 1
    refine Finset.Subset.antisymm (Finset.image_subset_image (Finset.filter_subset _ _)) fun c hc => ?_
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.1 hc
    obtain ⟨a, ha, hmin⟩ := ((strip P K).filter fun a => a.row = b.row).exists_min_image Box.col
      ⟨b, by simp [hb]⟩
    obtain ⟨haK, hac⟩ := Finset.mem_filter.1 ha
    refine Finset.mem_image.2 ⟨a, Finset.mem_filter.2 ⟨haK, fun h => ?_⟩, hac⟩
    have := hmin a.left (Finset.mem_filter.2 ⟨(mem_strip_of_le hP h.2 (mem_of_mem_strip haK)
      ⟨rfl, le_rfl, Nat.sub_le _ _⟩).2 haK, hac⟩)
    have := h.1
    simp only [Box.left] at *; omega
  · intro x hx y hy h
    obtain ⟨hx, hx'⟩ := Finset.mem_filter.1 hx
    obtain ⟨hy, hy'⟩ := Finset.mem_filter.1 hy
    exact first_unique hP (mem_of_mem_strip hx) (mem_of_mem_strip hy) hx' hy' (comp_eq hx hy) h

/-- The shape contains a `2 × 2` block. -/
def HasBlock (P : Finset (Box ι)) : Prop :=
  ∃ b : Box ι, b ∈ P ∧ b.right ∈ P ∧ b.down ∈ P ∧ b.down.right ∈ P

omit [DecidableEq ι] in
theorem hasBlock_of_nw {b : Box ι} (hb : b ∈ P) (hu : HasUp P b) (hl : HasLeft P b) (hn : b.nw ∈ P) :
    HasBlock P := by
  obtain ⟨h1, hu⟩ := hu
  obtain ⟨h2, hl⟩ := hl
  have e1 : b.nw.right = b.up := Box.ext rfl rfl (by simp only [Box.nw, Box.right, Box.up]; omega)
  have e2 : b.nw.down = b.left := Box.ext rfl (by simp only [Box.nw, Box.down, Box.left]; omega) rfl
  have e3 : b.left.right = b := Box.ext rfl rfl (by simp only [Box.left, Box.right]; omega)
  exact ⟨b.nw, hn, e1 ▸ hu, e2 ▸ hl, by rw [e2, e3]; exact hb⟩

/-- **The columns of a border strip**: `c(K) - 1` boxes have a box to the left. -/
theorem card_hasLeft (hP : IsSkew P) (hB : ¬ HasBlock P) (K : (boxGraph P).ConnectedComponent) :
    ((strip P K).filter (HasLeft P)).card + 1 = ((strip P K).image Box.col).card := by
  rw [← card_cols hP]
  have h1 : ((strip P K).filter (HasLeft P)).card =
      ((strip P K).filter fun b => ¬ HasUp P b ∧ b.right ∈ P).card := by
    refine Finset.card_nbij' Box.left Box.right (fun b hb => ?_) (fun b hb => ?_) (fun b hb => ?_)
      (fun b _ => ?_)
    · obtain ⟨hb, h0, hl⟩ := Finset.mem_filter.1 hb
      have hbP := mem_of_mem_strip hb
      have hr : b.left.right = b := Box.ext rfl rfl (by simp only [Box.left, Box.right]; omega)
      refine Finset.mem_filter.2 ⟨(mem_strip_of_le hP hl hbP ⟨rfl, le_rfl, Nat.sub_le _ _⟩).2 hb,
        fun ⟨h1, h2⟩ => hB (hasBlock_of_nw hbP ⟨h1, ?_⟩ ⟨h0, hl⟩ h2), by rwa [hr]⟩
      refine hP _ h2 _ hbP _ ⟨rfl, le_rfl, Nat.sub_le _ _⟩ ⟨rfl, Nat.sub_le _ _, le_rfl⟩
    · obtain ⟨hb, hu, hr⟩ := Finset.mem_filter.1 hb
      have hbP := mem_of_mem_strip hb
      exact Finset.mem_filter.2 ⟨(mem_strip_of_le hP hbP hr ⟨rfl, le_rfl, Nat.le_succ _⟩).1 hb,
        Nat.succ_pos _, hbP⟩
    · obtain ⟨-, h0, -⟩ := Finset.mem_filter.1 hb
      exact Box.ext rfl rfl (by simp only [Box.left, Box.right]; omega)
    · rfl
  have h2 : ((strip P K).filter (IsEnd P)).card = 1 := by
    obtain ⟨x, hx, he⟩ := exists_end hP K
    refine Finset.card_eq_one.2 ⟨x, Finset.eq_singleton_iff_unique_mem.2 ⟨Finset.mem_filter.2 ⟨hx, he⟩,
      fun y hy => ?_⟩⟩
    exact end_unique hP (Finset.mem_filter.1 hy).1 hx (Finset.mem_filter.1 hy).2 he
  have h3 := Finset.card_filter_add_card_filter_not (s := (strip P K).filter fun b => ¬ HasUp P b)
    (fun b => b.right ∈ P)
  rw [Finset.filter_filter, Finset.filter_filter] at h3
  rw [h1, ← h3, ← h2]
  rfl

/-- **The rows of a border strip**: `r(K) - 1` boxes have a box above. -/
theorem card_hasUp (hP : IsSkew P) (hB : ¬ HasBlock P) (K : (boxGraph P).ConnectedComponent) :
    ((strip P K).filter (HasUp P)).card + 1 = ((strip P K).image Box.row).card := by
  have h1 := card_hasLeft hP hB K
  rw [← card_cols hP] at h1
  rw [← card_rows hP]
  have h2 := Finset.card_filter_add_card_filter_not (s := strip P K) (HasLeft P)
  have h3 := Finset.card_filter_add_card_filter_not (s := strip P K) (HasUp P)
  omega

/-- A product over the shape is the product over the components of the products over the strips. -/
theorem prod_strip {R : Type*} [CommMonoid R] (f : Box ι → R) :
    ∏ b ∈ P, f b = ∏ K : (boxGraph P).ConnectedComponent, ∏ b ∈ strip P K, f b := by
  have h : P = Finset.univ.biUnion (strip P) := by
    ext b
    simp only [Finset.mem_biUnion, Finset.mem_univ, true_and]
    exact ⟨fun h => ⟨_, mem_strip.2 ⟨h, rfl⟩⟩, fun ⟨_, h⟩ => mem_of_mem_strip h⟩
  conv_lhs => rw [h]
  refine Finset.prod_biUnion fun K _ K' _ hK => Finset.disjoint_left.2 fun b hb hb' => hK ?_
  obtain ⟨_, h1⟩ := mem_strip.1 hb
  obtain ⟨_, h2⟩ := mem_strip.1 hb'
  exact h1.symm.trans h2

end ArikiKoike
