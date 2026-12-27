import BraidKnotOctonion.ArikiKoike.SkewFillings
import MathlibExt.CompleteHomogeneousSum

/-!
# The sum of residues over the standard fillings of a skew shape

Let `P` be a skew shape and `X` a function on the boxes. For a list `l` of boxes put
`wt X z l = ∏ 1 / (X l_{i+1} - X l_i)`, with the first factor `1 / (X l_1 - z)`. Then the sum of `wt X z` over the
standard fillings of `P` is a product over the boxes (`sum_wt`): the factor `fac P X z b` of the box `b`
depends only on the box above `b`, the box to its left and the box to its north-west.

Proof: split off the first box `a`. The factors of the other boxes in `P` without `a`, at `z = X a`, are the
factors in `P` at `z = X a`, box by box (`fac_erase`). So the sum over `a` is the partial fraction
expansion of the product.

`card_sharp`: in a skew shape the number of sharp corners is the number of free dull corners plus the number
of boxes with no box above them and none to their right.
-/

set_option autoImplicit false

namespace ArikiKoike

variable {ι : Type*}

namespace Box

/-- The box above, the box to the left, the box to the north-west, the box to the right. -/
def up (b : Box ι) : Box ι := ⟨b.comp, b.row - 1, b.col⟩
@[inherit_doc up] def left (b : Box ι) : Box ι := ⟨b.comp, b.row, b.col - 1⟩
@[inherit_doc up] def nw (b : Box ι) : Box ι := ⟨b.comp, b.row - 1, b.col - 1⟩
@[inherit_doc up] def right (b : Box ι) : Box ι := ⟨b.comp, b.row, b.col + 1⟩

end Box

/-- The set contains the box above `b`. -/
def HasUp (P : Finset (Box ι)) (b : Box ι) : Prop := 0 < b.row ∧ b.up ∈ P

/-- The set contains the box to the left of `b`. -/
def HasLeft (P : Finset (Box ι)) (b : Box ι) : Prop := 0 < b.col ∧ b.left ∈ P

/-- A set of boxes is a skew shape if it contains the boxes between any two of its boxes. -/
def IsSkew (P : Finset (Box ι)) : Prop := ∀ x ∈ P, ∀ y ∈ P, ∀ b, x ≤ b → b ≤ y → b ∈ P

variable [DecidableEq ι]

instance (P : Finset (Box ι)) : DecidablePred (HasUp P) := fun _ => instDecidableAnd
instance (P : Finset (Box ι)) : DecidablePred (HasLeft P) := fun _ => instDecidableAnd

/-- **The sharp corners**: no box above and no box to the left. -/
def sharp (P : Finset (Box ι)) : Finset (Box ι) := P.filter fun b => ¬ HasUp P b ∧ ¬ HasLeft P b

/-- **The dull corners**: a box above, a box to the left, and no box to the north-west. -/
def dull (P : Finset (Box ι)) : Finset (Box ι) :=
  P.filter fun b => HasUp P b ∧ HasLeft P b ∧ b.nw ∉ P

theorem isSkew_sdiff {s t : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) : IsSkew (t \ s) := by
  intro x hx y hy b hxb hby
  rw [Finset.mem_sdiff] at hx hy ⊢
  exact ⟨ht hby hy.1, fun hb => hx.2 (hs hxb hb)⟩

variable {P : Finset (Box ι)}

omit [DecidableEq ι] in
/-- Two sharp corners do not lie on one diagonal. -/
theorem sharp_diag (hP : IsSkew P) {a b : Box ι} (ha : a ∈ P) (hb : b ∈ P)
    (hu : ¬ HasUp P b) (hc : a.comp = b.comp) (hd : a.diag = b.diag) (hr : a.row < b.row) : False := by
  unfold Box.diag at hd
  refine hu ⟨by omega, hP a ha b hb _ ⟨hc, ?_, ?_⟩ ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩
  · change a.row ≤ b.row - 1; omega
  · change a.col ≤ b.col; omega

theorem sharp_ne_diag (hP : IsSkew P) {a b : Box ι} (ha : a ∈ sharp P) (hb : b ∈ sharp P) (hab : a ≠ b)
    (hc : a.comp = b.comp) : a.diag ≠ b.diag := by
  intro hd
  obtain ⟨ha, ha', -⟩ := Finset.mem_filter.1 ha
  obtain ⟨hb, hb', -⟩ := Finset.mem_filter.1 hb
  rcases lt_trichotomy a.row b.row with h | h | h
  · exact sharp_diag hP ha hb hb' hc hd h
  · unfold Box.diag at hd
    exact hab (Box.ext hc h (by omega))
  · exact sharp_diag hP hb ha ha' hc.symm hd.symm h

/-- **The count of the corners.** -/
theorem card_sharp (hP : IsSkew P) :
    (sharp P).card = (dull P).card + (P.filter fun b => ¬ HasUp P b ∧ b.right ∉ P).card := by
  -- the boxes with no box to the north-west
  let B := P.filter fun b => ¬ (0 < b.row ∧ 0 < b.col ∧ b.nw ∈ P)
  have hB : ∀ {b}, b ∈ B ↔ b ∈ P ∧ ¬ (0 < b.row ∧ 0 < b.col ∧ b.nw ∈ P) := Finset.mem_filter
  have hnu : ∀ b ∈ P, ¬ HasUp P b → b ∈ B := fun b hb hu => hB.2 ⟨hb, fun ⟨h1, h2, h3⟩ => hu ⟨h1,
    hP _ h3 _ hb _ ⟨rfl, le_rfl, Nat.sub_le _ _⟩ ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩⟩
  have hnl : ∀ b ∈ P, ¬ HasLeft P b → b ∈ B := fun b hb hu => hB.2 ⟨hb, fun ⟨h1, h2, h3⟩ => hu ⟨h2,
    hP _ h3 _ hb _ ⟨rfl, Nat.sub_le _ _, le_rfl⟩ ⟨rfl, le_rfl, Nat.sub_le _ _⟩⟩⟩
  -- a box with a box to its left corresponds to a box with a box to its right and none above it
  have h1 : (B.filter (HasLeft P)).card = (B.filter fun b => ¬ HasUp P b ∧ b.right ∈ P).card := by
    refine Finset.card_nbij' Box.left Box.right (fun b hb => ?_) (fun b hb => ?_) (fun b hb => ?_)
      (fun b _ => ?_)
    · obtain ⟨hb, h0, hl⟩ := Finset.mem_filter.1 hb
      obtain ⟨hbP, hn⟩ := hB.1 hb
      have hr : b.left.right = b := Box.ext rfl rfl (by simp only [Box.left, Box.right]; omega)
      have hu : ¬ HasUp P b.left := fun ⟨h1, h2⟩ => hn ⟨h1, h0, h2⟩
      exact Finset.mem_filter.2 ⟨hnu _ hl hu, hu, by rwa [hr]⟩
    · obtain ⟨hb, hu, hr⟩ := Finset.mem_filter.1 hb
      have hbP := (hB.1 hb).1
      exact Finset.mem_filter.2 ⟨hB.2 ⟨hr, fun ⟨h1, _, h3⟩ => hu ⟨h1, h3⟩⟩, Nat.succ_pos _, hbP⟩
    · obtain ⟨-, h0, -⟩ := Finset.mem_filter.1 hb
      exact Box.ext rfl rfl (by simp only [Box.left, Box.right]; omega)
    · rfl
  have h2 : sharp P = (B.filter fun b => ¬ HasUp P b).filter fun b => ¬ HasLeft P b := by
    ext b
    simp only [sharp, Finset.mem_filter]
    exact ⟨fun h => ⟨⟨hnu b h.1 h.2.1, h.2.1⟩, h.2.2⟩, fun h => ⟨(hB.1 h.1.1).1, h.1.2, h.2⟩⟩
  have h3 : dull P = (B.filter (HasUp P)).filter (HasLeft P) := by
    ext b
    simp only [dull, Finset.mem_filter]
    exact ⟨fun h => ⟨⟨hB.2 ⟨h.1, fun h' => h.2.2.2 h'.2.2⟩, h.2.1⟩, h.2.2.1⟩,
      fun h => ⟨(hB.1 h.1.1).1, h.1.2, h.2, fun h' => (hB.1 h.1.1).2 ⟨h.1.2.1, h.2.1, h'⟩⟩⟩
  have h4 : (P.filter fun b => ¬ HasUp P b ∧ b.right ∉ P) =
      (B.filter fun b => ¬ HasUp P b).filter fun b => b.right ∉ P := by
    ext b
    simp only [Finset.mem_filter]
    exact ⟨fun h => ⟨⟨hnu b h.1 h.2.1, h.2.1⟩, h.2.2⟩, fun h => ⟨(hB.1 h.1.1).1, h.1.2, h.2⟩⟩
  have h5 : (B.filter fun b => ¬ HasUp P b ∧ b.right ∈ P) =
      (B.filter fun b => ¬ HasUp P b).filter fun b => b.right ∈ P := by
    ext b; simp only [Finset.mem_filter]; tauto
  have c1 := Finset.filter_card_add_filter_neg_card_eq_card (s := B.filter fun b => ¬ HasUp P b) (HasLeft P)
  have c2 := Finset.filter_card_add_filter_neg_card_eq_card (s := B.filter fun b => ¬ HasUp P b)
    (fun b => b.right ∈ P)
  have c3 := Finset.filter_card_add_filter_neg_card_eq_card (s := B.filter (HasLeft P)) (HasUp P)
  have c4 : (B.filter (HasLeft P)).filter (HasUp P) = dull P := by
    rw [h3]; exact Finset.filter_comm _ _ _
  have c5 : (B.filter (HasLeft P)).filter (fun b => ¬ HasUp P b) =
      (B.filter fun b => ¬ HasUp P b).filter (HasLeft P) := by
    exact Finset.filter_comm _ _ _
  rw [c4, c5] at c3
  rw [h2, h4]
  rw [h5] at h1
  omega

/-- A non-empty skew shape has more sharp corners than dull corners. -/
theorem card_dull_lt (hP : IsSkew P) (h : P.Nonempty) : (dull P).card < (sharp P).card := by
  rw [card_sharp hP]
  -- the last box of the first row
  obtain ⟨a, ha, hmin⟩ := P.exists_min_image Box.row h
  obtain ⟨b, hb, hmax⟩ := (P.filter fun b => b.row = a.row).exists_max_image Box.col ⟨a, by simp [ha]⟩
  obtain ⟨hbP, hbr⟩ := Finset.mem_filter.1 hb
  refine Nat.lt_add_of_pos_right (Finset.card_pos.2 ⟨b, Finset.mem_filter.2 ⟨hbP, fun ⟨h1, h2⟩ => ?_,
    fun h2 => ?_⟩⟩)
  · have := hmin _ h2
    simp only [Box.up] at this; omega
  · have := hmax b.right (Finset.mem_filter.2 ⟨h2, hbr⟩)
    simp only [Box.right] at this; omega

variable {R : Type*} [CommRing R] (X : Box ι → R)

/-- The product of `1 / (X l_{i+1} - X l_i)` along a list, with `X l_0 = z`. -/
noncomputable def wt (z : R) : List (Box ι) → R
  | [] => 1
  | b :: l => Ring.inverse (X b - z) * wt (X b) l

/-- The part of the factor of a box that does not depend on `z`. -/
noncomputable def cst (P : Finset (Box ι)) (b : Box ι) : R :=
  (if HasUp P b then Ring.inverse (X b - X b.up) else 1) *
    (if HasLeft P b then Ring.inverse (X b - X b.left) else 1) *
    if HasUp P b ∧ HasLeft P b ∧ b.nw ∈ P then X b - X b.nw else 1

/-- The factor of a box. -/
noncomputable def fac (P : Finset (Box ι)) (z : R) (b : Box ι) : R :=
  cst X P b * (if HasUp P b ∧ HasLeft P b ∧ b.nw ∉ P then X b - z else 1) *
    if ¬ HasUp P b ∧ ¬ HasLeft P b then Ring.inverse (X b - z) else 1

theorem prod_fac (z : R) : ∏ b ∈ P, fac X P z b =
    (∏ b ∈ P, cst X P b) * ((∏ d ∈ dull P, (X d - z)) * ∏ s ∈ sharp P, Ring.inverse (X s - z)) := by
  rw [dull, sharp, Finset.prod_filter, Finset.prod_filter, ← Finset.prod_mul_distrib,
    ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun b _ => mul_assoc _ _ _

/-- **Removing a sharp corner `a`**: the factors of the other boxes at `z = X a` do not change. -/
theorem fac_erase {a b : Box ι} (ha : a ∈ sharp P) (hab : b ≠ a)
    (hX : HasUp P b ∧ b.up = a ∨ HasLeft P b ∧ b.left = a → IsUnit (X b - X a)) :
    fac X (P.erase a) (X a) b = fac X P (X a) b := by
  obtain ⟨-, hau, hal⟩ := Finset.mem_filter.1 ha
  have hU : HasUp (P.erase a) b ↔ HasUp P b ∧ b.up ≠ a := by
    simp only [HasUp, Finset.mem_erase]; tauto
  have hL : HasLeft (P.erase a) b ↔ HasLeft P b ∧ b.left ≠ a := by
    simp only [HasLeft, Finset.mem_erase]; tauto
  have hN : b.nw ∈ P.erase a ↔ b.nw ∈ P ∧ b.nw ≠ a := by
    rw [Finset.mem_erase]; tauto
  by_cases h1 : HasUp P b ∧ b.up = a
  · -- `b` is below `a`
    obtain ⟨h1, e⟩ := h1
    have hl : b.left ≠ a := by
      rintro rfl
      have := congrArg Box.row e
      have h0 := h1.1
      simp only [Box.up, Box.left] at this; omega
    have hU' : ¬ HasUp (P.erase a) b := fun h => (hU.1 h).2 e
    by_cases h2 : HasLeft P b
    · have hn : b.nw ∉ P := fun hn => hal ⟨by rw [← e]; exact h2.1, by rw [← e]; exact hn⟩
      have hu := hX (Or.inl ⟨h1, e⟩)
      have := Ring.mul_inverse_cancel _ hu
      simp only [fac, cst, hU', h1, h2, hL, hl, hn, e, if_true, if_false, true_and, false_and, and_true, ne_eq,
        not_false_eq_true, not_true, and_false, mul_one, one_mul]
      linear_combination (-Ring.inverse (X b - X b.left)) * this
    · have hL' : ¬ HasLeft (P.erase a) b := fun h => h2 (hL.1 h).1
      simp only [fac, cst, hU', h1, h2, hL', e, if_true, if_false, false_and, and_true,
        not_false_eq_true, not_true, and_false, mul_one, one_mul]
  by_cases h2 : HasLeft P b ∧ b.left = a
  · -- `b` is to the right of `a`
    obtain ⟨h2, e⟩ := h2
    have hL' : ¬ HasLeft (P.erase a) b := fun h => (hL.1 h).2 e
    by_cases h3 : HasUp P b
    · have hup : b.up ≠ a := fun e' => h1 ⟨h3, e'⟩
      have hn : b.nw ∉ P := fun hn => hau ⟨by rw [← e]; exact h3.1, by rw [← e]; exact hn⟩
      have hu := hX (Or.inr ⟨h2, e⟩)
      have := Ring.mul_inverse_cancel _ hu
      simp only [fac, cst, hU, h3, h2, hL', hup, hn, e, if_true, if_false, false_and, and_true,
        ne_eq, not_false_eq_true, not_true, and_false, mul_one]
      linear_combination (-Ring.inverse (X b - X b.up)) * this
    · have hU' : ¬ HasUp (P.erase a) b := fun h => h3 (hU.1 h).1
      simp only [fac, cst, hU', h3, h2, hL', e, if_true, if_false, false_and, and_true,
        not_false_eq_true, not_true, and_false, mul_one, one_mul]
  -- the box above `b` and the box to its left stay
  have hU' : HasUp (P.erase a) b ↔ HasUp P b := hU.trans ⟨fun h => h.1, fun h => ⟨h, fun e => h1 ⟨h, e⟩⟩⟩
  have hL' : HasLeft (P.erase a) b ↔ HasLeft P b := hL.trans ⟨fun h => h.1, fun h => ⟨h, fun e => h2 ⟨h, e⟩⟩⟩
  by_cases hn : b.nw = a
  · have hnP : b.nw ∈ P := hn ▸ (Finset.mem_filter.1 ha).1
    have hn' : b.nw ∉ P.erase a := fun h => (hN.1 h).2 hn
    rw [hn] at hnP hn'
    simp only [fac, cst, hU', hL', hn, hnP, hn', and_true, and_false, if_false, not_true,
      not_false_eq_true, mul_one]
  · have hN' : b.nw ∈ P.erase a ↔ b.nw ∈ P := hN.trans ⟨fun h => h.1, fun h => ⟨h, hn⟩⟩
    simp only [fac, cst, hU', hL', hN']

/-- Splitting off the first box of a standard filling. -/
theorem sum_fillings_cons {s t : Finset (Box ι)} (ht : IsLowerSet (t : Set (Box ι)))
    (hne : (t \ s).Nonempty) (F : List (Box ι) → R) :
    ∑ l ∈ fillings s t, F l = ∑ a ∈ sharp (t \ s), ∑ l ∈ fillings (insert a s) t, F (a :: l) := by
  have hins : ∀ a, t \ insert a s = (t \ s).erase a := fun a => by
    ext b; simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase]; tauto
  rw [Finset.sum_sigma']
  symm
  refine Finset.sum_bij (fun x _ => x.1 :: x.2) (fun x hx => ?_) (fun x _ y _ h => ?_) (fun l hl => ?_)
    fun _ _ => rfl
  · obtain ⟨a, l⟩ := x
    obtain ⟨ha, hl⟩ := Finset.mem_sigma.1 hx
    obtain ⟨haP, hu, hl'⟩ := Finset.mem_filter.1 ha
    obtain ⟨hat, has⟩ := Finset.mem_sdiff.1 haP
    obtain ⟨n1, n2, n3⟩ := mem_fillings.1 hl
    rw [hins] at n2
    refine mem_fillings.2 ⟨List.nodup_cons.2 ⟨fun h => ?_, n1⟩, ?_, ⟨⟨fun h => ?_, fun h => ?_⟩, n3⟩⟩
    · have := List.mem_toFinset.2 h
      rw [n2] at this
      exact Finset.ne_of_mem_erase this rfl
    · rw [List.toFinset_cons, n2, Finset.insert_erase haP]
    · by_contra h'
      exact hu ⟨h, Finset.mem_sdiff.2 ⟨ht (a := a) ⟨rfl, Nat.sub_le _ _, le_rfl⟩ hat, h'⟩⟩
    · by_contra h'
      exact hl' ⟨h, Finset.mem_sdiff.2 ⟨ht (a := a) ⟨rfl, le_rfl, Nat.sub_le _ _⟩ hat, h'⟩⟩
  · obtain ⟨a, l⟩ := x
    obtain ⟨b, l'⟩ := y
    simp only [List.cons.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    rfl
  · obtain ⟨n1, n2, n3⟩ := mem_fillings.1 hl
    cases l with
    | nil => rw [← n2] at hne; simp at hne
    | cons a l =>
      have haP : a ∈ t \ s := by rw [← n2]; simp
      refine ⟨⟨a, l⟩, Finset.mem_sigma.2 ⟨Finset.mem_filter.2 ⟨haP, fun h => ?_, fun h => ?_⟩,
        mem_fillings.2 ⟨(List.nodup_cons.1 n1).2, ?_, n3.2⟩⟩, rfl⟩
      · exact (Finset.mem_sdiff.1 h.2).2 (n3.1.1 h.1)
      · exact (Finset.mem_sdiff.1 h.2).2 (n3.1.2 h.1)
      · rw [hins, ← n2, List.toFinset_cons, Finset.erase_insert]
        rw [List.mem_toFinset]; exact (List.nodup_cons.1 n1).1

/-- The product of the factors after the sharp corner `a` is removed, at `z = X a`. -/
theorem prod_erase_fac
    (hX : ∀ a ∈ P, ∀ b ∈ P, (a.comp = b.comp → a.diag ≠ b.diag) → IsUnit (X a - X b)) {a : Box ι}
    (ha : a ∈ sharp P) : ∏ b ∈ P.erase a, fac X (P.erase a) (X a) b =
      (∏ b ∈ P, cst X P b) * ((∏ d ∈ dull P, (X d - X a)) *
        ∏ s ∈ (sharp P).erase a, Ring.inverse (X s - X a)) := by
  obtain ⟨haP, hau, hal⟩ := Finset.mem_filter.1 ha
  have h1 : ∀ b ∈ P.erase a, fac X (P.erase a) (X a) b = fac X P (X a) b := fun b hb => by
    obtain ⟨hba, hb⟩ := Finset.mem_erase.1 hb
    refine fac_erase X ha hba fun h => hX b hb a haP fun _ => ?_
    rcases h with ⟨h, rfl⟩ | ⟨h, rfl⟩
    · have := h.1; simp only [Box.diag, Box.up]; omega
    · have := h.1; simp only [Box.diag, Box.left]; omega
  have h2 : ∏ b ∈ P.erase a, cst X P b = ∏ b ∈ P, cst X P b := by
    rw [← Finset.mul_prod_erase P _ haP]
    simp [cst, hau, hal]
  have h3 : dull P = (P.erase a).filter fun b => HasUp P b ∧ HasLeft P b ∧ b.nw ∉ P := by
    ext b
    simp only [dull, Finset.mem_filter, Finset.mem_erase]
    exact ⟨fun h => ⟨⟨fun e => hau (e ▸ h.2.1), h.1⟩, h.2⟩, fun h => ⟨h.1.2, h.2⟩⟩
  have h4 : (sharp P).erase a = (P.erase a).filter fun b => ¬ HasUp P b ∧ ¬ HasLeft P b := by
    rw [sharp, Finset.filter_erase]
  rw [Finset.prod_congr rfl h1, ← h2, h3, h4, Finset.prod_filter, Finset.prod_filter,
    ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun b _ => mul_assoc _ _ _

/-- The step of the induction: the partial fraction expansion of the product of the factors. -/
theorem sum_sharp_fac (hP : IsSkew P) (hne : P.Nonempty)
    (hX : ∀ a ∈ P, ∀ b ∈ P, (a.comp = b.comp → a.diag ≠ b.diag) → IsUnit (X a - X b)) {z : R}
    (hz : ∀ b ∈ sharp P, IsUnit (X b - z)) :
    ∑ a ∈ sharp P, Ring.inverse (X a - z) * ∏ b ∈ P.erase a, fac X (P.erase a) (X a) b =
      ∏ b ∈ P, fac X P z b := by
  rw [prod_fac, ← MathlibExt.sum_partial_fractions X X (dull P) (sharp P) (card_dull_lt hP hne)
    (fun a ha b hb hab => hX a (Finset.mem_filter.1 ha).1 b (Finset.mem_filter.1 hb).1
      (sharp_ne_diag hP ha hb hab)) hz, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a ha => ?_
  rw [prod_erase_fac X hX ha]
  ring

/-- Adding a sharp corner of `t / s` to the shape `s` gives a shape. -/
theorem isLowerSet_insert {s t : Finset (Box ι)} (hs : IsLowerSet (s : Set (Box ι)))
    (ht : IsLowerSet (t : Set (Box ι))) {a : Box ι} (ha : a ∈ sharp (t \ s)) :
    IsLowerSet ((insert a s : Finset (Box ι)) : Set (Box ι)) := by
  obtain ⟨haP, hu, hl⟩ := Finset.mem_filter.1 ha
  have hat := (Finset.mem_sdiff.1 haP).1
  have := Good.isLowerSet (s := s) (l := [a]) ⟨⟨fun h => ?_, fun h => ?_⟩, trivial⟩ hs
  · rwa [List.toFinset_cons, List.toFinset_nil, Finset.union_insert, Finset.union_empty] at this
  · by_contra h'
    exact hu ⟨h, Finset.mem_sdiff.2 ⟨ht (a := a) ⟨rfl, Nat.sub_le _ _, le_rfl⟩ hat, h'⟩⟩
  · by_contra h'
    exact hl ⟨h, Finset.mem_sdiff.2 ⟨ht (a := a) ⟨rfl, le_rfl, Nat.sub_le _ _⟩ hat, h'⟩⟩

/-- A sharp corner that is new after the sharp corner `a` is removed does not lie on the diagonal of `a`. -/
theorem unit_of_sharp_erase (hP : IsSkew P)
    (hX : ∀ a ∈ P, ∀ b ∈ P, (a.comp = b.comp → a.diag ≠ b.diag) → IsUnit (X a - X b)) {a b : Box ι}
    (ha : a ∈ sharp P) (hb : b ∈ sharp (P.erase a)) : IsUnit (X b - X a) := by
  obtain ⟨haP, hau, -⟩ := Finset.mem_filter.1 ha
  obtain ⟨hb, hu, hl⟩ := Finset.mem_filter.1 hb
  obtain ⟨hba, hbP⟩ := Finset.mem_erase.1 hb
  refine hX b hbP a haP fun hc hd => ?_
  rcases lt_trichotomy a.row b.row with h | h | h
  · refine hu ⟨by omega, Finset.mem_erase.2 ⟨fun e => ?_, hP a haP b hbP _ ⟨hc.symm, ?_, ?_⟩
      ⟨rfl, Nat.sub_le _ _, le_rfl⟩⟩⟩
    · rw [← e] at hd; simp only [Box.diag, Box.up] at hd; omega
    · change a.row ≤ b.row - 1; omega
    · unfold Box.diag at hd; change a.col ≤ b.col; omega
  · unfold Box.diag at hd
    exact hba (Box.ext hc h.symm (by omega))
  · exact sharp_diag hP hbP haP hau hc hd h

/-- **The sum of the residues over the standard fillings of a skew shape.** -/
theorem sum_wt {t : Finset (Box ι)} (ht : IsLowerSet (t : Set (Box ι)))
    (hX : ∀ a ∈ t, ∀ b ∈ t, (a.comp = b.comp → a.diag ≠ b.diag) → IsUnit (X a - X b)) :
    ∀ (N : ℕ) (s : Finset (Box ι)), IsLowerSet (s : Set (Box ι)) → (t \ s).card = N → ∀ z : R,
      (∀ b ∈ sharp (t \ s), IsUnit (X b - z)) →
        ∑ l ∈ fillings s t, wt X z l = ∏ b ∈ t \ s, fac X (t \ s) z b := by
  intro N
  induction N with
  | zero =>
    intro s hs hN z _
    have h0 := Finset.card_eq_zero.1 hN
    have : fillings s t = {[]} := by
      ext l
      rw [mem_fillings, h0, List.toFinset_eq_empty_iff, Finset.mem_singleton]
      refine ⟨fun h => h.2.1, ?_⟩
      rintro rfl
      exact ⟨List.nodup_nil, rfl, trivial⟩
    rw [this, h0, Finset.sum_singleton, Finset.prod_empty, wt]
  | succ N ih =>
    intro s hs hN z hz
    have hP := isSkew_sdiff hs ht
    have hne : (t \ s).Nonempty := Finset.card_pos.1 (by omega)
    have hXP : ∀ a ∈ t \ s, ∀ b ∈ t \ s, (a.comp = b.comp → a.diag ≠ b.diag) → IsUnit (X a - X b) :=
      fun a ha b hb => hX a (Finset.mem_sdiff.1 ha).1 b (Finset.mem_sdiff.1 hb).1
    rw [sum_fillings_cons ht hne, ← sum_sharp_fac X hP hne hXP hz]
    refine Finset.sum_congr rfl fun a ha => ?_
    have haP := (Finset.mem_filter.1 ha).1
    have hins : t \ insert a s = (t \ s).erase a := by
      ext b; simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase]; tauto
    simp only [wt]
    rw [← Finset.mul_sum, ih (insert a s) (isLowerSet_insert hs ht ha)
      (by rw [hins, Finset.card_erase_of_mem haP]; omega) (X a)
      (fun b hb => unit_of_sharp_erase X hP hXP ha (hins ▸ hb)), hins]

end ArikiKoike
