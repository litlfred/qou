/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.FreeLie.ReeTheorem

/-!
# Lie series and shuffles

A series in the noncommuting variables `X` over `R` is a function `S` from words to `R`. It is a
**Lie series** if on every finite set of words it agrees with a Lie polynomial, that is, if it is
in the closure of the Lie polynomials.

* `isLieSeries_iff`: **Ree's theorem for series.** If `R` has no additive torsion, `S` is a Lie
  series exactly when `S ∅ = 0` and `S` vanishes on the shuffles of any two nonempty words.
* `isLieSeries_iff_homogeneous`: for finitely many variables, `S` is a Lie series exactly when each
  homogeneous component is a Lie polynomial. This is the usual definition.
* `coeff_mul`, `shuffleSum_coeff_pow`: the coefficients of a product, and the values of the powers
  of a primitive polynomial at the shuffles of two words.
-/

namespace MathlibExt.FreeLie

open MathlibExt.Polylog.Symbol (shuffles)

variable {R X : Type*} [CommRing R]

/-- `S` agrees with a Lie polynomial on every finite set of words. -/
def IsLieSeries (S : List X → R) : Prop :=
  ∀ U : Finset (List X), ∃ p ∈ liePolynomials R X, ∀ w ∈ U, coeff w p = S w

/-- The polynomial with the terms of `S` at the words of `W`. -/
noncomputable def part (S : List X → R) (W : Finset (List X)) : FreeAlgebra R X :=
  ∑ w ∈ W, S w • word R w

theorem coeff_part [DecidableEq X] (S : List X → R) (W : Finset (List X)) (t : List X) :
    coeff t (part S W) = if t ∈ W then S t else 0 := by
  rw [part, map_sum]
  simp only [map_smul, coeff_word, smul_eq_mul, mul_ite, mul_one, mul_zero]
  exact Finset.sum_ite_eq' W t S

theorem perm_of_mem_shuffles : ∀ {u v t : List X}, t ∈ shuffles u v → t.Perm (u ++ v)
  | [], v, t, h => by simp only [shuffles, List.mem_singleton] at h; subst h; exact .refl _
  | a :: u, [], t, h => by simp only [shuffles, List.mem_singleton] at h; subst h; simp
  | a :: u, b :: v, t, h => by
    rcases mem_shuffles_cons h with ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · exact (perm_of_mem_shuffles hs).cons a
    · exact ((perm_of_mem_shuffles hs).cons b).trans List.perm_middle.symm

/-- If `S` vanishes on shuffles, its part at a set of words closed under rearrangement is a Lie
polynomial. -/
theorem part_mem_liePolynomials [DecidableEq X] [IsAddTorsionFree R] {S : List X → R}
    (h0 : S [] = 0) (h : ∀ u v : List X, u ≠ [] → v ≠ [] → shuffleSum S u v = 0)
    (W : Finset (List X)) (hW : ∀ s ∈ W, ∀ t : List X, t.Perm s → t ∈ W) : part S W ∈ liePolynomials R X := by
  refine mem_liePolynomials_iff.2 ⟨by rw [coeff_part, h0, ite_self], fun u v hu hv => ?_⟩
  simp only [coeff_part]
  by_cases hm : u ++ v ∈ W
  · rw [← h u v hu hv, shuffleSum, shuffleSum]
    exact congrArg List.sum (List.map_congr_left fun t ht =>
      if_pos (hW _ hm t (perm_of_mem_shuffles ht)))
  · refine Eq.trans ?_ (shuffleSum_zero (M := R) u v)
    exact congrArg List.sum (List.map_congr_left fun t ht =>
      if_neg fun h' => hm (hW t h' _ (perm_of_mem_shuffles ht).symm))

/-- **Ree's theorem for series.** -/
theorem isLieSeries_iff [DecidableEq X] [IsAddTorsionFree R] {S : List X → R} : IsLieSeries S ↔
    S [] = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] → shuffleSum S u v = 0 := by
  constructor
  · intro h
    refine ⟨?_, fun u v hu hv => ?_⟩
    · obtain ⟨p, hp, hS⟩ := h {[]}
      rw [← hS [] (Finset.mem_singleton_self _)]
      exact (mem_liePolynomials_iff.1 hp).1
    · obtain ⟨p, hp, hS⟩ := h (shuffles u v).toFinset
      rw [← (mem_liePolynomials_iff.1 hp).2 u v hu hv, shuffleSum, shuffleSum]
      exact congrArg List.sum (List.map_congr_left fun t ht => (hS t (List.mem_toFinset.2 ht)).symm)
  · rintro ⟨h0, h⟩ U
    let W : Finset (List X) := U.biUnion fun w => w.permutations.toFinset
    have hmem : ∀ t, t ∈ W ↔ ∃ w ∈ U, t.Perm w := fun t => by
      simp only [W, Finset.mem_biUnion, List.mem_toFinset, List.mem_permutations]
    refine ⟨part S W, part_mem_liePolynomials h0 h W fun s hs t ht => ?_, fun w hw => ?_⟩
    · obtain ⟨w, hw, hsw⟩ := (hmem s).1 hs
      exact (hmem t).2 ⟨w, hw, ht.trans hsw⟩
    · rw [coeff_part, if_pos ((hmem w).2 ⟨w, hw, .refl _⟩)]

/-- The words of length `n` in finitely many letters. -/
def wordsOfLength (X : Type*) [Fintype X] [DecidableEq X] (n : ℕ) : Finset (List X) :=
  (Finset.univ : Finset (Fin n → X)).image List.ofFn

theorem mem_wordsOfLength [Fintype X] [DecidableEq X] {n : ℕ} {w : List X} :
    w ∈ wordsOfLength X n ↔ w.length = n := by
  simp only [wordsOfLength, Finset.mem_image, Finset.mem_univ, true_and]
  constructor
  · rintro ⟨f, rfl⟩; exact List.length_ofFn
  · rintro rfl; exact ⟨w.get, List.ofFn_get w⟩

/-- For finitely many variables, a series is a Lie series exactly when each of its homogeneous
components is a Lie polynomial. -/
theorem isLieSeries_iff_homogeneous [Fintype X] [DecidableEq X] [IsAddTorsionFree R]
    {S : List X → R} :
    IsLieSeries S ↔ ∀ n, part S (wordsOfLength X n) ∈ liePolynomials R X := by
  constructor
  · intro h n
    obtain ⟨h0, h⟩ := isLieSeries_iff.1 h
    refine part_mem_liePolynomials h0 h _ fun s hs t ht => ?_
    rw [mem_wordsOfLength] at hs ⊢
    exact ht.length_eq.trans hs
  · intro h U
    refine ⟨∑ n ∈ U.image List.length, part S (wordsOfLength X n),
      sum_mem fun n _ => h n, fun w hw => ?_⟩
    simp only [map_sum, coeff_part, mem_wordsOfLength]
    rw [Finset.sum_ite_eq, if_pos (Finset.mem_image_of_mem _ hw)]

-- Ref: [ree1958]
/-- **Ree's theorem, and exactly where it holds.** Let `X` be nonempty.
(1) If `R` has no additive torsion, the Lie series are the series with `S ∅ = 0` that vanish on the
shuffles of two nonempty words, and the same holds for polynomials.
(2) If `R` has additive torsion, some polynomial with zero constant term vanishes on the shuffles
of two nonempty words and is not a Lie polynomial. -/
theorem ree_theorem (R X : Type*) [CommRing R] [Nonempty X] [DecidableEq X] :
    (IsAddTorsionFree R →
      (∀ S : List X → R, IsLieSeries S ↔
        S [] = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] → shuffleSum S u v = 0) ∧
      ∀ p : FreeAlgebra R X, p ∈ liePolynomials R X ↔
        coeff [] p = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] →
          shuffleSum (fun t => coeff t p) u v = 0) ∧
    (¬ IsAddTorsionFree R → ∃ p : FreeAlgebra R X, p ∉ liePolynomials R X ∧
      coeff [] p = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] →
        shuffleSum (fun t => coeff t p) u v = 0) := by
  refine ⟨fun _ => ⟨fun _ => isLieSeries_iff, fun _ => mem_liePolynomials_iff⟩, fun h => ?_⟩
  by_contra hne
  refine h (isAddTorsionFree_of_ree (X := X) fun p hp => ?_)
  by_contra hp'
  exact hne ⟨p, hp', (isPrimitive_iff p).1 hp⟩

/-! ## Products -/

/-- The coefficient of a product, one letter at a time. -/
theorem coeff_cons_mul_eq [DecidableEq X] (a : X) (w : List X) (p q : FreeAlgebra R X) :
    ∃ p' : FreeAlgebra R X, (∀ t, coeff t p' = coeff (a :: t) p) ∧
      coeff (a :: w) (p * q) = coeff [] p * coeff (a :: w) q + coeff w (p' * q) := by
  induction p using word_induction with
  | hw l =>
    cases l with
    | nil => exact ⟨0, fun t => by simp [coeff_word, -word_nil], by simp [coeff_one]⟩
    | cons b l =>
      by_cases h : b = a
      · subst h
        refine ⟨word R l, fun t => by rw [word_cons, coeff_cons_mul, if_pos rfl], ?_⟩
        rw [word_cons, mul_assoc, coeff_cons_mul, if_pos rfl, coeff_nil_mul, zero_mul, zero_add]
      · refine ⟨0, fun t => by rw [word_cons, coeff_cons_mul, if_neg h, map_zero], ?_⟩
        rw [word_cons, mul_assoc, coeff_cons_mul, if_neg h, coeff_nil_mul]
        simp
  | hadd x y hx hy =>
    obtain ⟨x', hx', hx⟩ := hx
    obtain ⟨y', hy', hy⟩ := hy
    refine ⟨x' + y', fun t => by rw [map_add, map_add, hx', hy'], ?_⟩
    rw [add_mul, map_add, hx, hy, map_add (coeff []), add_mul, add_mul, map_add]; ring
  | hsmul c x hx =>
    obtain ⟨x', hx', hx⟩ := hx
    refine ⟨c • x', fun t => by rw [map_smul, map_smul, hx'], ?_⟩
    simp only [smul_mul_assoc, map_smul, hx, smul_eq_mul]; ring

theorem coeff_nil_mul_eq [DecidableEq X] (p q : FreeAlgebra R X) :
    coeff [] (p * q) = coeff [] p * coeff [] q := by
  induction p using word_induction with
  | hw l =>
    cases l with
    | nil => simp [coeff_one]
    | cons b l => rw [word_cons, mul_assoc, coeff_nil_mul, coeff_nil_mul, zero_mul]
  | hadd x y hx hy => rw [add_mul, map_add, hx, hy, map_add, add_mul]
  | hsmul c x hx => rw [smul_mul_assoc, map_smul, hx, map_smul, smul_eq_mul, smul_eq_mul, mul_assoc]

/-- The coefficient of a word in a product is a sum over the ways to cut the word in two. -/
theorem coeff_mul [DecidableEq X] (w : List X) : ∀ p q : FreeAlgebra R X, coeff w (p * q) =
    ∑ i ∈ Finset.range (w.length + 1), coeff (w.take i) p * coeff (w.drop i) q := by
  induction w with
  | nil => intro p q; simp [coeff_nil_mul_eq]
  | cons a w ih =>
    intro p q
    obtain ⟨p', hp', h⟩ := coeff_cons_mul_eq a w p q
    rw [h, ih, List.length_cons, Finset.sum_range_succ' _ (w.length + 1), add_comm]
    simp [hp']

open TensorProduct in
/-- The values of the powers of a primitive polynomial on shuffles. -/
theorem shuffleSum_coeff_pow [DecidableEq X] {p : FreeAlgebra R X}
    (hp : IsPrimitive p) (k : ℕ) (u v : List X) :
    shuffleSum (fun t => coeff t (p ^ k)) u v =
      ∑ i ∈ Finset.range (k + 1), k.choose i • (coeff u (p ^ i) * coeff v (p ^ (k - i))) := by
  have hcomm : Commute (p ⊗ₜ[R] (1 : FreeAlgebra R X)) ((1 : FreeAlgebra R X) ⊗ₜ[R] p) := by
    simp [Commute, SemiconjBy, Algebra.TensorProduct.tmul_mul_tmul]
  rw [← pair_cop, map_pow, hp, hcomm.add_pow, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← nsmul_eq_mul', map_nsmul]
  simp [Algebra.TensorProduct.tmul_pow]

end MathlibExt.FreeLie
