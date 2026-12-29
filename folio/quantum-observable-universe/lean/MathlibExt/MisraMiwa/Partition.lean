import MathlibExt.MisraMiwa.Maya

/-!
# The crystal of partitions

A partition is a sequence of row lengths `l 0 ≥ l 1 ≥ …` that ends in zeros. The node in row `j`
and column `c`, counted from `0`, has the content `c - j` and the residue `c - j` modulo `e`.

* `Rows.maya`: the bead diagram of a partition, with beads at `l j - j`;
* `Rows.Adds l j l'`: `l'` arises from `l` by adding a node in the row `j`;
* `Rows.Low l i l'`: this node is the good node of residue `i`, `l' = f̃_i l`;
* `Rows.restricted_iff`: a bead diagram is restricted when consecutive rows differ by less than `e`;
* `Rows.reach_iff`: **the restricted partitions are the partitions that are reached from the empty
  one by adding good nodes**, for every `e ≥ 2` and for `e = ∞` (written `e = 0`).

-- Ref: [misra-miwa1990] K. C. Misra, T. Miwa, Crystal base for the basic representation of
--   U_q(sl^(n)), Comm. Math. Phys. 134 (1990)
-- Ref: [ariki2007finite] S. Ariki, Theorems 3.27 to 3.31
-/

set_option autoImplicit false

namespace MisraMiwa

open Finset Maya

/-- A partition, as the sequence of its row lengths. -/
structure Rows where
  /-- the length of a row -/
  len : ℕ → ℕ
  anti : Antitone len
  fin : ∃ n, len n = 0

namespace Rows

@[ext] theorem ext {l l' : Rows} (h : ∀ j, l.len j = l'.len j) : l = l' := by
  cases l; cases l'; congr; exact funext h

/-- The empty partition. -/
def empty : Rows := ⟨fun _ => 0, fun _ _ _ => le_rfl, 0, rfl⟩

variable (l : Rows)

/-- The place of the bead of the row `j`. -/
def pos (j : ℕ) : ℤ := l.len j - j

theorem pos_lt {j k : ℕ} (h : j < k) : l.pos k < l.pos j := by
  have := l.anti h.le
  unfold pos; omega

theorem pos_lt_iff {j k : ℕ} : l.pos k < l.pos j ↔ j < k :=
  ⟨fun h => by
    by_contra h'
    rcases (not_lt.1 h').eq_or_lt with rfl | h'
    · exact lt_irrefl _ h
    · exact lt_asymm h (l.pos_lt h'), l.pos_lt⟩

theorem pos_inj {j k : ℕ} (h : l.pos j = l.pos k) : j = k := by
  rcases lt_trichotomy j k with h' | h' | h'
  · have := l.pos_lt h'; omega
  · exact h'
  · have := l.pos_lt h'; omega

/-- The bead diagram of a partition. -/
def maya : Maya where
  bead x := (List.range (l.len 0 + x.natAbs + 1)).any fun j => decide (l.pos j = x)
  left := by
    obtain ⟨n, hn⟩ := l.fin
    refine ⟨-n, fun x hx => List.any_eq_true.2
      ⟨x.natAbs, List.mem_range.2 (by omega), decide_eq_true ?_⟩⟩
    have h1 : l.len x.natAbs = 0 := Nat.le_zero.1 (hn ▸ l.anti (by omega))
    unfold pos; omega
  right := ⟨l.len 0 + 1, fun x hx => List.any_eq_false.2 fun j _ => by
    have := l.anti (Nat.zero_le j)
    rw [decide_eq_true_iff]
    unfold pos; omega⟩

theorem bead_iff {x : ℤ} : l.maya.bead x = true ↔ ∃ j, l.pos j = x := by
  refine List.any_eq_true.trans ⟨?_, ?_⟩
  · rintro ⟨j, _, hj⟩; exact ⟨j, of_decide_eq_true hj⟩
  · rintro ⟨j, hj⟩
    refine ⟨j, List.mem_range.2 ?_, decide_eq_true hj⟩
    have := l.anti (Nat.zero_le j)
    unfold pos at hj; omega

theorem bead_false_iff {x : ℤ} : l.maya.bead x = false ↔ ∀ j, l.pos j ≠ x := by
  rw [← Bool.not_eq_true, bead_iff]; push Not; rfl

theorem maya_injective : Function.Injective maya := fun l l' h => ext fun j => by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    have key : ∀ l l' : Rows, l.maya = l'.maya → (∀ k < j, l.len k = l'.len k) →
        l.pos j ≤ l'.pos j := fun l l' h ih => by
      obtain ⟨k, hk⟩ := l'.bead_iff.1 (h ▸ l.bead_iff.2 ⟨j, rfl⟩)
      by_cases hkj : k < j
      · have h1 : l.pos k = l.pos j := by rw [← hk]; unfold pos; rw [ih k hkj]
        have := l.pos_inj h1; omega
      · rcases (not_lt.1 hkj).eq_or_lt with rfl | h2
        · exact hk.symm.le
        · rw [← hk]; exact (l'.pos_lt h2).le
    have h1 := key l l' h ih
    have h2 := key l' l h.symm fun k hk => (ih k hk).symm
    unfold pos at h1 h2; omega

/-- `l'` arises from `l` by adding a node in the row `j`. -/
def Adds (l : Rows) (j : ℕ) (l' : Rows) : Prop :=
  l'.len j = l.len j + 1 ∧ ∀ k, k ≠ j → l'.len k = l.len k

theorem Adds.moves {l l' : Rows} {j : ℕ} (h : Adds l j l') :
    Moves l.maya l'.maya (l.pos j) := by
  have hj : l'.pos j = l.pos j + 1 := by unfold pos; rw [h.1]; push_cast; ring
  have hk : ∀ k, k ≠ j → l'.pos k = l.pos k := fun k hk => by unfold pos; rw [h.2 k hk]
  refine ⟨l.bead_iff.2 ⟨j, rfl⟩, l.bead_false_iff.2 fun k h1 => ?_,
    l'.bead_false_iff.2 fun k h1 => ?_, l'.bead_iff.2 ⟨j, hj⟩, fun x h1 h2 => ?_⟩
  · by_cases hkj : k = j
    · subst hkj; omega
    · exact hkj (l'.pos_inj (by rw [hk k hkj, h1, hj]))
  · by_cases hkj : k = j
    · subst hkj; omega
    · rw [hk k hkj] at h1; exact hkj (l.pos_inj h1)
  · rw [Bool.eq_iff_iff, l.bead_iff, l'.bead_iff]
    constructor
    · rintro ⟨k, rfl⟩
      exact ⟨k, hk k fun h' => h1 (h' ▸ rfl)⟩
    · rintro ⟨k, rfl⟩
      exact ⟨k, (hk k fun h' => h2 (h' ▸ hj)).symm⟩

/-- A move of a bead away from the diagram of a partition adds a node. -/
theorem exists_adds {l : Rows} {M : Maya} {p : ℤ} (h : Moves l.maya M p) :
    ∃ j l', l.pos j = p ∧ Adds l j l' ∧ l'.maya = M := by
  obtain ⟨j, rfl⟩ := l.bead_iff.1 h.h1
  have h2 := l.bead_false_iff.1 h.h2
  have hlt : ∀ k < j, l.len j < l.len k := fun k hk => by
    refine lt_of_le_of_ne (l.anti hk.le) fun h3 => h2 (j - 1) ?_
    have h4 := l.anti (show k ≤ j - 1 by omega)
    have h5 := l.anti (show j - 1 ≤ j by omega)
    unfold pos; omega
  let l' : Rows := ⟨fun k => if k = j then l.len j + 1 else l.len k, fun a b hab => by
      dsimp only
      split_ifs with h3 h4 h4
      · exact le_rfl
      · subst h3; exact hlt a (by omega)
      · subst h4; have := l.anti hab; omega
      · exact l.anti hab,
    by
      obtain ⟨n, hn⟩ := l.fin
      refine ⟨max n (j + 1), ?_⟩
      (try dsimp only)
      rw [if_neg (by omega)]
      exact Nat.le_zero.1 (hn ▸ l.anti (le_max_left _ _))⟩
  have hl : Adds l j l' := ⟨if_pos rfl, fun k hk => if_neg hk⟩
  exact ⟨j, l', rfl, hl, hl.moves.unique h⟩

/-- A move of a bead towards the diagram of a partition removes a node. -/
theorem exists_adds' {l' : Rows} {M : Maya} {p : ℤ} (h : Moves M l'.maya p) :
    ∃ j l, l.pos j = p ∧ Adds l j l' ∧ l.maya = M := by
  obtain ⟨j, hj⟩ := l'.bead_iff.1 h.h2'
  have h2 := l'.bead_false_iff.1 h.h1'
  have hlt : ∀ k, j < k → l'.len k < l'.len j := fun k hk => by
    refine lt_of_le_of_ne (l'.anti hk.le) fun h3 => h2 (j + 1) ?_
    have h4 := l'.anti (show j + 1 ≤ k by omega)
    have h5 := l'.anti (show j ≤ j + 1 by omega)
    unfold pos at hj ⊢; push_cast; omega
  have h0 := hlt (j + 1) (by omega)
  let l : Rows := ⟨fun k => if k = j then l'.len j - 1 else l'.len k, fun a b hab => by
      dsimp only
      split_ifs with h3 h4 h4
      · exact le_rfl
      · subst h3; have := l'.anti hab; omega
      · subst h4; have := hlt b (by omega); omega
      · exact l'.anti hab,
    by
      obtain ⟨n, hn⟩ := l'.fin
      refine ⟨max n (j + 1), ?_⟩
      (try dsimp only)
      rw [if_neg (by omega)]
      exact Nat.le_zero.1 (hn ▸ l'.anti (le_max_left _ _))⟩
  have h1 : l.len j = l'.len j - 1 := if_pos rfl
  have hl : Adds l j l' := ⟨by omega, fun k hk => (if_neg hk).symm⟩
  have hp : l.pos j = p := by unfold pos at hj ⊢; omega
  exact ⟨j, l, hp, hl, (hp ▸ hl.moves).unique_left h⟩

variable {e : ℕ}

/-- `l'` arises from `l` by adding the good node of residue `i`, `l' = f̃_i l`. -/
def Low (l : Rows) (i : ZMod e) (l' : Rows) : Prop :=
  ∃ j, Adds l j l' ∧ IsLow (sig l.maya i) (l.pos j)

theorem low_maya_iff {l l' : Rows} {i : ZMod e} : Maya.Low l.maya i l'.maya ↔ Low l i l' := by
  constructor
  · rintro ⟨p, h1, h2⟩
    obtain ⟨j, l'', rfl, h3, h4⟩ := exists_adds h1
    obtain rfl := maya_injective h4
    exact ⟨j, h3, h2⟩
  · rintro ⟨j, h1, h2⟩
    exact ⟨_, h1.moves, h2⟩

/-- The partition is restricted: consecutive rows differ by less than `e` (no condition when
`e = 0`). -/
def Restricted (e : ℕ) (l : Rows) : Prop := e = 0 ∨ ∀ j, l.len j - l.len (j + 1) < e

theorem restricted_iff {l : Rows} : Maya.Restricted e l.maya ↔ Restricted e l := by
  refine or_congr_right ⟨fun h j => ?_, fun h x hx => ?_⟩
  · by_contra hj
    have h1 := h (l.pos j - e) fun y h1 h2 => l.bead_false_iff.2 fun k hk => ?_
    · rw [sub_add_cancel, l.bead_iff.2 ⟨j, rfl⟩] at h1
      exact Bool.false_ne_true h1.symm
    · have h3 : j < k := l.pos_lt_iff.1 (by omega)
      have h4 := l.anti (show j + 1 ≤ k by omega)
      unfold pos at *; omega
  · refine l.bead_false_iff.2 fun j hj => ?_
    have h1 : l.pos (j + 1) < x := by
      by_contra h1
      have h2 := l.pos_lt (show j < j + 1 by omega)
      exact l.bead_false_iff.1 (hx (l.pos (j + 1)) (by omega) (by omega)) _ rfl
    have h2 := h j
    have h3 := l.anti (show j ≤ j + 1 by omega)
    unfold pos at *; push_cast at *; omega

/-- **Raising and lowering are inverse to each other**: a partition is `f̃_i` of at most one
partition, and `f̃_i` has at most one value. -/
theorem Low.unique {l l' l'' : Rows} {i : ZMod e} (h : Low l i l') (h' : Low l i l'') :
    l' = l'' := maya_injective ((low_maya_iff.2 h).unique (low_maya_iff.2 h'))

theorem Low.unique_left (he : e ≠ 1) {l l' l'' : Rows} {i : ZMod e} (h : Low l i l'')
    (h' : Low l' i l'') : l = l' :=
  maya_injective ((low_maya_iff.2 h).unique_left he (low_maya_iff.2 h'))

/-- Adding or removing a good node keeps a partition restricted. -/
theorem Low.restricted_iff (he : e ≠ 1) {l l' : Rows} {i : ZMod e} (h : Low l i l') :
    Restricted e l ↔ Restricted e l' := by
  rw [← Rows.restricted_iff, ← Rows.restricted_iff]
  exact ⟨(low_maya_iff.2 h).restricted he, (low_maya_iff.2 h).restricted_symm he⟩

/-- A non-empty restricted partition has a good node that can be removed. -/
theorem exists_low (he : e ≠ 1) {l : Rows} (hl : Restricted e l) (h0 : l ≠ empty) :
    ∃ (i : ZMod e) (l' : Rows), Low l' i l := by
  have hpos : ∃ j, 0 < l.len j := by
    by_contra h
    push Not at h
    exact h0 (ext fun j => Nat.le_zero.1 (h j))
  obtain ⟨j, hj⟩ := hpos
  -- the first empty row gives a gap below the bead of the row `0`
  obtain ⟨n, hn, hmin⟩ : ∃ n, l.len n = 0 ∧ ∀ k < n, l.len k ≠ 0 :=
    ⟨Nat.find l.fin, Nat.find_spec l.fin, fun k hk => Nat.find_min l.fin hk⟩
  have hn0 : 0 < n := by
    by_contra h
    obtain rfl : n = 0 := by omega
    have := l.anti (Nat.zero_le j); omega
  have hgap : ∀ k, l.pos k ≠ 1 - n := fun k hk => by
    by_cases h : k < n
    · have h1 := hmin k h
      unfold pos at hk; omega
    · have h1 := l.anti (not_lt.1 h)
      unfold pos at hk; omega
  have h1 := l.anti (Nat.zero_le j)
  obtain ⟨i, M, hM⟩ := Maya.exists_low he (Rows.restricted_iff.2 hl)
    ⟨1 - n, l.pos 0, by unfold pos; push_cast; omega, l.bead_false_iff.2 hgap,
      l.bead_iff.2 ⟨0, rfl⟩⟩
  obtain ⟨p, h2, h3⟩ := hM
  obtain ⟨k, l', _, _, rfl⟩ := exists_adds' h2
  exact ⟨i, l', low_maya_iff.1 ⟨p, h2, h3⟩⟩

/-- The partitions that are reached from `l` by adding good nodes. -/
inductive Reach (e : ℕ) (l : Rows) : Rows → Prop
  | refl : Reach e l l
  | step {l' l'' : Rows} (i : ZMod e) : Reach e l l' → Low l' i l'' → Reach e l l''

theorem restricted_empty : Restricted e empty := by
  by_cases h : e = 0
  · exact .inl h
  · exact .inr fun _ => by simp [empty]; omega

/-- The number of nodes in the first `n` rows. -/
def size (l : Rows) (n : ℕ) : ℕ := ∑ j ∈ range n, l.len j

/-- **The restricted partitions are the connected component of the empty partition**: a partition
is restricted exactly when it is reached from the empty one by adding good nodes. -/
theorem reach_iff (he : e ≠ 1) {l : Rows} : Reach e empty l ↔ Restricted e l := by
  constructor
  · intro h
    induction h with
    | refl => exact restricted_empty
    | step i _ h ih => exact (h.restricted_iff he).1 ih
  · obtain ⟨n, hn⟩ := l.fin
    induction hs : l.size n generalizing l with
    | zero =>
      intro _
      obtain rfl : l = empty := ext fun j => by
        by_cases h : j < n
        · exact sum_eq_zero_iff.1 hs j (mem_range.2 h)
        · exact Nat.le_zero.1 (hn ▸ l.anti (not_lt.1 h))
      exact .refl
    | succ s ih =>
      intro hl
      obtain ⟨i, l', h⟩ := exists_low he hl fun h => by
        rw [h] at hs; simp [size, empty] at hs
      obtain ⟨j, h1, h2⟩ := id h
      have hj : j < n := by
        by_contra h3
        have := l.anti (not_lt.1 h3)
        have := h1.1
        omega
      refine .step i (ih (l := l') ?_ ?_ ((h.restricted_iff he).2 hl)) h
      · rw [← h1.2 n (by omega), hn]
      · have h3 : l.size n = l'.size n + 1 := by
          unfold size
          rw [← add_sum_erase _ _ (mem_range.2 hj), ← add_sum_erase _ _ (mem_range.2 hj), h1.1,
            sum_congr rfl fun k hk => h1.2 k (ne_of_mem_erase hk)]
          ring
        omega

end Rows

end MisraMiwa
