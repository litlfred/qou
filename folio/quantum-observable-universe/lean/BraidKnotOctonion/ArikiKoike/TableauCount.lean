import BraidKnotOctonion.ArikiKoike.MatrixUnits
import HeckeTemperleyLieb.YoungDiagramAddable
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fin.Tuple.Basic

/-!
# The sum of the squares of the numbers of standard tableaux is `rᵐ m!`

For `r`-partitions with `m` boxes (`r` the number of components), `sum_sq`:
`∑_s (number of standard tableaux of s)² = rᵐ m!`. The proof is that of the case `r = 1`: an
`r`-partition has `r` more addable boxes than removable ones (`card_add`, component by component
from the statement for Young diagrams), hence `∑_{b addable} N(s ∪ b) = r (m + 1) N(s)`
(`sum_add`).
-/

namespace ArikiKoike

open Finset

variable {ι : Type*} [DecidableEq ι]

/-- The removable boxes: the maximal elements. -/
def rem (s : Finset (Box ι)) : Finset (Box ι) := s.filter fun b => ∀ c ∈ s, b ≤ c → c = b

theorem mem_rem {s : Finset (Box ι)} {b : Box ι} :
    b ∈ rem s ↔ b ∈ s ∧ ∀ c ∈ s, b ≤ c → c = b := by simp [rem]

theorem lower_erase {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) {b : Box ι}
    (hb : b ∈ rem s) : IsLowerSet ((s.erase b : Finset (Box ι)) : Set (Box ι)) := by
  intro x y hyx hx
  rw [mem_coe, mem_erase] at hx ⊢
  refine ⟨?_, hs hyx hx.2⟩
  rintro rfl
  exact hx.1 ((mem_rem.1 hb).2 x hx.2 hyx)

/-- The component `c` of `s` as a Young diagram. -/
def slice (s : Finset (Box ι)) (hs : IsLowerSet (s : Set (Box ι))) (c : ι) : YoungDiagram where
  cells := (s.filter fun b => b.comp = c).image fun b => (b.row, b.col)
  isLowerSet := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ ⟨h1, h2⟩ h
    simp only [coe_image, coe_filter, Set.mem_image, Set.mem_setOf_eq, Prod.mk.injEq] at h ⊢
    obtain ⟨b, ⟨hb, hc⟩, rfl, rfl⟩ := h
    exact ⟨⟨c, i', j'⟩, ⟨hs (Box.mk_le hc.symm h1 h2) hb, rfl⟩, rfl, rfl⟩

theorem mem_slice {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) {c : ι} {p : ℕ × ℕ} :
    p ∈ slice s hs c ↔ (⟨c, p.1, p.2⟩ : Box ι) ∈ s := by
  rw [← YoungDiagram.mem_cells]
  simp only [slice, mem_image, mem_filter]
  constructor
  · rintro ⟨b, ⟨hb, rfl⟩, rfl⟩; exact hb
  · intro h; exact ⟨_, ⟨h, rfl⟩, rfl⟩

variable [Fintype ι]

/-- The addable boxes. -/
def add (s : Finset (Box ι)) (hs : IsLowerSet (s : Set (Box ι))) : Finset (Box ι) :=
  univ.biUnion fun c => (QOU.Mathlib.addableCells (slice s hs c)).image fun p => ⟨c, p.1, p.2⟩

theorem mem_add {s : Finset (Box ι)} {hs : IsLowerSet (s : Set (Box ι))} {b : Box ι} :
    b ∈ add s hs ↔ b ∉ s ∧ IsLowerSet ((insert b s : Finset (Box ι)) : Set (Box ι)) := by
  have h1 : b ∈ add s hs ↔ QOU.Mathlib.IsAddableCell (slice s hs b.comp) (b.row, b.col) := by
    simp only [add, mem_biUnion, mem_univ, true_and, mem_image, QOU.Mathlib.mem_addableCells]
    constructor
    · rintro ⟨c, p, hp, rfl⟩; exact hp
    · intro h; exact ⟨_, _, h, rfl⟩
  rw [h1, isLowerSet_iff_local, QOU.Mathlib.IsAddableCell, mem_slice, mem_slice, mem_slice]
  refine and_congr_right fun hb => ⟨fun h x hx => ?_, fun h => ?_⟩
  · rcases mem_insert.1 hx with rfl | hx
    · exact ⟨fun h0 => mem_insert_of_mem (h.1.resolve_left h0.ne'),
        fun h0 => mem_insert_of_mem (h.2.resolve_left h0.ne')⟩
    · have := isLowerSet_iff_local.1 hs x hx
      exact ⟨fun h0 => mem_insert_of_mem (this.1 h0), fun h0 => mem_insert_of_mem (this.2 h0)⟩
  · have := h b (mem_insert_self _ _)
    constructor
    · rcases Nat.eq_zero_or_pos b.row with h0 | h0
      · exact Or.inl h0
      · refine Or.inr ((mem_insert.1 (this.1 h0)).resolve_left fun e => ?_)
        have := congrArg Box.row e; dsimp at this; omega
    · rcases Nat.eq_zero_or_pos b.col with h0 | h0
      · exact Or.inl h0
      · refine Or.inr ((mem_insert.1 (this.2 h0)).resolve_left fun e => ?_)
        have := congrArg Box.col e; dsimp at this; omega

/-- There are `r` more addable boxes than removable ones. -/
theorem card_add (s : Finset (Box ι)) (hs : IsLowerSet (s : Set (Box ι))) :
    (add s hs).card = (rem s).card + Fintype.card ι := by
  have hrem : rem s = univ.biUnion fun c =>
      (QOU.Mathlib.cornerCells (slice s hs c)).image fun p => (⟨c, p.1, p.2⟩ : Box ι) := by
    ext b
    simp only [mem_biUnion, mem_univ, true_and, mem_image, QOU.Mathlib.mem_cornerCells]
    have : b ∈ rem s ↔ QOU.Mathlib.IsCornerCell (slice s hs b.comp) (b.row, b.col) := by
      rw [mem_rem, QOU.Mathlib.IsCornerCell, mem_slice, mem_slice, mem_slice]
      refine and_congr_right fun hb => ⟨fun h => ⟨fun h' => ?_, fun h' => ?_⟩, fun h c hc hle => ?_⟩
      · have := congrArg Box.row (h _ h' ⟨rfl, Nat.le_succ _, le_rfl⟩); dsimp at this; omega
      · have := congrArg Box.col (h _ h' ⟨rfl, le_rfl, Nat.le_succ _⟩); dsimp at this; omega
      · obtain ⟨h1, h2, h3⟩ := hle
        by_contra hne
        by_cases h4 : b.row < c.row
        · exact h.1 (hs (show (⟨b.comp, b.row + 1, b.col⟩ : Box ι) ≤ c from ⟨h1, h4, h3⟩) hc)
        · refine h.2 (hs (show (⟨b.comp, b.row, b.col + 1⟩ : Box ι) ≤ c from ⟨h1, h2, ?_⟩) hc)
          by_contra h5
          exact hne (Box.ext h1.symm (by omega) (by dsimp at h5; omega))
    rw [this]
    constructor
    · intro h; exact ⟨_, _, h, rfl⟩
    · rintro ⟨c, p, hp, rfl⟩; exact hp
  have hdis : ∀ F : ι → Finset (ℕ × ℕ), (univ.biUnion fun c =>
      (F c).image fun p => (⟨c, p.1, p.2⟩ : Box ι)).card = ∑ c, (F c).card := by
    intro F
    rw [card_biUnion]
    · refine sum_congr rfl fun c _ => card_image_of_injective _ fun p p' h => ?_
      exact Prod.ext (congrArg Box.row h) (congrArg Box.col h)
    · intro c _ c' _ hc
      rw [Function.onFun, disjoint_left]
      intro b hb hb'
      obtain ⟨p, -, rfl⟩ := mem_image.1 hb
      obtain ⟨p', -, h⟩ := mem_image.1 hb'
      exact hc (congrArg Box.comp h).symm
  rw [hrem, add, hdis, hdis]
  simp only [QOU.Mathlib.card_addableCells_eq_card_cornerCells_succ, sum_add_distrib, sum_const,
    card_univ, smul_eq_mul, mul_one]

/-- Standard tableaux with `m` entries and boxes in `s`. -/
abbrev T (s : Finset (Box ι)) (m : ℕ) : Type _ := {L : Fin m → s // Std fun i => (L i : Box ι)}

/-- The number of standard tableaux. -/
def N (m : ℕ) (s : Finset (Box ι)) : ℕ := Fintype.card (T s m)

section count

omit [Fintype ι]

theorem T.shape_eq {s : Finset (Box ι)} {m : ℕ} (hs : s.card = m) (L : T s m) :
    shape (fun i => (L.1 i : Box ι)) = s :=
  Finset.eq_of_subset_of_card_le (fun b hb => by
    obtain ⟨j, rfl⟩ := mem_shape.1 hb; exact (L.1 j).2) (by rw [L.2.card_shape, hs])

/-- Adding a removable box as the last entry. -/
def ext (s : Finset (Box ι)) (m : ℕ) (hs : IsLowerSet (s : Set (Box ι))) (hc : s.card = m + 1)
    (p : Σ b : rem s, T (s.erase b) m) : T s (m + 1) :=
  ⟨Fin.snoc (α := fun _ => s) (fun i => ⟨p.2.1 i, mem_of_mem_erase (p.2.1 i).2⟩)
      ⟨p.1, (mem_rem.1 p.1.2).1⟩, by
    obtain ⟨⟨b, hb⟩, L, hL⟩ := p
    have hcard : (s.erase b).card = m := by rw [card_erase_of_mem (mem_rem.1 hb).1, hc]; rfl
    have hshape := T.shape_eq hcard ⟨L, hL⟩
    refine std_iff.2 ⟨fun i j h => ?_, fun k c hk => ?_⟩
    · induction i using Fin.lastCases with
      | last =>
        induction j using Fin.lastCases with
        | last => rfl
        | cast j =>
          simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
          exact absurd h.symm (mem_erase.1 (L j).2).1
      | cast i =>
        induction j using Fin.lastCases with
        | last =>
          simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
          exact absurd h (mem_erase.1 (L i).2).1
        | cast j =>
          simp only [Fin.snoc_castSucc] at h
          rw [hL.inj h]
    · induction k using Fin.lastCases with
      | last =>
        simp only [Fin.snoc_last] at hk
        by_cases hcb : c = b
        · exact ⟨Fin.last m, le_rfl, by simp [hcb]⟩
        · have : c ∈ s.erase b := mem_erase.2 ⟨hcb, hs hk (mem_rem.1 hb).1⟩
          rw [← hshape] at this
          obtain ⟨j, hj⟩ := mem_shape.1 this
          exact ⟨j.castSucc, Fin.le_last _, by simpa using hj⟩
      | cast k =>
        simp only [Fin.snoc_castSucc] at hk
        obtain ⟨j, hj, e⟩ := hL.before hk
        exact ⟨j.castSucc, hj, by simpa using e⟩⟩

theorem ext_bijective (s : Finset (Box ι)) (m : ℕ) (hs : IsLowerSet (s : Set (Box ι)))
    (hc : s.card = m + 1) : Function.Bijective (ext s m hs hc) := by
  constructor
  · rintro ⟨⟨b, hb⟩, L⟩ ⟨⟨b', hb'⟩, L'⟩ h
    have h1 := congrArg Subtype.val h
    have h2 := congrFun h1 (Fin.last m)
    simp only [ext, Fin.snoc_last] at h2
    obtain rfl : b = b' := congrArg Subtype.val h2
    congr 1
    refine Subtype.ext (funext fun i => Subtype.ext ?_)
    have h3 := congrFun h1 i.castSucc
    simp only [ext, Fin.snoc_castSucc] at h3
    have h4 := congrArg Subtype.val h3
    exact h4
  · intro L
    have hL := L.2
    have hshape := T.shape_eq hc L
    have hb : (L.1 (Fin.last m) : Box ι) ∈ rem s := by
      refine mem_rem.2 ⟨(L.1 _).2, fun c hc hle => ?_⟩
      rw [← hshape] at hc
      obtain ⟨j, rfl⟩ := mem_shape.1 hc
      rcases (Fin.le_last j).eq_or_lt with rfl | h
      · rfl
      · exact absurd hle (hL.not_le h)
    have hne : ∀ i : Fin m, (L.1 i.castSucc : Box ι) ≠ L.1 (Fin.last m) := fun i e =>
      (Fin.castSucc_lt_last i).ne (hL.inj e)
    refine ⟨⟨⟨_, hb⟩, fun i => ⟨L.1 i.castSucc, mem_erase.2 ⟨hne i, (L.1 _).2⟩⟩, ?_⟩, ?_⟩
    · refine std_iff.2 ⟨fun i j h => Fin.castSucc_injective _ (hL.inj h), fun k c hk => ?_⟩
      obtain ⟨j, hj, e⟩ := hL.before hk
      have : j ≠ Fin.last m := by
        rintro rfl; exact absurd (Fin.castSucc_lt_last k) (not_lt_of_ge hj)
      exact ⟨j.castPred this, by simpa [Fin.le_def] using hj, by simpa using e⟩
    · refine Subtype.ext (funext fun i => Subtype.ext ?_)
      induction i using Fin.lastCases with
      | last => simp [ext]
      | cast i => simp [ext]

/-- The recursion over the box of the last entry. -/
theorem N_succ (m : ℕ) (s : Finset (Box ι)) (hs : IsLowerSet (s : Set (Box ι)))
    (hc : s.card = m + 1) : N (m + 1) s = ∑ b ∈ rem s, N m (s.erase b) := by
  rw [N, ← Fintype.card_congr (Equiv.ofBijective _ (ext_bijective s m hs hc)), Fintype.card_sigma,
    ← sum_coe_sort (rem s)]
  rfl

theorem N_zero (s : Finset (Box ι)) : N 0 s = 1 :=
  Fintype.card_eq_one_iff.2 ⟨⟨fun i => i.elim0, fun i => i.elim0, fun i => i.elim0,
    fun i => i.elim0⟩, fun _ => Subtype.ext (funext fun i => i.elim0)⟩

end count

theorem card_insert_add {s : Finset (Box ι)} {hs : IsLowerSet (s : Set (Box ι))} {b : Box ι}
    (hb : b ∈ add s hs) : (insert b s).card = s.card + 1 :=
  card_insert_of_notMem (mem_add.1 hb).1

theorem mem_rem_insert {s : Finset (Box ι)} {hs : IsLowerSet (s : Set (Box ι))} {b : Box ι}
    (hb : b ∈ add s hs) : b ∈ rem (insert b s) := by
  refine mem_rem.2 ⟨mem_insert_self _ _, fun c hc hle => ?_⟩
  rcases mem_insert.1 hc with rfl | hc
  · rfl
  · exact absurd (hs hle hc) (mem_add.1 hb).1

/-- Adding `b` and then removing `c ≠ b` is removing `c` and then adding `b`. -/
theorem exchange {s : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι))) (b c : Box ι) :
    (b ∈ add s hs ∧ c ∈ (rem (insert b s)).erase b) ↔
      (c ∈ rem s ∧ ∃ h : IsLowerSet ((s.erase c : Finset (Box ι)) : Set (Box ι)),
        b ∈ (add (s.erase c) h).erase c) := by
  constructor
  · rintro ⟨hb, hc⟩
    obtain ⟨hcb, hc⟩ := mem_erase.1 hc
    obtain ⟨hc1, hc2⟩ := mem_rem.1 hc
    have hcs : c ∈ s := (mem_insert.1 hc1).resolve_left hcb
    have hr : c ∈ rem s := mem_rem.2 ⟨hcs, fun x hx => hc2 x (mem_insert_of_mem hx)⟩
    refine ⟨hr, lower_erase hs hr, mem_erase.2 ⟨Ne.symm hcb, mem_add.2 ⟨fun h =>
      (mem_add.1 hb).1 (mem_of_mem_erase h), ?_⟩⟩⟩
    have := lower_erase (mem_add.1 hb).2 hc
    rwa [erase_insert_of_ne (Ne.symm hcb)] at this
  · rintro ⟨hc, h, hb⟩
    obtain ⟨hbc, hb⟩ := mem_erase.1 hb
    obtain ⟨hb1, hb2⟩ := mem_add.1 hb
    obtain ⟨hc1, hc2⟩ := mem_rem.1 hc
    have hbs : b ∉ s := fun h => hb1 (mem_erase.2 ⟨hbc, h⟩)
    have hle : ¬ c ≤ b := fun hle => by
      have := hb2 hle (mem_coe.2 (mem_insert_self _ _))
      rcases mem_insert.1 (mem_coe.1 this) with e | e
      · exact hbc e.symm
      · exact (mem_erase.1 e).1 rfl
    refine ⟨mem_add.2 ⟨hbs, ?_⟩, mem_erase.2 ⟨Ne.symm hbc, mem_rem.2
      ⟨mem_insert_of_mem hc1, fun x hx hcx => ?_⟩⟩⟩
    · intro x y hyx hx
      rcases mem_insert.1 (mem_coe.1 hx) with rfl | hx
      · have := hb2 hyx (mem_coe.2 (mem_insert_self _ _))
        rcases mem_insert.1 (mem_coe.1 this) with e | e
        · exact mem_coe.2 (e ▸ mem_insert_self _ _)
        · exact mem_coe.2 (mem_insert_of_mem (mem_of_mem_erase e))
      · exact mem_coe.2 (mem_insert_of_mem (hs hyx hx))
    · rcases mem_insert.1 hx with rfl | hx
      · exact absurd hcx hle
      · exact hc2 x hx hcx

/-- `∑_{b addable} N(s ∪ b) = r (m + 1) N(s)`. -/
theorem sum_add (m : ℕ) : ∀ (s : Finset (Box ι)) (hs : IsLowerSet (s : Set (Box ι))),
    s.card = m → ∑ b ∈ add s hs, N (m + 1) (insert b s) = Fintype.card ι * (m + 1) * N m s := by
  induction m with
  | zero =>
    intro s hs hc
    obtain rfl := card_eq_zero.1 hc
    have h1 : ∀ b ∈ add ∅ hs, N 1 (insert b ∅) = 1 := fun b hb => by
      rw [N_succ 0 _ (mem_add.1 hb).2 (by simp)]
      simp only [N_zero, sum_const, smul_eq_mul, mul_one]
      refine card_eq_one.2 ⟨b, ?_⟩
      ext c
      simp only [mem_rem, mem_insert, notMem_empty, or_false, mem_singleton]
      exact ⟨fun h => h.1, fun h => ⟨h, fun d hd _ => by rw [hd, h]⟩⟩
    rw [sum_congr rfl h1, sum_const, card_add, N_zero]
    simp [rem]
  | succ m ih =>
    intro s hs hc
    have e1 : ∀ b ∈ add s hs, N (m + 1 + 1) (insert b s)
        = N (m + 1) s + ∑ c ∈ (rem (insert b s)).erase b, N (m + 1) ((insert b s).erase c) := by
      intro b hb
      rw [N_succ (m + 1) _ (mem_add.1 hb).2 (by rw [card_insert_add hb, hc]),
        ← add_sum_erase _ _ (mem_rem_insert hb), erase_insert (mem_add.1 hb).1]
    rw [sum_congr rfl e1, sum_add_distrib, sum_const, smul_eq_mul]
    have e2 : ∑ b ∈ add s hs, ∑ c ∈ (rem (insert b s)).erase b, N (m + 1) ((insert b s).erase c)
        = ∑ c ∈ (rem s).attach, ∑ b ∈ (add (s.erase c) (lower_erase hs c.2)).erase c,
            N (m + 1) (insert b (s.erase c)) := by
      rw [sum_sigma', sum_sigma']
      have hm : ∀ p ∈ (add s hs).sigma (fun b => (rem (insert b s)).erase b),
          p.1 ∈ add s hs ∧ p.2 ∈ (rem (insert p.1 s)).erase p.1 := fun p hp => by
          rwa [mem_sigma] at hp
      refine sum_bij' (fun p hp => ⟨⟨p.2, ((exchange hs p.1 p.2).1 (hm p hp)).1⟩, p.1⟩)
        (fun p _ => ⟨p.2, p.1⟩) ?_ ?_ ?_ ?_ ?_
      · intro p hp
        obtain ⟨h1, h2, h3⟩ := (exchange hs p.1 p.2).1 (hm p hp)
        exact mem_sigma.2 ⟨mem_attach _ _, h3⟩
      · intro p hp
        exact mem_sigma.2 ((exchange hs p.2 p.1).2 ⟨p.1.2, _, (mem_sigma.1 hp).2⟩)
      · intro p _; rfl
      · intro p _; rfl
      · intro p hp
        have := (mem_erase.1 (mem_sigma.1 hp).2).1
        rw [erase_insert_of_ne (Ne.symm this)]
    have e3 : ∀ c ∈ (rem s).attach, N (m + 1) s
        + ∑ b ∈ (add (s.erase c) (lower_erase hs c.2)).erase c, N (m + 1) (insert b (s.erase c))
        = Fintype.card ι * (m + 1) * N m (s.erase c) := by
      intro c _
      have hcs := (mem_rem.1 c.2).1
      have hc' : (s.erase c).card = m := by rw [card_erase_of_mem hcs, hc]; rfl
      have hmem : (c : Box ι) ∈ add (s.erase c) (lower_erase hs c.2) :=
        mem_add.2 ⟨notMem_erase _ _, by rwa [insert_erase hcs]⟩
      rw [← ih _ (lower_erase hs c.2) hc', ← add_sum_erase _ _ hmem, insert_erase hcs]
    have e4 := sum_congr rfl e3
    rw [sum_add_distrib, sum_const, card_attach, smul_eq_mul, ← mul_sum,
      sum_attach (rem s) (fun c => N m (s.erase c)), ← N_succ m s hs hc] at e4
    rw [e2, card_add, add_mul]
    linarith

/-- The `r`-partitions with `m` boxes. -/
def shapes (ι : Type*) [DecidableEq ι] [Fintype ι] (m : ℕ) : Finset (Finset (Box ι)) :=
  ((Shp.big ι m).powersetCard m).filter fun s =>
    ∀ b ∈ s, (0 < b.row → ⟨b.comp, b.row - 1, b.col⟩ ∈ s) ∧
      (0 < b.col → ⟨b.comp, b.row, b.col - 1⟩ ∈ s)

theorem mem_shapes {m : ℕ} {s : Finset (Box ι)} :
    s ∈ shapes ι m ↔ IsLowerSet (s : Set (Box ι)) ∧ s.card = m := by
  rw [shapes, mem_filter, mem_powersetCard, ← isLowerSet_iff_local]
  refine ⟨fun h => ⟨h.2, h.1.2⟩, fun h => ⟨⟨fun b hb => ?_, h.2⟩, h.1⟩⟩
  have := card_hook h.1 hb hb
  rw [h.2] at this
  exact mem_image.2 ⟨(b.comp, ⟨b.row, by omega⟩, ⟨b.col, by omega⟩), mem_univ _, rfl⟩

/-- **The sum of the squares of the numbers of standard tableaux** of the `r`-partitions with `m`
boxes is `rᵐ m!`. -/
theorem sum_sq (m : ℕ) : ∑ s ∈ shapes ι m, N m s ^ 2 = Fintype.card ι ^ m * m.factorial := by
  induction m with
  | zero =>
    have : shapes ι 0 = {∅} := by
      ext s
      rw [mem_shapes, mem_singleton]
      exact ⟨fun h => card_eq_zero.1 h.2, by rintro rfl; exact ⟨fun _ _ _ h => by simp at h, rfl⟩⟩
    simp [this, N_zero]
  | succ m ih =>
    have e1 : ∀ t ∈ shapes ι (m + 1), N (m + 1) t ^ 2
        = ∑ c ∈ rem t, N (m + 1) t * N m (t.erase c) := fun t ht => by
      obtain ⟨h1, h2⟩ := mem_shapes.1 ht
      rw [← mul_sum, ← N_succ m t h1 h2, sq]
    have e2 : ∀ s ∈ (shapes ι m).attach, ∑ b ∈ add s.1 (mem_shapes.1 s.2).1,
        N (m + 1) (insert b s.1) * N m s.1 = Fintype.card ι * (m + 1) * N m s.1 ^ 2 := by
      intro s _
      rw [← sum_mul, sum_add m _ _ (mem_shapes.1 s.2).2]; ring
    have e3 : ∑ t ∈ shapes ι (m + 1), ∑ c ∈ rem t, N (m + 1) t * N m (t.erase c)
        = ∑ s ∈ (shapes ι m).attach, ∑ b ∈ add s.1 (mem_shapes.1 s.2).1,
            N (m + 1) (insert b s.1) * N m s.1 := by
      rw [sum_sigma', sum_sigma']
      have hs : ∀ t ∈ shapes ι (m + 1), ∀ c ∈ rem t, t.erase c ∈ shapes ι m := fun t ht c hc => by
        obtain ⟨h1, h2⟩ := mem_shapes.1 ht
        exact mem_shapes.2 ⟨lower_erase h1 hc, by rw [card_erase_of_mem (mem_rem.1 hc).1, h2]; rfl⟩
      refine sum_bij' (fun p hp => ⟨⟨p.1.erase p.2, hs _ (mem_sigma.1 hp).1 _ (mem_sigma.1 hp).2⟩,
        p.2⟩) (fun p _ => ⟨insert p.2 p.1.1, p.2⟩) ?_ ?_ ?_ ?_ ?_
      · intro p hp
        obtain ⟨h1, h2⟩ := mem_sigma.1 hp
        refine mem_sigma.2 ⟨mem_attach _ _, mem_add.2 ⟨notMem_erase _ _, ?_⟩⟩
        dsimp only
        rw [insert_erase (mem_rem.1 h2).1]; exact (mem_shapes.1 h1).1
      · intro p hp
        obtain ⟨-, h2⟩ := mem_sigma.1 hp
        exact mem_sigma.2 ⟨mem_shapes.2 ⟨(mem_add.1 h2).2, by
          rw [card_insert_add h2, (mem_shapes.1 p.1.2).2]⟩, mem_rem_insert h2⟩
      · intro p hp
        obtain ⟨-, h2⟩ := mem_sigma.1 hp
        dsimp only
        rw [insert_erase (mem_rem.1 h2).1]
      · rintro ⟨⟨s, hs⟩, b⟩ hp
        obtain ⟨-, h2⟩ := mem_sigma.1 hp
        have : (insert b s).erase b = s := erase_insert (mem_add.1 h2).1
        dsimp only
        congr 1
        exact Subtype.ext this
      · intro p hp
        obtain ⟨-, h2⟩ := mem_sigma.1 hp
        dsimp only
        rw [insert_erase (mem_rem.1 h2).1]
    rw [sum_congr rfl e1, e3, sum_congr rfl e2, ← mul_sum,
      sum_attach (shapes ι m) (fun s => N m s ^ 2), ih, Nat.factorial_succ, pow_succ]
    ring

end ArikiKoike
