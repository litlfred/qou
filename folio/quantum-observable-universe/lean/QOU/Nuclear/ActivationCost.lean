import QOU.BraidsAndKnots.StrandDeletion
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring

/-!
# Activating a pair needs at least eight crossings

A word on four strands: three quark strands at the places `0, 1, 2` and one strand of an inactive pair at place `3`. Its
partner stands aside.

* `mixed k w`: the crossings of a kept strand with a strand that is not kept.
* `two_le_mixed`: if the kept strands return to their places as a set and some crossing is mixed, at least two are.
* `short_trivial`: a word on three strands with at most five crossings, whose strands return with zero linking in pairs, is
  the trivial braid.
* `eight_le_of_activates`: a word that activates the pair, and leaves a nontrivial neutral braid on the quarks when the
  pair's strand is deleted, has at least eight crossings.
* `emit_spec`: the core followed by one loop has exactly eight, and it activates the pair whenever one crossing does.

A trivial braid is one that the braid moves of `StrandDeletion.Rel` take to the empty word. The moves may use further strands;
for three strands this is the same as in `B₃`, because `B₃` embeds in every larger braid group. No measured value is used.
-/

namespace QOU.ActivationCost

open QOU.StrandDeletion

/-- Crossings of a strand with `k = true` with a strand with `k = false`. -/
def mixed (k : ℕ → Bool) : Word → ℕ
  | [] => 0
  | x :: w => (if k x.1 = k (x.1 + 1) then 0 else 1) + mixed (sw x.1 k) w

theorem sw_eq_self {k : ℕ → Bool} {i : ℕ} : sw i k = k ↔ k i = k (i + 1) := by
  constructor
  · intro h; have := congrFun h i; simpa [sw] using this.symm
  · intro h; funext j; simp only [sw]; split_ifs with h1 h2
    · rw [h1, h]
    · rw [h2, h]
    · rfl

theorem after_of_mixed_zero {k : ℕ → Bool} {w : Word} (h : mixed k w = 0) : after k w = k := by
  induction w generalizing k with
  | nil => rfl
  | cons x w ih =>
    simp only [mixed] at h
    have hx : k x.1 = k (x.1 + 1) := by by_contra hn; simp [hn] at h
    have hs := sw_eq_self.2 hx
    rw [after, hs]; rw [hs] at h; exact ih (by omega)

theorem two_le_mixed {k : ℕ → Bool} {w : Word} (hr : after k w = k) (h : mixed k w ≠ 0) : 2 ≤ mixed k w := by
  induction w with
  | nil => simp [mixed] at h
  | cons x w ih =>
    by_cases hx : k x.1 = k (x.1 + 1)
    · have hs := sw_eq_self.2 hx
      simp only [mixed, after, hx, hs, if_true, zero_add] at *
      exact ih hr h
    · simp only [mixed, hx, if_false]
      by_contra hl
      have h0 : mixed (sw x.1 k) w = 0 := by omega
      have := after_of_mixed_zero h0
      rw [after, this] at hr
      exact hx (sw_eq_self.1 hr)

theorem del_add_mixed_le (k : ℕ → Bool) (w : Word) : (del k w).length + mixed k w ≤ w.length := by
  induction w generalizing k with
  | nil => simp [del, mixed]
  | cons x w ih =>
    have := ih (sw x.1 k)
    simp only [del, mixed, List.length_append, List.length_cons]
    cases k x.1 <;> cases k (x.1 + 1) <;> simp <;> omega

/-! ### Three strands: short neutral words are trivial -/

/-- Cancel a letter against the head of a word. -/
def push (x : ℕ × Bool) : Word → Word
  | [] => [x]
  | y :: w => if x.1 = y.1 ∧ x.2 = !y.2 then w else x :: y :: w

/-- Free reduction. -/
def red : Word → Word
  | [] => []
  | x :: w => push x (red w)

theorem push_braidEq (x : ℕ × Bool) (w : Word) : BraidEq (x :: w) (push x w) := by
  cases w with
  | nil => exact .refl _
  | cons y w =>
    simp only [push]
    split_ifs with h
    · obtain ⟨i, s⟩ := x
      obtain ⟨j, t⟩ := y
      dsimp only at h
      obtain ⟨rfl, rfl⟩ := h
      have r : Rel [(i, !t), (i, t)] [] := by simpa using Rel.cancel i (!t)
      exact .rel _ _ ⟨[], w, _, _, r, by simp, by simp⟩
    · exact .refl _

theorem red_braidEq (w : Word) : BraidEq w (red w) := by
  induction w with
  | nil => exact .refl _
  | cons x w ih =>
    have := ih.context [x] []
    simp only [List.append_nil, List.singleton_append] at this
    exact .trans _ _ _ this (push_braidEq x _)

/-- Three strands return to their places, with zero linking in pairs. -/
def ZeroLinking (w : Word) : Prop :=
  (∀ x ∈ w, x.1 < 2) ∧ (∀ j < 3, after id w j = j) ∧ lk 0 1 id w = 0 ∧ lk 0 2 id w = 0 ∧ lk 1 2 id w = 0

/-- **With at most five crossings such a word is the trivial braid**: letter and inverse cancel until nothing is left. -/
theorem short_trivial {w : Word} (h : ZeroLinking w) (hl : w.length < 6) : BraidEq w [] := by
  have key : ∀ n < 6, ∀ w ∈ words n, (decide (after id w 0 = 0) && decide (after id w 1 = 1) &&
      decide (after id w 2 = 2) && decide (lk 0 1 id w = 0) && decide (lk 0 2 id w = 0) &&
      decide (lk 1 2 id w = 0)) = true → red w = [] := by decide +kernel
  obtain ⟨h0, hp, h1, h2, h3⟩ := h
  have := key _ hl w (mem_words w h0)
    (by simp [hp 0 (by omega), hp 1 (by omega), hp 2 (by omega), h1, h2, h3])
  rw [← this]; exact red_braidEq w

/-! ### Four strands -/

/-- The quark strands. -/
def quarks (j : ℕ) : Bool := decide (j < 3)

/-- With no mixed crossing the pair's strand is never touched. -/
theorem lt_two_of_mixed_zero {w : Word} (hw : ∀ x ∈ w, x.1 < 3) (h : mixed quarks w = 0) : ∀ x ∈ w, x.1 < 2 := by
  induction w with
  | nil => simp
  | cons x w ih =>
    simp only [mixed] at h
    have hx : quarks x.1 = quarks (x.1 + 1) := by by_contra hn; simp [hn] at h
    have h3 := hw x (by simp)
    have h2 : x.1 < 2 := by
      by_contra hn
      have : x.1 = 2 := by omega
      rw [this] at hx; exact absurd hx (by decide)
    rw [sw_eq_self.2 hx] at h
    intro y hy
    rcases List.mem_cons.1 hy with rfl | hy
    · exact h2
    · exact ih (fun z hz => hw z (by simp [hz])) (by omega) y hy

section Operators
variable {A : Type*} [Ring A]

/-- The operator of a word, for operators `ρ` of the letters. -/
def op (ρ : ℕ × Bool → A) (w : Word) : A := (w.map ρ).prod

/-- **At least eight crossings.** `ρ` gives the operator of each letter and `E` projects on the singlet of the pair. The
crossings of the quarks commute with `E`. If the word takes an inactive pair out of the singlet, if the quark strands return
to the first three places, and if deleting the pair's strand leaves a braid with zero linking that is not trivial, then the
word has at least eight crossings. -/
theorem eight_le_of_activates {ρ : ℕ × Bool → A} {E : A} (hE : E * E = E)
    (hc : ∀ x : ℕ × Bool, x.1 < 2 → Commute (ρ x) E) {w : Word} (hw : ∀ x ∈ w, x.1 < 3)
    (hr : after quarks w = quarks) (hz : ZeroLinking (del quarks w)) (hn : ¬ BraidEq (del quarks w) [])
    (ha : (1 - E) * op ρ w * E ≠ 0) : 8 ≤ w.length := by
  have hm : mixed quarks w ≠ 0 := by
    intro h0
    apply ha
    have hco : Commute (op ρ w) E := by
      refine Commute.list_prod_left _ _ fun y hy => ?_
      obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
      exact hc x (lt_two_of_mixed_zero hw h0 x hx)
    rw [mul_assoc, hco.eq, ← mul_assoc, sub_mul, one_mul, hE, sub_self, zero_mul]
  have h2 := two_le_mixed hr hm
  have h6 : 6 ≤ (del quarks w).length := by
    by_contra hl; exact hn (short_trivial hz (by omega))
  have := del_add_mixed_le quarks w
  omega

/-- One loop round the pair's strand after a braid `c` of the quarks: the part that activates the pair is `c` times the part
for a single crossing, times `h`. -/
theorem activation_after_core {R : Type*} [CommRing R] [Algebra R A] {h : R} {c x E : A} (hc : Commute c E)
    (hx : x * x = h • x + 1) (hE : E * E = E) : (1 - E) * (c * (x * x)) * E = c * (h • ((1 - E) * x * E)) := by
  have h0 : (1 - E) * E = 0 := by rw [sub_mul, one_mul, hE, sub_self]
  have h1 : (1 - E) * c = c * (1 - E) := by rw [sub_mul, mul_sub, one_mul, mul_one, hc.eq]
  rw [← mul_assoc, h1, mul_assoc, mul_assoc, hx, add_mul, mul_add, one_mul, h0, add_zero, smul_mul_assoc, mul_smul_comm,
    mul_assoc]

end Operators

/-! ### The core is not trivial, and eight is reached -/

/-- Change the colours at the places `i` and `i + 1` by `f` and `g`. -/
def upd (i : ℕ) (f g : ℤ → ℤ → ℤ) (c : ℕ → ℤ) : ℕ → ℤ :=
  fun j => if j = i then f (c i) (c (i + 1)) else if j = i + 1 then g (c i) (c (i + 1)) else c j

theorem upd_far {i j : ℕ} (h : i + 2 ≤ j) (f g f' g' : ℤ → ℤ → ℤ) (c : ℕ → ℤ) :
    upd j f' g' (upd i f g c) = upd i f g (upd j f' g' c) := by
  have e1 : upd i f g c j = c j := by unfold upd; rw [if_neg (by omega), if_neg (by omega)]
  have e2 : upd i f g c (j + 1) = c (j + 1) := by unfold upd; rw [if_neg (by omega), if_neg (by omega)]
  have e3 : upd j f' g' c i = c i := by unfold upd; rw [if_neg (by omega), if_neg (by omega)]
  have e4 : upd j f' g' c (i + 1) = c (i + 1) := by unfold upd; rw [if_neg (by omega), if_neg (by omega)]
  funext m
  have u : ∀ (i : ℕ) (f g : ℤ → ℤ → ℤ) (c : ℕ → ℤ), upd i f g c m =
      if m = i then f (c i) (c (i + 1)) else if m = i + 1 then g (c i) (c (i + 1)) else c m := fun _ _ _ _ => rfl
  rw [u j, u i f g (upd j f' g' c), e1, e2, e3, e4, u i, u j]
  split_ifs <;> omega

/-- Colourings of the places by integers: at a crossing one colour is reflected in the other. -/
def refl (x : ℕ × Bool) : (ℕ → ℤ) → ℕ → ℤ :=
  if x.2 then upd x.1 (fun _ b => b) (fun a b => 2 * b - a) else upd x.1 (fun a b => 2 * a - b) (fun a _ => a)

/-- The colours after a word. -/
def colour (c : ℕ → ℤ) : Word → ℕ → ℤ
  | [] => c
  | x :: w => colour (refl x c) w

theorem colour_append (c : ℕ → ℤ) (u v : Word) : colour c (u ++ v) = colour (colour c u) v := by
  induction u generalizing c with
  | nil => rfl
  | cons x u ih => exact ih _

theorem colour_rel {x y : Word} (h : Rel x y) (c : ℕ → ℤ) : colour c x = colour c y := by
  cases h with
  | cancel i s =>
    funext j
    have h1 : i + 1 ≠ i := by omega
    cases s <;> simp only [colour, refl, upd, h1, if_true, if_false, Bool.not_true, Bool.not_false, Bool.false_eq_true] <;>
      split_ifs with a b <;> first | (subst a; ring) | (subst b; ring) | rfl
  | far i j s t hij =>
    cases s <;> cases t <;> simp only [colour, refl, if_true, if_false, Bool.false_eq_true] <;>
      exact upd_far hij _ _ _ _ c
  | braid i =>
    funext m
    have q1 : i ≠ i + 1 := by omega
    have q2 : i ≠ i + 1 + 1 := by omega
    have q3 : i + 1 ≠ i + 1 + 1 := by omega
    simp only [colour, refl, upd, q1, q2, q3, q1.symm, q2.symm, q3.symm, if_true, if_false]
    split_ifs <;> omega

/-- **The colours after a word depend only on the braid.** -/
theorem colour_braidEq {a b : Word} (h : BraidEq a b) : ∀ c, colour c a = colour c b := by
  induction h with
  | rel a b h =>
    obtain ⟨u, v, x, y, r, rfl, rfl⟩ := h
    intro c; simp only [colour_append, colour_rel r]
  | refl a => exact fun _ => rfl
  | symm a b _ ih => exact fun c => (ih c).symm
  | trans a b c _ _ ih₁ ih₂ => exact fun d => (ih₁ d).trans (ih₂ d)

theorem nucleon_not_trivial : ¬ BraidEq nucleon [] := by
  intro h
  have := congrFun (colour_braidEq h fun j => if j = 1 then 1 else 0) 0
  revert this; decide +kernel

/-- The core on the quarks, then the third quark once round the pair's strand. -/
def emit : Word := nucleon ++ [(2, true), (2, true)]

/-- **Eight is reached** by the core followed by one loop: it satisfies every condition on the quarks. -/
theorem emit_spec : emit.length = 8 ∧ (∀ x ∈ emit, x.1 < 3) ∧ after quarks emit = quarks ∧
    del quarks emit = nucleon ∧ ZeroLinking (del quarks emit) ∧ ¬ BraidEq (del quarks emit) [] := by
  have h1 : del quarks emit = nucleon := by decide +kernel
  have h2 : after quarks emit = quarks := by
    rw [emit, after_append, after_of_mixed_zero (show mixed quarks nucleon = 0 by decide +kernel)]
    exact sw_sw 2 quarks
  refine ⟨by decide, by decide, h2, h1, ?_, ?_⟩
  · rw [h1]; unfold ZeroLinking; decide +kernel
  · rw [h1]; exact nucleon_not_trivial

/-- **The least number of crossings that activates a pair is eight.** The first part is the bound. The second gives the word
that reaches it. With the crossing relation for `σ₂`, its part that leaves the singlet is zero only if
`h (1 - E) σ₂ E = 0`. -/
theorem activation_cost {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {ρ : ℕ × Bool → A} {E : A}
    (hE : E * E = E) (hc : ∀ x : ℕ × Bool, x.1 < 2 → Commute (ρ x) E) (hu : ∀ x, IsUnit (ρ x)) :
    (∀ w : Word, (∀ x ∈ w, x.1 < 3) → after quarks w = quarks → ZeroLinking (del quarks w) →
      ¬ BraidEq (del quarks w) [] → (1 - E) * op ρ w * E ≠ 0 → 8 ≤ w.length) ∧
    emit.length = 8 ∧ (∀ x ∈ emit, x.1 < 3) ∧ after quarks emit = quarks ∧ ZeroLinking (del quarks emit) ∧
      ¬ BraidEq (del quarks emit) [] ∧
      ∀ h : R, ρ (2, true) * ρ (2, true) = h • ρ (2, true) + 1 →
        ((1 - E) * op ρ emit * E = 0 ↔ h • ((1 - E) * ρ (2, true) * E) = 0) := by
  obtain ⟨e1, e2, e3, -, e5, e6⟩ := emit_spec
  refine ⟨fun w hw hr hz hn ha => eight_le_of_activates hE hc hw hr hz hn ha, e1, e2, e3, e5, e6, fun h hx => ?_⟩
  have hco : Commute (op ρ nucleon) E := by
    refine Commute.list_prod_left _ _ fun y hy => ?_
    obtain ⟨x, hx', rfl⟩ := List.mem_map.1 hy
    exact hc x (nucleon_neutral.1 x hx')
  have hun : IsUnit (op ρ nucleon) := by
    simp only [op, nucleon, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
    exact (hu _).mul ((hu _).mul ((hu _).mul ((hu _).mul ((hu _).mul (hu _)))))
  have e : op ρ emit = op ρ nucleon * (ρ (2, true) * ρ (2, true)) := by simp [op, emit]
  rw [e, activation_after_core hco hx hE, hun.mul_right_eq_zero]

end QOU.ActivationCost
