import Mathlib.Data.List.Basic
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic

/-!
# The components of the canonical nuclear word

The canonical nuclear word of `def:canonical-braid-interface-composition` lives on `3A`
strands: nucleon `k` occupies strands `3k, 3k+1, 3k+2` and is the eleven-letter block whose
generators, read off `atom_braid_word_3A` with the 2026-09-05 alternating confinement core
`(σ₀σ₁⁻¹)³`, are

  `0 1 0 1 0 1 0 0 1 0 0`   (shifted by `3k`),

and consecutive nucleons are joined by the single interface letter on generator `3k+2`.
Proton and neutron blocks carry the same generators and differ only in the crossing signs
and in which two letters are averaged; the interface letter is `σ` (pp), `σ⁻¹` (nn) or the
averaged `pn` letter.

The permutation of a braid word forgets the crossing signs, so it is the same on every
branch obtained by resolving the averaged letters. This file computes it
for every `A` and proves that its orbits, the components of every branch closure, are

  `{0}`,  `{3k+1, 3k+2, 3k+3}` for `0 ≤ k < A-1`,  `{3A-2, 3A-1}`,

that is, exactly `A + 1` of them, indexed by `p ↦ (p + 2) / 3` (`sameOrbit_iff`,
`componentIndex_surjective`), so there are `A + 1` orbits (`orbit_count`), for the signed
word of any flavour sequence (`signedWord_sameOrbit_iff`). Nothing here assumes the count: the word is defined letter by
letter and the orbits are computed from it.

The file also records that the live word is not a chain form (generator `0` occurs in more
than one run, `blockGens_interleaves`), so the chain form of the grouped pre-2026-09-05 word
does not transfer to it, and that each nucleon block uses only generators `3k`, `3k+1`
(`block_support`), which is the shared-strand shape the connected-sum decomposition needs.

Strands are natural numbers and a letter on generator `g` swaps positions `g` and `g+1`;
positions at or beyond `3A` are never touched.
-/

namespace QOU.MassTheory.CanonicalNuclearWordComponents

/-- The adjacent transposition of positions `g` and `g + 1`. -/
def sw (g p : ℕ) : ℕ := if p = g then g + 1 else if p = g + 1 then g else p

/-- Where a strand starting at position `p` ends after the letters `w`, read left to right. -/
def run (w : List ℕ) (p : ℕ) : ℕ := w.foldl (fun p g => sw g p) p

/-- The generators of one nucleon block, live (alternating-core) ordering. -/
def blockGens : List ℕ := [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0]

/-- The generators of the canonical nuclear word on `3A` strands. -/
def wordGens : ℕ → List ℕ
  | 0 => []
  | A + 1 => wordGens A ++ (if A = 0 then [] else [3 * A - 1]) ++ blockGens.map (· + 3 * A)

/-- The kind of a letter: a crossing of fixed sign, or an averaged letter `(σ + σ⁻¹)/2`
(or its colour-weighted form), which a branch resolves to either sign. -/
inductive Kind | pos | neg | avg
  deriving DecidableEq, Repr

/-- Nucleon flavour. -/
inductive Flavour | proton | neutron
  deriving DecidableEq, Repr

/-- The signed block of one nucleon, as `atom_canonical_crossings` lays it down. -/
def block : Flavour → List (ℕ × Kind)
  | .proton => [(0, .pos), (1, .neg), (0, .pos), (1, .neg), (0, .pos), (1, .neg),
                (0, .pos), (0, .avg), (1, .avg), (0, .pos), (0, .pos)]
  | .neutron => [(0, .pos), (1, .neg), (0, .pos), (1, .neg), (0, .pos), (1, .neg),
                 (0, .avg), (0, .avg), (1, .neg), (0, .pos), (0, .pos)]

/-- The interface letter between two consecutive nucleons. -/
def interface : Flavour → Flavour → Kind
  | .proton, .proton => .pos
  | .neutron, .neutron => .neg
  | _, _ => .avg

/-- The signed canonical nuclear word of a flavour sequence (pppnnn order for `(Z, N)`). -/
def signedWord : List Flavour → List (ℕ × Kind)
  | [] => []
  | f :: fs => go f fs 0
where
  go : Flavour → List Flavour → ℕ → List (ℕ × Kind)
    | f, [], k => (block f).map (fun x => (x.1 + 3 * k, x.2))
    | f, f' :: fs, k => (block f).map (fun x => (x.1 + 3 * k, x.2)) ++
        [(3 * k + 2, interface f f')] ++ go f' fs (k + 1)

/-- The pppnnn flavour sequence of `(Z, N)`. -/
def flavours (Z N : ℕ) : List Flavour := List.replicate Z .proton ++ List.replicate N .neutron

lemma block_gens (f : Flavour) : (block f).map Prod.fst = blockGens := by
  cases f <;> rfl

/-! ## Running words -/

lemma run_nil (p : ℕ) : run [] p = p := rfl

lemma run_append (u v : List ℕ) (p : ℕ) : run (u ++ v) p = run v (run u p) := by
  simp [run, List.foldl_append]

lemma run_cons (g : ℕ) (w : List ℕ) (p : ℕ) : run (g :: w) p = run w (sw g p) := rfl

/-- A shifted word acts on shifted positions as the word does. -/
lemma run_map_add (w : List ℕ) (s j : ℕ) : run (w.map (· + s)) (j + s) = run w j + s := by
  induction w generalizing j with
  | nil => rfl
  | cons g w ih =>
    simp only [List.map_cons, run_cons]
    have : sw (g + s) (j + s) = sw g j + s := by
      unfold sw; split_ifs <;> omega
    rw [this, ih]

/-- A word on generators `≤ 1`, shifted by `s`, fixes every position outside `[s, s+2]`. -/
lemma run_map_add_away (w : List ℕ) (hw : ∀ g ∈ w, g ≤ 1) (s p : ℕ)
    (hp : p < s ∨ s + 3 ≤ p) : run (w.map (· + s)) p = p := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    simp only [List.map_cons, run_cons]
    have hg : g ≤ 1 := hw g (by simp)
    have : sw (g + s) p = p := by unfold sw; split_ifs <;> omega
    rw [this, ih (fun g' h' => hw g' (by simp [h']))]

lemma blockGens_le : ∀ g ∈ blockGens, g ≤ 1 := by decide

lemma run_block_lt3 (j : ℕ) (hj : j < 3) :
    run blockGens j = if j = 0 then 0 else if j = 1 then 2 else 1 := by
  interval_cases j <;> decide

/-- The block permutation: strand `s` fixed, strands `s+1` and `s+2` swapped. -/
lemma run_block (s p : ℕ) :
    run (blockGens.map (· + s)) p =
      if p = s + 1 then s + 2 else if p = s + 2 then s + 1 else p := by
  by_cases h : s ≤ p ∧ p < s + 3
  · obtain ⟨j, rfl⟩ : ∃ j, p = j + s := ⟨p - s, by omega⟩
    rw [run_map_add, run_block_lt3 j (by omega)]
    split_ifs <;> omega
  · rw [run_map_add_away blockGens blockGens_le s p (by omega)]
    split_ifs <;> omega

/-! ## The permutation in closed form -/

/-- The closed form of the word's permutation on `3A` strands (`A ≥ 1`). -/
def perm (A p : ℕ) : ℕ :=
  if p = 0 then 0
  else if 3 * A ≤ p then p
  else if p = 3 * A - 2 then 3 * A - 1
  else if p = 3 * A - 1 then 3 * A - 2
  else if (p - 1) % 3 = 0 then p + 2
  else p - 1

lemma perm_ge (A p : ℕ) (h : 3 * A ≤ p) : perm A p = p := by
  unfold perm; split_ifs <;> omega

lemma perm_zero (A : ℕ) : perm A 0 = 0 := by
  unfold perm; rfl

lemma perm_last1 (A : ℕ) (hA : 1 ≤ A) : perm A (3 * A - 2) = 3 * A - 1 := by
  unfold perm; split_ifs <;> omega

lemma perm_last2 (A : ℕ) (hA : 1 ≤ A) : perm A (3 * A - 1) = 3 * A - 2 := by
  unfold perm; split_ifs <;> omega

lemma perm_mid1 (A k : ℕ) (hk : k + 2 ≤ A) : perm A (3 * k + 1) = 3 * k + 3 := by
  unfold perm; split_ifs <;> omega

lemma perm_mid2 (A k : ℕ) (hk : k + 2 ≤ A) : perm A (3 * k + 2) = 3 * k + 1 := by
  unfold perm; split_ifs <;> omega

lemma perm_mid3 (A k : ℕ) (hk : k + 2 ≤ A) : perm A (3 * k + 3) = 3 * k + 2 := by
  unfold perm; split_ifs <;> omega

/-- Every strand below `3A` is `0`, a strand of a middle three-cycle, or a last-pair strand. -/
lemma cover (A p : ℕ) (hA : 1 ≤ A) (hp : p < 3 * A) :
    p = 0 ∨ (∃ k, k + 2 ≤ A ∧ (p = 3 * k + 1 ∨ p = 3 * k + 2 ∨ p = 3 * k + 3)) ∨
      p = 3 * A - 2 ∨ p = 3 * A - 1 := by
  rcases Nat.eq_zero_or_pos p with h | h
  · exact Or.inl h
  · by_cases hl : 3 * A - 2 ≤ p
    · right; right; omega
    · right; left
      refine ⟨(p - 1) / 3, by omega, by omega⟩

lemma sw_fix (g p : ℕ) (h1 : p ≠ g) (h2 : p ≠ g + 1) : sw g p = p := by
  unfold sw; simp [h1, h2]

theorem run_wordGens (A : ℕ) (hA : 1 ≤ A) (p : ℕ) : run (wordGens A) p = perm A p := by
  induction A with
  | zero => omega
  | succ A ih =>
    rcases Nat.eq_zero_or_pos A with rfl | hpos
    · rw [wordGens, if_pos rfl, wordGens, List.nil_append, List.nil_append, run_block]
      unfold perm; split_ifs <;> omega
    · have hA0 : A ≠ 0 := by omega
      have hw : wordGens (A + 1) = wordGens A ++ [3 * A - 1] ++ blockGens.map (· + 3 * A) := by
        rw [wordGens, if_neg hA0]
      rw [hw, run_append, run_append, ih hpos]
      show run (blockGens.map (· + 3 * A)) (sw (3 * A - 1) (perm A p)) = perm (A + 1) p
      by_cases hbig : 3 * A ≤ p
      · rw [perm_ge A p hbig]
        by_cases h0 : p = 3 * A
        · subst h0
          rw [show sw (3 * A - 1) (3 * A) = 3 * A - 1 by unfold sw; split_ifs <;> omega, run_block,
            show 3 * A = 3 * (A - 1) + 3 by omega, perm_mid3 (A + 1) (A - 1) (by omega)]
          split_ifs <;> omega
        · rw [sw_fix _ _ (by omega) (by omega), run_block]
          by_cases h1 : p = 3 * A + 1
          · subst h1; rw [show 3 * A + 1 = 3 * (A + 1) - 2 by omega, perm_last1 _ (by omega)]
            split_ifs <;> omega
          · by_cases h2 : p = 3 * A + 2
            · subst h2; rw [show 3 * A + 2 = 3 * (A + 1) - 1 by omega, perm_last2 _ (by omega)]
              split_ifs <;> omega
            · rw [perm_ge (A + 1) p (by omega)]; split_ifs <;> omega
      · rcases cover A p hpos (by omega) with h | ⟨k, hk, h⟩ | h | h
        · subst h; rw [perm_zero, perm_zero, sw_fix _ _ (by omega) (by omega), run_block]
          split_ifs <;> omega
        · rcases h with rfl | rfl | rfl
          · rw [perm_mid1 A k hk, perm_mid1 (A + 1) k (by omega), sw_fix _ _ (by omega) (by omega),
              run_block]; split_ifs <;> omega
          · rw [perm_mid2 A k hk, perm_mid2 (A + 1) k (by omega), sw_fix _ _ (by omega) (by omega),
              run_block]; split_ifs <;> omega
          · rw [perm_mid3 A k hk, perm_mid3 (A + 1) k (by omega), sw_fix _ _ (by omega) (by omega),
              run_block]; split_ifs <;> omega
        · subst h
          rw [perm_last1 A hpos, show sw (3 * A - 1) (3 * A - 1) = 3 * A by unfold sw; simp; omega,
            run_block, show 3 * A - 2 = 3 * (A - 1) + 1 by omega,
            perm_mid1 (A + 1) (A - 1) (by omega)]
          split_ifs <;> omega
        · subst h
          rw [perm_last2 A hpos, sw_fix _ _ (by omega) (by omega), run_block,
            show 3 * A - 1 = 3 * (A - 1) + 2 by omega, perm_mid2 (A + 1) (A - 1) (by omega)]
          split_ifs <;> omega

/-! ## The components -/

/-- The component index of strand `p`. -/
def componentIndex (p : ℕ) : ℕ := (p + 2) / 3

/-- Two strands lie in the same orbit of the word's permutation. -/
def SameOrbit (A p q : ℕ) : Prop := ∃ n, (run (wordGens A))^[n] p = q

lemma perm_lt (A p : ℕ) (hA : 1 ≤ A) (hp : p < 3 * A) : perm A p < 3 * A := by
  unfold perm; split_ifs <;> omega

lemma componentIndex_perm (A p : ℕ) (hA : 1 ≤ A) (hp : p < 3 * A) :
    componentIndex (perm A p) = componentIndex p := by
  unfold perm componentIndex; split_ifs <;> omega

lemma iterate_invariant (A : ℕ) (hA : 1 ≤ A) (n p : ℕ) (hp : p < 3 * A) :
    (run (wordGens A))^[n] p < 3 * A ∧
      componentIndex ((run (wordGens A))^[n] p) = componentIndex p := by
  induction n generalizing p with
  | zero => exact ⟨hp, rfl⟩
  | succ n ih =>
    rw [Function.iterate_succ_apply, run_wordGens A hA]
    obtain ⟨h1, h2⟩ := ih (perm A p) (perm_lt A p hA hp)
    exact ⟨h1, h2.trans (componentIndex_perm A p hA hp)⟩

/-- Every strand reaches every strand of its component in at most two steps. -/
lemma reach (A p q : ℕ) (hA : 1 ≤ A) (hp : p < 3 * A) (hq : q < 3 * A)
    (h : componentIndex p = componentIndex q) :
    q = p ∨ q = perm A p ∨ q = perm A (perm A p) := by
  unfold componentIndex at h
  rcases cover A p hA hp with rfl | ⟨k, hk, rfl | rfl | rfl⟩ | rfl | rfl
  · left; omega
  · rw [perm_mid1 A k hk, perm_mid3 A k hk]; omega
  · rw [perm_mid2 A k hk, perm_mid1 A k hk]; omega
  · rw [perm_mid3 A k hk, perm_mid2 A k hk]; omega
  · rw [perm_last1 A hA, perm_last2 A hA]; omega
  · rw [perm_last2 A hA, perm_last1 A hA]; omega

/-- **The components.** Two strands of the canonical nuclear word on `3A` strands are joined
in its closure exactly when they have the same index `(p + 2) / 3`. -/
theorem sameOrbit_iff (A p q : ℕ) (hA : 1 ≤ A) (hp : p < 3 * A) (hq : q < 3 * A) :
    SameOrbit A p q ↔ componentIndex p = componentIndex q := by
  constructor
  · rintro ⟨n, rfl⟩
    exact ((iterate_invariant A hA n p hp).2).symm
  · intro h
    rcases reach A p q hA hp hq h with rfl | rfl | rfl
    · exact ⟨0, rfl⟩
    · exact ⟨1, by simp [run_wordGens A hA]⟩
    · exact ⟨2, by simp [run_wordGens A hA]⟩

/-- The component indices of the `3A` strands are exactly `0, 1, …, A`. -/
theorem componentIndex_surjective (A : ℕ) (hA : 1 ≤ A) :
    (∀ p < 3 * A, componentIndex p ≤ A) ∧ (∀ c ≤ A, ∃ p < 3 * A, componentIndex p = c) := by
  refine ⟨fun p hp => by unfold componentIndex; omega, fun c hc => ?_⟩
  rcases Nat.eq_zero_or_pos c with rfl | hc0
  · exact ⟨0, by omega, rfl⟩
  · exact ⟨3 * c - 1, by omega, by unfold componentIndex; omega⟩

/-- **μ = A + 1.** The closure of every branch of the canonical nuclear word has `A + 1`
components: the image of the component index on the `3A` strands is `{0, …, A}`. -/
theorem components_card (A : ℕ) (hA : 1 ≤ A) :
    ((Finset.range (3 * A)).image componentIndex).card = A + 1 := by
  have : (Finset.range (3 * A)).image componentIndex = Finset.range (A + 1) := by
    ext c
    simp only [Finset.mem_image, Finset.mem_range]
    constructor
    · rintro ⟨p, hp, rfl⟩; have := (componentIndex_surjective A hA).1 p hp; omega
    · intro hc; exact (componentIndex_surjective A hA).2 c (by omega)
  rw [this, Finset.card_range]

/-! ## Shape of the word -/

/-- The signed word's generators are `wordGens`, so the components above are those of every
branch of every flavour sequence of length `A`. -/
theorem signedWord_gens (fs : List Flavour) :
    (signedWord fs).map Prod.fst = wordGens fs.length := by
  cases fs with
  | nil => rfl
  | cons f fs =>
    suffices h : ∀ (f : Flavour) (fs : List Flavour) (k : ℕ),
        wordGens k ++ (if k = 0 then [] else [3 * k - 1]) ++
          (signedWord.go f fs k).map Prod.fst = wordGens (k + fs.length + 1) by
      have hw : wordGens 0 = [] := rfl
      simpa [signedWord, hw] using h f fs 0
    intro f fs
    induction fs generalizing f with
    | nil =>
      intro k
      simp only [signedWord.go, List.map_map, List.length_nil, Nat.add_zero, wordGens]
      congr 1
      rw [← block_gens f, List.map_map]; rfl
    | cons f' fs ih =>
      intro k
      have hk := ih f' (k + 1)
      simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, if_false] at hk
      simp only [signedWord.go, List.map_append, List.map_map, List.map_cons, List.map_nil,
        List.length_cons]
      rw [show k + (fs.length + 1) + 1 = k + 1 + fs.length + 1 by omega, ← hk]
      simp only [wordGens, List.append_assoc]
      congr 2
      · rw [← block_gens f, List.map_map]; rfl

/-- Each nucleon block uses only its own first two generators. -/
theorem block_support : ∀ g ∈ blockGens, g = 0 ∨ g = 1 := by decide

/-- The live block interleaves its generators: its first three letters are on generators
`0, 1, 0`, so generator `0` occurs in two separate runs and the block is not a single power
of each generator. -/
theorem blockGens_interleaves : blockGens.take 3 = [0, 1, 0] := rfl

/-! ## Every branch, and the number of orbits -/

/-- **Every branch.** For any flavour sequence of length `A`, two strands lie in the same orbit
of the permutation of its signed word (whatever the resolution of the averaged letters, which
the permutation does not see) exactly when they have the same component index. -/
theorem signedWord_sameOrbit_iff (fs : List Flavour) (hA : 1 ≤ fs.length) (p q : ℕ)
    (hp : p < 3 * fs.length) (hq : q < 3 * fs.length) :
    (∃ n, (run ((signedWord fs).map Prod.fst))^[n] p = q) ↔
      componentIndex p = componentIndex q := by
  rw [signedWord_gens]; exact sameOrbit_iff fs.length p q hA hp hq

/-- Being in the same orbit, as an equivalence relation on the `3A` strands. -/
def orbitSetoid (A : ℕ) (hA : 1 ≤ A) : Setoid (Fin (3 * A)) where
  r p q := SameOrbit A p q
  iseqv := by
    refine ⟨fun p => ?_, fun h => ?_, fun h₁ h₂ => ?_⟩
    · exact (sameOrbit_iff A p p hA p.2 p.2).2 rfl
    · rename_i p q
      exact (sameOrbit_iff A q p hA q.2 p.2).2 ((sameOrbit_iff A p q hA p.2 q.2).1 h).symm
    · rename_i p q r
      exact (sameOrbit_iff A p r hA p.2 r.2).2
        (((sameOrbit_iff A p q hA p.2 q.2).1 h₁).trans ((sameOrbit_iff A q r hA q.2 r.2).1 h₂))

/-- **μ = A + 1, as a count of orbits.** The strand permutation of the canonical nuclear word
on `3A` strands has exactly `A + 1` orbits, so every branch closure has `A + 1` components. -/
theorem orbit_count (A : ℕ) (hA : 1 ≤ A) : Nat.card (Quotient (orbitSetoid A hA)) = A + 1 := by
  let g : Fin (3 * A) → ℕ := fun p => componentIndex p
  have hker : orbitSetoid A hA = Setoid.ker g := by
    ext p q
    exact sameOrbit_iff A p q hA p.2 q.2
  have hrange : Set.range g = ↑(Finset.range (A + 1)) := by
    ext c
    simp only [Set.mem_range, Finset.coe_range, Set.mem_Iio]
    constructor
    · rintro ⟨p, rfl⟩; have := (componentIndex_surjective A hA).1 p p.2; simp only [g]; omega
    · intro hc
      obtain ⟨p, hp, rfl⟩ := (componentIndex_surjective A hA).2 c (by omega)
      exact ⟨⟨p, hp⟩, rfl⟩
  rw [Nat.card_congr (Quotient.congrRight (fun _ _ => by rw [hker]) |>.trans
    (Setoid.quotientKerEquivRange g)), hrange, Nat.card_coe_set_eq, Set.ncard_coe_finset,
    Finset.card_range]

end QOU.MassTheory.CanonicalNuclearWordComponents
