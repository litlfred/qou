/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.Torsion
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Data.List.Permutation
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Order.WellFounded
import MathlibExt.FreeLie.Coproduct
import MathlibExt.FreeLie.LyndonWord

/-!
# Ree's theorem: Lie polynomials are the polynomials that vanish on shuffles

Let `R` be a commutative ring and `X` a type.

* `mem_liePolynomials_iff`: if no nonzero element of `R` is killed by a positive integer, then a
  polynomial `p` in the noncommuting variables `X` is a Lie polynomial exactly when its constant
  term is zero and its coefficients vanish on the shuffles of any two nonempty words.
* `isAddTorsionFree_of_ree`: the condition on `R` is necessary as soon as `X` is not empty. If
  `r` is killed by a prime `n`, then `r x ^ n` vanishes on shuffles and is not a Lie polynomial.

So the theorem needs no rational coefficients: it holds over `ℤ`, and over any commutative ring in
which positive integers are not zero divisors.

**The idea.** Order the letters, and the words lexicographically. Let `w` be the smallest word that
occurs in `p`. If `w` is not a Lyndon word, it is the largest shuffle of two nonempty words
(`le_append_of_mem_shuffles`). The coefficients of `p` at all the other shuffles are zero, so a
positive multiple of the coefficient at `w` is zero, which is a contradiction. If `w` is a Lyndon
word, there is a Lie polynomial `w + (larger words)` (`exists_bracket`), and a multiple of it
cancels `w` in `p`. Only finitely many words are involved, so this ends.

Ref: R. Ree, *Lie elements and an algebra associated with shuffles*, Ann. of Math. 68 (1958),
for characteristic zero.
-/

namespace MathlibExt.FreeLie

open MathlibExt.Polylog.Symbol (shuffles)

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R X : Type*} [CommRing R]

/-! ## Brackets of Lyndon words -/

section Order

variable [LinearOrder X]

/-- The span of the rearrangements of `w` that are larger than `w`. -/
def above (R : Type*) [CommRing R] (w : List X) : Submodule R (FreeAlgebra R X) :=
  Submodule.span R (word R '' {t | t.Perm w ∧ w < t})

theorem word_mem_above {w t : List X} (h : t.Perm w) (hlt : w < t) : word R t ∈ above R w :=
  Submodule.subset_span ⟨t, ⟨h, hlt⟩, rfl⟩

theorem append_lt_append_of_lt {u u' : List X} (hl : u'.length = u.length) (h : u < u')
    (v v' : List X) : u ++ v < u' ++ v' := by
  rcases lt_append_or_prefix h with h | ⟨t, rfl⟩
  · exact h v v'
  · rw [List.length_append] at hl
    have : t = [] := List.length_eq_zero_iff.1 (by omega)
    subst this; simp at h

theorem above_mul_word {u v : List X} {x : FreeAlgebra R X} (hx : x ∈ above R u) :
    x * word R v ∈ above R (u ++ v) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨t, ⟨ht, hlt⟩, rfl⟩ := hx
    rw [← word_append]
    exact word_mem_above (ht.append_right v) (append_lt_append_of_lt ht.length_eq hlt _ _)
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c hx

theorem word_mul_above {u v : List X} {x : FreeAlgebra R X} (hx : x ∈ above R v) :
    word R u * x ∈ above R (u ++ v) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨t, ⟨ht, hlt⟩, rfl⟩ := hx
    rw [← word_append]
    exact word_mem_above (ht.append_left u) ((append_lt_append_iff u).2 hlt)
  | zero => rw [mul_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
  | smul c x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ c hx

theorem above_mul_above {u v : List X} {x y : FreeAlgebra R X} (hx : x ∈ above R u)
    (hy : y ∈ above R v) : x * y ∈ above R (u ++ v) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨t, ⟨ht, hlt⟩, rfl⟩ := hx
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨s, ⟨hs, _⟩, rfl⟩ := hy
      rw [← word_append]
      exact word_mem_above (ht.append hs) (append_lt_append_of_lt ht.length_eq hlt _ _)
    | zero => rw [mul_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
    | smul c x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ c hx
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | smul c x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ c hx

/-- Leading words multiply. -/
theorem mul_sub_word_mem {u v : List X} {p q : FreeAlgebra R X} (hp : p - word R u ∈ above R u)
    (hq : q - word R v ∈ above R v) : p * q - word R (u ++ v) ∈ above R (u ++ v) := by
  have e : p * q - word R (u ++ v) = (p - word R u) * (q - word R v) +
      (p - word R u) * word R v + word R u * (q - word R v) := by
    rw [word_append]; noncomm_ring
  rw [e]
  exact add_mem (add_mem (above_mul_above hp hq) (above_mul_word hp)) (word_mul_above hq)

theorem above_le {w w' : List X} (hp : w'.Perm w) (h : w ≤ w') : above R w' ≤ above R w :=
  Submodule.span_mono (Set.image_mono fun _ ht => ⟨ht.1.trans hp, lt_of_le_of_lt h ht.2⟩)

/-- **The bracket of a Lyndon word.** For every Lyndon word `w` there is a Lie polynomial equal to
`w` plus a combination of larger rearrangements of `w`. -/
theorem exists_bracket (R : Type*) [CommRing R] : ∀ w : List X, IsLyndon w →
    ∃ b ∈ liePolynomials R X, b - word R w ∈ above R w
  | [], h => absurd rfl h.1
  | [a], _ => ⟨FreeAlgebra.ι R a, LieSubalgebra.subset_lieSpan ⟨a, rfl⟩, by simp⟩
  | a :: c :: w, h => by
    obtain ⟨u, v, e, hu, hv, hLu, hLv, hlt⟩ := h.exists_factor (by simp)
    have hlen := congrArg List.length e
    rw [List.length_append] at hlen
    have hu' := List.length_pos_iff.2 hu
    have hv' := List.length_pos_iff.2 hv
    have hul : u.length < (a :: c :: w).length := by omega
    have hvl : v.length < (a :: c :: w).length := by omega
    obtain ⟨p, hp, hpu⟩ := exists_bracket R u hLu
    obtain ⟨q, hq, hqv⟩ := exists_bracket R v hLv
    refine ⟨⁅p, q⁆, LieSubalgebra.lie_mem _ hp hq, ?_⟩
    rw [e, Ring.lie_def]
    have h1 := mul_sub_word_mem hpu hqv
    have h2 := above_le List.perm_append_comm hlt.le (mul_sub_word_mem hqv hpu)
    have h3 : word R (v ++ u) ∈ above R (u ++ v) := word_mem_above List.perm_append_comm hlt
    have e' : p * q - q * p - word R (u ++ v) = (p * q - word R (u ++ v)) -
        (q * p - word R (v ++ u)) - word R (v ++ u) := by abel
    rw [e']
    exact sub_mem (sub_mem h1 h2) h3
termination_by w => w.length
decreasing_by
  · exact hul
  · exact hvl

theorem coeff_of_mem_above {w t : List X} {x : FreeAlgebra R X} (hx : x ∈ above R w)
    (h : coeff t x ≠ 0) : t.Perm w ∧ w < t := by
  by_contra hne
  refine h ?_
  clear h
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    exact (coeff_word t s).trans (if_neg fun e => hne (by rw [← e]; exact hs))
  | zero => exact map_zero _
  | add x y _ _ hx hy => rw [map_add, hx, hy, add_zero]
  | smul c x _ hx => rw [map_smul, hx, smul_zero]

/-! ## The smallest word of a primitive polynomial -/

/-- A sum over a list in which only the entry `w` counts is a positive multiple of its value. -/
theorem exists_sum_map_eq_nsmul {ι M : Type*} [AddCommMonoid M] {S : ι → M} {w : ι} {L : List ι}
    (hw : w ∈ L) (h : ∀ t ∈ L, t ≠ w → S t = 0) : ∃ n : ℕ, n ≠ 0 ∧ (L.map S).sum = n • S w := by
  have key : ∀ L : List ι, (∀ t ∈ L, t ≠ w → S t = 0) → ∃ n : ℕ, (L.map S).sum = n • S w := by
    intro L
    induction L with
    | nil => exact fun _ => ⟨0, by simp⟩
    | cons a L ih =>
      intro h
      obtain ⟨n, hn⟩ := ih fun t ht => h t (List.mem_cons_of_mem _ ht)
      by_cases ha : a = w
      · exact ⟨n + 1, by rw [List.map_cons, List.sum_cons, hn, ha, succ_nsmul']⟩
      · exact ⟨n, by rw [List.map_cons, List.sum_cons, hn, h a (by simp) ha, zero_add]⟩
  obtain ⟨L₁, L₂, rfl⟩ := List.append_of_mem hw
  obtain ⟨m, hm⟩ := key L₁ fun t ht => h t (by simp [ht])
  obtain ⟨n, hn⟩ := key L₂ fun t ht => h t (by simp [ht])
  refine ⟨m + (n + 1), by omega, ?_⟩
  rw [List.map_append, List.sum_append, List.map_cons, List.sum_cons, hm, hn, add_nsmul,
    succ_nsmul']

/-- The smallest word at which a function that vanishes on shuffles is not zero is a Lyndon
word. -/
theorem isLyndon_of_min {M : Type*} [AddCommMonoid M] [IsAddTorsionFree M] {S : List X → M}
    (h0 : S [] = 0) (h : ∀ u v : List X, u ≠ [] → v ≠ [] → shuffleSum S u v = 0) {w : List X}
    (hw : S w ≠ 0) (hmin : ∀ t < w, S t = 0) : IsLyndon w := by
  by_contra hL
  have hw0 : w ≠ [] := by rintro rfl; exact hw h0
  obtain ⟨u, v, rfl, hu, hv, hsuf⟩ := exists_factor hw0 hL
  obtain ⟨n, hn, h1⟩ := exists_sum_map_eq_nsmul (S := S) (append_mem_shuffles u v) fun t ht hne =>
    hmin t (lt_of_le_of_ne (le_append_of_mem_shuffles u v hsuf t ht) hne)
  exact hw ((nsmul_eq_zero_iff_right hn).1 (h1.symm.trans (h u v hu hv)))

/-- A primitive polynomial whose words lie in a finite set `U`, closed under passing to larger
rearrangements, is a Lie polynomial. -/
theorem mem_liePolynomials_of_finset [IsAddTorsionFree R] (U : Finset (List X)) :
    (∀ s ∈ U, ∀ t : List X, t.Perm s → s < t → t ∈ U) →
      ∀ p : FreeAlgebra R X, IsPrimitive p → (∀ t, coeff t p ≠ 0 → t ∈ U) →
        p ∈ liePolynomials R X := by
  induction U using Finset.strongInduction with
  | H U ih =>
    intro hU p hp hs
    rcases U.eq_empty_or_nonempty with rfl | hne
    · have : p = 0 := ext_coeff fun w => by
        rw [map_zero]; by_contra h; exact absurd (hs w h) (Finset.notMem_empty w)
      rw [this]; exact zero_mem _
    · set m := U.min' hne with hm
      have hmU : m ∈ U := U.min'_mem hne
      have hmin : ∀ t ∈ U, m ≤ t := fun t ht => U.min'_le t ht
      have hU' : ∀ s ∈ U.erase m, ∀ t : List X, t.Perm s → s < t → t ∈ U.erase m := by
        intro s hs' t hts hlt
        have hsU := Finset.mem_of_mem_erase hs'
        exact Finset.mem_erase.2 ⟨(lt_of_le_of_lt (hmin s hsU) hlt).ne', hU s hsU t hts hlt⟩
      have ih' := ih _ (Finset.erase_ssubset hmU) hU'
      by_cases hc : coeff m p = 0
      · exact ih' p hp fun t ht =>
          Finset.mem_erase.2 ⟨by rintro rfl; exact ht hc, hs t ht⟩
      · obtain ⟨h0, h1⟩ := (isPrimitive_iff p).1 hp
        have hL : IsLyndon m := isLyndon_of_min (S := fun t => coeff t p) h0 h1 hc fun t ht => by
          by_contra h
          exact absurd (hmin t (hs t h)) (not_le.2 ht)
        obtain ⟨b, hb, hbm⟩ := exists_bracket R m hL
        have hbc : ∀ t, coeff t b = coeff t (b - word R m) + if m = t then 1 else 0 := by
          intro t; rw [← coeff_word (R := R) t m, ← map_add, sub_add_cancel]
        have hm0 : coeff m (b - word R m) = 0 := by
          by_contra h
          exact absurd (coeff_of_mem_above hbm h).2 (lt_irrefl _)
        have hq : p - coeff m p • b ∈ liePolynomials R X := by
          refine ih' _ ?_ fun t ht => ?_
          · exact mem_primitives.1 (sub_mem (mem_primitives.2 hp)
              ((primitives R X).smul_mem _ (liePolynomials_le_primitives hb)))
          · rw [map_sub, map_smul, smul_eq_mul] at ht
            have htm : t ≠ m := by
              rintro rfl
              rw [hbc, hm0, if_pos rfl] at ht
              simp at ht
            refine Finset.mem_erase.2 ⟨htm, ?_⟩
            by_cases h2 : coeff t p = 0
            · rw [h2, hbc, if_neg htm.symm, add_zero] at ht
              have h3 : coeff t (b - word R m) ≠ 0 := by rintro h; simp [h] at ht
              obtain ⟨h4, h5⟩ := coeff_of_mem_above hbm h3
              exact hU m hmU t h4 h5
            · exact hs t h2
        have := add_mem hq ((liePolynomials R X).smul_mem (coeff m p) hb)
        rwa [sub_add_cancel] at this

theorem exists_finset_support (p : FreeAlgebra R X) : ∃ U : Finset (List X),
    (∀ s ∈ U, ∀ t : List X, t.Perm s → t ∈ U) ∧ ∀ t, coeff t p ≠ 0 → t ∈ U := by
  induction p using word_induction with
  | hw l =>
    refine ⟨l.permutations.toFinset, fun s hs t hts => ?_, fun t ht => ?_⟩
    · rw [List.mem_toFinset, List.mem_permutations] at *
      exact hts.trans hs
    · rw [List.mem_toFinset, List.mem_permutations]
      rw [coeff_word] at ht
      exact (by_contra fun h => ht (if_neg h) : l = t) ▸ List.Perm.refl _
  | hadd p q hp hq =>
    obtain ⟨U, hU, hp⟩ := hp
    obtain ⟨V, hV, hq⟩ := hq
    refine ⟨U ∪ V, fun s hs t hts => ?_, fun t ht => ?_⟩
    · rcases Finset.mem_union.1 hs with h | h
      · exact Finset.mem_union_left _ (hU s h t hts)
      · exact Finset.mem_union_right _ (hV s h t hts)
    · by_contra h
      rw [Finset.mem_union, not_or] at h
      refine ht ?_
      rw [map_add, by_contra fun h' => h.1 (hp t h'), by_contra fun h' => h.2 (hq t h'), add_zero]
  | hsmul c p hp =>
    obtain ⟨U, hU, hp⟩ := hp
    exact ⟨U, hU, fun t ht => hp t fun h => ht (by rw [map_smul, h, smul_zero])⟩

theorem mem_liePolynomials_of_isPrimitive_of_order [IsAddTorsionFree R] {p : FreeAlgebra R X}
    (hp : IsPrimitive p) : p ∈ liePolynomials R X := by
  obtain ⟨U, hU, hs⟩ := exists_finset_support p
  exact mem_liePolynomials_of_finset U (fun s hs t hts _ => hU s hs t hts) p hp hs

end Order

/-! ## The theorem -/

/-- **Friedrichs' criterion** over a ring without additive torsion, for any set of variables: the
primitive polynomials are the Lie polynomials. -/
theorem isPrimitive_iff_mem_liePolynomials [IsAddTorsionFree R] {p : FreeAlgebra R X} :
    IsPrimitive p ↔ p ∈ liePolynomials R X := by
  letI : LinearOrder X := IsWellOrder.linearOrder WellOrderingRel
  exact ⟨mem_liePolynomials_of_isPrimitive_of_order, fun h => liePolynomials_le_primitives h⟩

-- Ref: [ree1958]
/-- **Ree's theorem** over a ring without additive torsion, for any set of variables: a polynomial
is a Lie polynomial exactly when its constant term is zero and its coefficients vanish on the
shuffles of any two nonempty words. -/
theorem mem_liePolynomials_iff [DecidableEq X] [IsAddTorsionFree R] {p : FreeAlgebra R X} :
    p ∈ liePolynomials R X ↔ coeff [] p = 0 ∧ ∀ u v : List X, u ≠ [] → v ≠ [] →
      shuffleSum (fun t => coeff t p) u v = 0 := by
  rw [← isPrimitive_iff_mem_liePolynomials, isPrimitive_iff]

/-! ## Torsion is the only obstruction -/

open TensorProduct in
/-- If `n` is prime and `n r = 0`, then `r x ^ n` is primitive. -/
theorem isPrimitive_smul_pow {n : ℕ} (hn : n.Prime) {r : R} (hr : n • r = 0) (x : X) :
    IsPrimitive (r • FreeAlgebra.ι R x ^ n) := by
  have hcomm : Commute (FreeAlgebra.ι R x ⊗ₜ[R] (1 : FreeAlgebra R X))
      ((1 : FreeAlgebra R X) ⊗ₜ[R] FreeAlgebra.ι R x) := by
    simp [Commute, SemiconjBy, Algebra.TensorProduct.tmul_mul_tmul]
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by have := hn.pos; omega⟩
  unfold IsPrimitive
  rw [map_smul, map_pow, cop_ι, hcomm.add_pow, Finset.sum_range_succ, Finset.sum_range_succ',
    smul_add, smul_add, Finset.smul_sum, Finset.sum_eq_zero fun k hk => ?_]
  · simp [Algebra.TensorProduct.tmul_pow, smul_tmul', add_comm]
  · have hk' := Finset.mem_range.1 hk
    obtain ⟨c, hc⟩ := hn.dvd_choose_self (Nat.succ_ne_zero k) (by omega)
    rw [hc, ← nsmul_eq_mul', mul_comm (m + 1) c, mul_smul, smul_comm r c, smul_comm r (m + 1),
      ← smul_assoc (m + 1) r, hr, zero_smul, smul_zero]

/-- A Lie polynomial has no term `r x ^ n` with `n ≥ 2`. -/
theorem eq_zero_of_smul_pow_mem {n : ℕ} (hn : 2 ≤ n) {r : R} {x : X}
    (h : r • FreeAlgebra.ι R x ^ n ∈ liePolynomials R X) : r = 0 := by
  let φ : FreeAlgebra R X →ₐ[R] Polynomial R := FreeAlgebra.lift R fun _ => Polynomial.X
  have key : ∀ p ∈ liePolynomials R X, (φ p).coeff n = 0 := by
    intro p hp
    induction hp using LieSubalgebra.lieSpan_induction with
    | mem p hp =>
      obtain ⟨i, rfl⟩ := hp
      simp only [φ, FreeAlgebra.lift_ι_apply]
      exact Polynomial.coeff_X_of_ne_one (by omega)
    | zero => simp
    | add p q _ _ hp hq => rw [map_add, Polynomial.coeff_add, hp, hq, add_zero]
    | smul c p _ hp => rw [map_smul, Polynomial.coeff_smul, hp, smul_zero]
    | lie p q _ _ _ _ => rw [Ring.lie_def, map_sub, map_mul, map_mul, mul_comm, sub_self]; simp
  have := key _ h
  simpa [φ, Polynomial.coeff_X_pow] using this

/-- **Torsion is the only obstruction.** If every polynomial in at least one variable that vanishes
on shuffles is a Lie polynomial, then `R` has no additive torsion. -/
theorem isAddTorsionFree_of_ree [Nonempty X]
    (h : ∀ p : FreeAlgebra R X, IsPrimitive p → p ∈ liePolynomials R X) :
    IsAddTorsionFree R := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have key : ∀ n : ℕ, n ≠ 0 → ∀ r : R, n • r = 0 → r = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn r hr
      by_cases h1 : n = 1
      · subst h1; simpa using hr
      obtain ⟨p, hp, m, rfl⟩ := Nat.exists_prime_and_dvd h1
      have hm : m ≠ 0 := by rintro rfl; simp at hn
      have hlt : m < p * m := by nlinarith [hp.two_le, Nat.pos_of_ne_zero hm]
      refine ih m hlt hm r (eq_zero_of_smul_pow_mem hp.two_le (x := x) (h _ ?_))
      exact isPrimitive_smul_pow hp (by rw [← mul_smul]; exact hr) x
  refine ⟨fun n hn a b _ hab => sub_eq_zero.1 (key n hn (a - b) ?_)⟩
  rw [smul_sub]; exact sub_eq_zero.2 hab

/-- Ree's theorem holds for the ring `R` and a nonempty set of variables exactly when `R` has no
additive torsion. -/
theorem ree_iff_isAddTorsionFree [Nonempty X] :
    (∀ p : FreeAlgebra R X, IsPrimitive p → p ∈ liePolynomials R X) ↔ IsAddTorsionFree R :=
  ⟨isAddTorsionFree_of_ree, fun _ _ => isPrimitive_iff_mem_liePolynomials.1⟩

end MathlibExt.FreeLie
