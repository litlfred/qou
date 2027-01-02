import QOU.MassTheory.CanonicalNuclearWordComponents

/-!
# The diagram of the canonical closure is coloured from `2A + 1` arcs

`colourable`: in the diagram of the closure of the canonical nuclear word of `A ≥ 1` nucleons, colour
`2A + 1` suitable arcs. Then the rule "at a crossing whose overstrand and one of whose
understrands are coloured, colour the other understrand" colours the whole diagram. This holds for every
choice of the signs of the averaged letters. So the Wirtinger number of the closure is at most
`2A + 1`.

A point of the diagram is a pair: a level `i`, just before letter `i` of the word, and a place `p`. The
arcs are the classes of points joined by the constructors of `Col` other than `seed`, `under_down` and
`under_up`.

**Why.** Three coloured points side by side at one level of a block colour the block, upwards and
downwards. Start with three in the first block. An interface letter joins a block to the next one, and
its overstrand passes from a coloured place to the first place of the next block: at the top of that
block for a positive letter, and at its bottom, around the closure, for a negative one. Two more
points then colour the next block.

-- Ref: [BKVV] R. Blair, A. Kjuchukova, R. Velazquez, P. Villanueva, *Wirtinger systems of
generators of knot groups*, Comm. Anal. Geom. 28 (2020): the Wirtinger number is the bridge number.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NuclearWordWirtinger

open QOU.MassTheory.CanonicalNuclearWordComponents

/-- The points that are coloured from the points `S`, in the closure of the word `w`. In a letter
`(g, true)` the strand at `g` passes over to `g + 1`; in `(g, false)` the strand at `g + 1` passes
over to `g`. -/
inductive Col (w : List (ℕ × Bool)) (S : Finset (ℕ × ℕ)) : ℕ → ℕ → Prop
  | seed {i p : ℕ} : (i, p) ∈ S → Col w S i p
  | down {i p : ℕ} {l : ℕ × Bool} : w[i]? = some l → p ≠ l.1 → p ≠ l.1 + 1 →
      Col w S i p → Col w S (i + 1) p
  | up {i p : ℕ} {l : ℕ × Bool} : w[i]? = some l → p ≠ l.1 → p ≠ l.1 + 1 →
      Col w S (i + 1) p → Col w S i p
  | over_down {i g : ℕ} {b : Bool} : w[i]? = some (g, b) →
      Col w S i (bif b then g else g + 1) → Col w S (i + 1) (bif b then g + 1 else g)
  | over_up {i g : ℕ} {b : Bool} : w[i]? = some (g, b) →
      Col w S (i + 1) (bif b then g + 1 else g) → Col w S i (bif b then g else g + 1)
  | under_down {i g : ℕ} {b : Bool} : w[i]? = some (g, b) →
      Col w S i (bif b then g else g + 1) → Col w S i (bif b then g + 1 else g) →
      Col w S (i + 1) (bif b then g else g + 1)
  | under_up {i g : ℕ} {b : Bool} : w[i]? = some (g, b) →
      Col w S i (bif b then g else g + 1) → Col w S (i + 1) (bif b then g else g + 1) →
      Col w S i (bif b then g + 1 else g)
  | close {p : ℕ} : Col w S w.length p → Col w S 0 p
  | close' {p : ℕ} : Col w S 0 p → Col w S w.length p

variable {w : List (ℕ × Bool)} {S T : Finset (ℕ × ℕ)}

lemma Col.mono (h : S ⊆ T) {i p : ℕ} (c : Col w S i p) : Col w T i p := by
  induction c with
  | seed h' => exact .seed (h h')
  | down a b c _ ih => exact .down a b c ih
  | up a b c _ ih => exact .up a b c ih
  | over_down a _ ih => exact .over_down a ih
  | over_up a _ ih => exact .over_up a ih
  | under_down a _ _ h1 h2 => exact .under_down a h1 h2
  | under_up a _ _ h1 h2 => exact .under_up a h1 h2
  | close _ ih => exact .close ih
  | close' _ ih => exact .close' ih

/-- A strand that no letter touches keeps its colour. -/
lemma straight {p i j : ℕ} (hij : i ≤ j) (hj : j ≤ w.length)
    (h : ∀ x l, i ≤ x → x < j → w[x]? = some l → p ≠ l.1 ∧ p ≠ l.1 + 1) :
    Col w S i p ↔ Col w S j p := by
  induction j, hij using Nat.le_induction with
  | base => rfl
  | succ j hij ih =>
    have e : w[j]? = some w[j] := List.getElem?_eq_getElem (by omega)
    obtain ⟨h1, h2⟩ := h j _ hij (by omega) e
    rw [ih (by omega) fun x l a b => h x l a (by omega)]
    exact ⟨.down e h1 h2, .up e h1 h2⟩

/-- All three places of a block are coloured at the level `i`. -/
def Full (w : List (ℕ × Bool)) (S : Finset (ℕ × ℕ)) (m i : ℕ) : Prop :=
  Col w S i m ∧ Col w S i (m + 1) ∧ Col w S i (m + 2)

/-- One letter of a block. -/
lemma full_step {m i : ℕ} {l : ℕ × Bool} (e : w[i]? = some l) (h : l.1 = m ∨ l.1 = m + 1) :
    Full w S m i ↔ Full w S m (i + 1) := by
  obtain ⟨g, b⟩ := l
  constructor
  · rintro ⟨h0, h1, h2⟩
    rcases h with rfl | rfl <;> cases b
    · exact ⟨.over_down (b := false) e h1, .under_down (b := false) e h1 h0,
        .down e (by simp) (by simp) h2⟩
    · exact ⟨.under_down (b := true) e h0 h1, .over_down (b := true) e h0,
        .down e (by simp) (by simp) h2⟩
    · exact ⟨.down e (by simp) (by simp; omega) h0, .over_down (b := false) e h2,
        .under_down (b := false) e h2 h1⟩
    · exact ⟨.down e (by simp) (by simp; omega) h0, .under_down (b := true) e h1 h2,
        .over_down (b := true) e h1⟩
  · rintro ⟨h0, h1, h2⟩
    rcases h with rfl | rfl <;> cases b
    · have o := Col.over_up (b := false) e h0
      exact ⟨.under_up (b := false) e o h1, o, .up e (by simp) (by simp) h2⟩
    · have o := Col.over_up (b := true) e h1
      exact ⟨o, .under_up (b := true) e o h0, .up e (by simp) (by simp) h2⟩
    · have o := Col.over_up (b := false) e h1
      exact ⟨.up e (by simp) (by simp; omega) h0, .under_up (b := false) e o h2, o⟩
    · have o := Col.over_up (b := true) e h2
      exact ⟨.up e (by simp) (by simp; omega) h0, o, .under_up (b := true) e o h1⟩

/-- A word of `A` blocks of `n` letters on three strands each, with one letter between neighbours. -/
structure Blocks (n A : ℕ) (w : List (ℕ × Bool)) : Prop where
  length : w.length + 1 = (n + 1) * A
  block : ∀ k r l, r < n → w[(n + 1) * k + r]? = some l → l.1 = 3 * k ∨ l.1 = 3 * k + 1
  interface : ∀ k l, w[(n + 1) * k + n]? = some l → l.1 = 3 * k + 2

variable {n A : ℕ}

/-- A letter before block `k` touches no place beyond `3 k`, and one after it none before
`3 k + 2`. -/
lemma Blocks.range (H : Blocks n A w) {x : ℕ} {l : ℕ × Bool} (e : w[x]? = some l) (k : ℕ) :
    (x < (n + 1) * k → l.1 < 3 * k) ∧ (x + 1 < (n + 1) * k → l.1 + 1 < 3 * k) ∧
      ((n + 1) * k + n ≤ x → 3 * k + 2 ≤ l.1) ∧ ((n + 1) * (k + 1) ≤ x → 3 * k + 3 ≤ l.1) := by
  have hr : x % (n + 1) < n + 1 := Nat.mod_lt _ n.succ_pos
  have hx := Nat.div_add_mod x (n + 1)
  set d := x / (n + 1)
  set r := x % (n + 1)
  have key : (r < n ∧ (l.1 = 3 * d ∨ l.1 = 3 * d + 1)) ∨ (r = n ∧ l.1 = 3 * d + 2) := by
    rcases Nat.lt_or_ge r n with h | h
    · exact .inl ⟨h, H.block d r l h (by rw [hx]; exact e)⟩
    · have h' : r = n := by omega
      exact .inr ⟨h', H.interface d l (by rw [show (n + 1) * d + n = x by omega]; exact e)⟩
  have lt : ∀ a b : ℕ, (n + 1) * a < (n + 1) * b + (n + 1) → a ≤ b := fun a b h => by
    by_contra h'
    have := Nat.mul_le_mul_left (n + 1) (show b + 1 ≤ a by omega)
    rw [Nat.mul_add] at this; omega
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := lt (d + 1) k (by rw [Nat.mul_add]; omega)
    omega
  · have h1 := lt (d + 1) k (by rw [Nat.mul_add]; omega)
    rcases key with ⟨_, _⟩ | ⟨h2, _⟩
    · omega
    · rcases Nat.lt_or_ge (d + 1) k with h3 | h3
      · omega
      · have : d + 1 = k := by omega
        subst this; rw [Nat.mul_add] at h; omega
  · have h1 := lt k d (by omega)
    rcases key with ⟨h2, _⟩ | ⟨h2, _⟩
    · rcases Nat.lt_or_ge k d with h3 | h3
      · omega
      · have : d = k := by omega
        rw [this] at hx; omega
    · omega
  · have h1 := lt (k + 1) d (by omega)
    omega

/-- The levels of block `k` are all coloured as soon as one is. -/
lemma Blocks.full (H : Blocks n A w) {k : ℕ} (hk : k < A) {r : ℕ} (hr : r ≤ n)
    (h : Full w S (3 * k) ((n + 1) * k + r)) {r' : ℕ} (hr' : r' ≤ n) :
    Full w S (3 * k) ((n + 1) * k + r') := by
  have hl := H.length
  have := Nat.mul_le_mul_left (n + 1) (show k + 1 ≤ A from hk)
  rw [Nat.mul_add] at this
  have key : ∀ r ≤ n, Full w S (3 * k) ((n + 1) * k) ↔ Full w S (3 * k) ((n + 1) * k + r) := by
    intro r
    induction r with
    | zero => intro _; rfl
    | succ r ih =>
      intro hr
      have e : w[(n + 1) * k + r]? = some w[(n + 1) * k + r] :=
        List.getElem?_eq_getElem (by omega)
      exact (ih (by omega)).trans (full_step e (H.block k r _ (by omega) e))
  exact (key r' hr').1 ((key r hr).2 h)

/-- A coloured block colours its three strands at all levels. -/
lemma Blocks.all (H : Blocks n A w) {k : ℕ} (hk : k < A) (h : Full w S (3 * k) ((n + 1) * k)) :
    ∀ i ≤ w.length, Full w S (3 * k) i := by
  have hl := H.length
  have hkA := Nat.mul_le_mul_left (n + 1) (show k + 1 ≤ A from hk)
  have ek : (n + 1) * (k + 1) = (n + 1) * k + n + 1 := by ring
  have hb : ∀ r ≤ n, Full w S (3 * k) ((n + 1) * k + r) := fun r hr =>
    H.full hk (r := 0) (Nat.zero_le _) h hr
  -- the last two strands reach the top, pass the closure and come up from the bottom
  have h12 : ∀ p, (p = 3 * k + 1 ∨ p = 3 * k + 2) → Col w S ((n + 1) * k) p →
      (∀ i ≤ (n + 1) * k, Col w S i p) ∧
        ∀ i, (n + 1) * (k + 1) ≤ i → i ≤ w.length → Col w S i p := by
    intro p hp h
    have a : ∀ i ≤ (n + 1) * k, Col w S i p := fun i hi =>
      (straight hi (by omega) fun x l _ hx e => by have := (H.range e k).1 hx; omega).2 h
    refine ⟨a, fun i hi hi' => (straight hi' le_rfl fun x l hx _ e => ?_).2
      (.close' (a 0 (Nat.zero_le _)))⟩
    have := (H.range e k).2.2.2 (by omega)
    omega
  have h0 : ∀ i ≤ w.length, i ≤ (n + 1) * k ∨ (n + 1) * k + n ≤ i → Col w S i (3 * k) := by
    have b : ∀ i, (n + 1) * k + n ≤ i → i ≤ w.length → Col w S i (3 * k) := fun i hi hi' =>
      (straight hi hi' fun x l hx _ e => by have := (H.range e k).2.2.1 hx; omega).1
        (hb n le_rfl).1
    intro i hi' hi
    rcases hi with hi | hi
    · rcases Nat.lt_or_ge i ((n + 1) * k) with h3 | h3
      · refine (straight (i := 0) (Nat.zero_le i) hi' fun x l _ hx e => ?_).1
          (.close (b _ (by omega) le_rfl))
        have := (H.range e k).2.1 (by omega)
        omega
      · rw [show i = (n + 1) * k by omega]; exact h.1
    · exact b i hi hi'
  intro i hi
  rcases Nat.lt_or_ge i ((n + 1) * k) with h3 | h3
  · exact ⟨h0 i hi (.inl h3.le), (h12 _ (.inl rfl) h.2.1).1 i h3.le,
      (h12 _ (.inr rfl) h.2.2).1 i h3.le⟩
  · rcases Nat.lt_or_ge i ((n + 1) * (k + 1)) with h4 | h4
    · obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le h3
      exact hb r (by omega)
    · exact ⟨h0 i hi (.inr (by omega)), (h12 _ (.inl rfl) h.2.1).2 i h4 hi,
        (h12 _ (.inr rfl) h.2.2).2 i h4 hi⟩

/-- **`2A + 1` points colour the diagram.** -/
theorem Blocks.colourable (H : Blocks n A w) (hA : 0 < A) :
    ∃ S : Finset (ℕ × ℕ), S.card ≤ 2 * A + 1 ∧ ∀ i ≤ w.length, ∀ p < 3 * A, Col w S i p := by
  have key : ∀ k < A, ∃ S : Finset (ℕ × ℕ), S.card ≤ 2 * (k + 1) + 1 ∧
      ∀ j ≤ k, ∀ i ≤ w.length, Full w S (3 * j) i := by
    intro k
    induction k with
    | zero =>
      intro hk
      refine ⟨{(0, 0), (0, 1), (0, 2)}, Finset.card_le_three, fun j hj => ?_⟩
      obtain rfl : j = 0 := by omega
      exact H.all hk ⟨.seed (by simp), .seed (by simp), .seed (by simp)⟩
    | succ k ih =>
      intro hk
      obtain ⟨S, hc, hS⟩ := ih (by omega)
      have hl := H.length
      have hkA := Nat.mul_le_mul_left (n + 1) (show k + 1 + 1 ≤ A from hk)
      have e1 : (n + 1) * (k + 1) = (n + 1) * k + n + 1 := by ring
      have e2 : (n + 1) * (k + 1 + 1) = (n + 1) * (k + 1) + n + 1 := by ring
      obtain ⟨⟨g, b⟩, e⟩ : ∃ l, w[(n + 1) * k + n]? = some l :=
        ⟨_, List.getElem?_eq_getElem (by omega)⟩
      obtain rfl : g = 3 * k + 2 := H.interface k _ e
      -- the first place of the new block is coloured at a level of that block
      obtain ⟨r, hr, h0⟩ : ∃ r ≤ n, Col w S ((n + 1) * (k + 1) + r) (3 * (k + 1)) := by
        cases b
        · refine ⟨n, le_rfl, ?_⟩
          have h1 : Col w S ((n + 1) * k + n) (3 * (k + 1)) :=
            Col.over_up (b := false) e (hS k le_rfl _ (by omega)).2.2
          have h2 := (straight (i := 0) (Nat.zero_le _) (by omega) fun x l _ hx e => by
            have := (H.range e (k + 1)).2.1 (by omega); change 3 * (k + 1) ≠ _ ∧ _; omega).2 h1
          refine (straight (j := w.length) (by omega) le_rfl fun x l hx _ e => ?_).2 (.close' h2)
          have := (H.range e (k + 1)).2.2.1 hx
          omega
        · refine ⟨0, Nat.zero_le _, ?_⟩
          have h1 := Col.over_down (b := true) e (hS k le_rfl _ (by omega)).2.2
          rwa [← e1] at h1
      let T : Finset (ℕ × ℕ) := S ∪ {((n + 1) * (k + 1) + r, 3 * (k + 1) + 1),
        ((n + 1) * (k + 1) + r, 3 * (k + 1) + 2)}
      have hST : S ⊆ T := Finset.subset_union_left
      refine ⟨T, (Finset.card_union_le _ _).trans ?_, fun j hj => ?_⟩
      · have := Finset.card_le_two (a := ((n + 1) * (k + 1) + r, 3 * (k + 1) + 1))
          (b := ((n + 1) * (k + 1) + r, 3 * (k + 1) + 2))
        omega
      · rcases Nat.lt_or_ge j (k + 1) with h | h
        · intro i hi
          obtain ⟨a1, a2, a3⟩ := hS j (by omega) i hi
          exact ⟨a1.mono hST, a2.mono hST, a3.mono hST⟩
        · obtain rfl : j = k + 1 := by omega
          exact H.all hk (H.full hk hr
            ⟨h0.mono hST, .seed (by simp [T]), .seed (by simp [T])⟩ (Nat.zero_le n))
  obtain ⟨S, hc, hS⟩ := key (A - 1) (by omega)
  refine ⟨S, by omega, fun i hi p hp => ?_⟩
  obtain ⟨h0, h1, h2⟩ := hS (p / 3) (by omega) i hi
  have := Nat.div_add_mod p 3
  have h3 : p % 3 < 3 := Nat.mod_lt _ (by decide)
  interval_cases h : p % 3
  · rwa [show p = 3 * (p / 3) by omega]
  · rwa [show p = 3 * (p / 3) + 1 by omega]
  · rwa [show p = 3 * (p / 3) + 2 by omega]

/-! ### The canonical word -/

lemma length_wordGens (A : ℕ) : (wordGens A).length = 12 * A - 1 := by
  induction A with
  | zero => rfl
  | succ A ih =>
    rw [wordGens, List.length_append, List.length_append, ih, List.length_map]
    split_ifs <;> simp [blockGens] <;> omega

lemma getElem_wordGens (A : ℕ) : ∀ k r g, r < 12 → (wordGens A)[12 * k + r]? = some g →
    (r < 11 → g = 3 * k ∨ g = 3 * k + 1) ∧ (r = 11 → g = 3 * k + 2) := by
  have hb : ∀ A k r g, r < 12 → 12 * A ≤ 12 * k + r →
      (blockGens.map (· + 3 * A))[12 * k + r - 12 * A]? = some g →
      (r < 11 → g = 3 * k ∨ g = 3 * k + 1) ∧ (r = 11 → g = 3 * k + 2) := by
    intro A k r g hr h e
    obtain ⟨h1, h2⟩ := List.getElem?_eq_some_iff.1 e
    have h3 : 12 * k + r - 12 * A < 11 := by simpa [blockGens] using h1
    obtain rfl : k = A := by omega
    rw [List.getElem_map] at h2
    have h4 : blockGens[12 * k + r - 12 * k]'(by simpa using h1) ≤ 1 :=
      blockGens_le _ (List.getElem_mem _)
    omega
  induction A with
  | zero => intro k r g _ h; simp [wordGens] at h
  | succ A ih =>
    intro k r g hr h
    have hl := length_wordGens A
    rw [wordGens] at h
    rcases Nat.eq_zero_or_pos A with rfl | hA
    · exact hb 0 k r g hr (Nat.zero_le _) (by simpa [wordGens] using h)
    · rw [ite_eq_right hA.ne', List.append_assoc] at h
      rcases Nat.lt_or_ge (12 * k + r) (12 * A - 1) with h1 | h1
      · rw [List.getElem?_append_left (by omega)] at h
        exact ih k r g hr h
      · rw [List.getElem?_append_right (by omega), hl] at h
        rcases Nat.lt_or_ge (12 * k + r) (12 * A) with h2 | h2
        · rw [show 12 * k + r - (12 * A - 1) = 0 by omega] at h
          have : 3 * A - 1 = g := by simpa using h
          omega
        · refine hb A k r g hr h2 ?_
          rw [show 12 * k + r - (12 * A - 1) = 12 * k + r - 12 * A + 1 by omega] at h
          simpa using h

/-- **The Wirtinger number of the canonical closure is at most `2A + 1`**: for `A ≥ 1` nucleons and any
signs of the letters, `2A + 1` points colour the diagram of the closure of the canonical nuclear
word. -/
theorem colourable {A : ℕ} (hA : 0 < A) {w : List (ℕ × Bool)} (hw : w.map Prod.fst = wordGens A) :
    ∃ S : Finset (ℕ × ℕ), S.card ≤ 2 * A + 1 ∧ ∀ i ≤ w.length, ∀ p < 3 * A, Col w S i p := by
  have hl : w.length = 12 * A - 1 := by rw [← length_wordGens, ← hw, List.length_map]
  have hg : ∀ x (l : ℕ × Bool), w[x]? = some l → (wordGens A)[x]? = some l.1 := fun x l e => by
    rw [← hw, List.getElem?_map, e]; rfl
  exact Blocks.colourable (n := 11) ⟨by omega,
    fun k r (l : ℕ × Bool) hr e => (getElem_wordGens A k r _ (by omega) (hg _ l e)).1 hr,
    fun k (l : ℕ × Bool) e => (getElem_wordGens A k 11 _ (by omega) (hg _ l e)).2 rfl⟩ hA

end QOU.MassTheory.NuclearWordWirtinger
