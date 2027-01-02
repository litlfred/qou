import QOU.Nuclear.NeutralBondsLeastAction
import QOU.StandardModel.FixedStrandQILP
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.LinearCombination

/-!
# The q-ILP with exchanges between particles (a proposal, bean qou-6ldx)

`def:fixed-strand-q-ilp` asks the strands of each particle to close on themselves. The proposal weakens this: a word is
allowed when it becomes allowed today after some crossings between strands of different particles are removed.

* `Removes home w v`: `v` is `w` without some crossings of strands of different particles.
* `removes_one_particle`: with one particle nothing can be removed, so the problem is the one of today.
* `least_iff`: the cheapest states are exactly those of today, whatever the action is.
* `two_nucleons`: at `q = 1`, of all exchanges on six strands only "none" and "two swaps" pass the positivity rows.
* `two_homes_balanced`: between two nucleons every exchange is balanced anyway, so neutrality is a condition only from three
  nucleons on.
* `some_strand_stays`: for any number of strands, the row `(n - 1, 1)` asks that some strand does not move.
* `inverse_join`: an inverse crossing that joins a fresh strand multiplies a Markov trace by `1 / (q (q² + 1))`.
-/

namespace QOU.Nuclear.ExchangeQILP

open Equiv QOU.BraidKnot QOU.StandardModel.FixedStrandQILP QOU.Nuclear.NeutralBondsLeastAction

section Words

open QOU.Knot.BraidClosure

variable {n : ℕ} {N : Type*}

/-- `Removes home w v`: the word `v` is `w` without some crossings of two strands of different particles. `home i` is
the particle of the strand at place `i`, or `none` for a strand of a pair; it is carried along the word `w`. -/
inductive Removes : (Fin n → Option N) → BraidWord n → BraidWord n → Prop
  | nil (home) : Removes home [] []
  | keep {home c w v} : Removes (home ∘ crossingSwap c) w v → Removes home (c :: w) (c :: v)
  | drop {home c w v x y} : home (loIdx c.gen) = some x → home (hiIdx c.gen) = some y → x ≠ y →
      Removes (home ∘ crossingSwap c) w v → Removes home (c :: w) v

theorem removes_refl (home : Fin n → Option N) (w : BraidWord n) : Removes home w w := by
  induction w generalizing home with
  | nil => exact .nil _
  | cons c w ih => exact .keep (ih _)

theorem removes_length {home : Fin n → Option N} {w v : BraidWord n} (h : Removes home w v) :
    v = w ∨ v.length < w.length := by
  induction h with
  | nil => exact .inl rfl
  | keep _ ih => rcases ih with rfl | ih <;> simp_all
  | drop _ _ _ _ ih => exact .inr (by rcases ih with rfl | ih <;> grind)

/-- **With one particle nothing changes**, whatever pairs stand beside it. -/
theorem removes_one_particle {home : Fin n → Option N} (h1 : ∀ i j x y, home i = some x → home j = some y → x = y)
    {w v : BraidWord n} (h : Removes home w v) : v = w := by
  induction h with
  | nil => rfl
  | keep _ ih => rw [ih fun i j x y hi hj => h1 _ _ x y hi hj]
  | drop hx hy hne _ _ => exact absurd (h1 _ _ _ _ hx hy) hne

end Words

section Cost

variable {n p : ℕ} {N R : Type*} [Preorder R]

/-- The proposed constraint. `closes` is the constraint of today that concerns only the word, `other` stands for the
constraints that are kept: positivity of the word and a colour singlet on the active strands. -/
def Allowed (home : Fin (totalStrands n p) → Option N) (closes : BraidWord (totalStrands n p) → Prop)
    (other : State n p → Prop) (s : State n p) : Prop :=
  other s ∧ ∃ v, Removes home s.word v ∧ closes v ∧ other ⟨v, s.active⟩

/-- Whatever is allowed today stays allowed. -/
theorem allowed_of_today {home : Fin (totalStrands n p) → Option N} {closes : BraidWord (totalStrands n p) → Prop}
    {other : State n p → Prop} {s : State n p} (ho : other s) (hc : closes s.word) : Allowed home closes other s :=
  ⟨ho, s.word, removes_refl _ _, hc, ho⟩

/-- A state that is new costs strictly more than some state of today. -/
theorem today_or_cheaper (S : State n p → R) {home : Fin (totalStrands n p) → Option N}
    {closes : BraidWord (totalStrands n p) → Prop} {other : State n p → Prop} {s : State n p}
    (h : Allowed home closes other s) :
    (other s ∧ closes s.word) ∨ ∃ t, (other t ∧ closes t.word) ∧ cost S t < cost S s := by
  obtain ⟨ho, v, hr, hc, hv⟩ := h
  rcases removes_length hr with rfl | hl
  · exact .inl ⟨ho, hc⟩
  · exact .inr ⟨⟨v, s.active⟩, ⟨hv, hc⟩, Prod.Lex.left _ _ hl⟩

/-- **The cheapest states are exactly those of today**, for every action `S`. -/
theorem least_iff (S : State n p → R) (home : Fin (totalStrands n p) → Option N)
    (closes : BraidWord (totalStrands n p) → Prop) (other : State n p → Prop) (s : State n p) :
    (Allowed home closes other s ∧ ∀ t, Allowed home closes other t → ¬ cost S t < cost S s) ↔
      ((other s ∧ closes s.word) ∧ ∀ t, other t ∧ closes t.word → ¬ cost S t < cost S s) := by
  constructor
  · rintro ⟨h, hm⟩
    have hm' : ∀ t, other t ∧ closes t.word → ¬ cost S t < cost S s :=
      fun t ht => hm t (allowed_of_today ht.1 ht.2)
    rcases today_or_cheaper S h with h' | ⟨t, ht, hlt⟩
    · exact ⟨h', hm'⟩
    · exact absurd hlt (hm' t ht)
  · rintro ⟨h, hm⟩
    refine ⟨allowed_of_today h.1 h.2, fun t ht hlt => ?_⟩
    rcases today_or_cheaper S ht with h' | ⟨u, hu, hut⟩
    · exact hm t h' hlt
    · exact hm u hu (hut.trans hlt)

end Cost

section Positivity

variable {S : Type*} [Fintype S] [DecidableEq S]

/-- The number of sets of `k` strands that `σ` carries to themselves. The character of `σ` on the two-row block
`(n - k, k)` is `fixedSets k σ - fixedSets (k - 1) σ` (Young's rule). -/
def fixedSets (k : ℕ) (σ : Perm S) : ℕ := ((Finset.univ.powersetCard k).filter fun s => s.image σ = s).card

/-- **Some strand stays.** The row `(n - 1, 1)` is not negative only when some strand does not move. -/
theorem some_strand_stays {σ : Perm S} (h : fixedSets 0 σ ≤ fixedSets 1 σ) : ∃ s, σ s = s := by
  have h0 : fixedSets 0 σ = 1 := by simp [fixedSets, Finset.filter_singleton]
  rw [h0] at h
  obtain ⟨t, ht⟩ := Finset.card_pos.mp h
  obtain ⟨ht, hi⟩ := Finset.mem_filter.mp ht
  obtain ⟨s, rfl⟩ := Finset.card_eq_one.mp (Finset.mem_powersetCard.mp ht).2
  exact ⟨s, by simpa using hi⟩

/-- The rows of two nucleons at `q = 1`: isospin `(5,1)`, `(4,2)`, `(3,3)`, and colour `(2,2,2)`, which is `(3,3)` times
the sign. -/
def Passes (σ : Perm (Fin 6)) : Prop :=
  fixedSets 0 σ ≤ fixedSets 1 σ ∧ fixedSets 1 σ ≤ fixedSets 2 σ ∧ fixedSets 2 σ ≤ fixedSets 3 σ ∧
    0 ≤ (Perm.sign σ : ℤ) * ((fixedSets 3 σ : ℤ) - fixedSets 2 σ)

instance : DecidablePred Passes := fun _ => by unfold Passes; infer_instance

set_option maxRecDepth 100000 in
/-- **Two nucleons.** Of all exchanges on six strands only "none" and "two swaps" pass. -/
theorem two_nucleons : ∀ σ : Perm (Fin 6), Passes σ ↔ σ = 1 ∨ (σ * σ = 1 ∧ σ.support.card = 4) := by
  decide +kernel

omit [DecidableEq S] in
/-- **Between two nucleons every exchange is balanced**, whatever the rows say: as many strands come back as leave. So for
two nucleons `two_nucleons` limits the exchange, and does not explain why the bond is neutral. -/
theorem two_homes_balanced {N : Type*} [DecidableEq N] (home : S → N) (σ : Perm S) {x y : N} (hxy : x ≠ y)
    (h2 : ∀ s, home s = x ∨ home s = y) : flux home σ x y = flux home σ y x := by
  have hc : (Finset.univ.filter fun s => home (σ s) = x).card = (Finset.univ.filter fun s => home s = x).card :=
    Finset.card_bij (fun s _ => σ s) (by simp) (fun a _ b _ h => σ.injective h)
      fun s hs => ⟨σ.symm s, by simpa using hs, by simp⟩
  have h1 := Finset.card_filter_add_card_filter_not (s := Finset.univ.filter fun s => home s = x)
    (fun s => home (σ s) = x)
  have h3 := Finset.card_filter_add_card_filter_not (s := Finset.univ.filter fun s => home (σ s) = x)
    (fun s => home s = x)
  rw [Finset.filter_filter, Finset.filter_filter] at h1 h3
  have e1 : (Finset.univ.filter fun s => home s = x ∧ ¬ home (σ s) = x) =
      Finset.univ.filter fun s => home s = x ∧ home (σ s) = y := by
    ext s; have := h2 (σ s); simp only [Finset.mem_filter, Finset.mem_univ, true_and]; grind
  have e2 : (Finset.univ.filter fun s => home (σ s) = x ∧ ¬ home s = x) =
      Finset.univ.filter fun s => home s = y ∧ home (σ s) = x := by
    ext s; have := h2 s; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; grind
  have e3 : (Finset.univ.filter fun s => home (σ s) = x ∧ home s = x) =
      Finset.univ.filter fun s => home s = x ∧ home (σ s) = x := by
    ext s; simp only [Finset.mem_filter, Finset.mem_univ, true_and]; tauto
  rw [e1] at h1; rw [e2, e3] at h3
  unfold flux; omega

end Positivity

/-- **An inverse crossing on a fresh strand.** Let `t` be a linear trace with `t (x T) = z t x`, where
`z (q² + 1) = q³`, and `T T = (q - p) T + 1` with `q p = 1`. Then `T - (q - p)` is the inverse of `T`, and with it the
trace is multiplied by a factor `z'` with `z' q (q² + 1) = 1`. So its degree falls by three. -/
theorem inverse_join {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (t : A →ₗ[R] R) {q p z : R} {T : A}
    (hp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hT : T * T = (q - p) • T + 1) :
    T * (T - (q - p) • 1) = 1 ∧ (z - (q - p)) * (q * (q ^ 2 + 1)) = 1 ∧
      ∀ x, t (x * T) = z * t x → t (x * (T - (q - p) • 1)) = (z - (q - p)) * t x := by
  refine ⟨by rw [mul_sub, hT]; simp, by linear_combination q * hz + (q ^ 2 + 1) * hp, fun x hx => ?_⟩
  rw [mul_sub, map_sub, hx, mul_smul_comm, mul_one, map_smul, smul_eq_mul]; ring

end QOU.Nuclear.ExchangeQILP
