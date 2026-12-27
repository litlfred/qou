import BraidKnotOctonion.ArikiKoike.Boxes
import BraidKnotOctonion.ArikiKoike.SwapOperators
import Mathlib.Data.Fin.VecNotation

/-!
# Standard tableaux of `r`-partitions

A tableau with `m` boxes is the word `L 0, L 1, …` of the boxes that hold `1, 2, …` (the paper's
`L(1), L(2), …`). It is standard (`Std`) if the box above and the box to the left of `L k` occur
before `L k`: the entries increase along rows and down columns, and the boxes form an
`r`-partition `shape L`.

* `Std.swp_iff`: exchanging the entries `i`, `i + 1` of a standard tableau gives a standard tableau
  if and only if the two boxes are not comparable.
* `Std.unit_near`: the contents of the boxes at two places at distance at most `2` differ by a unit.
-/

namespace ArikiKoike

variable {ι : Type*} [DecidableEq ι] {m : ℕ}

/-- `L` is a standard tableau: no box is repeated, and the boxes above and to the left of `L k`
occur before `L k`. -/
def Std (L : Fin m → Box ι) : Prop :=
  (∀ i j, L i = L j → i = j) ∧
    (∀ k, 0 < (L k).row → ∃ j < k, L j = ⟨(L k).comp, (L k).row - 1, (L k).col⟩) ∧
    ∀ k, 0 < (L k).col → ∃ j < k, L j = ⟨(L k).comp, (L k).row, (L k).col - 1⟩

instance (L : Fin m → Box ι) : Decidable (Std L) := by unfold Std; infer_instance

omit [DecidableEq ι] in
theorem std_iff {L : Fin m → Box ι} :
    Std L ↔ Function.Injective L ∧ ∀ k b, b ≤ L k → ∃ j ≤ k, L j = b := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun i j h => h1 i j h, ?_⟩
    suffices H : ∀ N : ℕ, ∀ k b, b ≤ L k → (L k).row - b.row + ((L k).col - b.col) = N →
        ∃ j ≤ k, L j = b from fun k b h => H _ k b h rfl
    intro N
    induction N with
    | zero =>
      rintro k ⟨c, i, j⟩ ⟨hc, hr, hl⟩ hN
      exact ⟨k, le_rfl, Box.ext hc.symm (by dsimp at *; omega) (by dsimp at *; omega)⟩
    | succ N ih =>
      rintro k ⟨c, i, j⟩ ⟨hc, hr, hl⟩ hN
      dsimp at *
      by_cases h : i < (L k).row
      · obtain ⟨l, hl', e⟩ := h2 k (by omega)
        obtain ⟨p, hp, e'⟩ := ih l ⟨c, i, j⟩ (by
          rw [e]; exact ⟨hc, by dsimp; omega, hl⟩) (by rw [e]; dsimp; omega)
        exact ⟨p, hp.trans hl'.le, e'⟩
      · obtain ⟨l, hl', e⟩ := h3 k (by omega)
        obtain ⟨p, hp, e'⟩ := ih l ⟨c, i, j⟩ (by
          rw [e]; exact ⟨hc, hr, by dsimp; omega⟩) (by rw [e]; dsimp; omega)
        exact ⟨p, hp.trans hl'.le, e'⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun i j h => h1 h, fun k h => ?_, fun k h => ?_⟩
    · obtain ⟨j, hj, e⟩ := h2 k ⟨(L k).comp, (L k).row - 1, (L k).col⟩
        ⟨rfl, Nat.sub_le _ _, le_rfl⟩
      refine ⟨j, lt_of_le_of_ne hj ?_, e⟩
      rintro rfl
      have := congrArg Box.row e
      dsimp at this; omega
    · obtain ⟨j, hj, e⟩ := h2 k ⟨(L k).comp, (L k).row, (L k).col - 1⟩
        ⟨rfl, le_rfl, Nat.sub_le _ _⟩
      refine ⟨j, lt_of_le_of_ne hj ?_, e⟩
      rintro rfl
      have := congrArg Box.col e
      dsimp at this; omega

/-- The set of boxes of a tableau. -/
def shape (L : Fin m → Box ι) : Finset (Box ι) := Finset.univ.image L

theorem mem_shape {L : Fin m → Box ι} {b : Box ι} : b ∈ shape L ↔ ∃ j, L j = b := by
  simp [shape]

theorem shape_swp (L : Fin m → Box ι) (i j : Fin m) : shape (swp L i j) = shape L := by
  ext b
  simp only [mem_shape, swp]
  constructor
  · rintro ⟨k, h⟩; exact ⟨_, h⟩
  · rintro ⟨k, h⟩; exact ⟨Equiv.swap i j k, by simpa using h⟩

namespace Std

variable {L : Fin m → Box ι} (h : Std L)
include h

omit [DecidableEq ι] in
theorem inj : Function.Injective L := (std_iff.1 h).1

omit [DecidableEq ι] in
theorem before {k : Fin m} {b : Box ι} (hb : b ≤ L k) : ∃ j ≤ k, L j = b := (std_iff.1 h).2 k b hb

omit [DecidableEq ι] in
theorem not_le {j k : Fin m} (hjk : j < k) : ¬ L k ≤ L j := fun hle => by
  obtain ⟨l, hl, e⟩ := h.before hle
  exact absurd (h.inj e) (by rintro rfl; exact absurd hl (not_le_of_gt hjk))

theorem isLowerSet_shape : IsLowerSet (shape L : Set (Box ι)) := by
  intro a b hab ha
  obtain ⟨k, rfl⟩ := mem_shape.1 (Finset.mem_coe.1 ha)
  obtain ⟨j, -, e⟩ := h.before hab
  exact Finset.mem_coe.2 (mem_shape.2 ⟨j, e⟩)

theorem card_shape : (shape L).card = m := by
  rw [shape, Finset.card_image_of_injective _ h.inj, Finset.card_univ, Fintype.card_fin]

omit [DecidableEq ι] in
/-- Two boxes on one diagonal are at distance at least `3`. -/
theorem far_of_diag {j k : Fin m} (hjk : j < k) (hc : (L j).comp = (L k).comp)
    (hd : (L j).diag = (L k).diag) : (j : ℕ) + 3 ≤ k := by
  have h1 := h.not_le hjk
  unfold Box.diag at hd
  have h2 : (L j).row < (L k).row := by
    by_contra hh
    exact h1 ⟨hc.symm, by omega, by omega⟩
  obtain ⟨a, ha, ea⟩ := h.before (k := k) (b := ⟨(L j).comp, (L j).row, (L j).col + 1⟩)
    ⟨hc, by dsimp; omega, by dsimp; omega⟩
  obtain ⟨b, hb, eb⟩ := h.before (k := k) (b := ⟨(L j).comp, (L j).row + 1, (L j).col⟩)
    ⟨hc, by dsimp; omega, by dsimp; omega⟩
  have hja : j ≤ a := by
    obtain ⟨l, hl, e⟩ := h.before (k := a) (b := L j)
      (by rw [ea]; exact ⟨rfl, le_rfl, Nat.le_succ _⟩)
    rwa [← h.inj e]
  have hjb : j ≤ b := by
    obtain ⟨l, hl, e⟩ := h.before (k := b) (b := L j)
      (by rw [eb]; exact ⟨rfl, Nat.le_succ _, le_rfl⟩)
    rwa [← h.inj e]
  have n1 : j ≠ a := by rintro rfl; have := congrArg Box.col ea; dsimp at this; omega
  have n2 : j ≠ b := by rintro rfl; have := congrArg Box.row eb; dsimp at this; omega
  have n3 : a ≠ b := by
    rintro rfl; have := congrArg Box.row (ea.symm.trans eb); dsimp at this; omega
  have n4 : a ≠ k := by
    rintro rfl
    have := congrArg Box.row ea; have := congrArg Box.col ea; dsimp at *; omega
  have n5 : b ≠ k := by
    rintro rfl
    have := congrArg Box.row eb; have := congrArg Box.col eb; dsimp at *; omega
  simp only [Fin.le_def, ne_eq, Fin.ext_iff] at *
  omega

theorem unit_near {R : Type*} [CommRing R] {q : Rˣ} {u : ι → Rˣ} {n : ℕ} (S : Sep q u n)
    (hm : m ≤ n + 1) {j k : Fin m} (hjk : j < k) (hd : (k : ℕ) < j + 3) :
    IsUnit ((ct q u (L k) : R) - (ct q u (L j) : R)) :=
  S.unit_sub h.isLowerSet_shape (h.card_shape.trans_le hm) (mem_shape.2 ⟨k, rfl⟩)
    (mem_shape.2 ⟨j, rfl⟩) fun hc e => by
      have := h.far_of_diag hjk hc.symm e.symm; omega

omit [DecidableEq ι] in
/-- Exchanging the entries at `i` and `i + 1`. -/
theorem swp_iff {i j : Fin m} (hij : (j : ℕ) = i + 1) : Std (swp L i j) ↔ ¬ L i ≤ L j := by
  have hne : i ≠ j := by rintro rfl; omega
  constructor
  · intro h' hle
    have := h'.not_le (j := i) (k := j) (by rw [Fin.lt_def]; omega)
    rw [swp_left, swp_right] at this
    exact this hle
  · intro hle
    refine std_iff.2 ⟨h.inj.comp (Equiv.injective _), fun k b hb => ?_⟩
    by_cases h1 : k = i
    · subst h1
      rw [swp_left] at hb
      obtain ⟨l, hl, e⟩ := h.before hb
      by_cases h2 : l = j
      · exact ⟨k, le_rfl, by rw [swp_left, ← h2, e]⟩
      · have h3 : l ≠ k := by rintro rfl; exact hle (e ▸ hb)
        refine ⟨l, ?_, by rw [swp_other _ h3 h2, e]⟩
        simp only [Fin.le_def, ne_eq, Fin.ext_iff] at *; omega
    by_cases h2 : k = j
    · subst h2
      rw [swp_right] at hb
      obtain ⟨l, hl, e⟩ := h.before hb
      by_cases h3 : l = i
      · exact ⟨k, le_rfl, by rw [swp_right, ← h3, e]⟩
      · have h4 : l ≠ k := by
          rintro rfl; simp only [Fin.le_def] at hl; omega
        exact ⟨l, by simp only [Fin.le_def] at *; omega, by rw [swp_other _ h3 h4, e]⟩
    rw [swp_other _ h1 h2] at hb
    obtain ⟨l, hl, e⟩ := h.before hb
    refine ⟨Equiv.swap i j l, ?_, by simp [swp, e]⟩
    by_cases h3 : l = i
    · subst h3
      rw [Equiv.swap_apply_left]; simp only [Fin.le_def, ne_eq, Fin.ext_iff] at *; omega
    by_cases h4 : l = j
    · subst h4
      rw [Equiv.swap_apply_right]; simp only [Fin.le_def, ne_eq, Fin.ext_iff] at *; omega
    rwa [Equiv.swap_apply_of_ne_of_ne h3 h4]

omit [DecidableEq ι] in
/-- Consecutive comparable boxes are neighbours in a row or a column. -/
theorem diag_of_le {i j : Fin m} (hij : (j : ℕ) = i + 1) (hle : L i ≤ L j) :
    (L i).comp = (L j).comp ∧ ((L j).diag = (L i).diag + 1 ∨ (L j).diag = (L i).diag - 1) := by
  refine ⟨hle.1, ?_⟩
  have key : ∀ b : Box ι, L i ≤ b → b ≤ L j → b = L i ∨ b = L j := by
    intro b h1 h2
    obtain ⟨l, hl, rfl⟩ := h.before h2
    obtain ⟨p, hp, e⟩ := h.before h1
    rw [h.inj e] at hp
    have : l = i ∨ l = j := by simp only [Fin.le_def, Fin.ext_iff] at *; omega
    rcases this with rfl | rfl <;> simp
  have hne : L i ≠ L j := fun e => by have := h.inj e; subst this; omega
  obtain ⟨hc, hr, hl⟩ := hle
  unfold Box.diag
  by_cases h1 : (L i).row < (L j).row
  · rcases key ⟨(L i).comp, (L i).row + 1, (L i).col⟩ ⟨rfl, Nat.le_succ _, le_rfl⟩ ⟨hc, h1, hl⟩
      with e | e
    · have := congrArg Box.row e; dsimp at this; omega
    · have a := congrArg Box.row e; have b := congrArg Box.col e; dsimp at a b
      right; omega
  · have h2 : (L i).col < (L j).col := by
      by_contra h2; exact hne (Box.ext hc (by omega) (by omega))
    rcases key ⟨(L i).comp, (L i).row, (L i).col + 1⟩ ⟨rfl, le_rfl, Nat.le_succ _⟩ ⟨hc, hr, h2⟩
      with e | e
    · have := congrArg Box.col e; dsimp at this; omega
    · have a := congrArg Box.row e; have b := congrArg Box.col e; dsimp at a b
      left; omega

omit [DecidableEq ι] in
theorem zero_box [NeZero m] : (L 0).row = 0 ∧ (L 0).col = 0 := by
  constructor
  · by_contra h0
    obtain ⟨j, hj, -⟩ := h.2.1 0 (Nat.pos_of_ne_zero h0)
    exact absurd hj (by simp)
  · by_contra h0
    obtain ⟨j, hj, -⟩ := h.2.2 0 (Nat.pos_of_ne_zero h0)
    exact absurd hj (by simp)

end Std
end ArikiKoike
