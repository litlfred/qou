import QOU.Nuclear.NeutralBondsLeastAction
import QOU.StandardModel.FixedStrandQILP
import Mathlib.Algebra.MonoidAlgebra.Defs
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination

/-!
# The q-ILP with exchanges between particles (a proposal, bean qou-6ldx)

`def:fixed-strand-q-ilp` asks the strands of each particle to close on themselves. The proposal also allows a state that
does not, when it is bound and closes particle by particle after some crossings between different particles are removed.

* `Removes home w v`: `v` is `w` without some crossings of strands of different particles.
* `removes_one_particle`: with one particle nothing can be removed, so the problem is the one of today.
* `least_iff`: the cheapest states are exactly those of today, whatever the action is.
* `Unbound`: the word has the value of a word on one particle's places followed by a word on the other's.
* `unbound_exchanges_nothing`: then no strand ends in the other particle. `pieces_unique`: the two words are unique.
* `separate_pieces_exchange_nothing`: the same for a closed braid.
* `stray_unbound`: an unbound word whose pieces are not nucleons, so `Allowed` asks exchanges to be bound.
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

/-- The proposed constraint. `closes` is the constraint of today that concerns only the word: the strands of each
particle close to a confined link. `other` stands for the constraints that are kept: positivity of the word and a colour
singlet on the active strands. `bound w` stands for: after the pairs are removed, each separate piece of the
closed braid of `w` holds whole particles, each piece with one particle closes to its confined link, and some piece holds
more than one particle. A state that does not close particle by particle must be bound, and must
close after some crossings between particles are removed. The theorems below hold for every predicate `bound`. -/
def Allowed (home : Fin (totalStrands n p) → Option N) (bound closes : BraidWord (totalStrands n p) → Prop)
    (other : State n p → Prop) (s : State n p) : Prop :=
  other s ∧ (closes s.word ∨
    bound s.word ∧ ∃ v, Removes home s.word v ∧ closes v ∧ other ⟨v, s.active⟩)

/-- Whatever is allowed today stays allowed. -/
theorem allowed_of_today {home : Fin (totalStrands n p) → Option N}
    {bound closes : BraidWord (totalStrands n p) → Prop} {other : State n p → Prop} {s : State n p} (ho : other s)
    (hc : closes s.word) : Allowed home bound closes other s := ⟨ho, .inl hc⟩

/-- An allowed state that is not bound is a state of today: each particle closes to its own confined link. This only
unfolds the definition; `stray_unbound` shows why the definition asks for it. -/
theorem unbound_closes {home : Fin (totalStrands n p) → Option N}
    {bound closes : BraidWord (totalStrands n p) → Prop} {other : State n p → Prop} {s : State n p}
    (h : Allowed home bound closes other s) (hu : ¬ bound s.word) : other s ∧ closes s.word :=
  ⟨h.1, h.2.resolve_right fun h' => hu h'.1⟩

/-- A state that is new costs strictly more than some state of today. -/
theorem today_or_cheaper (S : State n p → R) {home : Fin (totalStrands n p) → Option N}
    {bound closes : BraidWord (totalStrands n p) → Prop} {other : State n p → Prop} {s : State n p}
    (h : Allowed home bound closes other s) :
    (other s ∧ closes s.word) ∨ ∃ t, (other t ∧ closes t.word) ∧ cost S t < cost S s := by
  obtain ⟨ho, hc | ⟨_, v, hr, hc, hv⟩⟩ := h
  · exact .inl ⟨ho, hc⟩
  rcases removes_length hr with rfl | hl
  · exact .inl ⟨ho, hc⟩
  · exact .inr ⟨⟨v, s.active⟩, ⟨hv, hc⟩, Prod.Lex.left _ _ hl⟩

/-- **The cheapest states are exactly those of today**, for every action `S`. -/
theorem least_iff (S : State n p → R) (home : Fin (totalStrands n p) → Option N)
    (bound closes : BraidWord (totalStrands n p) → Prop) (other : State n p → Prop) (s : State n p) :
    (Allowed home bound closes other s ∧ ∀ t, Allowed home bound closes other t → ¬ cost S t < cost S s) ↔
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

section Unbound

open QOU.Knot.BraidClosure

variable {n : ℕ} {N M : Type*} [Monoid M]

/-- The value of a word when each crossing has a value in `M` (the braid group, or the Hecke algebra). -/
def value (f : BraidCrossing n → M) (w : BraidWord n) : M := (w.map f).prod

/-- `a` uses only crossings of two strands of particle `x`. -/
def On (home : Fin n → N) (x : N) (a : BraidWord n) : Prop :=
  ∀ c ∈ a, home (loIdx c.gen) = x ∧ home (hiIdx c.gen) = x

/-- **Unbound, for a word**: `w` has the value of a word on the places of `x` followed by a word on the places of `y`. Nothing is
asked of the two words. -/
def Unbound (f : BraidCrossing n → M) (home : Fin n → N) (x y : N) (w : BraidWord n) : Prop :=
  ∃ a b, On home x a ∧ On home y b ∧ value f w = value f (a ++ b)

theorem closurePerm_keeps {home : Fin n → N} {w : BraidWord n}
    (h : ∀ c ∈ w, home (loIdx c.gen) = home (hiIdx c.gen)) (i : Fin n) : home (closurePerm w i) = home i := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hc := h c (by simp)
    rw [closurePerm_cons, Perm.mul_apply, ← ih fun d hd => h d (by simp [hd])]
    unfold crossingSwap
    rcases eq_or_ne (closurePerm w i) (loIdx c.gen) with e | e
    · rw [e, swap_apply_left, hc]
    rcases eq_or_ne (closurePerm w i) (hiIdx c.gen) with e' | e'
    · rw [e', swap_apply_right, hc]
    · rw [swap_apply_of_ne_of_ne e e']

/-- At `q = 1` a crossing becomes a swap. If the values have such a limit `ε`, they determine the permutation. -/
theorem closurePerm_of_value {f : BraidCrossing n → M} (ε : M →* MonoidAlgebra ℤ (Perm (Fin n)))
    (hε : ∀ c, ε (f c) = MonoidAlgebra.of ℤ _ (crossingSwap c)) {u v : BraidWord n} (h : value f u = value f v) :
    closurePerm u = closurePerm v := by
  have key : ∀ w : BraidWord n, ε (value f w) = MonoidAlgebra.of ℤ _ (closurePerm w) := by
    intro w
    induction w with
    | nil => simp only [value, List.map_nil, List.prod_nil, closurePerm_nil, map_one]
    | cons c w ih =>
      have e : value f (c :: w) = f c * value f w := by simp [value]
      rw [e, map_mul, hε, ih, closurePerm_cons, map_mul]
  exact MonoidAlgebra.of_injective (R := ℤ) ((key u).symm.trans ((congrArg ε h).trans (key v)))

/-- **An unbound state exchanges nothing**: every strand ends in the particle where it started, and the two words
describe what each particle's strands do. -/
theorem unbound_exchanges_nothing {f : BraidCrossing n → M} (ε : M →* MonoidAlgebra ℤ (Perm (Fin n)))
    (hε : ∀ c, ε (f c) = MonoidAlgebra.of ℤ _ (crossingSwap c)) {home : Fin n → N} {x y : N} {w : BraidWord n}
    (h : Unbound f home x y w) (i : Fin n) : home (closurePerm w i) = home i := by
  obtain ⟨a, b, ha, hb, hv⟩ := h
  rw [closurePerm_of_value ε hε hv]
  refine closurePerm_keeps (fun c hc => ?_) i
  rcases List.mem_append.mp hc with hc | hc
  · exact (ha c hc).1.trans (ha c hc).2.symm
  · exact (hb c hc).1.trans (hb c hc).2.symm

/-- The two pieces are unique, given that the two subgroups meet only in `1`: if only `1` lies in both subgroups, `a b = a' b'` gives `a = a'` and `b = b'`. -/
theorem pieces_unique {G : Type*} [Group G] {P Q : Subgroup G} (h : P ⊓ Q = ⊥) {a a' b b' : G} (ha : a ∈ P)
    (ha' : a' ∈ P) (hb : b ∈ Q) (hb' : b' ∈ Q) (e : a * b = a' * b') : a = a' ∧ b = b' := by
  have h1 : a'⁻¹ * a = b' * b⁻¹ := by rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← e, mul_inv_cancel_right]
  have h2 : a'⁻¹ * a ∈ P ⊓ Q := ⟨P.mul_mem (P.inv_mem ha') ha, h1 ▸ Q.mul_mem hb' (Q.inv_mem hb)⟩
  rw [h, Subgroup.mem_bot] at h2
  have e1 : a = a' := (inv_mul_eq_one.mp h2).symm
  exact ⟨e1, by rw [e1] at e; exact mul_left_cancel e⟩

/-- **The same for a closed braid.** `piece i` is the separate piece of the closed braid that holds strand `i`. A loop lies
in one piece. If different particles lie in different pieces, no strand ends in another particle. -/
theorem separate_pieces_exchange_nothing {P : Type*} {home : Fin n → N} {piece : Fin n → P} {w : BraidWord n}
    (hloop : ∀ i, piece (closurePerm w i) = piece i) (hsep : ∀ i j, home i ≠ home j → piece i ≠ piece j) (i : Fin n) :
    home (closurePerm w i) = home i := by
  by_contra h
  exact hsep _ _ h (hloop i)

end Unbound

section Counterexample

open QOU.Knot.BraidClosure

/-- The crossing of the places `i` and `i + 1` of six strands. -/
def cr (i : Fin 5) (e : Bool) : BraidCrossing 6 := ⟨i, e⟩

/-- Two nucleon cores side by side. -/
def cores : BraidWord 6 :=
  [cr 0 true, cr 1 false, cr 0 true, cr 1 false, cr 0 true, cr 1 false,
   cr 3 true, cr 4 false, cr 3 true, cr 4 false, cr 3 true, cr 4 false]

/-- The cores with eight crossings of strands of different nucleons put in round the second crossing. -/
def stray : BraidWord 6 :=
  [cr 0 true, cr 2 true, cr 1 true, cr 3 true, cr 2 true, cr 1 false,
   cr 2 false, cr 3 false, cr 1 false, cr 2 false,
   cr 0 true, cr 1 false, cr 0 true, cr 1 false,
   cr 3 true, cr 4 false, cr 3 true, cr 4 false, cr 3 true, cr 4 false]

/-- What is left on the first three places. It is not a nucleon: two of its strands change places. -/
def strayA : BraidWord 6 := [cr 0 true, cr 0 true, cr 1 false, cr 0 true, cr 1 false]

/-- What is left on the last three places. -/
def strayB : BraidWord 6 := [cr 3 false, cr 3 true, cr 4 false, cr 3 true, cr 4 false, cr 3 true, cr 4 false]

/-- The nucleon of each of the six places. -/
def pn : Fin 6 → Option (Fin 2) := ![some 0, some 0, some 0, some 1, some 1, some 1]

theorem stray_removes : Removes pn stray cores := by
  unfold stray cores
  refine .keep (.drop (x := 0) (y := 1) ?_ ?_ ?_ (.drop (x := 0) (y := 1) ?_ ?_ ?_ (.drop (x := 0) (y := 1) ?_ ?_ ?_
    (.drop (x := 0) (y := 1) ?_ ?_ ?_ (.keep (.drop (x := 1) (y := 0) ?_ ?_ ?_ (.drop (x := 1) (y := 0) ?_ ?_ ?_
    (.drop (x := 1) (y := 0) ?_ ?_ ?_ (.drop (x := 1) (y := 0) ?_ ?_ ?_ (removes_refl _ _))))))))))
  all_goals decide

/-- **The extra condition is needed.** In every group with the braid relations `stray` factors, so it is unbound, and the
cores are left when the eight crossings are removed. But the two pieces are not nucleons. -/
theorem stray_unbound {G : Type*} [Group G] (s : Fin 5 → G) (h12 : s 1 * s 2 * s 1 = s 2 * s 1 * s 2)
    (h23 : s 2 * s 3 * s 2 = s 3 * s 2 * s 3) (h13 : Commute (s 1) (s 3)) (h03 : Commute (s 0) (s 3)) :
    Unbound (fun c => if c.positive then s c.gen else (s c.gen)⁻¹) pn (some 0) (some 1) stray ∧
      closurePerm strayA ≠ 1 ∧ closurePerm strayB ≠ 1 := by
  refine ⟨⟨strayA, strayB, by unfold On; decide, by unfold On; decide, ?_⟩, by decide, by decide⟩
  have hg : s 2 * s 1 * s 3 * s 2 * s 1 = s 3 * (s 2 * s 1 * s 3 * s 2) := by
    calc s 2 * s 1 * s 3 * s 2 * s 1 = s 2 * (s 1 * s 3) * s 2 * s 1 := by group
      _ = s 2 * s 3 * (s 1 * s 2 * s 1) := by rw [h13.eq]; group
      _ = (s 2 * s 3 * s 2) * s 1 * s 2 := by rw [h12]; group
      _ = s 3 * s 2 * (s 3 * s 1) * s 2 := by rw [h23]; group
      _ = _ := by rw [← h13.eq]; group
  have hk : s 2 * s 1 * s 3 * s 2 * (s 1)⁻¹ * (s 2 * s 1 * s 3 * s 2)⁻¹ = (s 3)⁻¹ := by
    rw [mul_inv_eq_iff_eq_mul, mul_inv_eq_iff_eq_mul, mul_assoc (s 3)⁻¹, hg, inv_mul_cancel_left]
  have hk' : (s 3)⁻¹ = s 2 * (s 1 * (s 3 * (s 2 * ((s 1)⁻¹ * ((s 2)⁻¹ * ((s 3)⁻¹ * ((s 1)⁻¹ * (s 2)⁻¹))))))) :=
    hk.symm.trans (by group)
  have hc : Commute (s 0 * (s 1)⁻¹ * s 0 * (s 1)⁻¹) (s 3)⁻¹ :=
    (((h03.mul_left h13.inv_left).mul_left h03).mul_left h13.inv_left).inv_right
  have e1 : value (fun c => if c.positive then s c.gen else (s c.gen)⁻¹) stray =
      s 0 * (s 3)⁻¹ * (s 0 * (s 1)⁻¹ * s 0 * (s 1)⁻¹) * (s 3 * (s 4)⁻¹ * s 3 * (s 4)⁻¹ * s 3 * (s 4)⁻¹) := by
    rw [hk']; simp [value, stray, cr, mul_assoc]
  have e2 : value (fun c => if c.positive then s c.gen else (s c.gen)⁻¹) (strayA ++ strayB) =
      s 0 * ((s 0 * (s 1)⁻¹ * s 0 * (s 1)⁻¹) * (s 3)⁻¹) * (s 3 * (s 4)⁻¹ * s 3 * (s 4)⁻¹ * s 3 * (s 4)⁻¹) := by
    simp [value, strayA, strayB, cr, mul_assoc]
  rw [e1, e2, hc.eq]; group

end Counterexample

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

/-- **An inverse crossing on a fresh strand.** Let `t` be an additive trace with `t (x T) = z t x`, where
`z (q² + 1) = q³`, and let `T T = H T + 1`, where `H` stands for the scalar `q - p` and `q p = 1`. Then `T - H` is the
inverse of `T`, and with it the trace is multiplied by a factor `z'` with `z' q (q² + 1) = 1`. So its degree falls by
three. -/
theorem inverse_join {R A : Type*} [CommRing R] [Ring A] (t : A →+ R) {q p z : R} {T H : A}
    (hp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hT : T * T = H * T + 1) (hc : H * T = T * H)
    (hH : ∀ x, t (x * H) = (q - p) * t x) :
    T * (T - H) = 1 ∧ (z - (q - p)) * (q * (q ^ 2 + 1)) = 1 ∧
      ∀ x, t (x * T) = z * t x → t (x * (T - H)) = (z - (q - p)) * t x := by
  refine ⟨by rw [mul_sub, hT, hc]; simp, by linear_combination q * hz + (q ^ 2 + 1) * hp, fun x hx => ?_⟩
  rw [mul_sub, map_sub, hx, hH]; ring

end QOU.Nuclear.ExchangeQILP
