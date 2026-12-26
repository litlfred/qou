import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Prod

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A reversible one-tape simulation of a Turing machine

A first-return map of a flow is injective, and a step of a Turing machine is not. This file turns a
Post–Turing machine `M` into a machine on one tape whose step is injective *and local*: it looks at the
control symbol, the scanned cell and its left neighbour, rewrites the scanned cell and moves by at most
one cell. Two different rules lead to configurations that differ in the control symbol or in one of the
cells next to the head (`rule_separated`). This is what is needed to realise the machine by disjoint
rectangles in the plane.

**The simulation.** Each cell carries a symbol of `M`, a history entry and a mark. The history grows by
one cell to the left with each step of `M`, so its end is never to the right of the head. One step of
`M` becomes: rewrite and mark the scanned cell; walk left to the end of the history and write there what
is needed to undo the step; walk back to the mark; remove it and move the head.

* `step_respects`: the simulation relation, in Mathlib's form `Turing.Respects`;
* `eval_dom_iff`: the reversible machine halts exactly when `M` halts.
-/

open Turing StateTransition

namespace MathlibExt.ReversibleTape

/-- A move of the head. -/
inductive Move
  | stay | left | right
  deriving DecidableEq, Fintype

/-! ### Local rules on a two-way infinite tape -/

section general

variable {C A : Type*}

/-- Moving the head. -/
def Move.shift {α : Type*} : Move → (ℤ → α) → ℤ → α
  | .stay, T => T
  | .left, T => fun i => T (i - 1)
  | .right, T => fun i => T (i + 1)

/-- One step of the machine with the rules `r`. A rule is chosen by the control symbol, the left neighbour
of the scanned cell and the scanned cell. -/
def stepOf (r : C → A → A → Option (C × A × Move)) (x : C × (ℤ → A)) : Option (C × (ℤ → A)) :=
  (r x.1 (x.2 (-1)) (x.2 0)).map fun y => (y.1, y.2.2.shift (Function.update x.2 0 y.2.1))

/-- What is known about the cells next to the head after a rule was used: the first two cells to the
left of the head, and the first two cells from the head to the right. -/
def after (l : A) (x : C × A × Move) : (Option A × Option A) × (Option A × Option A) :=
  match x.2.2 with
  | .stay => ((some l, none), (some x.2.1, none))
  | .left => ((none, none), (some l, some x.2.1))
  | .right => ((some x.2.1, some l), (none, none))

/-- Two partially known cells that are certainly different. -/
def Clash (u v : Option A) : Prop := ∃ a b, u = some a ∧ v = some b ∧ a ≠ b

theorem clash_some {a b : A} : Clash (some a) (some b) ↔ a ≠ b := by simp [Clash]

theorem clash_none_left {a : Option A} : ¬ Clash none a := by simp [Clash]

theorem clash_none_right {a : Option A} : ¬ Clash a none := by simp [Clash]

/-- Different rules lead to configurations with different control symbols, or with different contents of
one of the four cells around the head. -/
def Separated (r : C → A → A → Option (C × A × Move)) : Prop :=
  ∀ ⦃c c' : C⦄ ⦃l l' s s' : A⦄ ⦃x x' : C × A × Move⦄, r c l s = some x → r c' l' s' = some x' →
    (c, l, s) ≠ (c', l', s') →
    x.1 ≠ x'.1 ∨ Clash (after l x).1.1 (after l' x').1.1 ∨ Clash (after l x).1.2 (after l' x').1.2 ∨
      Clash (after l x).2.1 (after l' x').2.1 ∨ Clash (after l x).2.2 (after l' x').2.2

end general

/-! ### The rules -/

variable (Γ Λ : Type*)

/-- What is needed to undo a step: the state, the last move before the step, and the scanned symbol. -/
abbrev Record := Λ × Move × Γ

/-- A cell: a symbol of the machine, a history entry (`none`: not yet used; `some none`: filler to
the right of the start), and a mark. -/
abbrev Cell := Γ × Option (Option (Record Γ Λ)) × Bool

/-- Control symbols. `main q d`: ready to simulate a step from the state `q`, after the move `d`.
`log r`, `seek r`: carrying the record `r` to the end of the history. `back q d`: returning to
the mark, then moving by `d` into the state `q`. -/
inductive Control
  | main (q : Λ) (d : Move)
  | log (r : Record Γ Λ)
  | seek (r : Record Γ Λ)
  | back (q : Λ) (d : Move)
  deriving Fintype

variable {Γ Λ}

/-- A step of the machine as a new state, a move and a symbol to write. -/
def action [Inhabited Λ] (M : TM0.Machine Γ Λ) (q : Λ) (s : Γ) : Option (Λ × Move × Γ) :=
  match M q s with
  | none => none
  | some (q', .move .left) => some (q', .left, s)
  | some (q', .move .right) => some (q', .right, s)
  | some (q', .write s') => some (q', .stay, s')

variable [Inhabited Λ] (M : TM0.Machine Γ Λ)

/-- The rule for a control symbol, the left neighbour of the scanned cell and the scanned cell:
the new control symbol, the new content of the scanned cell, and the move. -/
def rule : Control Γ Λ → Cell Γ Λ → Cell Γ Λ → Option (Control Γ Λ × Cell Γ Λ × Move)
  | .main q d, _, (s, h, false) => (action M q s).map fun x => (.log (q, d, s), (x.2.2, h, true), .stay)
  | .log r, (_, none, _), (s, none, true) =>
      (action M r.1 r.2.2).map fun x => (.back x.1 x.2.1, (s, some (some r), true), .stay)
  | .log r, _, (s, some h, true) => some (.seek r, (s, some h, true), .left)
  | .seek r, _, (s, some h, false) => some (.seek r, (s, some h, false), .left)
  | .seek r, (_, none, _), (s, none, false) =>
      (action M r.1 r.2.2).map fun x => (.back x.1 x.2.1, (s, some (some r), false), .right)
  | .back q d, (_, some _, _), (s, some h, false) => some (.back q d, (s, some h, false), .right)
  | .back q d, _, (s, h, true) => some (.main q d, (s, h, false), d)
  | _, _, _ => none

/-- The seven kinds of rules. -/
theorem rule_cases {c : Control Γ Λ} {l s : Cell Γ Λ} {x : Control Γ Λ × Cell Γ Λ × Move}
    (h : rule M c l s = some x) :
    (∃ q d a k y, c = .main q d ∧ s = (a, k, false) ∧ x = (.log (q, d, a), (y, k, true), .stay)) ∨
    (∃ r a p d, c = .log r ∧ l.2.1 = none ∧ s = (a, none, true) ∧
      x = (.back p d, (a, some (some r), true), .stay)) ∨
    (∃ r a k, c = .log r ∧ s = (a, some k, true) ∧ x = (.seek r, (a, some k, true), .left)) ∨
    (∃ r a k, c = .seek r ∧ s = (a, some k, false) ∧ x = (.seek r, (a, some k, false), .left)) ∨
    (∃ r a p d, c = .seek r ∧ l.2.1 = none ∧ s = (a, none, false) ∧
      x = (.back p d, (a, some (some r), false), .right)) ∨
    (∃ q d a k, c = .back q d ∧ l.2.1 ≠ none ∧ s = (a, some k, false) ∧
      x = (.back q d, (a, some k, false), .right)) ∨
    (∃ q d a k, c = .back q d ∧ s = (a, k, true) ∧ x = (.main q d, (a, k, false), d)) := by
  unfold rule at h
  split at h
  all_goals first
    | (simp only [Option.map_eq_some_iff] at h
       obtain ⟨y, -, rfl⟩ := h
       simp)
    | (simp only [Option.some.injEq] at h
       subst h
       simp)
    | simp at h

/-- **The machine is reversible, and locally so.** Different rules lead to configurations with
different control symbols, or with different contents of one of the four cells around the head. -/
theorem rule_separated : Separated (rule M) := by
  intro c c' l l' s s' x x' h h' hne
  by_contra hcon
  simp only [not_or, not_not] at hcon
  obtain ⟨h0, h1, h2, h3, h4⟩ := hcon
  apply hne
  rcases rule_cases M h with ⟨q, d, a, k, y, rfl, rfl, rfl⟩ | ⟨r, a, p, d, rfl, hl, rfl, rfl⟩ |
    ⟨r, a, k, rfl, rfl, rfl⟩ | ⟨r, a, k, rfl, rfl, rfl⟩ | ⟨r, a, p, d, rfl, hl, rfl, rfl⟩ |
    ⟨q, d, a, k, rfl, hl, rfl, rfl⟩ | ⟨q, d, a, k, rfl, rfl, rfl⟩ <;>
  rcases rule_cases M h' with ⟨q', d', a', k', y', rfl, rfl, rfl⟩ |
    ⟨r', a', p', d', rfl, hl', rfl, rfl⟩ | ⟨r', a', k', rfl, rfl, rfl⟩ | ⟨r', a', k', rfl, rfl, rfl⟩ |
    ⟨r', a', p', d', rfl, hl', rfl, rfl⟩ | ⟨q', d', a', k', rfl, hl', rfl, rfl⟩ |
    ⟨q', d', a', k', rfl, rfl, rfl⟩ <;>
  simp only [reduceCtorEq, Control.log.injEq, Control.seek.injEq, Control.back.injEq,
    Control.main.injEq] at h0 <;>
  first
  | (simp_all [after, clash_some]; done)
  | (obtain ⟨rfl, rfl⟩ := h0
     cases d <;> simp_all [after, clash_some] <;> (rw [← h1] at hl'; simp at hl'))

/-! ### Configurations -/

/-- A control symbol and a two-way infinite tape, seen from the head. -/
abbrev Conf (Γ Λ : Type*) := Control Γ Λ × (ℤ → Cell Γ Λ)

/-- One step of the reversible machine. -/
def step : Conf Γ Λ → Option (Conf Γ Λ) := stepOf (rule M)

/-- The configuration `x` stands for the state `c` of the machine `M`: the symbols agree, there is no
mark, and for some `k ≥ 0` exactly the cells up to `-k` have no history. -/
def Simulates [Inhabited Γ] (c : TM0.Cfg Γ Λ) (x : Conf Γ Λ) : Prop :=
  (∃ d, x.1 = .main c.q d) ∧ (∀ i, (x.2 i).1 = c.Tape.nth i) ∧ (∀ i, (x.2 i).2.2 = false) ∧
    ∃ k : ℕ, ∀ i, (x.2 i).2.1 = none ↔ i ≤ -(k : ℤ)

/-- The tape seen from the position `p`. -/
def view (T : ℤ → Cell Γ Λ) (p : ℤ) : ℤ → Cell Γ Λ := fun i => T (p + i)

theorem step_view {c : Control Γ Λ} {T : ℤ → Cell Γ Λ} {p : ℤ}
    {y : Control Γ Λ × Cell Γ Λ × Move} (h : rule M c (T (p - 1)) (T p) = some y) :
    step M (c, view T p) = some (y.1, view (Function.update T p y.2.1)
      (match y.2.2 with | .stay => p | .left => p - 1 | .right => p + 1)) := by
  have h' : rule M c (view T p (-1)) (view T p 0) = some y := by simpa [view, ← sub_eq_add_neg] using h
  simp only [step, stepOf, h', Option.map_some, Option.some.injEq, Prod.mk.injEq, true_and]
  funext i
  rcases y with ⟨a, b, _ | _ | _⟩ <;>
    simp only [Move.shift, view, Function.update_apply]
  · congr 1; simp
  · have : (i - 1 = 0) ↔ (p - 1 + i = p) := by constructor <;> intro <;> linarith
    simp only [this]; congr 1; congr 1; ring
  · have : (i + 1 = 0) ↔ (p + 1 + i = p) := by constructor <;> intro <;> linarith
    simp only [this]; congr 1; congr 1; ring

theorem rule_seek (r : Record Γ Λ) (l : Cell Γ Λ) (a : Γ) (k : Option (Record Γ Λ)) :
    rule M (.seek r) l (a, some k, false) = some (.seek r, (a, some k, false), .left) := by
  rcases l with ⟨_, _ | _, _⟩ <;> rfl

theorem rule_log (r : Record Γ Λ) (l : Cell Γ Λ) (a : Γ) (k : Option (Record Γ Λ)) :
    rule M (.log r) l (a, some k, true) = some (.seek r, (a, some k, true), .left) := by
  rcases l with ⟨_, _ | _, _⟩ <;> rfl

theorem rule_back (q : Λ) (d : Move) (l : Cell Γ Λ) (a : Γ) (k : Option (Option (Record Γ Λ))) :
    rule M (.back q d) l (a, k, true) = some (.main q d, (a, k, false), d) := by
  rcases l with ⟨_, _ | _, _⟩ <;> rcases k with _ | _ <;> rfl

/-- Walking left to the end of the history. -/
theorem reaches_seek (r : Record Γ Λ) (T : ℤ → Cell Γ Λ) (e : ℤ) (n : ℕ)
    (hm : ∀ i, e ≤ i → i ≤ e + n → (T i).2.2 = false) (hh : ∀ i, (T i).2.1 = none ↔ i ≤ e) :
    Reaches (step M) (.seek r, view T (e + n)) (.seek r, view T e) := by
  induction n with
  | zero => simpa [Reaches] using Relation.ReflTransGen.refl
  | succ n ih =>
    refine Relation.ReflTransGen.head ?_ (ih fun i h1 h2 => hm i h1 (by push_cast; linarith))
    have h1 := hm (e + (n + 1 : ℕ)) (by push_cast; linarith) le_rfl
    have h2 : (T (e + (n + 1 : ℕ))).2.1 ≠ none := fun h => by
      have := (hh _).1 h; push_cast at this; linarith
    obtain ⟨k, hk⟩ := Option.ne_none_iff_exists'.1 h2
    have hT : T (e + (n + 1 : ℕ)) = ((T (e + (n + 1 : ℕ))).1, some k, false) := by
      rw [← hk, ← h1]
    have hr : rule M (.seek r) (T (e + (n + 1 : ℕ) - 1)) (T (e + (n + 1 : ℕ))) =
        some (.seek r, T (e + (n + 1 : ℕ)), .left) := by
      rw [hT]; exact rule_seek M _ _ _ _
    have := step_view M hr
    simp only [Function.update_eq_self] at this
    rw [Option.mem_def, this]
    congr 4; push_cast; ring

/-- Walking right to the mark. -/
theorem reaches_back (q : Λ) (d : Move) (T : ℤ → Cell Γ Λ) (p : ℤ) (n : ℕ)
    (hm : ∀ i, p ≤ i → i < p + n → (T i).2.2 = false)
    (hh : ∀ i, p - 1 ≤ i → i < p + n → (T i).2.1 ≠ none) :
    Reaches (step M) (.back q d, view T p) (.back q d, view T (p + n)) := by
  induction n generalizing p with
  | zero => simpa [Reaches] using Relation.ReflTransGen.refl
  | succ n ih =>
    have := ih (p + 1) (fun i h1 h2 => hm i (by linarith) (by push_cast; linarith))
      (fun i h1 h2 => hh i (by linarith) (by push_cast; linarith))
    rw [show p + 1 + (n : ℤ) = p + (n + 1 : ℕ) by push_cast; ring] at this
    refine Relation.ReflTransGen.head ?_ this
    have h1 := hm p le_rfl (by push_cast; linarith)
    obtain ⟨k, hk⟩ := Option.ne_none_iff_exists'.1 (hh p (by linarith) (by push_cast; linarith))
    obtain ⟨k', hk'⟩ := Option.ne_none_iff_exists'.1
      (hh (p - 1) le_rfl (by push_cast; linarith))
    have hT : T p = ((T p).1, some k, false) := by rw [← hk, ← h1]
    have hT' : T (p - 1) = ((T (p - 1)).1, some k', (T (p - 1)).2.2) := by rw [← hk']
    have hr : rule M (.back q d) (T (p - 1)) (T p) = some (.back q d, T p, .right) := by
      rw [hT, hT']; rfl
    have := step_view M hr
    simp only [Function.update_eq_self] at this
    rw [Option.mem_def, this]

/-- The position of the head after a move. -/
def Move.pos : Move → ℤ
  | .stay => 0
  | .left => -1
  | .right => 1

theorem step_view' {c : Control Γ Λ} {T : ℤ → Cell Γ Λ} {p : ℤ}
    {y : Control Γ Λ × Cell Γ Λ × Move} (h : rule M c (T (p - 1)) (T p) = some y) :
    step M (c, view T p) = some (y.1, view (Function.update T p y.2.1) (p + y.2.2.pos)) := by
  rw [step_view M h]
  rcases y with ⟨a, b, _ | _ | _⟩ <;> simp [Move.pos, sub_eq_add_neg]

/-- The middle of the simulation of one step: from the marked cell to the end of the history and back.
Afterwards the history is one cell longer. -/
theorem reaches_log (r : Record Γ Λ) {q' : Λ} {d : Move} {b : Γ}
    (hr : action M r.1 r.2.2 = some (q', d, b)) (T : ℤ → Cell Γ Λ) (k : ℕ)
    (hm : ∀ i, (T i).2.2 = decide (i = 0)) (hh : ∀ i, (T i).2.1 = none ↔ i ≤ -(k : ℤ)) :
    ∃ T' : ℤ → Cell Γ Λ, Reaches (step M) (.log r, view T 0) (.back q' d, view T' 0) ∧
      (∀ i, (T' i).1 = (T i).1) ∧ (∀ i, (T' i).2.2 = decide (i = 0)) ∧
      ∀ i, (T' i).2.1 = none ↔ i ≤ -((k + 1 : ℕ) : ℤ) := by
  have key : ∀ (e : ℤ) (m : Bool), e = -(k : ℤ) → m = decide (e = 0) →
      (∀ i, (Function.update T e ((T e).1, some (some r), m) i).1 = (T i).1) ∧
      (∀ i, (Function.update T e ((T e).1, some (some r), m) i).2.2 = decide (i = 0)) ∧
      ∀ i, (Function.update T e ((T e).1, some (some r), m) i).2.1 = none ↔
        i ≤ -((k + 1 : ℕ) : ℤ) := by
    intro e m he hme
    refine ⟨fun i => ?_, fun i => ?_, fun i => ?_⟩ <;> by_cases hi : i = e
    · subst hi; simp
    · simp [Function.update_of_ne hi]
    · subst hi; simp [hme]
    · simp [Function.update_of_ne hi, hm]
    · subst hi; simp [he]
    · rw [Function.update_of_ne hi, hh]; push_cast; omega
  have hT : ∀ i, T i = ((T i).1, (T i).2.1, decide (i = 0)) := fun i => by rw [← hm i]
  rcases Nat.eq_zero_or_pos k with hk | hk
  · subst hk
    obtain ⟨h1, h2, h3⟩ := key 0 true (by simp) (by simp)
    refine ⟨_, Relation.ReflTransGen.single ?_, h1, h2, h3⟩
    have e0 : (T 0).2.1 = none := (hh 0).2 (by simp)
    have e1 : (T (0 - 1)).2.1 = none := (hh _).2 (by simp)
    have hrule : rule M (.log r) (T (0 - 1)) (T 0) =
        some (.back q' d, ((T 0).1, some (some r), true), .stay) := by
      rw [hT 0, hT (0 - 1), e0, e1]
      simp [rule, hr]
    rw [Option.mem_def, step_view' M hrule]
    simp [Move.pos]
  · obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    set e : ℤ := -((n + 1 : ℕ) : ℤ) with he
    have he0 : e ≠ 0 := by rw [he]; push_cast; omega
    obtain ⟨h1, h2, h3⟩ := key e false rfl (by simp [he0])
    set T' := Function.update T e ((T e).1, some (some r), false) with hT'
    refine ⟨T', ?_, h1, h2, h3⟩
    obtain ⟨j, hj⟩ := Option.ne_none_iff_exists'.1 (show (T 0).2.1 ≠ none from fun h => by
      have := (hh 0).1 h; push_cast at this; omega)
    have r1 : rule M (.log r) (T (0 - 1)) (T 0) = some (.seek r, T 0, .left) := by
      rw [hT 0, hj]; exact rule_log M _ _ _ _
    have s1 := step_view' M r1
    rw [Function.update_eq_self] at s1
    have s2 := reaches_seek M r T e n (fun i h1 h2 => by
      rw [hm]; simp; rw [he] at h2; push_cast at h2; omega) hh
    rw [show e + n = 0 + Move.left.pos by rw [he]; simp [Move.pos]] at s2
    have e0 : (T e).2.1 = none := (hh e).2 le_rfl
    have e1 : (T (e - 1)).2.1 = none := (hh _).2 (by omega)
    have r3 : rule M (.seek r) (T (e - 1)) (T e) =
        some (.back q' d, ((T e).1, some (some r), false), .right) := by
      rw [hT e, hT (e - 1), e0, e1]
      simp [rule, hr, he0]
    have s3 := step_view' M r3
    have s4 := reaches_back M q' d T' (e + 1) n (fun i h1 h2' => by
      rw [h2]; simp; rw [he] at h2'; push_cast at h2'; omega) (fun i h1 h2' h => by
      have := (h3 i).1 h; rw [he] at h1; push_cast at h1 this; omega)
    rw [show e + 1 + n = 0 by rw [he]; push_cast; ring] at s4
    exact Relation.ReflTransGen.head s1 (s2.trans (Relation.ReflTransGen.head s3 s4))

variable [Inhabited Γ]

/-- The action of a statement on the tape. -/
def nextTape : TM0.Stmt Γ → Tape Γ → Tape Γ
  | .move dir => Tape.move dir
  | .write b => Tape.write b

/-- One step of `M` is simulated by one or more steps of the reversible machine, and the reversible
machine stops when `M` does. -/
theorem step_respects : Respects (TM0.step M) (step M) Simulates := by
  rintro ⟨q, T₀⟩ ⟨c, T⟩ ⟨⟨d, hd⟩, hs, hm, k, hh⟩
  simp only at hd hs hm hh
  subst hd
  have hT0 : T 0 = (T₀.head, (T 0).2.1, false) := by rw [← hm 0, ← T₀.nth_zero, ← hs 0]
  have hv : view T 0 = T := by funext i; simp [view]
  rcases ha : M q T₀.head with _ | ⟨q', a⟩
  · have : TM0.step M ⟨q, T₀⟩ = none := by simp [TM0.step, ha]
    rw [this]
    change step M (.main q d, T) = none
    have h0 : rule M (.main q d) (T (-1)) (T 0) = none := by
      rw [hT0]; simp [rule, action, ha]
    simp [step, stepOf, h0]
  · have hstep : TM0.step M ⟨q, T₀⟩ = some ⟨q', nextTape a T₀⟩ := by simp only [TM0.step, ha]; cases a <;> rfl
    rw [hstep]
    obtain ⟨d', b, hact, hfin⟩ : ∃ (d' : Move) (b : Γ), action M q T₀.head = some (q', d', b) ∧
        ∀ (T' : ℤ → Cell Γ Λ) (n : ℕ), (∀ i, (T' i).1 = if i = 0 then b else T₀.nth i) →
          (∀ i, (T' i).2.2 = false) → (∀ i, (T' i).2.1 = none ↔ i ≤ -((n + 1 : ℕ) : ℤ)) →
          Simulates (⟨q', nextTape a T₀⟩ : TM0.Cfg Γ Λ) (.main q' d', view T' (0 + d'.pos)) := by
      rcases a with (_ | _) | b
      · refine ⟨.left, T₀.head, by simp [action, ha], fun T' n h1 h2 h3 =>
          ⟨⟨_, rfl⟩, fun i => ?_, fun i => h2 _, n, fun i => ?_⟩⟩
        · simp only [view, h1, nextTape, Tape.move_left_nth, Move.pos]
          split_ifs with h
          · rw [show i - 1 = 0 by omega, T₀.nth_zero]
          · congr 1; ring
        · simp only [view, h3, Move.pos]; push_cast; omega
      · refine ⟨.right, T₀.head, by simp [action, ha], fun T' n h1 h2 h3 =>
          ⟨⟨_, rfl⟩, fun i => ?_, fun i => h2 _, n + 2, fun i => ?_⟩⟩
        · simp only [view, h1, nextTape, Tape.move_right_nth, Move.pos]
          split_ifs with h
          · rw [show i + 1 = 0 by omega, T₀.nth_zero]
          · congr 1; ring
        · simp only [view, h3, Move.pos]; push_cast; omega
      · refine ⟨.stay, b, by simp [action, ha], fun T' n h1 h2 h3 =>
          ⟨⟨_, rfl⟩, fun i => ?_, fun i => h2 _, n + 1, fun i => ?_⟩⟩
        · simp [view, h1, nextTape, Tape.write_nth, Move.pos]
        · simp only [view, h3, Move.pos]; push_cast; omega
    set r : Record Γ Λ := (q, d, T₀.head) with hr
    set T₁ := Function.update T 0 (b, (T 0).2.1, true) with hT₁
    have r1 : rule M (.main q d) (T (0 - 1)) (T 0) = some (.log r, (b, (T 0).2.1, true), .stay) := by
      rw [hT0]; simp [rule, hact, hr]
    have s1 := step_view' M r1
    rw [hv] at s1
    obtain ⟨T₂, s2, h1, h2, h3⟩ := reaches_log M r (by exact hact) T₁ k
      (fun i => by
        by_cases hi : i = 0
        · subst hi; simp [hT₁]
        · simp [hT₁, hm, hi])
      (fun i => by
        rw [← hh i]
        by_cases hi : i = 0
        · subst hi; simp [hT₁]
        · simp [hT₁, Function.update_of_ne hi])
    have r3 : rule M (.back q' d') (T₂ (0 - 1)) (T₂ 0) =
        some (.main q' d', ((T₂ 0).1, (T₂ 0).2.1, false), d') := by
      have : T₂ 0 = ((T₂ 0).1, (T₂ 0).2.1, true) := by
        have := h2 0; simp only [decide_true] at this; rw [← this]
      conv_lhs => rw [this]
      exact rule_back M _ _ _ _ _
    refine ⟨_, hfin (Function.update T₂ 0 ((T₂ 0).1, (T₂ 0).2.1, false)) k ?_ ?_ ?_,
      Relation.TransGen.head' s1 (s2.tail (step_view' M r3))⟩
    · intro i
      by_cases hi : i = 0
      · subst hi; simp [h1, hT₁]
      · simp [hi, h1, hT₁, hs]
    · intro i
      by_cases hi : i = 0
      · subst hi; simp
      · simp [hi, h2]
    · intro i
      rw [← h3 i]
      by_cases hi : i = 0
      · subst hi; simp
      · simp [Function.update_of_ne hi]

/-- The start on the input word `l`: the word to the right of the head, no history. -/
def start (l : List Γ) : Conf Γ Λ :=
  (.main default .stay, fun i => ((Tape.mk₁ l).nth i, if i ≤ 0 then none else some none, false))

theorem simulates_start (l : List Γ) : Simulates (TM0.init l : TM0.Cfg Γ Λ) (start l) :=
  ⟨⟨_, rfl⟩, fun _ => rfl, fun _ => rfl, 0, fun i => by simp [start]⟩

/-- **The reversible machine halts exactly when `M` does.** -/
theorem eval_dom_iff (l : List Γ) :
    (StateTransition.eval (step M) (start l)).Dom ↔ (TM0.eval M l).Dom := by
  rw [tr_eval_dom (step_respects M) (simulates_start l)]; rfl

end MathlibExt.ReversibleTape
