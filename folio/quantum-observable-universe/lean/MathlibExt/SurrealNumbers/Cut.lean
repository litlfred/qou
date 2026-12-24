import Mathlib.SetTheory.Surreal.Multiplication
import Mathlib.SetTheory.Game.Birthday

/-!
# Surreal numbers as cuts, and Conway's simplicity theorem

Mathlib builds Conway's surreal numbers as classes of numeric games. This file gives the
interface in which the rest of the folder works, where games no longer appear:

* `IsCut x L R`: the number `x` is `{L | R}` for two families `L`, `R` of numbers;
* `exists_isCut`: every pair of families with `L i < R j` has a number `{L | R}`;
* `IsCut.le_iff`, `IsCut.add`, `IsCut.mul`: Conway's definitions of `≤`, `+` and `·`;
* `birthday x`: the least birthday of a game which represents `x`;
* `exists_isCut_older`: every number is a cut of numbers born before it;
* `IsCut.birthday_le`, `IsCut.eq_of_birthday_le` (**the simplicity theorem**): `{L | R}` is the
  only number of least birthday strictly between `L` and `R`;
* `birthday_lt_of_same_side`: if every number older than `x` lies on the same side of `z` as of
  `x`, and `z ≠ x`, then `z` is born after `x`.

-- Ref: [conway1976] Ch. 0 and Theorem 11; [gonshor1986] Ch. 2.
-/

set_option autoImplicit false

open SetTheory SetTheory.PGame Ordinal

universe u

namespace MathlibExt.SurrealNumbers

variable {ι κ ι' κ' : Type u}

/-- `x = {L | R}`, for families `L` and `R` of surreal numbers. -/
def IsCut (x : Surreal.{u}) (L : ι → Surreal.{u}) (R : κ → Surreal.{u}) : Prop :=
  ∃ (l : ι → PGame.{u}) (r : κ → PGame.{u}) (h : (PGame.mk ι κ l r).Numeric),
    Surreal.mk _ h = x ∧ (∀ i, Surreal.mk (l i) (h.moveLeft i) = L i) ∧
      ∀ j, Surreal.mk (r j) (h.moveRight j) = R j

theorem exists_game (x : Surreal.{u}) : ∃ (g : PGame.{u}) (h : g.Numeric), Surreal.mk g h = x := by
  obtain ⟨⟨g, h⟩⟩ := x
  exact ⟨g, h, rfl⟩

theorem exists_isCut (L : ι → Surreal.{u}) (R : κ → Surreal.{u}) (h : ∀ i j, L i < R j) :
    ∃ x, IsCut x L R := by
  choose l hl hl' using fun i => exists_game (L i)
  choose r hr hr' using fun j => exists_game (R j)
  have hn : (PGame.mk ι κ l r).Numeric := Numeric.mk (fun i j => by
    have := h i j
    rw [← hl', ← hr'] at this
    exact this) hl hr
  exact ⟨_, l, r, hn, rfl, hl', hr'⟩

namespace IsCut

variable {x y : Surreal.{u}} {L : ι → Surreal.{u}} {R : κ → Surreal.{u}}
  {L' : ι' → Surreal.{u}} {R' : κ' → Surreal.{u}}

theorem left_lt (h : IsCut x L R) (i : ι) : L i < x := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  rw [← hl]
  exact Surreal.mk_moveLeft_lt_mk hn i

theorem lt_right (h : IsCut x L R) (j : κ) : x < R j := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  rw [← hr]
  exact Surreal.mk_lt_mk_moveRight hn j

/-- Conway's definition of the order. -/
theorem le_iff (h : IsCut x L R) (h' : IsCut y L' R') :
    x ≤ y ↔ (∀ i, L i < y) ∧ ∀ j, x < R' j := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  obtain ⟨l', r', hn', rfl, hl', hr'⟩ := h'
  simp only [← hl, ← hr']
  exact PGame.le_iff_forall_lt hn hn'

theorem le_of (h : IsCut x L R) (h' : IsCut y L' R') (h₁ : ∀ i, L i < y) (h₂ : ∀ j, x < R' j) :
    x ≤ y :=
  (h.le_iff h').2 ⟨h₁, h₂⟩

/-- Two cuts which lie in each other's gap are equal. -/
theorem eq_of (h : IsCut x L R) (h' : IsCut y L' R') (h₁ : ∀ i, L i < y) (h₂ : ∀ j, y < R j)
    (h₃ : ∀ i, L' i < x) (h₄ : ∀ j, x < R' j) : x = y :=
  (h.le_of h' h₁ h₄).antisymm (h'.le_of h h₃ h₂)

/-- Conway's definition of the sum. -/
theorem add (h : IsCut x L R) (h' : IsCut y L' R') :
    IsCut (x + y) (Sum.elim (fun i => L i + y) fun i => x + L' i)
      (Sum.elim (fun j => R j + y) fun j => x + R' j) := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  obtain ⟨l', r', hn', rfl, hl', hr'⟩ := h'
  refine ⟨_, _, hn.add hn', rfl, ?_, ?_⟩
  · rintro (i | i)
    · simp only [Sum.elim_inl, ← hl]; rfl
    · simp only [Sum.elim_inr, ← hl']; rfl
  · rintro (i | i)
    · simp only [Sum.elim_inl, ← hr]; rfl
    · simp only [Sum.elim_inr, ← hr']; rfl

/-- Conway's definition of the product. -/
theorem mul (h : IsCut x L R) (h' : IsCut y L' R') :
    IsCut (x * y)
      (Sum.elim (fun p : ι × ι' => L p.1 * y + x * L' p.2 - L p.1 * L' p.2)
        fun p : κ × κ' => R p.1 * y + x * R' p.2 - R p.1 * R' p.2)
      (Sum.elim (fun p : ι × κ' => L p.1 * y + x * R' p.2 - L p.1 * R' p.2)
        fun p : κ × ι' => R p.1 * y + x * L' p.2 - R p.1 * L' p.2) := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  obtain ⟨l', r', hn', rfl, hl', hr'⟩ := h'
  refine ⟨_, _, hn.mul hn', rfl, ?_, ?_⟩
  · rintro (⟨i, j⟩ | ⟨i, j⟩)
    · simp only [Sum.elim_inl, ← hl, ← hl']; rfl
    · simp only [Sum.elim_inr, ← hr, ← hr']; rfl
  · rintro (⟨i, j⟩ | ⟨i, j⟩)
    · simp only [Sum.elim_inl, ← hl, ← hr']; rfl
    · simp only [Sum.elim_inr, ← hr, ← hl']; rfl

theorem neg (h : IsCut x L R) : IsCut (-x) (fun j => -R j) (fun i => -L i) := by
  obtain ⟨l, r, hn, rfl, hl, hr⟩ := h
  refine ⟨_, _, hn.neg, rfl, fun j => ?_, fun i => ?_⟩
  · simp only [← hr]; rfl
  · simp only [← hl]; rfl

/-- One may replace the options by a family which lies closer to the number. -/
theorem of_cofinal (h : IsCut x L R) (h₁ : ∀ i, L' i < x) (h₂ : ∀ j, x < R' j)
    (h₃ : ∀ i, ∃ i', L i ≤ L' i') (h₄ : ∀ j, ∃ j', R' j' ≤ R j) : IsCut x L' R' := by
  obtain ⟨y, hy⟩ := exists_isCut L' R' fun i j => (h₁ i).trans (h₂ j)
  have : x = y := h.eq_of hy (fun i => (h₃ i).elim fun i' hi => hi.trans_lt (hy.left_lt i'))
    (fun j => (h₄ j).elim fun j' hj => (hy.lt_right j').trans_le hj) h₁ h₂
  exact this ▸ hy

end IsCut

theorem isCut_zero : IsCut (0 : Surreal.{u}) (PEmpty.elim : PEmpty.{u + 1} → _)
    (PEmpty.elim : PEmpty.{u + 1} → _) :=
  ⟨_, _, numeric_zero, rfl, fun i => i.elim, fun i => i.elim⟩

/-! ## Birthdays -/

/-- The birthday of a surreal number: the least birthday of a numeric game which represents it. -/
noncomputable def birthday (x : Surreal.{u}) : Ordinal.{u} :=
  sInf {o | ∃ (g : PGame.{u}) (h : g.Numeric), Surreal.mk g h = x ∧ g.birthday = o}

theorem exists_game_birthday (x : Surreal.{u}) :
    ∃ (g : PGame.{u}) (h : g.Numeric), Surreal.mk g h = x ∧ g.birthday = birthday x :=
  csInf_mem (s := {o | ∃ (g : PGame.{u}) (h : g.Numeric), Surreal.mk g h = x ∧ g.birthday = o})
    (let ⟨g, h, e⟩ := exists_game x; ⟨_, g, h, e, rfl⟩)

theorem birthday_mk_le (g : PGame.{u}) (h : g.Numeric) :
    birthday (Surreal.mk g h) ≤ g.birthday :=
  csInf_le' ⟨g, h, rfl, rfl⟩

/-- Every number is a cut of numbers born before it. -/
theorem exists_isCut_older (x : Surreal.{u}) :
    ∃ (ι κ : Type u) (L : ι → Surreal.{u}) (R : κ → Surreal.{u}), IsCut x L R ∧
      (∀ i, birthday (L i) < birthday x) ∧ ∀ j, birthday (R j) < birthday x := by
  obtain ⟨⟨ι, κ, l, r⟩, h, rfl, hb⟩ := exists_game_birthday x
  refine ⟨ι, κ, _, _, ⟨l, r, h, rfl, fun _ => rfl, fun _ => rfl⟩, fun i => ?_, fun j => ?_⟩ <;>
    rw [← hb]
  · exact (birthday_mk_le _ _).trans_lt (birthday_moveLeft_lt (x := .mk ι κ l r) i)
  · exact (birthday_mk_le _ _).trans_lt (birthday_moveRight_lt (x := .mk ι κ l r) j)

namespace IsCut

variable {x z : Surreal.{u}} {L : ι → Surreal.{u}} {R : κ → Surreal.{u}}

/-- `{L | R}` is born as soon as all its options are there. -/
theorem birthday_le_of_lt (h : IsCut x L R) {o : Ordinal.{u}} (h₁ : ∀ i, birthday (L i) < o)
    (h₂ : ∀ j, birthday (R j) < o) : birthday x ≤ o := by
  choose l hl hl' hl'' using fun i => exists_game_birthday (L i)
  choose r hr hr' hr'' using fun j => exists_game_birthday (R j)
  have hn : (PGame.mk ι κ l r).Numeric := Numeric.mk (fun i j => by
    have := (h.left_lt i).trans (h.lt_right j)
    rw [← hl', ← hr'] at this
    exact this) hl hr
  have hc : IsCut (Surreal.mk _ hn) L R := ⟨l, r, hn, rfl, hl', hr'⟩
  rw [h.eq_of hc hc.left_lt hc.lt_right h.left_lt h.lt_right]
  refine (birthday_mk_le _ _).trans (not_lt.1 fun ho => ?_)
  rcases PGame.lt_birthday_iff.1 ho with ⟨i, hi⟩ | ⟨j, hj⟩
  · exact absurd (h₁ i) (not_lt.2 (hi.trans (hl'' i).le))
  · exact absurd (h₂ j) (not_lt.2 (hj.trans (hr'' j).le))

/-- A number of the gap none of whose older numbers is in the gap is the cut itself. -/
theorem eq_of_older (h : IsCut x L R) (h₁ : ∀ i, L i < z) (h₂ : ∀ j, z < R j)
    (hz : ∀ w, birthday w < birthday z → ¬ ((∀ i, L i < w) ∧ ∀ j, w < R j)) : z = x := by
  obtain ⟨_, _, A, B, hc, hA, hB⟩ := exists_isCut_older z
  refine hc.eq_of h (fun a => ?_) (fun b => ?_) h₁ h₂
  · by_contra hn
    exact hz _ (hA a) ⟨fun i => (h.left_lt i).trans_le (not_lt.1 hn),
      fun j => (hc.left_lt a).trans (h₂ j)⟩
  · by_contra hn
    exact hz _ (hB b) ⟨fun i => (h₁ i).trans (hc.lt_right b),
      fun j => (not_lt.1 hn).trans_lt (h.lt_right j)⟩

/-- **Conway's simplicity theorem**: no number of the gap is born before `{L | R}`, and no other
is born on the same day. -/
theorem birthday_lt_of_ne (h : IsCut x L R) (h₁ : ∀ i, L i < z) (h₂ : ∀ j, z < R j)
    (hne : z ≠ x) : birthday x < birthday z := by
  induction hb : birthday z using WellFoundedLT.induction generalizing z with
  | ind o ih =>
    by_contra hx
    refine hne (h.eq_of_older h₁ h₂ fun w hw hg => ?_)
    by_cases hwx : w = x
    · exact hx (by rw [← hb, ← hwx]; exact hw)
    · exact hx ((ih _ (hb ▸ hw) hg.1 hg.2 hwx rfl).trans (hb ▸ hw))

theorem birthday_le (h : IsCut x L R) (h₁ : ∀ i, L i < z) (h₂ : ∀ j, z < R j) :
    birthday x ≤ birthday z := by
  by_cases hne : z = x
  · rw [hne]
  · exact (h.birthday_lt_of_ne h₁ h₂ hne).le

theorem eq_of_birthday_le (h : IsCut x L R) (h₁ : ∀ i, L i < z) (h₂ : ∀ j, z < R j)
    (hb : birthday z ≤ birthday x) : z = x :=
  by_contra fun hne => absurd (h.birthday_lt_of_ne h₁ h₂ hne) (not_lt.2 hb)

end IsCut

/-- **Simplicity, two-sided form.** -/
theorem birthday_lt_of_same_side {x z : Surreal.{u}} (hne : x ≠ z)
    (h : ∀ y, birthday y < birthday x → (y < x ↔ y < z) ∧ (x < y ↔ z < y)) :
    birthday x < birthday z := by
  obtain ⟨_, _, L, R, hc, hL, hR⟩ := exists_isCut_older x
  exact hc.birthday_lt_of_ne (fun i => (h _ (hL i)).1.1 (hc.left_lt i))
    (fun j => (h _ (hR j)).2.1 (hc.lt_right j)) hne.symm

/-- Induction on the birthday. -/
theorem birthday_induction {P : Surreal.{u} → Prop}
    (h : ∀ x, (∀ y, birthday y < birthday x → P y) → P x) (x : Surreal.{u}) : P x := by
  induction hb : birthday x using WellFoundedLT.induction generalizing x with
  | ind o ih => exact h x fun y hy => ih _ (hb ▸ hy) y rfl

/-! ## The birthday and the operations -/

@[simp] theorem birthday_zero : birthday (0 : Surreal.{u}) = 0 := by
  have := birthday_mk_le 0 numeric_zero
  rw [PGame.birthday_zero] at this
  exact le_antisymm this (zero_le _)

theorem birthday_neg_le (x : Surreal.{u}) : birthday (-x) ≤ birthday x := by
  obtain ⟨g, h, rfl, hb⟩ := exists_game_birthday x
  rw [← hb, ← PGame.birthday_neg]
  exact birthday_mk_le _ h.neg

@[simp] theorem birthday_neg (x : Surreal.{u}) : birthday (-x) = birthday x :=
  (birthday_neg_le x).antisymm (by simpa using birthday_neg_le (-x))

theorem birthday_add_le (x y : Surreal.{u}) :
    birthday (x + y) ≤ Ordinal.nadd (birthday x) (birthday y) := by
  obtain ⟨g, h, rfl, hb⟩ := exists_game_birthday x
  obtain ⟨g', h', rfl, hb'⟩ := exists_game_birthday y
  have := birthday_mk_le _ (h.add h')
  rw [PGame.birthday_add, hb, hb'] at this
  exact this

@[simp] theorem birthday_toSurreal (o : Ordinal.{u}) : birthday (toSurreal o) = o := by
  refine le_antisymm ((birthday_mk_le _ (numeric_toPGame o)).trans
    (birthday_ordinalToPGame o).le) ?_
  obtain ⟨g, h, he, hb⟩ := exists_game_birthday (toSurreal o)
  rw [← hb]
  have h₁ : o.toPGame ≤ g := (Surreal.mk_eq_mk (hx := h) (hy := numeric_toPGame o)).1 he |>.2
  exact toPGame_le_iff.1 (h₁.trans (le_birthday g))

/-- A number is at most its birthday. -/
theorem le_toSurreal_birthday (x : Surreal.{u}) : x ≤ toSurreal (birthday x) := by
  obtain ⟨g, h, rfl, hb⟩ := exists_game_birthday x
  rw [← hb]
  exact le_birthday g

theorem natCast_eq_mk (n : ℕ) : (n : Surreal.{u}) = Surreal.mk n (numeric_nat n) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.cast_succ, ih]; rfl

@[simp] theorem toSurreal_natCast (n : ℕ) : toSurreal (n : Ordinal.{u}) = n := by
  rw [natCast_eq_mk]
  exact Surreal.mk_eq_mk.2 (toPGame_natCast n)

@[simp] theorem birthday_natCast (n : ℕ) : birthday (n : Surreal.{u}) = n := by
  rw [← toSurreal_natCast, birthday_toSurreal]

/-- A number above `n` is born after day `n`. -/
theorem lt_birthday_of_natCast_lt {n : ℕ} {x : Surreal.{u}} (h : (n : Surreal.{u}) < x) :
    (n : Ordinal.{u}) < birthday x := by
  have := h.trans_le (le_toSurreal_birthday x)
  rw [← toSurreal_natCast] at this
  exact toSurreal.lt_iff_lt.1 this

/-- `n + 1 = {n | }`. -/
theorem isCut_natCast_succ (n : ℕ) : IsCut ((n : Surreal.{u}) + 1) (fun _ : PUnit.{u + 1} => n)
    (PEmpty.elim : PEmpty.{u + 1} → _) := by
  obtain ⟨z, hz⟩ := exists_isCut (fun _ : PUnit.{u + 1} => (n : Surreal.{u}))
    (PEmpty.elim : PEmpty.{u + 1} → _) fun _ j => j.elim
  have h : (n : Surreal.{u}) + 1 = z := by
    refine hz.eq_of_birthday_le (fun _ => lt_add_one _) (fun j => j.elim) ?_
    have := Order.succ_le_of_lt (lt_birthday_of_natCast_lt (hz.left_lt ⟨⟩))
    rw [← Nat.cast_succ, birthday_natCast]
    simpa using this
  rw [h]
  exact hz

@[simp] theorem birthday_one : birthday (1 : Surreal.{u}) = 1 := by
  simpa using birthday_natCast 1

end MathlibExt.SurrealNumbers
