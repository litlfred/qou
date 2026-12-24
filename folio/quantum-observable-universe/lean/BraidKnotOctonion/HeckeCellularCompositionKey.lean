import Mathlib.Combinatorics.Enumerative.Composition

/-!
# A composition from a monotone key

Bean `qou-4lft`, brick 1 of Mathas' Lemma 3.12 (issue #13014). Lemma 3.12 needs the Young
subgroup of the *Garnir composition*: the rows of `λ` with the Garnir belt cut out as one block.
Some of its parts can be empty, so it is awkward to write down as a list of block sizes. It is
easy to write down as a **key**: a weakly increasing function on positions whose level sets are
the blocks. This file turns any such key into a `Composition` whose block index sees exactly the
level sets:

    `(ofKey f).index x = (ofKey f).index y  ↔  f x = f y`   (`index_ofKey_eq_iff`).

The construction cuts `[0, N]` at `0`, at `N`, and at every `b` where the key steps up between
`b - 1` and `b`, and lets Mathlib's `CompositionAsSet.toComposition` read the blocks off the
cuts. Empty blocks never arise, because a cut is placed only where the key changes.

The comparison runs through one general fact about any composition
(`index_eq_iff_of_le`): two positions `x ≤ y` lie in the same block exactly when no partial sum
`sizeUpTo k` falls in `(x, y]`.
-/

namespace QOU.BraidKnot.HeckeCellularCompositionKey

variable {N : ℕ}

/-- Every partial sum `sizeUpTo k`, `k ≤ length`, is a boundary. -/
theorem sizeUpTo_mem_boundaries (c : Composition N) {k : ℕ} (hk : k ≤ c.length) :
    (⟨c.sizeUpTo k, Nat.lt_succ_of_le (c.sizeUpTo_le k)⟩ : Fin (N + 1)) ∈ c.boundaries := by
  simp only [Composition.boundaries, Finset.mem_map, Finset.mem_univ, true_and]
  exact ⟨⟨k, Nat.lt_succ_of_le hk⟩, rfl⟩

/-- Every boundary is a partial sum `sizeUpTo k` with `k ≤ length`. -/
theorem exists_sizeUpTo_of_mem_boundaries (c : Composition N) {b : Fin (N + 1)}
    (hb : b ∈ c.boundaries) : ∃ k ≤ c.length, c.sizeUpTo k = b := by
  simp only [Composition.boundaries, Finset.mem_map, Finset.mem_univ, true_and] at hb
  obtain ⟨k, rfl⟩ := hb
  exact ⟨k, Nat.lt_succ_iff.1 k.2, rfl⟩

/-- **Where a position sits against the partial sums.** Position `x` is in block `k` or later
exactly when the first `k` blocks end at or before `x`. -/
theorem le_index_iff (c : Composition N) (k : ℕ) (x : Fin N) :
    k ≤ (c.index x : ℕ) ↔ c.sizeUpTo k ≤ x := by
  have h1 := c.sizeUpTo_index_le x
  have h2 := c.lt_sizeUpTo_index_succ x
  rw [Fin.val_succ] at h2
  constructor
  · intro hle
    exact (c.monotone_sizeUpTo hle).trans h1
  · intro hs
    by_contra hlt
    have := c.monotone_sizeUpTo (show (c.index x : ℕ) + 1 ≤ k by omega)
    omega

/-- **The block index is monotone.** -/
theorem index_le_index (c : Composition N) {x y : Fin N} (hxy : x ≤ y) :
    c.index x ≤ c.index y := by
  rw [Fin.le_iff_val_le_val]
  refine (le_index_iff c _ y).2 ?_
  exact (c.sizeUpTo_index_le x).trans hxy

/-- **Same block, read off the partial sums.** Positions `x ≤ y` share a block exactly when no
partial sum `sizeUpTo k` lies in `(x, y]`. -/
theorem index_eq_iff_of_le (c : Composition N) {x y : Fin N} (hxy : x ≤ y) :
    c.index x = c.index y ↔
      ∀ k ≤ c.length, ¬ ((x : ℕ) < c.sizeUpTo k ∧ c.sizeUpTo k ≤ y) := by
  have hx1 := c.sizeUpTo_index_le x
  have hy1 := c.sizeUpTo_index_le y
  have hy2 := c.lt_sizeUpTo_index_succ y
  rw [Fin.val_succ] at hy2
  have hxy' : (x : ℕ) ≤ y := hxy
  constructor
  · intro he k _ hk
    rw [he] at hx1
    by_cases hky : k ≤ (c.index y : ℕ)
    · have := c.monotone_sizeUpTo hky
      omega
    · have := c.monotone_sizeUpTo (show (c.index y : ℕ) + 1 ≤ k by omega)
      omega
  · intro hno
    refine le_antisymm (index_le_index c hxy) ?_
    by_contra hlt
    have hlt' : (c.index x : ℕ) < c.index y := by
      rw [not_le, Fin.lt_iff_val_lt_val] at hlt
      exact hlt
    have hx2 := c.lt_sizeUpTo_index_succ x
    rw [Fin.val_succ] at hx2
    have := c.monotone_sizeUpTo (show (c.index x : ℕ) + 1 ≤ c.index y by omega)
    exact hno (c.index y) (le_of_lt (c.index y).2) ⟨by omega, hy1⟩

/-- The key, extended by `0` past the last position, so that it can be read at `b - 1` and `b`
for a boundary candidate `b ∈ [0, N]`. -/
def keyNat (f : Fin N → ℕ) (m : ℕ) : ℕ := if h : m < N then f ⟨m, h⟩ else 0

theorem keyNat_of_lt (f : Fin N → ℕ) {m : ℕ} (h : m < N) : keyNat f m = f ⟨m, h⟩ := dif_pos h

/-- The cuts of a key: `0`, `N`, and every place the key changes. -/
def keyBoundaries (f : Fin N → ℕ) : Finset (Fin (N + 1)) :=
  Finset.univ.filter fun b => (b : ℕ) = 0 ∨ (b : ℕ) = N ∨ keyNat f ((b : ℕ) - 1) ≠ keyNat f b

/-- **The composition whose blocks are the level sets of the key `f`.** -/
def ofKey (f : Fin N → ℕ) : Composition N :=
  (⟨keyBoundaries f, by simp [keyBoundaries], by simp [keyBoundaries]⟩ :
    CompositionAsSet N).toComposition

theorem boundaries_ofKey (f : Fin N → ℕ) : (ofKey f).boundaries = keyBoundaries f :=
  CompositionAsSet.toComposition_boundaries _

/-- **The blocks of `ofKey f` are the level sets of `f`**, for a monotone key. -/
theorem index_ofKey_eq_iff (f : Fin N → ℕ) (hf : Monotone f) (x y : Fin N) :
    (ofKey f).index x = (ofKey f).index y ↔ f x = f y := by
  wlog hxy : x ≤ y generalizing x y
  · rw [eq_comm, this y x (le_of_not_ge hxy), eq_comm]
  rw [index_eq_iff_of_le _ hxy]
  have hxy' : (x : ℕ) ≤ y := hxy
  have hyN := y.2
  constructor
  · intro hno
    have hstep : ∀ b : ℕ, (x : ℕ) < b → b ≤ y → keyNat f (b - 1) = keyNat f b := by
      intro b hb1 hb2
      by_contra hne
      have hmem : (⟨b, by omega⟩ : Fin (N + 1)) ∈ (ofKey f).boundaries := by
        rw [boundaries_ofKey]
        simp only [keyBoundaries, Finset.mem_filter, Finset.mem_univ, true_and]
        exact Or.inr (Or.inr hne)
      obtain ⟨k, hk, hkb⟩ := exists_sizeUpTo_of_mem_boundaries _ hmem
      exact hno k hk ⟨by rw [hkb]; exact hb1, by rw [hkb]; exact hb2⟩
    have key : ∀ d, (x : ℕ) + d ≤ y → keyNat f x = keyNat f (x + d) := by
      intro d
      induction d with
      | zero => intro _; rfl
      | succ d ih =>
          intro hd
          have hs := hstep (x + d + 1) (by omega) hd
          rw [Nat.add_sub_cancel] at hs
          rw [ih (by omega), hs, Nat.add_assoc]
    have := key ((y : ℕ) - x) (by omega)
    rw [Nat.add_sub_cancel' hxy', keyNat_of_lt f x.2, keyNat_of_lt f y.2] at this
    exact this
  · intro hfe k hk hin
    obtain ⟨h1, h2⟩ := hin
    have hmem := sizeUpTo_mem_boundaries (ofKey f) hk
    rw [boundaries_ofKey] at hmem
    simp only [keyBoundaries, Finset.mem_filter, Finset.mem_univ, true_and] at hmem
    set s := (ofKey f).sizeUpTo k with hs
    rcases hmem with h0 | hN | hne
    · omega
    · omega
    · have hs1 : s - 1 < N := by omega
      have hs2 : s < N := by omega
      rw [keyNat_of_lt f hs1, keyNat_of_lt f hs2] at hne
      have m1 := hf (show x ≤ (⟨s - 1, hs1⟩ : Fin N) from
        Fin.le_iff_val_le_val.2 (by simp only; omega))
      have m2 := hf (show (⟨s - 1, hs1⟩ : Fin N) ≤ ⟨s, hs2⟩ from
        Fin.le_iff_val_le_val.2 (by simp only; omega))
      have m3 := hf (show (⟨s, hs2⟩ : Fin N) ≤ y from
        Fin.le_iff_val_le_val.2 (by simp only; omega))
      omega

end QOU.BraidKnot.HeckeCellularCompositionKey
