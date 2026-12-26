import CombinatorialGames.Surreal.Multiplication
import CombinatorialGames.Surreal.Ordinal
import CombinatorialGames.Surreal.Birthday.Basic
import MathlibExt.OrdinalNaturalOps

/-!
# Surreal numbers as cuts, and Conway's simplicity theorem

The package `CombinatorialGames` builds Conway's surreal numbers as classes of numeric games
(Mathlib dropped its own construction; owner ruling 2026-12-26). This file gives the interface in
which the rest of the folder works, where games no longer appear:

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

open IGame Ordinal Set

universe u

namespace MathlibExt.SurrealNumbers

open NaturalOps in
/-- The natural sum `Ordinal.nadd` is the addition of `NatOrdinal` (`CombinatorialGames`). -/
theorem nadd_eq_val_add (a b : Ordinal.{u}) :
    a ♯ b = NatOrdinal.val (NatOrdinal.of a + NatOrdinal.of b) := by
  induction a using WellFoundedLT.induction generalizing b with
  | ind a iha =>
  induction b using WellFoundedLT.induction with
  | ind b ihb =>
  apply le_antisymm
  · rw [Ordinal.nadd_le_iff]
    refine ⟨fun a' ha' => ?_, fun b' hb' => ?_⟩
    · rw [iha a' ha' b]
      exact add_lt_add_left (show NatOrdinal.of a' < NatOrdinal.of a from ha') _
    · rw [ihb b' hb']
      exact add_lt_add_right (show NatOrdinal.of b' < NatOrdinal.of b from hb') _
  · change NatOrdinal.of a + NatOrdinal.of b ≤ NatOrdinal.of (a ♯ b)
    rw [NatOrdinal.add_le_iff]
    refine ⟨fun a' ha' => ?_, fun b' hb' => ?_⟩
    · have h := iha (NatOrdinal.val a') ha' b
      change NatOrdinal.of (NatOrdinal.val a') + NatOrdinal.of b < NatOrdinal.of (a ♯ b)
      have h' := Ordinal.nadd_lt_nadd_right (show NatOrdinal.val a' < a from ha') b
      rw [h] at h'
      exact h'
    · have h := ihb (NatOrdinal.val b') hb'
      change NatOrdinal.of a + NatOrdinal.of (NatOrdinal.val b') < NatOrdinal.of (a ♯ b)
      have h' := Ordinal.nadd_lt_nadd_left (show NatOrdinal.val b' < b from hb') a
      rw [h] at h'
      exact h'

variable {ι κ ι' κ' : Type u}

/-- The game `{l | r}` built from two families of games. -/
noncomputable abbrev cutGame (l : ι → IGame.{u}) (r : κ → IGame.{u}) : IGame.{u} :=
  !{range l | range r}

/-- `x = {L | R}`, for families `L` and `R` of surreal numbers. -/
def IsCut (x : Surreal.{u}) (L : ι → Surreal.{u}) (R : κ → Surreal.{u}) : Prop :=
  ∃ (l : ι → IGame.{u}) (r : κ → IGame.{u}) (hl : ∀ i, Numeric (l i)) (hr : ∀ j, Numeric (r j))
    (h : Numeric (cutGame l r)),
    Surreal.mk _ (h := h) = x ∧ (∀ i, Surreal.mk (l i) (h := hl i) = L i) ∧
      ∀ j, Surreal.mk (r j) (h := hr j) = R j

theorem exists_game (x : Surreal.{u}) : ∃ (g : IGame.{u}) (h : Numeric g), Surreal.mk g = x :=
  ⟨x.out, inferInstance, x.out_eq⟩

theorem numeric_cutGame {l : ι → IGame.{u}} {r : κ → IGame.{u}} (hl : ∀ i, Numeric (l i))
    (hr : ∀ j, Numeric (r j)) (h : ∀ i j, l i < r j) : Numeric (cutGame l r) := by
  refine Numeric.mk ?_ ?_
  · simp only [cutGame, leftMoves_ofSets, rightMoves_ofSets]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact h i j
  · rintro (_ | _) y hy <;>
      simp only [cutGame, moves_ofSets, Player.cases] at hy <;> obtain ⟨_, rfl⟩ := hy
    · exact hl _
    · exact hr _

theorem exists_isCut (L : ι → Surreal.{u}) (R : κ → Surreal.{u}) (h : ∀ i j, L i < R j) :
    ∃ x, IsCut x L R := by
  have hn := numeric_cutGame (l := fun i => (L i).out) (r := fun j => (R j).out)
    (fun _ => inferInstance) (fun _ => inferInstance) fun i j => by
      rw [← Surreal.mk_lt_mk, Surreal.out_eq, Surreal.out_eq]; exact h i j
  exact ⟨_, _, _, _, _, hn, rfl, fun i => (L i).out_eq, fun j => (R j).out_eq⟩

namespace IsCut

variable {x y : Surreal.{u}} {L : ι → Surreal.{u}} {R : κ → Surreal.{u}}
  {L' : ι' → Surreal.{u}} {R' : κ' → Surreal.{u}}

theorem left_lt (h : IsCut x L R) (i : ι) : L i < x := by
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  rw [← hL]
  exact Numeric.left_lt (by simp [cutGame])

theorem lt_right (h : IsCut x L R) (j : κ) : x < R j := by
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  rw [← hR]
  exact Numeric.lt_right (by simp [cutGame])

/-- Conway's definition of the order. -/
theorem le_iff (h : IsCut x L R) (h' : IsCut y L' R') :
    x ≤ y ↔ (∀ i, L i < y) ∧ ∀ j, x < R' j := by
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  obtain ⟨l', r', hl', hr', hn', rfl, hL', hR'⟩ := h'
  simp only [← hL, ← hR', Surreal.mk_le_mk, Surreal.mk_lt_mk]
  rw [Numeric.le_iff_forall_lt]
  simp [cutGame]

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
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  obtain ⟨l', r', hl', hr', hn', rfl, hL', hR'⟩ := h'
  have e : cutGame l r + cutGame l' r' =
      cutGame (Sum.elim (fun i => l i + cutGame l' r') fun i => cutGame l r + l' i)
        (Sum.elim (fun j => r j + cutGame l' r') fun j => cutGame l r + r' j) := by
    refine IGame.ext fun p => ?_
    cases p <;> simp [cutGame, Set.Sum.elim_range, ← Set.range_comp, Function.comp_def]
  refine ⟨_, _, fun i => ?_, fun j => ?_, (by rw [← e]; infer_instance), ?_, fun i => ?_, fun j => ?_⟩
  · rcases i with i | i <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> infer_instance
  · rcases j with j | j <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> infer_instance
  · simp only [← e]; rfl
  · rcases i with i | i <;> simp [← hL, ← hL']
  · rcases j with j | j <;> simp [← hR, ← hR']

/-- Conway's definition of the product. -/
theorem mul (h : IsCut x L R) (h' : IsCut y L' R') :
    IsCut (x * y)
      (Sum.elim (fun p : ι × ι' => L p.1 * y + x * L' p.2 - L p.1 * L' p.2)
        fun p : κ × κ' => R p.1 * y + x * R' p.2 - R p.1 * R' p.2)
      (Sum.elim (fun p : ι × κ' => L p.1 * y + x * R' p.2 - L p.1 * R' p.2)
        fun p : κ × ι' => R p.1 * y + x * L' p.2 - R p.1 * L' p.2) := by
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  obtain ⟨l', r', hl', hr', hn', rfl, hL', hR'⟩ := h'
  set g := cutGame l r
  set g' := cutGame l' r'
  have e : g * g' =
      cutGame (Sum.elim (fun p : ι × ι' => mulOption g g' (l p.1) (l' p.2))
          fun p : κ × κ' => mulOption g g' (r p.1) (r' p.2))
        (Sum.elim (fun p : ι × κ' => mulOption g g' (l p.1) (r' p.2))
          fun p : κ × ι' => mulOption g g' (r p.1) (l' p.2)) := by
    refine IGame.ext fun p => ?_
    cases p <;>
    · simp only [moves_mul, cutGame, moves_ofSets, Player.cases, Player.neg_left,
        Player.neg_right, Set.Sum.elim_range, Set.image_union]
      congr 1 <;> ext z <;> simp [g, g', cutGame]
  refine ⟨_, _, fun i => ?_, fun j => ?_, (by rw [← e]; infer_instance), ?_, fun i => ?_, fun j => ?_⟩
  · rcases i with i | i <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> infer_instance
  · rcases j with j | j <;> simp only [Sum.elim_inl, Sum.elim_inr] <;> infer_instance
  · simp only [← e]; rfl
  · rcases i with i | i <;>
      simp [← hL, ← hL', ← hR, ← hR', mulOption, ← Surreal.mk_mul, g, g']
  · rcases j with j | j <;>
      simp [← hL, ← hL', ← hR, ← hR', mulOption, ← Surreal.mk_mul, g, g']

theorem neg (h : IsCut x L R) : IsCut (-x) (fun j => -R j) (fun i => -L i) := by
  obtain ⟨l, r, hl, hr, hn, rfl, hL, hR⟩ := h
  have e : -cutGame l r = cutGame (fun j => -r j) (fun i => -l i) := by
    refine IGame.ext fun p => ?_
    cases p <;> simp only [moves_neg, cutGame, moves_ofSets, Player.cases, Player.neg_left,
      Player.neg_right] <;> ext z <;> simp only [Set.mem_neg, Set.mem_range] <;>
      exact ⟨fun ⟨j, hj⟩ => ⟨j, by rw [hj, neg_neg]⟩, fun ⟨j, hj⟩ => ⟨j, by rw [← hj, neg_neg]⟩⟩
  refine ⟨_, _, fun j => inferInstance, fun i => inferInstance, (by rw [← e]; infer_instance), ?_,
    fun j => ?_, fun i => ?_⟩
  · simp only [← e]; rfl
  · simp [← hR]
  · simp [← hL]

/-- One may replace the options by a family which lies closer to the number. -/
theorem of_cofinal (h : IsCut x L R) (h₁ : ∀ i, L' i < x) (h₂ : ∀ j, x < R' j)
    (h₃ : ∀ i, ∃ i', L i ≤ L' i') (h₄ : ∀ j, ∃ j', R' j' ≤ R j) : IsCut x L' R' := by
  obtain ⟨y, hy⟩ := exists_isCut L' R' fun i j => (h₁ i).trans (h₂ j)
  have : x = y := h.eq_of hy (fun i => (h₃ i).elim fun i' hi => hi.trans_lt (hy.left_lt i'))
    (fun j => (h₄ j).elim fun j' hj => (hy.lt_right j').trans_le hj) h₁ h₂
  exact this ▸ hy

end IsCut

theorem isCut_zero : IsCut (0 : Surreal.{u}) (PEmpty.elim : PEmpty.{u + 1} → _)
    (PEmpty.elim : PEmpty.{u + 1} → _) := by
  have e : cutGame (PEmpty.elim : PEmpty.{u + 1} → IGame.{u}) PEmpty.elim = 0 := by
    refine IGame.ext fun p => ?_
    cases p <;> simp [cutGame] <;> infer_instance
  have hn : Numeric (cutGame (PEmpty.elim : PEmpty.{u + 1} → IGame.{u}) PEmpty.elim) := by
    rw [e]; infer_instance
  refine ⟨PEmpty.elim, PEmpty.elim, fun i => i.elim, fun i => i.elim, hn, ?_,
    fun i => i.elim, fun i => i.elim⟩
  change _ = Surreal.mk 0
  exact Surreal.mk_eq_mk'.2 (by rw [e])

/-! ## Birthdays -/

/-- The birthday of a surreal number: the least birthday of a numeric game which represents it. -/
noncomputable def birthday (x : Surreal.{u}) : Ordinal.{u} :=
  NatOrdinal.val (Surreal.birthday x)

theorem exists_game_birthday (x : Surreal.{u}) :
    ∃ (g : IGame.{u}) (h : Numeric g), Surreal.mk g = x ∧
      NatOrdinal.val g.birthday = birthday x := by
  obtain ⟨g, h, e, hb⟩ := Surreal.birthday_eq_iGameBirthday x
  exact ⟨g, h, e, congrArg NatOrdinal.val hb⟩

theorem birthday_mk_le (g : IGame.{u}) [Numeric g] :
    birthday (Surreal.mk g) ≤ NatOrdinal.val g.birthday :=
  Surreal.birthday_mk_le g

/-- The family of the options of one side of a game, indexed by a type of the right universe. -/
noncomputable def optFam (s : Set IGame.{u}) [Small.{u} s] (i : Shrink.{u} s) : IGame.{u} :=
  ((equivShrink s).symm i).1

theorem range_optFam (s : Set IGame.{u}) [Small.{u} s] : range (optFam s) = s := by
  ext z
  constructor
  · rintro ⟨i, rfl⟩
    exact ((equivShrink s).symm i).2
  · intro hz
    exact ⟨equivShrink s ⟨z, hz⟩, by simp [optFam]⟩

theorem optFam_mem (s : Set IGame.{u}) [Small.{u} s] (i : Shrink.{u} s) : optFam s i ∈ s :=
  ((equivShrink s).symm i).2

theorem cutGame_optFam (g : IGame.{u}) : cutGame (optFam gᴸ) (optFam gᴿ) = g := by
  refine IGame.ext fun p => ?_
  cases p <;> simp [cutGame, range_optFam]

/-- Every number is a cut of numbers born before it. -/
theorem exists_isCut_older (x : Surreal.{u}) :
    ∃ (ι κ : Type u) (L : ι → Surreal.{u}) (R : κ → Surreal.{u}), IsCut x L R ∧
      (∀ i, birthday (L i) < birthday x) ∧ ∀ j, birthday (R j) < birthday x := by
  obtain ⟨g, h, rfl, hb⟩ := exists_game_birthday x
  have hl : ∀ i, Numeric (optFam gᴸ i) := fun i => Numeric.of_mem_moves (optFam_mem _ i)
  have hr : ∀ j, Numeric (optFam gᴿ j) := fun j => Numeric.of_mem_moves (optFam_mem _ j)
  have hn : Numeric (cutGame (optFam gᴸ) (optFam gᴿ)) := by rw [cutGame_optFam]; exact h
  refine ⟨_, _, fun i => Surreal.mk (optFam gᴸ i) (h := hl i),
    fun j => Surreal.mk (optFam gᴿ j) (h := hr j),
    ⟨_, _, hl, hr, hn, by simp only [cutGame_optFam], fun _ => rfl, fun _ => rfl⟩,
    fun i => ?_, fun j => ?_⟩ <;> rw [← hb]
  · exact (birthday_mk_le _).trans_lt (birthday_lt_of_mem_moves (optFam_mem _ i))
  · exact (birthday_mk_le _).trans_lt (birthday_lt_of_mem_moves (optFam_mem _ j))

namespace IsCut

variable {x z : Surreal.{u}} {L : ι → Surreal.{u}} {R : κ → Surreal.{u}}

/-- `{L | R}` is born as soon as all its options are there. -/
theorem birthday_le_of_lt (h : IsCut x L R) {o : Ordinal.{u}} (h₁ : ∀ i, birthday (L i) < o)
    (h₂ : ∀ j, birthday (R j) < o) : birthday x ≤ o := by
  choose l hl hl' hl'' using fun i => exists_game_birthday (L i)
  choose r hr hr' hr'' using fun j => exists_game_birthday (R j)
  have hn : Numeric (cutGame l r) := numeric_cutGame hl hr fun i j => by
    have := (h.left_lt i).trans (h.lt_right j)
    rw [← hl', ← hr'] at this
    exact this
  have hc : IsCut (Surreal.mk (cutGame l r)) L R := ⟨l, r, hl, hr, hn, rfl, hl', hr'⟩
  rw [h.eq_of hc hc.left_lt hc.lt_right h.left_lt h.lt_right]
  refine (birthday_mk_le _).trans ?_
  change (cutGame l r).birthday ≤ NatOrdinal.of o
  rw [IGame.birthday_le_iff]
  rintro (_ | _) y hy <;> simp only [cutGame, moves_ofSets, Player.cases] at hy <;>
    obtain ⟨k, rfl⟩ := hy
  · change NatOrdinal.val (l k).birthday < o
    rw [hl'']; exact h₁ k
  · change NatOrdinal.val (r k).birthday < o
    rw [hr'']; exact h₂ k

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
  simp [birthday]

@[simp] theorem birthday_neg (x : Surreal.{u}) : birthday (-x) = birthday x := by
  simp [birthday]

theorem birthday_neg_le (x : Surreal.{u}) : birthday (-x) ≤ birthday x :=
  (birthday_neg x).le

theorem birthday_add_le (x y : Surreal.{u}) :
    birthday (x + y) ≤ Ordinal.nadd (birthday x) (birthday y) := by
  rw [nadd_eq_val_add]
  exact Surreal.birthday_add_le x y

/-- The ordinals inside the surreal numbers. -/
noncomputable def toSurreal : Ordinal.{u} ↪o Surreal.{u} :=
  NatOrdinal.of.toOrderEmbedding.trans NatOrdinal.toSurreal

@[simp] theorem birthday_toSurreal (o : Ordinal.{u}) : birthday (toSurreal o) = o := by
  change NatOrdinal.val (Surreal.birthday (NatOrdinal.toSurreal (NatOrdinal.of o))) = o
  rw [Surreal.birthday_toSurreal]; rfl

/-- A number is at most its birthday. -/
theorem le_toSurreal_birthday (x : Surreal.{u}) : x ≤ toSurreal (birthday x) :=
  Surreal.le_toSurreal_birthday x

theorem natCast_eq_mk (n : ℕ) : (n : Surreal.{u}) = Surreal.mk (n : IGame.{u}) := rfl

@[simp] theorem toSurreal_natCast (n : ℕ) : toSurreal (n : Ordinal.{u}) = n := by
  change NatOrdinal.toSurreal (NatOrdinal.of (n : Ordinal.{u})) = n
  rw [NatOrdinal.of_natCast, NatOrdinal.toSurreal_natCast]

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
