import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Set.Finite.List

/-!
# Words of integers and roots of unity

A word `(s₁, ζ₁), …, (sₙ, ζₙ)` of level `N` and weight `w` has positive integers `sᵢ` with the sum `w` and `N`-th
roots of unity `ζᵢ`. The multiple polylogarithm series of a word converges if `(s₁, ζ₁) ≠ (1, 1)`.

* `IsPolylogWord N w`: these words, with roots of unity in a monoid.
* `IsPolylogWord.finite`: over an integral domain there are finitely many for each `N ≥ 1` and `w`.
* `IsPolylogWord.of_weight_one`: the words of weight one are `(1, ζ)` with `ζ ≠ 1`.
* `IsPolylogWord.of_level_one`: at level one they are the words of positive integers with `s₁ ≥ 2`.
* `one_sub_mul_sum`: summation by parts against the powers of `ζ`.
-/

set_option autoImplicit false

variable {M : Type*}

/-- The words of level `N` and weight `w` whose series converges: `(s₁, ζ₁) ≠ (1, 1)`. -/
def IsPolylogWord [Monoid M] (N w : ℕ) (l : List (ℕ × M)) : Prop :=
  (∀ a ∈ l, 1 ≤ a.1 ∧ a.2 ^ N = 1) ∧ (l.map Prod.fst).sum = w ∧ ∀ a ∈ l.head?, a ≠ (1, 1)

/-- The word of weight zero is empty. -/
theorem IsPolylogWord.of_weight_zero [Monoid M] {N : ℕ} {l : List (ℕ × M)} (h : IsPolylogWord N 0 l) : l = [] := by
  rcases l with _ | ⟨a, l⟩
  · rfl
  · have h1 := (h.1 a List.mem_cons_self).1
    have h2 := h.2.1
    rw [List.map_cons, List.sum_cons] at h2
    omega

/-- The words of weight one. -/
theorem IsPolylogWord.of_weight_one [Monoid M] {N : ℕ} {l : List (ℕ × M)} (h : IsPolylogWord N 1 l) :
    ∃ ζ : M, l = [(1, ζ)] ∧ ζ ^ N = 1 ∧ ζ ≠ 1 := by
  obtain ⟨h1, h2, h3⟩ := h
  match l, h1, h2, h3 with
  | [], _, h2, _ => simp at h2
  | [(s, ζ)], h1, h2, h3 =>
    obtain rfl : s = 1 := by simpa using h2
    exact ⟨ζ, rfl, (h1 (1, ζ) (by simp)).2, fun h => h3 (1, ζ) rfl (by rw [h])⟩
  | a :: b :: l, h1, h2, _ =>
    have ha := (h1 a (by simp)).1
    have hb := (h1 b (by simp)).1
    simp only [List.map_cons, List.sum_cons] at h2
    omega

/-- At level `1` a word is a word of positive integers that starts with at least `2`. -/
theorem IsPolylogWord.of_level_one [Monoid M] {w : ℕ} {l : List (ℕ × M)} (h : IsPolylogWord 1 w l) :
    ∃ m : List ℕ, l = m.map (fun s => (s, 1)) ∧ (∀ s ∈ m, 1 ≤ s) ∧ (∀ s ∈ m.head?, 2 ≤ s) ∧ m.sum = w := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨l.map Prod.fst, ?_, fun s hs => ?_, fun s hs => ?_, h2⟩
  · rw [List.map_map]
    refine (List.map_id l).symm.trans (List.map_congr_left fun a ha => ?_)
    exact Prod.ext rfl (by simpa using (h1 a ha).2)
  · obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hs; exact (h1 a ha).1
  · rcases l with _ | ⟨a, l⟩
    · simp at hs
    · obtain rfl : a.1 = s := by simpa using hs
      have ha := h1 a List.mem_cons_self
      have hne := h3 a rfl
      by_contra hlt
      exact hne (Prod.ext (by show a.1 = 1; omega) (by simpa using ha.2))

/-- A word of positive integers of weight `2` that starts with at least `2` is `[2]`. -/
theorem word_weight_two {m : List ℕ} (h1 : ∀ s ∈ m, 1 ≤ s) (h2 : ∀ s ∈ m.head?, 2 ≤ s) (hw : m.sum = 2) :
    m = [2] := by
  rcases m with _ | ⟨a, _ | ⟨b, m⟩⟩
  · simp at hw
  · simp at hw; rw [hw]
  · have ha : 2 ≤ a := h2 a rfl
    have hb := h1 b (by simp)
    simp only [List.sum_cons] at hw; omega

/-- A word of positive integers of weight `3` that starts with at least `2` is `[3]` or `[2, 1]`. -/
theorem word_weight_three {m : List ℕ} (h1 : ∀ s ∈ m, 1 ≤ s) (h2 : ∀ s ∈ m.head?, 2 ≤ s) (hw : m.sum = 3) :
    m = [3] ∨ m = [2, 1] := by
  rcases m with _ | ⟨a, _ | ⟨b, _ | ⟨c, m⟩⟩⟩
  · simp at hw
  · simp at hw; simp [hw]
  · have ha : 2 ≤ a := h2 a rfl
    have hb := h1 b (by simp)
    simp only [List.sum_cons, List.sum_nil] at hw
    right; congr 1; · omega
    · congr 1; omega
  · have ha : 2 ≤ a := h2 a rfl
    have hb := h1 b (by simp)
    have hc := h1 c (by simp)
    simp only [List.sum_cons] at hw; omega

/-- **There are finitely many words** of a given level `N ≥ 1` and weight. -/
theorem IsPolylogWord.finite [CommRing M] [IsDomain M] {N : ℕ} (hN : 1 ≤ N) (w : ℕ) :
    {l : List (ℕ × M) | IsPolylogWord N w l}.Finite := by
  have hroots : {z : M | z ^ N = 1}.Finite := by
    refine (Polynomial.nthRoots N (1 : M)).finite_toSet.subset fun z hz => ?_
    simpa [Polynomial.mem_nthRoots (by omega : 0 < N)] using hz
  set A : Set (ℕ × M) := Set.Iic w ×ˢ {z : M | z ^ N = 1} with hA
  have hAf : A.Finite := (Set.finite_Iic w).prod hroots
  haveI : Finite A := hAf
  refine ((List.finite_length_le A w).image (List.map Subtype.val)).subset ?_
  rintro l ⟨h1, h2, -⟩
  have hle : ∀ a ∈ l, a.1 ≤ w := fun a ha =>
    h2 ▸ List.single_le_sum (fun _ _ => Nat.zero_le _) _ (List.mem_map_of_mem ha)
  have hlen : l.length ≤ w := by
    have := List.length_le_sum_of_one_le (l.map Prod.fst) fun s hs => by
      obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hs; exact (h1 a ha).1
    rwa [List.length_map, h2] at this
  have hmem : ∀ a ∈ l, a ∈ A := fun a ha => ⟨hle a ha, (h1 a ha).2⟩
  exact ⟨l.attach.map fun a => ⟨a.1, hmem a.1 a.2⟩, by simpa using hlen,
    by rw [List.map_map]; exact List.attach_map_subtype_val l⟩

/-- Summation by parts against the powers of `ζ`. -/
theorem one_sub_mul_sum [CommRing M] (ζ : M) (a : ℕ → M) (K : ℕ) :
    (1 - ζ) * ∑ k ∈ Finset.range K, ζ ^ (k + 1) * a k =
      ζ * a 0 - ζ ^ (K + 1) * a K + ∑ k ∈ Finset.range K, ζ ^ (k + 2) * (a (k + 1) - a k) := by
  induction K with
  | zero => simp
  | succ K ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, mul_add, ih]; ring
