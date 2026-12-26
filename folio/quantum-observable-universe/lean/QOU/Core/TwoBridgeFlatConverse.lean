import QOU.Core.TwoBridgeFlatRows

/-!
# QOU.Core.TwoBridgeFlatConverse — a normal flat cocycle comes from a Dehn labelling

The converse of `Word.exists_flatCocycle`: from the potentials of a normal flat cocycle `c` on the
collapsed triangulation of a mixed 2-bridge word we read off labels for the regions of the diagram
(`Word.FlatCocycle.dehnOf`), prove Dehn's relations of the knot group for them
(`Word.FlatCocycle.dehn_dehnOf`), and find that `c` is the cocycle of this labelling
(`Word.FlatCocycle.el_eq_dehnEl`).

The label of the region below the crossing `i` is the quotient of the potentials of two edges of
`S_i`, one to each ideal point, and the outer region beside the crossing `1` gets the label `1`. Any
group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} {w : Word n} {Γ : Type*} [Group Γ] {one p : Fin (n + 1)}

namespace FlatCocycle

variable (c : w.FlatCocycle Γ) (one p)

/-- The label of the region below the crossing `1`. -/
def regOne : Γ :=
  (c.pot (w.S one) (e0b (w.letter one)))⁻¹ * c.pot (w.S one) (e0a (w.letter one))

/-- The element of `S_1 → I`. -/
def elOne : Γ := c.el (w.S one) (fb (w.letter one))

/-- The labels of the outer regions. -/
def outerOf (b : Bool) : Γ :=
  if b = w.letter one then 1 else (c.elOne one)⁻¹ * (c.regOne one * c.elOne one)

/-- The labels of the two regions that touch the crossing `0` in the middle. -/
def topOf (b : Bool) : Γ := if b = w.letter one then c.elOne one else c.regOne one * c.elOne one

/-- The label of the region below a crossing `i < p`. -/
def regOf (i : Fin (n + 1)) : Γ :=
  c.outerOf one (w.letter i) *
    ((c.pot (w.S i) (e0b (w.letter i)))⁻¹ * c.pot (w.S i) (e0a (w.letter i)))

/-- The label of the region above the crossing `p`. -/
def aboveOf (b : Bool) : Γ :=
  if w.before b p = 0 then c.topOf one b else c.regOf one (w.before b p)

/-- **The labels of the regions** read off from a flat cocycle. -/
def dehnOf : RegionLabels n Γ where
  outer := c.outerOf one
  top := c.topOf one
  reg i := if i = Fin.last n then c.outerOf one (!w.letter i)
    else if i = p then c.aboveOf one p (!w.letter p) * (c.aboveOf one p (w.letter p))⁻¹ *
      c.outerOf one (w.letter p)
    else c.regOf one i

variable {c one p}

theorem outer_one : (c.dehnOf one p).outer (w.letter one) = 1 := if_pos rfl

theorem outer_ne {b : Bool} (h : b ≠ w.letter one) :
    (c.dehnOf one p).outer b = (c.elOne one)⁻¹ * (c.regOne one * c.elOne one) := if_neg h

theorem reg_lt {i : Fin (n + 1)} (h : i < p) : (c.dehnOf one p).reg i = c.regOf one i := by
  have h1 : i ≠ Fin.last n := (h.trans_le (Fin.le_last p)).ne
  exact (if_neg h1).trans (if_neg h.ne)

theorem not_ne {a b d : Bool} (h : a ≠ d) (h' : b ≠ d) : a = b := by
  revert h h'; cases a <;> cases b <;> cases d <;> decide

section

variable (h : w.Mixed one p) (hc : c.Normal one p)
include h hc

/-- The region below the crossing `i` as seen further down. -/
theorem region_S {i : Fin (n + 1)} (h1 : one ≤ i) : ∀ (d : ℕ) (j : Fin (n + 1)),
    j.val = i.val + 1 + d → j ≤ p → (∀ m, i < m → m < j → w.letter m ≠ w.letter i) →
      (w.letter j = w.letter i → c.pot (w.S i) eab = c.pot (w.N j) eab) ∧
      (w.letter j ≠ w.letter i → j < p → c.pot (w.S i) eab = c.pot (w.I j) eab) := by
  intro d
  induction d with
  | zero =>
    intro j hj hjp _
    exact ⟨fun hl => (rows_SN h hc (by omega) h1 hjp hl).2.2,
      fun hl hj' => (rows_SI' h hc (by omega) h1 hj' hl).2.2⟩
  | succ d ih =>
    intro j hj hjp hall
    have hij : (pr j).val + 1 = j.val := by change j.val - 1 + 1 = _; omega
    have hlt : pr j < j := Fin.lt_def.2 (by omega)
    have hi : i < pr j := Fin.lt_def.2 (by omega)
    have hl' := hall _ hi hlt
    have q := (ih (pr j) (by omega) (hlt.le.trans hjp) fun m a b => hall m a (b.trans hlt)).2 hl'
      (hlt.trans_le hjp)
    refine ⟨fun hl => ?_, fun hl hj' => ?_⟩
    · exact q.trans (rows_IN h hc hij (h1.trans_lt hi) hjp fun e => hl' (e.symm.trans hl)).2.2
    · exact q.trans (rows_II h hc hij (h1.trans_lt hi) hj' (not_ne hl hl')).2.2

/-- The inner region beside the crossing `1` as seen further down. -/
theorem region_first : ∀ (d : ℕ) (j : Fin (n + 1)), j.val = d + 2 → j ≤ p →
    (∀ m, one < m → m < j → w.letter m = w.letter one) →
      (w.letter j ≠ w.letter one →
        c.pot (w.S one) (e0a (w.letter one)) * c.elOne one = c.pot (w.N j) eab) ∧
      (w.letter j = w.letter one → j < p →
        c.pot (w.S one) (e0a (w.letter one)) * c.elOne one = c.pot (w.I j) eab) := by
  have h1 := h.one_val
  intro d
  induction d with
  | zero =>
    intro j hj hjp _
    exact ⟨fun hl => (rows_first_N (c := c) h (by omega) hl).2.1, fun hl _ =>
      (rows_first_I (c := c) h (by omega) hl).2.1⟩
  | succ d ih =>
    intro j hj hjp hall
    have hij : (pr j).val + 1 = j.val := by change j.val - 1 + 1 = _; omega
    have hlt : pr j < j := Fin.lt_def.2 (by omega)
    have hi : one < pr j := Fin.lt_def.2 (by omega)
    have hl' := hall _ hi hlt
    have q := (ih (pr j) (by omega) (hlt.le.trans hjp) fun m a b => hall m a (b.trans hlt)).2 hl'
      (hlt.trans_le hjp)
    refine ⟨fun hl => ?_, fun hl hj' => ?_⟩
    · exact q.trans (rows_IN h hc hij hi hjp fun e => hl (e.trans hl')).2.2
    · exact q.trans (rows_II h hc hij hi hj' (hl.trans hl'.symm)).2.2

/-- The elements down the outer columns are `1`. -/
theorem el_outer {i j : Fin (n + 1)} (hij : w.Next i j) (h1 : one ≤ i) (h2 : j ≤ p) :
    c.el (w.S i) 1 = 1 := by
  have hlt := Fin.lt_def.1 hij.1
  have q := (region_S h hc h1 (j.val - i.val - 1) j (by omega) h2 fun m a b e =>
    absurd (hij.2.2 m a e) (not_le.2 b)).1 hij.2.1
  have r := (rows_outer (c := c) h hij h1 h2).2.2
  rw [← q] at r
  exact mul_eq_left.1 r

/-- The over-arc of `S_i`, seen at the next crossing. -/
theorem pot_S_e1b {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p) :
    c.pot (w.S i) (e1b (w.letter i)) = c.pot (w.N j) (e0b (w.letter j)) := by
  have hoj : one < j := h1.trans_lt (Fin.lt_def.2 (by omega))
  by_cases hl : w.letter j = w.letter i
  · exact (rows_SN h hc hij h1 h2 hl).2.1
  · rcases h2.eq_or_lt with rfl | h2
    · exact (rows_last_S h hc hij hl).2.1.symm
    · exact (rows_SI' h hc hij h1 h2 hl).2.1.trans (rows_NI h hc hoj h2).2.1.symm

/-- The over-arc of `I_i`, seen at the next crossing. -/
theorem pot_I_e1a {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one < i) (h2 : j ≤ p) :
    c.pot (w.I i) (e1a (w.letter i)) = c.pot (w.N j) (e0b (w.letter j)) := by
  have hoj : one < j := h1.trans (Fin.lt_def.2 (by omega))
  by_cases hl : w.letter j = w.letter i
  · rcases h2.eq_or_lt with rfl | h2
    · exact (rows_last_I h hc hij hl).2.1.symm
    · exact (rows_II h hc hij h1 h2 hl).1.trans (rows_NI h hc hoj h2).2.1.symm
  · exact (rows_IN h hc hij h1 h2 hl).1

/-- The crossing `2` is before `p` if it has the letter of the crossing `1`. -/
theorem lt_of_letter {j : Fin (n + 1)} (hj : one.val + 1 = j.val) (h2 : j ≤ p)
    (hl : w.letter j = w.letter one) : j < p := by
  refine h2.lt_of_ne ?_
  rintro rfl
  obtain ⟨i, a, b, e⟩ := h.exists_ne
  have hij : i = j := Fin.ext (by
    have := Fin.lt_def.1 a; have := Fin.le_def.1 b; omega)
  exact e (hij ▸ hl)

theorem pot_S_ax {j : Fin (n + 1)} (hij : one.val + 1 = j.val) (h2 : j ≤ p) :
    c.pot (w.S one) ax * c.elOne one = c.pot (w.S one) (e1b (w.letter one)) := by
  have hoj : one < j := Fin.lt_def.2 (by omega)
  rw [pot_S_e1b h hc hij le_rfl h2]
  by_cases hl : w.letter j = w.letter one
  · have h3 := lt_of_letter h hc hij h2 hl
    exact (rows_first_I h hij hl).1.trans (rows_NI h hc hoj h3).2.1.symm
  · exact (rows_first_N h hij hl).1

/-- The under-arc of the next crossing, seen from `S_i`. -/
theorem pot_S_e1a {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j ≤ p) :
    (w.letter j ≠ w.letter i → c.pot (w.S i) (e1a (w.letter i)) *
        c.el (w.S i) (fb (w.letter i)) = c.pot (w.N j) (e0a (w.letter j))) ∧
      (w.letter j = w.letter i → j < p → c.pot (w.S i) (e1a (w.letter i)) *
        c.el (w.S i) (fb (w.letter i)) = c.pot (w.I j) (e0b (w.letter j))) := by
  have hip : i < p := (Fin.lt_def.2 (by omega : i.val < j.val)).trans_le h2
  rcases h1.eq_or_lt with rfl | h1
  · exact ⟨fun hl => (rows_first_N h hij hl).2.2, fun hl _ => (rows_first_I h hij hl).2.2⟩
  · have e := (rows_SI (c := c) h h1 hip).2.2
    exact ⟨fun hl => e.trans (rows_IN h hc hij h1 h2 hl).2.1,
      fun hl hj => e.trans (rows_II h hc hij h1 hj hl).2.1⟩

/-! ## The labels of the regions -/

/-- The first crossing after `1` with another letter. -/
theorem first_facts {t : Fin (n + 1)} (ht : one < t) (htp : t ≤ p)
    (hl : w.letter t ≠ w.letter one)
    (hmin : ∀ m, one < m → w.letter m ≠ w.letter one → t ≤ m) :
    c.el (w.S one) (fa (w.letter one)) = c.regOne one * c.elOne one ∧
      (c.pot (w.N t) (e1b (w.letter t)))⁻¹ * c.pot (w.N t) (e1a (w.letter t)) =
        (c.regOne one * c.elOne one)⁻¹ * c.elOne one * (c.regOne one * c.elOne one) := by
  have h1 := h.one_val
  have h2 := Fin.lt_def.1 ht
  have hall : ∀ m, one < m → m < t → w.letter m = w.letter one := fun m a b => by
    by_contra e; exact absurd (hmin m a e) (not_le.2 b)
  obtain ⟨r1, r2, r3⟩ := rows_first_outer (c := c) h ht hl hmin
  have q := (region_first h hc (t.val - 2) t (by omega) htp hall).1 hl
  have he : c.el (w.S one) (fa (w.letter one)) = c.regOne one * c.elOne one := by
    rw [← q] at r2
    rw [regOne, mul_assoc, ← r2, inv_mul_cancel_left]
  refine ⟨he, ?_⟩
  have h2p : one.val + 1 ≤ p.val := Fin.lt_def.1 h.one_lt
  have ha := pot_S_ax h hc (j := ⟨one.val + 1, by omega⟩) rfl (Fin.le_def.2 h2p)
  rw [← r1, ← r3, he, ← ha]
  group

/-- **The region above `i` in its own column**, read off at `N_i`. -/
theorem above_N {i : Fin (n + 1)} (h1 : one < i) (h2 : i ≤ p) :
    (c.dehnOf one p).above w (w.letter i) i = (c.dehnOf one p).outer (w.letter i) *
      ((c.pot (w.N i) (e1b (w.letter i)))⁻¹ * c.pot (w.N i) (e1a (w.letter i))) := by
  have h01 : (0 : Fin (n + 1)) < one := h.zero_lt_one
  rcases w.before_cases (w.letter i) i with ⟨hb, hno⟩ | ⟨hb, hlt, hl, hno⟩
  · have hne : w.letter i ≠ w.letter one := (hno one h01 h1).symm
    have hf := first_facts h hc h1 h2 hne fun m a b => by
      by_contra hc'
      exact hno m (h01.trans a) (not_le.1 hc') (not_ne b hne)
    rw [RegionLabels.above_zero _ hb, hf.2, outer_ne hne]
    change c.topOf one _ = _
    rw [topOf, if_neg hne]
    group
  · set m := w.before (w.letter i) i with hm
    have hom : one ≤ m := Fin.le_def.2 (by
      have := Fin.lt_def.1 hb; rw [Fin.val_zero] at this; have := h.one_val; omega)
    have hnext : w.Next m i := ⟨hlt, hl.symm, fun k a b => by
      by_contra hc'; exact hno k a (not_le.1 hc') (b.trans hl)⟩
    obtain ⟨r1, r2, -⟩ := rows_outer (c := c) h hnext hom h2
    rw [el_outer h hc hnext hom h2, mul_one] at r1 r2
    rw [RegionLabels.above_pos _ hb, ← hm, reg_lt (hlt.trans_le h2), regOf, r1, r2, hl]
    rfl

/-- The element of `N_i → S_i`. -/
theorem el_N {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    c.el (w.N i) (fb (w.letter i)) = underN w (c.dehnOf one p) i := by
  have hip : i.val + 1 < n + 1 := by have := Fin.lt_def.1 h2; have := p.isLt; omega
  have hjp : (⟨i.val + 1, hip⟩ : Fin (n + 1)) ≤ p := Fin.le_def.2 (Fin.lt_def.1 h2)
  have e : c.pot (w.S i) (e1b (w.letter i)) = c.pot (w.N i) (e1b (w.letter i)) := by
    rw [(rows_NI h hc h1 h2).2.2, pot_S_e1b h hc (j := ⟨i.val + 1, hip⟩) rfl h1.le hjp,
      pot_I_e1a h hc (j := ⟨i.val + 1, hip⟩) rfl h1 hjp]
  have r := (rows_NS (c := c) h h1 h2).2.2
  rw [e] at r
  rw [underN, above_N h hc h1 h2.le, ← r]
  group

/-- The under-arc at `N_i`. -/
theorem pot_N_e0a {i : Fin (n + 1)} (h1 : one < i) (h2 : i < p) :
    c.pot (w.N i) (e0a (w.letter i)) = c.pot (w.S i) (e0b (w.letter i)) *
      ((c.dehnOf one p).outer (w.letter i))⁻¹ * (c.dehnOf one p).above w (w.letter i) i := by
  rw [← (rows_NS (c := c) h h1 h2).2.1, el_N h hc h1 h2, underN]
  group

/-- The under-arc of the next crossing, by the region below `i`, if the claim `reg i · el = region`
holds at `i`. -/
theorem star {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) (h1 : one ≤ i) (h2 : j < p)
    (hi : (c.dehnOf one p).reg i * c.el (w.S i) (fb (w.letter i)) =
      (c.dehnOf one p).above w (!w.letter i) i) :
    c.pot (w.S i) (e1a (w.letter i)) = c.pot (w.S j) (e0b (w.letter j)) *
      ((c.dehnOf one p).outer (w.letter j))⁻¹ * (c.dehnOf one p).reg i := by
  have hoj : one < j := h1.trans_lt (Fin.lt_def.2 (by omega))
  have h0 : 0 < i := h.zero_lt_one.trans_le h1
  by_cases hl : w.letter j = w.letter i
  · rw [(rows_SN h hc hij h1 h2.le hl).1, pot_N_e0a h hc hoj h2]
    conv_lhs => rw [show (c.dehnOf one p).above w (w.letter j) j = (c.dehnOf one p).reg i by
      rw [hl, above_self hij h0]]
  · have e := (pot_S_e1a h hc hij h1 h2.le).1 hl
    have ha : (c.dehnOf one p).above w (w.letter j) j = (c.dehnOf one p).above w (!w.letter i) i := by
      rw [Bool.eq_not.2 hl, above_ne hij]
    rw [pot_N_e0a h hc hoj h2, ha, ← hi, ← mul_assoc] at e
    exact mul_right_cancel e

/-- **The element of `S_i → I_i`**: the region below `i` times it is the inner region at `i`. -/
theorem reg_mul_el : ∀ (d : ℕ) (i : Fin (n + 1)), i.val = d + 1 → i < p →
    (c.dehnOf one p).reg i * c.el (w.S i) (fb (w.letter i)) =
      (c.dehnOf one p).above w (!w.letter i) i := by
  have h1 := h.one_val
  intro d
  induction d with
  | zero =>
    intro i hi hip
    obtain rfl : i = one := Fin.ext (by omega)
    have hb : ∀ b : Bool, (!b) ≠ b := by decide
    rw [RegionLabels.above_zero _ (before_one h1 _), reg_lt hip, regOf]
    change _ = c.topOf i _
    rw [topOf, if_neg (hb _), outerOf, if_pos rfl, one_mul]
    rfl
  | succ d ih =>
    intro j hj hjp
    have hij : (pr j).val + 1 = j.val := by change j.val - 1 + 1 = _; omega
    have hlt : pr j < j := Fin.lt_def.2 (by omega)
    have h1i : one ≤ pr j := Fin.le_def.2 (by omega)
    have hoj : one < j := h1i.trans_lt hlt
    have h0 : 0 < pr j := h.zero_lt_one.trans_le h1i
    have hi := ih (pr j) (by omega) (hlt.trans hjp)
    have st := star h hc hij h1i hjp hi
    -- The under-arc at `I_j`.
    have key : c.pot (w.I j) (e0b (w.letter j)) = c.pot (w.S j) (e0b (w.letter j)) *
        ((c.dehnOf one p).outer (w.letter j))⁻¹ * (c.dehnOf one p).above w (!w.letter j) j := by
      by_cases hl : w.letter j = w.letter (pr j)
      · have e := (pot_S_e1a h hc hij h1i hjp.le).2 hl hjp
        have ha : (c.dehnOf one p).above w (!w.letter j) j =
            (c.dehnOf one p).above w (!w.letter (pr j)) (pr j) := by rw [hl, above_ne hij]
        rw [← e, st, ha, ← hi]; group
      · have ha : (c.dehnOf one p).above w (!w.letter j) j = (c.dehnOf one p).reg (pr j) := by
          rw [← Bool.eq_not.2 (Ne.symm hl), above_self hij h0]
        rw [← (rows_SI' h hc hij h1i hjp hl).1, st, ha]
    rw [reg_lt hjp, regOf, mul_assoc, mul_assoc, (rows_SI (c := c) h hoj hjp).2.1, key]
    change (c.dehnOf one p).outer _ * _ = _
    group

theorem el_S {i : Fin (n + 1)} (h1 : one ≤ i) (h2 : i < p) :
    c.el (w.S i) (fb (w.letter i)) = underS w (c.dehnOf one p) i := by
  have := h.one_val
  have := Fin.le_def.1 h1
  rw [underS, ← reg_mul_el h hc (i.val - 1) i (by omega) h2, inv_mul_cancel_left]

/-! ## The last crossings -/

/-- The element of `N_p → S`, where `p = n - 1`. -/
theorem el_N_last : c.el (w.N p) (fb (w.letter p)) = underN w (c.dehnOf one p) p := by
  have ht := h.turn_pos
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  change w.turn p < p at h2
  change w.letter (w.turn p) = !w.letter p at h3
  have hot : one ≤ w.turn p := Fin.le_def.2 (by
    have := Fin.lt_def.1 ht; rw [Fin.val_zero] at this; have := h.one_val; omega)
  have hpp : (pr p).val + 1 = p.val := by
    have := Fin.lt_def.1 h2; change p.val - 1 + 1 = _; omega
  have hlt : pr p < p := Fin.lt_def.2 (by omega)
  -- The region above `p` in the other column, seen from `N_p`.
  have hreg : c.pot (w.N p) (e1b (w.letter p)) = c.pot (w.S (w.turn p)) eab := by
    by_cases hl : w.letter p = w.letter (pr p)
    · have hne : w.letter (pr p) ≠ w.letter (w.turn p) := by
        rw [h3, ← hl]; cases w.letter p <;> decide
      have hlt' : w.turn p < pr p := by
        have h5 := Fin.lt_def.1 h2
        have h6 : (w.turn p).val ≠ (pr p).val := fun e => hne (by rw [Fin.ext e])
        exact Fin.lt_def.2 (by omega)
      have h7 := Fin.lt_def.1 hlt'
      rw [(rows_last_I h hc hpp hl).2.2]
      refine ((region_S h hc hot ((pr p).val - (w.turn p).val - 1) (pr p) (by omega) hlt.le
        fun m a b => ?_).2 hne hlt).symm
      rw [h3]
      exact h4 m a (b.trans hlt)
    · have e : w.turn p = pr p := by
        refine le_antisymm (Fin.le_def.2 (by have := Fin.lt_def.1 h2; omega)) ?_
        by_contra hc'
        exact h4 (pr p) (not_le.1 hc') hlt (Bool.eq_not.2 (Ne.symm hl))
      rw [(rows_last_S h hc hpp hl).2.2, e]
  have r := (rows_last_outer (c := c) h).2.2
  rw [← hreg] at r
  rw [underN, above_N h hc h.one_lt le_rfl, ← r]
  group

/-- **The last crossing.** -/
theorem outer_last : (c.dehnOf one p).above w (!w.letter p) p *
    ((c.dehnOf one p).outer (w.letter p))⁻¹ * (c.dehnOf one p).above w (w.letter p) p *
      ((c.dehnOf one p).above w (!w.letter p) p)⁻¹ * (c.dehnOf one p).outer (w.letter p) =
    (c.dehnOf one p).outer (!w.letter p) := by
  have ht := h.turn_pos
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  change w.turn p < p at h2
  change w.letter (w.turn p) = !w.letter p at h3
  have hpp : (pr p).val + 1 = p.val := by
    have := Fin.lt_def.1 h2; change p.val - 1 + 1 = _; omega
  have hlt : pr p < p := Fin.lt_def.2 (by omega)
  have h1u : one ≤ pr p := Fin.le_def.2 (by have := Fin.lt_def.1 h.one_lt; omega)
  have h0 : 0 < pr p := h.zero_lt_one.trans_le h1u
  have hu := el_S h hc h1u hlt
  obtain ⟨r1, r2, -⟩ := rows_last_outer (c := c) h
  -- The quotient of the two under-arcs at `N_p`.
  have key : (c.pot (w.N p) (e0a (w.letter p)))⁻¹ * c.pot (w.N p) ax =
      ((c.dehnOf one p).above w (w.letter p) p)⁻¹ * (c.dehnOf one p).above w (!w.letter p) p := by
    by_cases hl : w.letter p = w.letter (pr p)
    · have h1u' : one < pr p := by
        refine h1u.lt_of_ne ?_
        intro e
        exact (lt_of_letter h hc (by rw [e]; exact hpp) le_rfl (by rw [e]; exact hl)).ne rfl
      have a1 : (c.dehnOf one p).above w (w.letter p) p = (c.dehnOf one p).reg (pr p) := by
        rw [hl, above_self hpp h0]
      have a2 : (c.dehnOf one p).above w (!w.letter p) p =
          (c.dehnOf one p).above w (!w.letter (pr p)) (pr p) := by rw [hl, above_ne hpp]
      rw [(rows_last_I h hc hpp hl).1, ← (rows_SI (c := c) h h1u' hlt).2.2,
        ← (rows_SN h hc hpp h1u le_rfl hl).1, inv_mul_cancel_left, hu, a1, a2]
      rfl
    · have hl' : w.letter p = !w.letter (pr p) := Bool.eq_not.2 hl
      have a1 : (c.dehnOf one p).above w (w.letter p) p =
          (c.dehnOf one p).above w (!w.letter (pr p)) (pr p) := by rw [hl', above_ne hpp]
      have a2 : (c.dehnOf one p).above w (!w.letter p) p = (c.dehnOf one p).reg (pr p) := by
        rw [hl', Bool.not_not, above_self hpp h0]
      rw [(rows_last_S h hc hpp hl).1, ← (pot_S_e1a h hc hpp h1u le_rfl).1 hl, hu, a1, a2, underS]
      group
  -- The region below the last crossing with the other letter.
  have hq : (c.dehnOf one p).above w (!w.letter p) p = (c.dehnOf one p).outer (!w.letter p) *
      ((c.pot (w.N p) (e0a (w.letter p)) * c.el (w.N p) (fb (w.letter p)))⁻¹ *
        (c.pot (w.N p) ax * c.el (w.N p) (fb (w.letter p)))) := by
    rw [r1, r2, RegionLabels.above_pos _ ht]
    change (c.dehnOf one p).reg (w.turn p) = _
    rw [reg_lt h2, regOf, h3]
    rfl
  have hq' : (c.dehnOf one p).above w (!w.letter p) p = (c.dehnOf one p).outer (!w.letter p) *
      ((c.el (w.N p) (fb (w.letter p)))⁻¹ * ((c.pot (w.N p) (e0a (w.letter p)))⁻¹ *
        c.pot (w.N p) ax) * c.el (w.N p) (fb (w.letter p))) := by
    rw [hq]; group
  rw [key, el_N_last h hc, underN] at hq'
  generalize (c.dehnOf one p).above w (!w.letter p) p = q at hq' ⊢
  generalize (c.dehnOf one p).above w (w.letter p) p = m at hq' ⊢
  generalize (c.dehnOf one p).outer (w.letter p) = l at hq' ⊢
  generalize (c.dehnOf one p).outer (!w.letter p) = l' at hq' ⊢
  have e : l' = q * (l⁻¹ * q * m⁻¹ * l)⁻¹ := by
    rw [eq_mul_inv_iff_mul_eq]
    conv_rhs => rw [hq']
    group
  rw [e]; group

omit h hc in
theorem reg_p (hp : p ≠ Fin.last n) : (c.dehnOf one p).reg p =
    (c.dehnOf one p).above w (!w.letter p) p * ((c.dehnOf one p).above w (w.letter p) p)⁻¹ *
      (c.dehnOf one p).outer (w.letter p) := by
  have ha : ∀ b, (c.dehnOf one p).above w b p = c.aboveOf one p b := by
    intro b
    unfold RegionLabels.above aboveOf
    split_ifs with hb
    · rfl
    · rcases w.before_cases b p with ⟨h1, -⟩ | ⟨-, h2, -⟩
      · exact absurd h1 hb
      · exact reg_lt h2
  rw [ha, ha]
  exact (if_neg hp).trans (if_pos rfl)

/-- **Dehn's relations** hold for the labels read off from a normal flat cocycle. -/
theorem dehn_dehnOf : w.Dehn (c.dehnOf one p) := by
  have h1 := h.one_val
  have hpv := h.p_val
  have h01 := h.zero_lt_one
  have hpl : p ≠ Fin.last n := by rintro rfl; rw [Fin.val_last] at hpv; omega
  have hb : ∀ b : Bool, (!b) ≠ b := by decide
  have ht : ∀ b, (c.dehnOf one p).top b = c.topOf one b := fun _ => rfl
  have hto : c.topOf one (w.letter one) = c.elOne one := if_pos rfl
  have htn : ∀ b, b ≠ w.letter one → c.topOf one b = c.regOne one * c.elOne one := fun _ e =>
    if_neg e
  have closed : (c.dehnOf one p).reg (Fin.last n) =
      (c.dehnOf one p).outer (!w.letter (Fin.last n)) := if_pos rfl
  have hp0 : 0 < p := h01.trans h.one_lt
  refine ⟨?_, fun i hi => ?_, closed⟩
  · rw [ht, ht]
    cases hl : w.letter one with
    | false =>
      have e1 := outer_one (c := c) (one := one) (p := p)
      have e2 := outer_ne (c := c) (one := one) (p := p) (b := true) (by rw [hl]; decide)
      have e3 := htn true (by rw [hl]; decide)
      rw [hl] at e1 hto
      rw [e1, e2, e3, hto]; group
    | true =>
      have e1 := outer_one (c := c) (one := one) (p := p)
      have e2 := outer_ne (c := c) (one := one) (p := p) (b := false) (by rw [hl]; decide)
      have e3 := htn false (by rw [hl]; decide)
      rw [hl] at e1 hto
      rw [e1, e2, e3, hto]; group
  · rcases lt_or_ge i p with hip | hip
    · have h1i : one ≤ i := Fin.le_def.2 (by
        have := Fin.lt_def.1 hi; rw [Fin.val_zero] at this; omega)
      change underN w _ i * underS w _ i = 1
      rcases h1i.eq_or_lt with rfl | h1i
      · rw [← el_S h hc le_rfl hip, underN, RegionLabels.above_zero _ (before_one h1 _), ht, hto,
          outer_one]
        change (c.elOne one)⁻¹ * 1 * c.elOne one = 1
        group
      · rw [← el_S h hc h1i.le hip, ← el_N h hc h1i hip]
        have r1 := (rows_NS (c := c) h h1i hip).1
        have r2 := (rows_SI (c := c) h h1i hip).1
        rw [← r1, ← (rows_NI h hc h1i hip).1, mul_assoc] at r2
        exact mul_eq_left.1 r2
    · rcases hip.eq_or_lt with rfl | hip
      · rw [reg_p (c := c) (one := one) hpl]; group
      · obtain rfl : i = Fin.last n := Fin.ext (by
          have := Fin.lt_def.1 hip; have := i.isLt; rw [Fin.val_last]; omega)
        have hpn : p.val + 1 = (Fin.last n).val := by rw [Fin.val_last]; exact hpv
        have hol := outer_last h hc
        have a1 := above_self (w := w) (r := c.dehnOf one p) hpn hp0
        have a2 := above_ne (w := w) (r := c.dehnOf one p) hpn
        have a3 := reg_p (c := c) (one := one) hpl
        rw [closed]
        by_cases hl : w.letter (Fin.last n) = w.letter p
        · rw [hl, a1, a2, a3, ← hol]; group
        · rw [Bool.eq_not.2 hl, Bool.not_not, a1, a2, a3, ← hol]; group

/-- **A normal flat cocycle is the cocycle of its labels.** -/
theorem el_eq_dehnEl {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4}
    (t : w.Table one p x f y g σ) : c.el x f = dehnEl w (c.dehnOf one p) one x f := by
  have hone := hc _ _ _ _ _ t
  cases t with
  | north_inner a b => rw [dehnEl_N_fa]; exact hone (Or.inr ⟨_, rfl, rfl⟩)
  | south_inner a b => rw [dehnEl_S_fb]; exact el_S h hc a.le b
  | north_south a b => rw [dehnEl_N_fb]; exact el_N h hc a b
  | middle_SN a b c d => rw [(dehnEl_S_middle _ _).1]; exact hone (Or.inl rfl)
  | middle_SI a b c d => rw [(dehnEl_S_middle _ _).1]; exact hone (Or.inl rfl)
  | middle_II a b c d => rw [dehnEl_I]; exact hone (Or.inl rfl)
  | middle_IN a b c d => rw [dehnEl_I]; exact hone (Or.inl rfl)
  | outer a b d => rw [(dehnEl_S_middle _ _).2]; exact el_outer h hc a b d
  | first_inner_I a b => rw [dehnEl_S_fb]; exact el_S h hc le_rfl h.one_lt
  | first_inner_N a b => rw [dehnEl_S_fb]; exact el_S h hc le_rfl h.one_lt
  | last_inner_I a b => rw [dehnEl_N_fa]; exact hone (Or.inr ⟨_, rfl, rfl⟩)
  | last_inner_S a b => rw [dehnEl_N_fa]; exact hone (Or.inr ⟨_, rfl, rfl⟩)
  | first_outer a b d =>
    obtain ⟨i, e1, e2, e3⟩ := h.exists_ne
    have hb : ∀ b : Bool, (!b) ≠ b := by decide
    rw [dehnEl_S_first, (first_facts h hc a ((d i e1 e3).trans e2) b d).1, underFirst, outer_one,
      inv_one, one_mul]
    exact (if_neg (hb _)).symm
  | last_outer => rw [dehnEl_N_fb]; exact el_N_last h hc

end

end FlatCocycle

end Word

end QOU.Core.OctahedralGluing
