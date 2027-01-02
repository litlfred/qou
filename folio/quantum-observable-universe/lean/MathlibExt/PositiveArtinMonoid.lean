import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Int.Basic

/-!
# Cancellation and least common multiples in a positive Artin monoid

Let `G` be a graph without triangles. The monoid `Pos G` has a generator `s i` for each vertex, with
`s i s j s i = s j s i s j` if `i`, `j` are neighbours and `s i s j = s j s i` if they are different and not
neighbours. For a path this is the monoid of positive braids.

* `Pos.key` (Garside): if `s i x = s j y`, then both sides are a multiple of the common multiple of `s i` and `s j` that
  the relation gives.
* `Pos.cancel`: `a x = a y` implies `x = y`.
* `Pos.exists_lcm`: two elements with a common multiple have a least one.

*Proof of `key`.* Induction on the length of `x`, and then on the number of relations used. The step is a statement about
three generators (`Pos.cube`), which is checked in each of the cases.

-- Ref: [garside1969] F. A. Garside, The braid group and other groups, Quart. J. Math. 20 (1969).
-/

set_option autoImplicit false

namespace MathlibExt

variable {ι : Type} [DecidableEq ι] (G : SimpleGraph ι) [DecidableRel G.Adj]

/-- The word that completes the letter `i` to the common multiple of `i` and `j`. -/
def tailWord (i j : ι) : List ι := if i = j then [] else if G.Adj i j then [j, i] else [j]

/-- The relations: `i` followed by its tail is `j` followed by its tail. -/
def posRel (a b : FreeMonoid ι) : Prop :=
  ∃ i j, a = FreeMonoid.ofList (i :: tailWord G i j) ∧ b = FreeMonoid.ofList (j :: tailWord G j i)

/-- The positive Artin monoid of the graph. -/
abbrev Pos := PresentedMonoid (posRel G)

namespace Pos

/-- The element of a word. -/
def el (u : List ι) : Pos G := PresentedMonoid.mk (posRel G) (FreeMonoid.ofList u)

/-- The generators. -/
def s (i : ι) : Pos G := el G [i]

theorem el_append (u v : List ι) : el G (u ++ v) = el G u * el G v := by
  unfold el; rw [FreeMonoid.ofList_append, map_mul]

theorem el_cons (i : ι) (v : List ι) : el G (i :: v) = s G i * el G v := el_append G [i] v

theorem el_nil : el G [] = 1 := map_one _

theorem exists_word (x : Pos G) : ∃ u, el G u = x :=
  PresentedMonoid.inductionOn x fun a => ⟨FreeMonoid.toList a, rfl⟩

theorem rel (i j : ι) : el G (i :: tailWord G i j) = el G (j :: tailWord G j i) :=
  PresentedMonoid.mk_eq_mk_of_rel ⟨i, j, rfl, rfl⟩

variable {G}

theorem comm {i j : ι} (h : i ≠ j) (h' : ¬ G.Adj i j) : s G i * s G j = s G j * s G i := by
  have := rel G i j
  rw [tailWord, tailWord, ite_eq_right h, ite_eq_right h', ite_eq_right h.symm, ite_eq_right (fun e => h' e.symm)] at this
  simpa only [el_cons, el_nil, mul_one] using this

theorem braid {i j : ι} (h : G.Adj i j) : s G i * (s G j * s G i) = s G j * (s G i * s G j) := by
  have := rel G i j
  rw [tailWord, tailWord, ite_eq_right h.ne, ite_eq_left h, ite_eq_right h.ne.symm, ite_eq_left h.symm] at this
  simpa only [el_cons, el_nil, mul_one] using this

theorem comm' {i j : ι} (h : i ≠ j) (h' : ¬ G.Adj i j) (x : Pos G) :
    s G i * (s G j * x) = s G j * (s G i * x) := by
  rw [← mul_assoc, comm h h', mul_assoc]

theorem braid' {i j : ι} (h : G.Adj i j) (x : Pos G) :
    s G i * (s G j * (s G i * x)) = s G j * (s G i * (s G j * x)) := by
  have := congrArg (· * x) (braid h)
  simpa only [mul_assoc] using this

theorem tail_length (i j : ι) : (tailWord G i j).length = (tailWord G j i).length := by
  unfold tailWord
  by_cases h : i = j
  · rw [ite_eq_left h, ite_eq_left h.symm]
  · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]
    by_cases h' : G.Adj i j
    · rw [ite_eq_left h', ite_eq_left h'.symm]; rfl
    · rw [ite_eq_right h', ite_eq_right (fun e => h' e.symm)]; rfl

variable (G) in
/-- The length. -/
def len : Pos G →* Multiplicative ℕ :=
  PresentedMonoid.lift (rels := posRel G) (fun _ => Multiplicative.ofAdd 1) (by
    rintro a b ⟨i, j, rfl, rfl⟩
    have h : ∀ u : List ι, FreeMonoid.lift (fun _ : ι => Multiplicative.ofAdd 1) (FreeMonoid.ofList u) =
        Multiplicative.ofAdd u.length := fun u => by
      induction u with
      | nil => rfl
      | cons a u ih => rw [FreeMonoid.ofList_cons, map_mul, ih, FreeMonoid.lift_eval_of, ← ofAdd_add, List.length_cons, add_comm]
    rw [h, h, List.length_cons, List.length_cons, tail_length])

/-- The length, as a natural number. -/
def ln (x : Pos G) : ℕ := (len G x).toAdd

theorem ln_mul (x y : Pos G) : ln (x * y) = ln x + ln y := by unfold ln; rw [map_mul, toAdd_mul]
theorem ln_one : ln (1 : Pos G) = 0 := by unfold ln; rw [map_one]; rfl
theorem ln_s (i : ι) : ln (s G i) = 1 := rfl

theorem eq_one_or (x : Pos G) : x = 1 ∨ ∃ i y, x = s G i * y := by
  obtain ⟨u, rfl⟩ := exists_word G x
  cases u with
  | nil => exact Or.inl (el_nil G)
  | cons i v => exact Or.inr ⟨i, el G v, el_cons G i v⟩

theorem eq_one_of_ln {x : Pos G} (h : ln x = 0) : x = 1 := by
  rcases eq_one_or x with h1 | ⟨i, y, rfl⟩
  · exact h1
  · rw [ln_mul, ln_s] at h; omega

variable (G) in
/-- What completes `s i` to the common multiple of `s i` and `s j`. -/
def tl (i j : ι) : Pos G := el G (tailWord G i j)

theorem tl_self (i : ι) : tl G i i = 1 := by unfold tl tailWord; rw [ite_eq_left rfl, el_nil]
theorem tl_adj {i j : ι} (h : G.Adj i j) : tl G i j = s G j * s G i := by
  unfold tl tailWord; rw [ite_eq_right h.ne, ite_eq_left h, el_cons, el_cons, el_nil, mul_one]
theorem tl_far {i j : ι} (h : i ≠ j) (h' : ¬ G.Adj i j) : tl G i j = s G j := by
  unfold tl tailWord; rw [ite_eq_right h, ite_eq_right h', el_cons, el_nil, mul_one]

theorem s_tl (i j : ι) : s G i * tl G i j = s G j * tl G j i := by
  have := rel G i j; rwa [el_cons, el_cons] at this

/-- Garside's property for elements of length less than `N`. -/
def Key (G : SimpleGraph ι) [DecidableRel G.Adj] (N : ℕ) : Prop :=
  ∀ i j (x y : Pos G), ln x < N → s G i * x = s G j * y → ∃ w, x = tl G i j * w ∧ y = tl G j i * w

theorem Key.canc {N : ℕ} (K : Key G N) {i : ι} {x y : Pos G} (hx : ln x < N) (h : s G i * x = s G i * y) : x = y := by
  obtain ⟨w, h1, h2⟩ := K i i x y hx h
  rw [h1, h2]

theorem Key.adj {N : ℕ} (K : Key G N) {i j : ι} (a : G.Adj i j) {x y : Pos G} (hx : ln x < N)
    (h : s G i * x = s G j * y) : ∃ w, x = s G j * (s G i * w) ∧ y = s G i * (s G j * w) := by
  obtain ⟨w, h1, h2⟩ := K i j x y hx h
  exact ⟨w, by rw [h1, tl_adj a, mul_assoc], by rw [h2, tl_adj a.symm, mul_assoc]⟩

theorem Key.far {N : ℕ} (K : Key G N) {i j : ι} (a : i ≠ j) (b : ¬ G.Adj i j) {x y : Pos G} (hx : ln x < N)
    (h : s G i * x = s G j * y) : ∃ w, x = s G j * w ∧ y = s G i * w := by
  obtain ⟨w, h1, h2⟩ := K i j x y hx h
  exact ⟨w, by rw [h1, tl_far a b], by rw [h2, tl_far a.symm (fun e => b e.symm)]⟩

/-- **Three generators.** The common multiples of `s c` with `s a` and with `s b` fit together. -/
theorem cube (tri : ∀ i j k, G.Adj i j → G.Adj j k → ¬ G.Adj i k) {N : ℕ} (K : Key G N) (a b c : ι) (p w : Pos G)
    (hp : ln (tl G c a * p) ≤ N) (h : tl G c a * p = tl G c b * w) :
    ∃ z, tl G a c * p = tl G a b * z ∧ tl G b c * w = tl G b a * z := by
  by_cases hca : c = a
  · subst hca
    rw [tl_self, one_mul] at h ⊢
    exact ⟨w, h, rfl⟩
  by_cases hcb : c = b
  · subst hcb
    rw [tl_self, one_mul] at h ⊢
    exact ⟨p, rfl, h.symm⟩
  have hac := Ne.symm hca
  have hbc := Ne.symm hcb
  have hw : ln (tl G c b * w) ≤ N := h ▸ hp
  by_cases hab : a = b
  · subst hab
    have hpw : p = w := by
      by_cases n : G.Adj c a
      · rw [tl_adj n, mul_assoc, mul_assoc] at h
        rw [tl_adj n, ln_mul, ln_mul, ln_s, ln_s] at hp
        exact K.canc (by omega) (K.canc (by rw [ln_mul, ln_s]; omega) h)
      · rw [tl_far hca n] at h hp
        rw [ln_mul, ln_s] at hp
        exact K.canc (by omega) h
    exact ⟨tl G a c * p, by rw [tl_self, one_mul], by rw [tl_self, one_mul, hpw]⟩
  have hba := Ne.symm hab
  by_cases n1 : G.Adj c a <;> by_cases n2 : G.Adj c b <;> by_cases n3 : G.Adj a b
  · exact absurd n2 (tri _ _ _ n1 n3)
  · have n3' : ¬ G.Adj b a := fun e => n3 e.symm
    rw [tl_adj n1, tl_adj n2, mul_assoc, mul_assoc] at h
    rw [tl_adj n1, ln_mul, ln_mul, ln_s, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.far hab n3 (by rw [ln_mul, ln_s]; omega) h
    have l1 : 1 + ln p = 1 + ln r := by simpa only [ln_mul, ln_s] using congrArg ln h1
    have l2 : 1 + ln w = 1 + ln r := by simpa only [ln_mul, ln_s] using congrArg ln h2
    obtain ⟨t, h3, h4⟩ := K.adj n2 (by omega) h1
    obtain ⟨t', h5, h6⟩ := K.adj n1 (by omega) h2
    have l3 : ln p = 1 + (1 + ln t) := by simpa only [ln_mul, ln_s] using congrArg ln h3
    have h7 := K.canc (by rw [ln_mul, ln_s]; omega) (h4.symm.trans h6)
    obtain ⟨z, h8, h9⟩ := K.far hba n3' (by omega) h7
    refine ⟨s G c * (s G b * (s G a * (s G c * z))), ?_, ?_⟩
    · rw [tl_adj n1.symm, tl_far hab n3, h3, h8, mul_assoc, comm' hab n3, braid' n1.symm, braid' n2]
    · rw [tl_adj n2.symm, tl_far hba n3', h5, h9, mul_assoc, comm' hba n3', braid' n2.symm, braid' n1, comm' hab n3]
  · have n2' : ¬ G.Adj b c := fun e => n2 e.symm
    rw [tl_adj n1, tl_far hcb n2, mul_assoc] at h
    rw [tl_adj n1, ln_mul, ln_mul, ln_s, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.adj n3 (by rw [ln_mul, ln_s]; omega) h
    have l1 : 1 + ln p = 1 + (1 + ln r) := by simpa only [ln_mul, ln_s] using congrArg ln h1
    obtain ⟨t, h3, h4⟩ := K.far hcb n2 (by omega) h1
    obtain ⟨z, h5, h6⟩ := K.adj n1.symm (by omega) h4
    refine ⟨s G c * (s G a * (s G b * z)), ?_, ?_⟩
    · rw [tl_adj n1.symm, tl_adj n3, h3, h6, mul_assoc, mul_assoc, braid' n3, comm' hcb n2,
        comm' hbc n2' z, braid' n1]
    · rw [tl_far hbc n2', tl_adj n3.symm, h2, h5, mul_assoc, comm' hbc n2' (s G a * z), braid' n1, braid' n3,
        comm' hcb n2]
  · have n2' : ¬ G.Adj b c := fun e => n2 e.symm
    have n3' : ¬ G.Adj b a := fun e => n3 e.symm
    rw [tl_adj n1, tl_far hcb n2, mul_assoc] at h
    rw [tl_adj n1, ln_mul, ln_mul, ln_s, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.far hab n3 (by rw [ln_mul, ln_s]; omega) h
    obtain ⟨t, h3, h4⟩ := K.far hcb n2 (by omega) h1
    refine ⟨s G c * (s G a * t), ?_, ?_⟩
    · rw [tl_adj n1.symm, tl_far hab n3, h3, mul_assoc, comm' hab n3, comm' hcb n2]
    · rw [tl_far hbc n2', tl_far hba n3', h2, h4, braid' n1]
  · have n1' : ¬ G.Adj a c := fun e => n1 e.symm
    rw [tl_far hca n1, tl_adj n2, mul_assoc] at h
    rw [tl_far hca n1, ln_mul, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.adj n3 (by omega) h
    have l1 : ln p = 1 + (1 + ln r) := by simpa only [ln_mul, ln_s] using congrArg ln h1
    have l2 : 1 + ln w = 1 + (1 + ln r) := by simpa only [ln_mul, ln_s] using congrArg ln h2
    obtain ⟨t, h3, h4⟩ := K.far hca n1 (by omega) h2
    obtain ⟨z, h5, h6⟩ := K.adj n2.symm (by omega) h4
    refine ⟨s G c * (s G b * (s G a * z)), ?_, ?_⟩
    · rw [tl_far hac n1', tl_adj n3, h1, h5, mul_assoc, comm' hac n1' (s G b * z), braid' n2, braid' n3.symm,
        comm' hca n1]
    · rw [tl_adj n2.symm, tl_adj n3.symm, h3, h6, mul_assoc, mul_assoc, braid' n3.symm, comm' hca n1,
        comm' hac n1' z, braid' n2]
  · have n1' : ¬ G.Adj a c := fun e => n1 e.symm
    have n3' : ¬ G.Adj b a := fun e => n3 e.symm
    rw [tl_far hca n1, tl_adj n2, mul_assoc] at h
    rw [tl_far hca n1, ln_mul, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.far hab n3 (by omega) h
    have l1 : ln p = 1 + ln r := by simpa only [ln_mul, ln_s] using congrArg ln h1
    have l2 : 1 + ln w = 1 + ln r := by simpa only [ln_mul, ln_s] using congrArg ln h2
    obtain ⟨t, h3, h4⟩ := K.far hca n1 (by omega) h2
    refine ⟨s G c * (s G b * t), ?_, ?_⟩
    · rw [tl_far hac n1', tl_far hab n3, h1, h4, braid' n2]
    · rw [tl_adj n2.symm, tl_far hba n3', h3, mul_assoc, comm' hba n3', comm' hca n1]
  · have n1' : ¬ G.Adj a c := fun e => n1 e.symm
    have n2' : ¬ G.Adj b c := fun e => n2 e.symm
    rw [tl_far hca n1, tl_far hcb n2] at h
    rw [tl_far hca n1, ln_mul, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.adj n3 (by omega) h
    refine ⟨s G c * r, ?_, ?_⟩
    · rw [tl_far hac n1', tl_adj n3, h1, mul_assoc, comm' hcb n2, comm' hca n1]
    · rw [tl_far hbc n2', tl_adj n3.symm, h2, mul_assoc, comm' hca n1, comm' hcb n2]
  · have n1' : ¬ G.Adj a c := fun e => n1 e.symm
    have n2' : ¬ G.Adj b c := fun e => n2 e.symm
    have n3' : ¬ G.Adj b a := fun e => n3 e.symm
    rw [tl_far hca n1, tl_far hcb n2] at h
    rw [tl_far hca n1, ln_mul, ln_s] at hp
    obtain ⟨r, h1, h2⟩ := K.far hab n3 (by omega) h
    refine ⟨s G c * r, ?_, ?_⟩
    · rw [tl_far hac n1', tl_far hab n3, h1, comm' hcb n2]
    · rw [tl_far hbc n2', tl_far hba n3', h2, comm' hca n1]

/-! ### From relations to elements -/

/-- One use of a relation inside a word. -/
def Step (G : SimpleGraph ι) [DecidableRel G.Adj] (u v : List ι) : Prop :=
  ∃ p q i j, u = p ++ (i :: tailWord G i j) ++ q ∧ v = p ++ (j :: tailWord G j i) ++ q

theorem Step.el_eq {u v : List ι} (h : Step G u v) : el G u = el G v := by
  obtain ⟨p, q, i, j, rfl, rfl⟩ := h
  rw [el_append, el_append, rel, ← el_append, ← el_append]

theorem Step.symm {u v : List ι} (h : Step G u v) : Step G v u := by
  obtain ⟨p, q, i, j, h1, h2⟩ := h
  exact ⟨p, q, j, i, h2, h1⟩

theorem Step.ctx {u v : List ι} (h : Step G u v) (p q : List ι) : Step G (p ++ u ++ q) (p ++ v ++ q) := by
  obtain ⟨p', q', i, j, rfl, rfl⟩ := h
  exact ⟨p ++ p', q' ++ q, i, j, by simp only [List.append_assoc], by simp only [List.append_assoc]⟩

open Relation in
theorem steps_of_eq {u v : List ι} (h : el G u = el G v) : ReflTransGen (Step G) u v := by
  have h1 : conGen (posRel G) (FreeMonoid.ofList u) (FreeMonoid.ofList v) := PresentedMonoid.mk_eq_mk_iff.1 h
  have h2 : ∀ a b : FreeMonoid ι, ConGen.Rel (posRel G) a b →
      ReflTransGen (Step G) (FreeMonoid.toList a) (FreeMonoid.toList b) := by
    intro a b h
    induction h with
    | of a b h =>
      obtain ⟨i, j, rfl, rfl⟩ := h
      exact .single ⟨[], [], i, j, by simp, by simp⟩
    | refl a => exact .refl
    | symm _ ih =>
      have : Std.Symm (Step G) := ⟨fun _ _ => Step.symm⟩
      exact ReflTransGen.stdSymm.symm _ _ ih
    | trans _ _ ih1 ih2 => exact ih1.trans ih2
    | @mul a b c d _ _ ih1 ih2 =>
      rw [FreeMonoid.toList_mul, FreeMonoid.toList_mul]
      have e1 : ReflTransGen (Step G) (FreeMonoid.toList a ++ FreeMonoid.toList c) (FreeMonoid.toList b ++ FreeMonoid.toList c) :=
        ih1.lift (· ++ FreeMonoid.toList c) fun _ _ h => by simpa using h.ctx [] (FreeMonoid.toList c)
      have e2 : ReflTransGen (Step G) (FreeMonoid.toList b ++ FreeMonoid.toList c) (FreeMonoid.toList b ++ FreeMonoid.toList d) :=
        ih2.lift (FreeMonoid.toList b ++ ·) fun _ _ h => by simpa using h.ctx (FreeMonoid.toList b) []
      exact e1.trans e2
  exact h2 _ _ h1

theorem key_all (tri : ∀ i j k, G.Adj i j → G.Adj j k → ¬ G.Adj i k) (N : ℕ) : Key G N := by
  induction N with
  | zero => intro i j x y h; omega
  | succ N K =>
    intro i j x y hx h
    obtain ⟨u, rfl⟩ := exists_word G x
    obtain ⟨v, rfl⟩ := exists_word G y
    rw [← el_cons, ← el_cons] at h
    have hs := steps_of_eq h
    have main : ∀ a, Relation.ReflTransGen (Step G) a (j :: v) → ∀ i u, a = i :: u → ln (el G u) < N + 1 →
        ∃ w, el G u = tl G i j * w ∧ el G v = tl G j i * w := by
      intro a ha
      induction ha using Relation.ReflTransGen.head_induction_on with
      | refl =>
        rintro i u e -
        obtain ⟨rfl, rfl⟩ := List.cons.inj e
        exact ⟨el G v, by rw [tl_self, one_mul], by rw [tl_self, one_mul]⟩
      | @head a c hac _ ih =>
        rintro i u rfl hu
        obtain ⟨p, q, k, l, h1, rfl⟩ := hac
        cases p with
        | nil =>
          rw [List.nil_append, List.cons_append] at h1
          obtain ⟨rfl, rfl⟩ := List.cons.inj h1
          have hl : ln (el G (tailWord G l i ++ q)) = ln (el G (tailWord G i l ++ q)) := by
            have := congrArg ln (s_tl (G := G) i l)
            rw [ln_mul, ln_mul, ln_s, ln_s] at this
            rw [el_append, el_append, ln_mul, ln_mul]
            unfold tl at this; omega
          obtain ⟨w, h2, h3⟩ := ih l (tailWord G l i ++ q) (by simp) (by omega)
          rw [el_append] at h2
          have h4 : ln (tl G l i * el G q) ≤ N := by
            have : tl G l i * el G q = el G (tailWord G l i ++ q) := (el_append G _ _).symm
            rw [this]; omega
          obtain ⟨z, h5, h6⟩ := cube tri K i j l (el G q) w h4 h2
          exact ⟨z, by rw [el_append]; exact h5, h3.trans h6⟩
        | cons k' p =>
          rw [List.cons_append, List.cons_append] at h1
          obtain ⟨rfl, rfl⟩ := List.cons.inj h1
          have e : el G (p ++ (k :: tailWord G k l) ++ q) = el G (p ++ (l :: tailWord G l k) ++ q) :=
            Step.el_eq ⟨p, q, k, l, rfl, rfl⟩
          rw [e] at hu ⊢
          exact ih i _ (by simp) hu
    exact main _ hs i u rfl hx

variable (tri : ∀ i j k, G.Adj i j → G.Adj j k → ¬ G.Adj i k)
include tri

/-- **Garside's theorem.** -/
theorem key (i j : ι) (x y : Pos G) (h : s G i * x = s G j * y) : ∃ w, x = tl G i j * w ∧ y = tl G j i * w :=
  key_all tri (ln x + 1) i j x y (by omega) h

theorem cancel_s {i : ι} {x y : Pos G} (h : s G i * x = s G i * y) : x = y := by
  obtain ⟨w, h1, h2⟩ := key tri i i x y h
  rw [h1, h2]

/-- **Left cancellation.** -/
theorem cancel {a x y : Pos G} (h : a * x = a * y) : x = y := by
  obtain ⟨u, rfl⟩ := exists_word G a
  induction u with
  | nil => simpa [el_nil] using h
  | cons i u ih =>
    rw [el_cons, mul_assoc, mul_assoc] at h
    exact ih (cancel_s tri h)

theorem dvd_cancel {a x y : Pos G} (h : a * x ∣ a * y) : x ∣ y := by
  obtain ⟨z, hz⟩ := h
  exact ⟨z, cancel tri (by rw [hz, mul_assoc])⟩

omit tri in
theorem mul_dvd {a x y : Pos G} (h : x ∣ y) : a * x ∣ a * y := by
  obtain ⟨z, rfl⟩ := h
  exact ⟨z, by rw [mul_assoc]⟩

/-- A multiple of two generators is a multiple of their common multiple. -/
theorem pair_dvd {i j : ι} {m : Pos G} (hi : s G i ∣ m) (hj : s G j ∣ m) : s G i * tl G i j ∣ m := by
  obtain ⟨x, rfl⟩ := hi
  obtain ⟨y, hy⟩ := hj
  obtain ⟨w, rfl, _⟩ := key tri i j x y hy
  exact ⟨w, by rw [mul_assoc]⟩

/-- **Least common multiples.** -/
theorem exists_lcm (a b m : Pos G) (ha : a ∣ m) (hb : b ∣ m) :
    ∃ l, a ∣ l ∧ b ∣ l ∧ ∀ m', a ∣ m' → b ∣ m' → l ∣ m' := by
  generalize hN : ln m = N
  induction N using Nat.strong_induction_on generalizing a b m with
  | _ N ih =>
    subst hN
    rcases eq_one_or a with rfl | ⟨i, a', rfl⟩
    · exact ⟨b, one_dvd _, dvd_rfl, fun _ _ h => h⟩
    rcases eq_one_or b with rfl | ⟨j, b', rfl⟩
    · exact ⟨_, dvd_rfl, one_dvd _, fun _ h _ => h⟩
    have e := s_tl (G := G) i j
    obtain ⟨m3, rfl⟩ := pair_dvd tri (dvd_of_mul_right_dvd ha) (dvd_of_mul_right_dvd hb)
    have l1 : ln (s G i * tl G i j * m3) = 1 + ln (tl G i j * m3) := by rw [mul_assoc, ln_mul, ln_s]
    have l2 : ln (s G i * tl G i j * m3) = 1 + ln (tl G j i * m3) := by rw [e, mul_assoc, ln_mul, ln_s]
    have l3 : ln (s G i * tl G i j * m3) = 1 + ln (tl G i j) + ln m3 := by rw [ln_mul, ln_mul, ln_s]
    obtain ⟨_, ⟨p, rfl⟩, ⟨q, hq⟩, hl⟩ := ih (ln (tl G i j * m3)) (by omega) a' (tl G i j) (tl G i j * m3)
      (dvd_cancel tri (a := s G i) (by rw [← mul_assoc]; exact ha)) (dvd_mul_right _ _) rfl
    obtain ⟨_, ⟨p', rfl⟩, ⟨q', hq'⟩, hl'⟩ := ih (ln (tl G j i * m3)) (by omega) b' (tl G j i) (tl G j i * m3)
      (dvd_cancel tri (a := s G j) (by rw [← mul_assoc, ← e]; exact hb)) (dvd_mul_right _ _) rfl
    rw [hq] at hl
    rw [hq'] at hl'
    have low : ∀ m', s G i * a' ∣ s G i * tl G i j * m' → s G j * b' ∣ s G i * tl G i j * m' → q ∣ m' ∧ q' ∣ m' :=
      fun m' h1 h2 => ⟨dvd_cancel tri (hl _ (dvd_cancel tri (a := s G i) (by rw [← mul_assoc]; exact h1)) (dvd_mul_right _ _)),
        dvd_cancel tri (hl' _ (dvd_cancel tri (a := s G j) (by rw [← mul_assoc, ← e]; exact h2)) (dvd_mul_right _ _))⟩
    obtain ⟨hq1, hq2⟩ := low m3 ha hb
    obtain ⟨r, ⟨r1, hr1⟩, ⟨r2, hr2⟩, hr⟩ := ih (ln m3) (by omega) q q' m3 hq1 hq2 rfl
    refine ⟨s G i * tl G i j * r, ⟨p * r1, ?_⟩, ⟨p' * r2, ?_⟩, fun m' h1 h2 => ?_⟩
    · rw [hr1, mul_assoc, ← mul_assoc (tl G i j), ← hq]; simp only [mul_assoc]
    · rw [hr2, e, mul_assoc, ← mul_assoc (tl G j i), ← hq']; simp only [mul_assoc]
    · obtain ⟨m4, rfl⟩ := pair_dvd tri (dvd_of_mul_right_dvd h1) (dvd_of_mul_right_dvd h2)
      obtain ⟨h3, h4⟩ := low m4 h1 h2
      exact mul_dvd (hr m4 h3 h4)

end Pos

end MathlibExt
