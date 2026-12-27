import HeckeTemperleyLieb.MarkovTraceUnique
import HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
# The cluster terms of the Markov trace are not the trace on a central idempotent

`H = Hecke K q qi n` is the Iwahori–Hecke algebra on `n + 1` strands over an ordered commutative
ring `K`, with `q · qi = 1`. `tr` is the Markov trace with parameter `z = q³ / (1 + q²)`.

To every set `T` of nucleons, `T ⊆ {1, …, A}`, let a pure braid word `b T` be given, for instance
the sub-braid on the strands of `T`. The cluster terms are the Möbius expansion of the traces,

  `W_m = ∑_{|S| = m} ∑_{∅ ≠ T ⊆ S} (-1)^{|S| - |T|} tr (b T)`.

`clusterTerm_ne_tr_mul_idempotent`: if every word has at most `L` letters and
`1 ≤ q`, `2 ^ (A + L + 1) · (q - 1) < 1`, then for `1 ≤ m ≤ A`, except when `m = A` is odd,

  `W_m ≠ tr (w · ε)`

for every pure braid word `w` with at most `L` letters and every central idempotent `ε` of every
`Hecke K q qi n`.

## Why

At `q = 1` a pure braid is the identity, so every trace is `1`, and `W_m` is `(-1)^{m+1}` times the
number of `m`-element sets. That is negative for even `m`, and at least `2` for odd `m < A`. On the
other side `tr ε` lies between `0` and `1`. Both sides move by little when `q` is near `1`.

The Hecke algebra acts on functions of `n + 1` colours from `{0, 1}`; `ent x c c'` are the entries
of that action, and `tr x` is an average of the diagonal entries with positive weights
(`tr_eq_sum`). The two estimates are:

* `dev_le`: the entries of a word of length `L` differ from those of its permutation by at most
  `(1 + (q - qi)) ^ L - 1`, summed over a row;
* `ent_idem_symm`: the entries of a central idempotent are symmetric, so its diagonal entries are
  sums of squares, lie in `[0, 1]`, and bound all other entries.

LaTeX label: `prop:cluster-term-not-level-term`.
-/

namespace HeckeTemperleyLieb.ClusterTermNotLevelTerm

open scoped BigOperators
open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset GeneralNOcneanuMarkovTraceTower

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-! ## 1. Braid words -/

/-- The image of one letter: `σ_i` for `(i, true)`, `σ_i⁻¹` for `(i, false)`. -/
def letter (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (l : Fin n × Bool) : Hecke K q qi n :=
  if l.2 then Hecke.σ K q qi n l.1 else Hecke.σInv K q qi n l.1

/-- The image of a braid word in the Hecke algebra. -/
def word (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (w : List (Fin n × Bool)) : Hecke K q qi n :=
  (w.map (letter K q qi n)).prod

/-- The permutation of the strands made by a braid word. -/
def strandPerm (w : List (Fin n × Bool)) : Equiv.Perm (Fin (n + 1)) :=
  (w.map fun l => Equiv.swap l.1.castSucc l.1.succ).prod

/-- A braid word is pure when every strand ends where it began. -/
def IsPure (w : List (Fin n × Bool)) : Prop := strandPerm w = 1

/-! ## 2. The entries of the two-colour action -/

/-- The entry `(c, c')` of the action of `x` on two-colour configurations. -/
noncomputable def ent (hqi : q * qi = 1) (x : Hecke K q qi n) (c c' : ColorConfig n 2) : K :=
  jimboHeckeHom K hqi 2 n x c c'

variable (hqi : q * qi = 1)

theorem ent_mul (x y : Hecke K q qi n) (c c' : ColorConfig n 2) :
    ent hqi (x * y) c c' = ∑ u, ent hqi x c u * ent hqi y u c' := by
  unfold ent; rw [map_mul]; rfl

theorem ent_add (x y : Hecke K q qi n) (c c' : ColorConfig n 2) :
    ent hqi (x + y) c c' = ent hqi x c c' + ent hqi y c c' := by
  unfold ent; rw [map_add]; rfl

theorem ent_sub (x y : Hecke K q qi n) (c c' : ColorConfig n 2) :
    ent hqi (x - y) c c' = ent hqi x c c' - ent hqi y c c' := by
  unfold ent; rw [map_sub]; rfl

theorem ent_smul (r : K) (x : Hecke K q qi n) (c c' : ColorConfig n 2) :
    ent hqi (r • x) c c' = r * ent hqi x c c' := by
  unfold ent; rw [map_smul]; rfl

theorem ent_one (c c' : ColorConfig n 2) :
    ent hqi (1 : Hecke K q qi n) c c' = if c' = c then 1 else 0 := by
  have h : ent hqi (1 : Hecke K q qi n) c c' = if c = c' then 1 else 0 := by
    unfold ent; rw [map_one]; rfl
  rw [h]; exact if_congr eq_comm rfl rfl

theorem ent_zero (c c' : ColorConfig n 2) : ent hqi (0 : Hecke K q qi n) c c' = 0 := by
  unfold ent; rw [map_zero]; rfl

/-- The configuration with the colours of strands `k` and `k + 1` exchanged. -/
def swapAt (k : Fin n) (c : ColorConfig n 2) : ColorConfig n 2 :=
  c ∘ Equiv.swap k.castSucc k.succ

theorem swapAt_swapAt (k : Fin n) (c : ColorConfig n 2) : swapAt k (swapAt k c) = c := by
  funext m; simp [swapAt]

theorem swapAt_of_eq (k : Fin n) (c : ColorConfig n 2) (h : c k.castSucc = c k.succ) :
    swapAt k c = c := by
  funext m
  by_cases h1 : m = k.castSucc
  · subst h1; simp [swapAt, h]
  by_cases h2 : m = k.succ
  · subst h2; simp [swapAt, h]
  simp [swapAt, Equiv.swap_apply_of_ne_of_ne h1 h2]

theorem swapAt_ne (k : Fin n) (c : ColorConfig n 2) (h : c k.castSucc ≠ c k.succ) :
    swapAt k c ≠ c := fun e => h (by simpa [swapAt] using (congrFun e k.succ))

/-- The diagonal coefficient of `σ_k` after the exchange of colours is split off. -/
def excess (q qi : K) (k : Fin n) (c : ColorConfig n 2) : K :=
  if c k.castSucc = c k.succ then q - 1 else if c k.castSucc < c k.succ then q - qi else 0

theorem ent_σ (k : Fin n) (c u : ColorConfig n 2) :
    ent hqi (Hecke.σ K q qi n k) c u =
      (if u = c then excess q qi k c else 0) + (if u = swapAt k c then 1 else 0) := by
  have h0 : ent hqi (Hecke.σ K q qi n k) c u = jimboGen K q qi 2 n k c u := by
    unfold ent; rw [jimboHeckeHom_σ]
  rw [h0]
  by_cases h : AgreeOffPair k c u
  · have h1 : jimboGen K q qi 2 n k c u =
        if (u k.castSucc, u k.succ) = (c k.castSucc, c k.succ)
          then jimboDiag q qi (c k.castSucc) (c k.succ)
          else if (u k.castSucc, u k.succ) = (c k.castSucc, c k.succ).swap then 1 else 0 :=
      if_pos h
    rw [h1]
    have hu : u = c ↔ (u k.castSucc, u k.succ) = (c k.castSucc, c k.succ) := by
      constructor
      · rintro rfl; rfl
      · intro e
        rw [← eq_updatePair_of_agreeOffPair k h, e]
        exact eq_updatePair_of_agreeOffPair k (fun _ _ _ => rfl)
    have hs : u = swapAt k c ↔ (u k.castSucc, u k.succ) = (c k.castSucc, c k.succ).swap := by
      constructor
      · rintro rfl; simp [swapAt]
      · intro e
        have hsw : AgreeOffPair k c (swapAt k c) := fun m h1 h2 => by
          simp [swapAt, Equiv.swap_apply_of_ne_of_ne h1 h2]
        rw [← eq_updatePair_of_agreeOffPair k h, e, ← eq_updatePair_of_agreeOffPair k hsw]
        simp [swapAt]
    rw [← if_congr hu rfl rfl, ← if_congr hs rfl rfl]
    by_cases hc : c k.castSucc = c k.succ
    · rw [swapAt_of_eq k c hc]
      by_cases huc : u = c
      · simp [huc, excess, hc, jimboDiag]
      · simp [huc]
    · by_cases huc : u = c
      · have := swapAt_ne k c hc
        simp [huc, excess, hc, jimboDiag, this.symm]
      · simp [huc]
  · have h1 : jimboGen K q qi 2 n k c u = 0 := if_neg h
    rw [h1]
    have h2 : u ≠ c := by rintro rfl; exact h (fun _ _ _ => rfl)
    have h3 : u ≠ swapAt k c := by
      rintro rfl
      exact h (fun m h1 h2 => by simp [swapAt, Equiv.swap_apply_of_ne_of_ne h1 h2])
    simp [h2, h3]

/-- The coefficient by which a letter differs from the exchange of two colours. -/
def coeff (q qi : K) (l : Fin n × Bool) (c : ColorConfig n 2) : K :=
  if l.2 then excess q qi l.1 c else excess q qi l.1 c - (q - qi)

/-- **One letter.** A letter exchanges two colours, up to a multiple of the identity. -/
theorem ent_letter_mul (l : Fin n × Bool) (x : Hecke K q qi n) (c c' : ColorConfig n 2) :
    ent hqi (letter K q qi n l * x) c c' =
      coeff q qi l c * ent hqi x c c' + ent hqi x (swapAt l.1 c) c' := by
  have hσ : ent hqi (Hecke.σ K q qi n l.1 * x) c c' =
      excess q qi l.1 c * ent hqi x c c' + ent hqi x (swapAt l.1 c) c' := by
    rw [ent_mul]
    simp only [ent_σ, add_mul, Finset.sum_add_distrib, ite_mul, zero_mul, one_mul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
  obtain ⟨k, b⟩ := l
  cases b
  · have : letter K q qi n (k, false) * x = Hecke.σ K q qi n k * x - (q - qi) • x := by
      simp [letter, Hecke.σInv, sub_mul]
    rw [this, ent_sub, ent_smul, hσ]
    simp only [coeff]; simp only [Bool.false_eq_true, if_false]; ring
  · simpa [letter, coeff] using hσ

theorem word_cons (l : Fin n × Bool) (w : List (Fin n × Bool)) :
    word K q qi n (l :: w) = letter K q qi n l * word K q qi n w := by simp [word]

theorem comp_strandPerm_cons (l : Fin n × Bool) (w : List (Fin n × Bool)) (c : ColorConfig n 2) :
    c ∘ strandPerm (l :: w) = swapAt l.1 c ∘ strandPerm w := by
  funext m; simp [strandPerm, swapAt]

/-- Every element has a transpose: the generators have symmetric entries. -/
theorem exists_transpose (x : Hecke K q qi n) :
    ∃ y : Hecke K q qi n, ∀ c c', ent hqi y c c' = ent hqi x c' c := by
  obtain ⟨w, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q qi n) x
  change ∃ y : Hecke K q qi n, ∀ c c', ent hqi y c c' = ent hqi (Hecke.mk K q qi n w) c' c
  induction w using FreeAlgebra.induction with
  | grade0 r =>
      refine ⟨r • 1, fun c c' => ?_⟩
      rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, ent_smul, ent_smul, ent_one, ent_one]
      exact congrArg (r * ·) (if_congr eq_comm rfl rfl)
  | grade1 k =>
      refine ⟨Hecke.σ K q qi n k, fun c c' => ?_⟩
      change _ = ent hqi (Hecke.σ K q qi n k) c' c
      rw [ent_σ, ent_σ]
      congr 1
      · by_cases h : c' = c
        · subst h; rfl
        · rw [if_neg h, if_neg (Ne.symm h)]
      · refine if_congr ⟨?_, ?_⟩ rfl rfl
        · rintro rfl; rw [swapAt_swapAt]
        · rintro rfl; rw [swapAt_swapAt]
  | mul a b ha hb =>
      obtain ⟨a', ha⟩ := ha
      obtain ⟨b', hb⟩ := hb
      refine ⟨b' * a', fun c c' => ?_⟩
      rw [map_mul, ent_mul, ent_mul]
      exact Finset.sum_congr rfl fun u _ => by rw [ha, hb, mul_comm]
  | add a b ha hb =>
      obtain ⟨a', ha⟩ := ha
      obtain ⟨b', hb⟩ := hb
      exact ⟨a' + b', fun c c' => by rw [map_add, ent_add, ent_add, ha, hb]⟩

/-! ## 3. The Markov trace is a weighted average of diagonal entries -/

variable {z : K}

/-- The weight of a configuration in the normalised trace. -/
def weight (q qi z : K) (c : ColorConfig n 2) : K := (z * qi ^ 3) ^ (n + 1) * configWeight q c

include hqi in
theorem loop_inverse (hz : z * (1 + q ^ 2) = q ^ 3) : qDimPoly q 2 * (z * qi ^ 3) = 1 := by
  rw [(conventionD_d2_parameters K q).1]
  have h3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hqi, one_pow]
  linear_combination qi ^ 3 * hz + h3

/-- The two-colour trace, as a Markov trace family. -/
noncomputable def colourFamily (hz : z * (1 + q ^ 2) = q ^ 3) : MarkovTraceFamily K q qi z where
  tr := fun n => normalizedOcneanuTrace K hqi 2 (z * qi ^ 3) n
  tr_one := fun n =>
    (normalizedOcneanuTrace_axioms K hqi one_le_two (loop_inverse hqi hz) n 1 1).1
  tr_cyclic := fun n x y =>
    (normalizedOcneanuTrace_axioms K hqi one_le_two (loop_inverse hqi hz) n x y).2.1
  tr_incl := fun n x =>
    (normalizedOcneanuTrace_axioms K hqi one_le_two (loop_inverse hqi hz) n x 1).2.2.1
  tr_markov := fun n x => by
    have h := (normalizedOcneanuTrace_axioms K hqi one_le_two (loop_inverse hqi hz) n x 1).2.2.2.1
    have h3 : q ^ (2 * 2 - 1) * (z * qi ^ 3) = z := by
      have : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hqi, one_pow]
      change q ^ 3 * (z * qi ^ 3) = z
      linear_combination z * this
    rw [h3] at h; exact h

/-- **The trace is a weighted sum of diagonal entries.** -/
theorem tr_eq_sum (T : MarkovTraceFamily K q qi z) (hz : z * (1 + q ^ 2) = q ^ 3)
    (x : Hecke K q qi n) : T.tr n x = ∑ c, weight q qi z c * ent hqi x c c := by
  rw [markovTrace_unique T (colourFamily hqi hz) n x]
  change (z * qi ^ 3) ^ (n + 1) * ocneanuRankTrace K hqi 2 n x = _
  rw [ocneanuRankTrace_apply, Finset.mul_sum]
  exact Finset.sum_congr rfl fun c _ => by rw [weight, mul_assoc]; rfl

include hqi in
theorem sum_weight (T : MarkovTraceFamily K q qi z) (hz : z * (1 + q ^ 2) = q ^ 3) :
    ∑ c : ColorConfig n 2, weight q qi z c = 1 := by
  have h := tr_eq_sum (n := n) hqi T hz 1
  rw [T.tr_one] at h
  simpa [ent_one] using h.symm

/-! ## 4. Estimates in an ordered ring -/

variable [LinearOrder K] [IsStrictOrderedRing K]

include hqi in
theorem qi_bounds (hq : 1 ≤ q) : 0 < qi ∧ qi ≤ 1 := by
  have h0 : 0 < qi := by
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos (zero_le_one.trans hq) (not_lt.mp h)
    rw [hqi] at this; exact absurd this (not_le.mpr one_pos)
  exact ⟨h0, by nlinarith⟩

include hqi in
theorem abs_coeff_le (hq : 1 ≤ q) (l : Fin n × Bool) (c : ColorConfig n 2) :
    |coeff q qi l c| ≤ q - qi := by
  obtain ⟨h0, h1⟩ := qi_bounds hqi hq
  unfold coeff excess
  rw [abs_le]
  split_ifs <;> constructor <;> linarith

/-- **A word is near its permutation.** The row sums of the difference between the entries of a
braid word and those of its permutation are at most `(1 + (q - qi)) ^ L - 1`. -/
theorem dev_le (hq : 1 ≤ q) (w : List (Fin n × Bool)) (c : ColorConfig n 2) :
    ∑ c', |ent hqi (word K q qi n w) c c' - (if c' = c ∘ strandPerm w then 1 else 0)|
      ≤ (1 + (q - qi)) ^ w.length - 1 := by
  obtain ⟨h0, h1⟩ := qi_bounds hqi hq
  induction w generalizing c with
  | nil => simp [word, ent_one, strandPerm]
  | cons l w ih =>
      set D : ColorConfig n 2 → ColorConfig n 2 → K := fun c c' =>
        ent hqi (word K q qi n w) c c' - (if c' = c ∘ strandPerm w then 1 else 0) with hD
      have hrow : ∑ c', |ent hqi (word K q qi n w) c c'| ≤ (1 + (q - qi)) ^ w.length := by
        have hle : ∀ c', |ent hqi (word K q qi n w) c c'| ≤
            |D c c'| + (if c' = c ∘ strandPerm w then 1 else 0) := fun c' => by
          have h := abs_add_le (D c c') (if c' = c ∘ strandPerm w then 1 else 0)
          have e : D c c' + (if c' = c ∘ strandPerm w then 1 else 0)
              = ent hqi (word K q qi n w) c c' := by simp [hD]
          rw [e] at h
          refine h.trans (add_le_add_left (le_of_eq ?_) _)
          split_ifs <;> simp
        have hs := Finset.sum_le_sum fun c' (_ : c' ∈ Finset.univ) => hle c'
        rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ] at hs
        simp only [Finset.mem_univ, if_true] at hs
        linarith [ih c]
      have hstep : ∀ c', |ent hqi (word K q qi n (l :: w)) c c'
            - (if c' = c ∘ strandPerm (l :: w) then 1 else 0)| ≤
          (q - qi) * |ent hqi (word K q qi n w) c c'| + |D (swapAt l.1 c) c'| := fun c' => by
        rw [word_cons, ent_letter_mul, comp_strandPerm_cons, add_sub_assoc]
        refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_right (abs_coeff_le hqi hq l c) (abs_nonneg _)
      refine (Finset.sum_le_sum fun c' _ => hstep c').trans ?_
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, List.length_cons, pow_succ]
      have := mul_le_mul_of_nonneg_left hrow (by linarith : 0 ≤ q - qi)
      linarith [ih (swapAt l.1 c)]

/-- **A central idempotent has symmetric entries.** -/
theorem ent_idem_symm {ε : Hecke K q qi n} (hε : ε * ε = ε) (hc : ∀ x, ε * x = x * ε)
    (c c' : ColorConfig n 2) : ent hqi ε c c' = ent hqi ε c' c := by
  obtain ⟨ε', ht⟩ := exists_transpose hqi ε
  -- `ε' ε` has symmetric entries
  have hsym : ∀ c c', ent hqi (ε' * ε) c c' = ent hqi (ε' * ε) c' c := fun c c' => by
    rw [ent_mul, ent_mul]
    exact Finset.sum_congr rfl fun u _ => by rw [ht, ht, mul_comm]
  -- `Xᵀ X = 0` for `X = ε - ε' ε`
  have hzero : (ε' - ε' * ε) * (ε - ε' * ε) = 0 := by
    have e1 : ε' * ε * ε = ε' * ε := by rw [mul_assoc, hε]
    have e2 : ε' * (ε' * ε) = ε' * ε * (ε' * ε) := by
      rw [mul_assoc ε' ε, ← mul_assoc ε ε' ε, hc ε', mul_assoc ε' ε ε, hε]
    rw [sub_mul, mul_sub, mul_sub, e1, e2, sub_self]
  have hX : ∀ u c, ent hqi (ε - ε' * ε) u c = 0 := fun u c => by
    have h := ent_mul hqi (ε' - ε' * ε) (ε - ε' * ε) c c
    rw [hzero, ent_zero] at h
    have hsq : ∀ v, ent hqi (ε' - ε' * ε) c v * ent hqi (ε - ε' * ε) v c
        = ent hqi (ε - ε' * ε) v c ^ 2 := fun v => by
      rw [ent_sub, ent_sub, ht, hsym c v, sq]
    rw [Finset.sum_congr rfl fun v _ => hsq v] at h
    exact pow_eq_zero_iff two_ne_zero |>.mp
      ((Finset.sum_eq_zero_iff_of_nonneg fun v _ => sq_nonneg _).mp h.symm u (Finset.mem_univ u))
  have hX' : ∀ u c, ent hqi ε u c = ent hqi (ε' * ε) u c := fun u c => by
    have h := hX u c; rw [ent_sub] at h; exact sub_eq_zero.mp h
  rw [hX', hX', hsym]

/-- The diagonal entries of a central idempotent lie in `[0, 1]`, and all entries in `[-1, 1]`. -/
theorem ent_idem_bounds {ε : Hecke K q qi n} (hε : ε * ε = ε) (hc : ∀ x, ε * x = x * ε)
    (c : ColorConfig n 2) :
    (0 ≤ ent hqi ε c c ∧ ent hqi ε c c ≤ 1) ∧ ∀ u, |ent hqi ε u c| ≤ 1 := by
  have hd : ent hqi ε c c = ∑ u, ent hqi ε u c ^ 2 := by
    conv_lhs => rw [← hε, ent_mul]
    exact Finset.sum_congr rfl fun u _ => by rw [ent_idem_symm hqi hε hc c u, sq]
  have h0 : 0 ≤ ent hqi ε c c := hd ▸ Finset.sum_nonneg fun u _ => sq_nonneg _
  have hle : ∀ u, ent hqi ε u c ^ 2 ≤ ent hqi ε c c := fun u => by
    conv_rhs => rw [hd]
    exact Finset.single_le_sum (f := fun u => ent hqi ε u c ^ 2)
      (fun v _ => sq_nonneg _) (Finset.mem_univ u)
  have h1 : ent hqi ε c c ≤ 1 := by
    by_contra h
    have h := not_le.mp h
    nlinarith [hle c]
  exact ⟨⟨h0, h1⟩, fun u => abs_le_one_iff_mul_self_le_one.mpr (by
    rw [← sq]; exact (hle u).trans h1)⟩

include hqi in
theorem weight_nonneg (hq : 1 ≤ q) (hz : z * (1 + q ^ 2) = q ^ 3) (c : ColorConfig n 2) :
    0 ≤ weight q qi z c := by
  obtain ⟨h0, -⟩ := qi_bounds hqi hq
  have hq0 : 0 < q := one_pos.trans_le hq
  have hz0 : 0 ≤ z := by
    by_contra h
    have h1 := mul_neg_of_neg_of_pos (not_le.mp h) (by positivity : 0 < 1 + q ^ 2)
    rw [hz] at h1; exact absurd h1 (not_lt.mpr (by positivity))
  unfold weight configWeight strandWeight
  exact mul_nonneg (by positivity) (Finset.prod_nonneg fun _ _ => by positivity)

include hqi in
/-- A weighted average of numbers in `[a, b]` lies in `[a, b]`. -/
theorem average_mem (hq : 1 ≤ q) (T : MarkovTraceFamily K q qi z)
    (hz : z * (1 + q ^ 2) = q ^ 3) {f : ColorConfig n 2 → K} {a b : K}
    (h : ∀ c, a ≤ f c ∧ f c ≤ b) :
    a ≤ ∑ c, weight q qi z c * f c ∧ ∑ c, weight q qi z c * f c ≤ b := by
  have hw := weight_nonneg (n := n) hqi hq hz
  have hs : ∀ r : K, ∑ c : ColorConfig n 2, weight q qi z c * r = r := fun r => by
    rw [← Finset.sum_mul, sum_weight hqi T hz, one_mul]
  constructor
  · rw [← hs a]
    exact Finset.sum_le_sum fun c _ => mul_le_mul_of_nonneg_left (h c).1 (hw c)
  · rw [← hs b]
    exact Finset.sum_le_sum fun c _ => mul_le_mul_of_nonneg_left (h c).2 (hw c)

/-- The size of the deviation for words of at most `L` letters. -/
def dev (q qi : K) (L : ℕ) : K := (1 + (q - qi)) ^ L - 1

theorem dev_pure (hq : 1 ≤ q) {L : ℕ} {w : List (Fin n × Bool)} (hw : IsPure w)
    (hL : w.length ≤ L) (c : ColorConfig n 2) :
    ∑ c', |ent hqi (word K q qi n w) c c' - (if c' = c then 1 else 0)| ≤ dev q qi L := by
  obtain ⟨h0, h1⟩ := qi_bounds hqi hq
  have h := dev_le hqi hq w c
  have hp : c ∘ strandPerm w = c := by rw [show strandPerm w = 1 from hw]; rfl
  rw [hp] at h
  exact h.trans (sub_le_sub_right (pow_le_pow_right₀ (by linarith) hL) 1)

include hqi in
/-- **The trace of a pure braid is near `1`.** -/
theorem tr_pure (hq : 1 ≤ q) (T : MarkovTraceFamily K q qi z) (hz : z * (1 + q ^ 2) = q ^ 3)
    {L : ℕ} {w : List (Fin n × Bool)} (hw : IsPure w) (hL : w.length ≤ L) :
    |T.tr n (word K q qi n w) - 1| ≤ dev q qi L := by
  have h := average_mem (n := n) hqi hq T hz (f := fun c => ent hqi (word K q qi n w) c c)
    (a := 1 - dev q qi L) (b := 1 + dev q qi L) fun c => by
      have h1 := (Finset.single_le_sum (f := fun c' =>
        |ent hqi (word K q qi n w) c c' - (if c' = c then 1 else 0)|)
        (fun _ _ => abs_nonneg _) (Finset.mem_univ c)).trans (dev_pure hqi hq hw hL c)
      simp only [if_true] at h1
      rw [abs_le] at h1
      constructor <;> linarith [h1.1, h1.2]
  rw [← tr_eq_sum hqi T hz] at h
  rw [abs_le]; constructor <;> linarith [h.1, h.2]

include hqi in
/-- **The trace of a pure braid on a central idempotent is near `[0, 1]`.** -/
theorem tr_pure_mul_idem (hq : 1 ≤ q) (T : MarkovTraceFamily K q qi z)
    (hz : z * (1 + q ^ 2) = q ^ 3) {L : ℕ} {w : List (Fin n × Bool)} (hw : IsPure w)
    (hL : w.length ≤ L) {ε : Hecke K q qi n} (hε : ε * ε = ε) (hc : ∀ x, ε * x = x * ε) :
    -dev q qi L ≤ T.tr n (word K q qi n w * ε) ∧
      T.tr n (word K q qi n w * ε) ≤ 1 + dev q qi L := by
  rw [tr_eq_sum hqi T hz]
  refine average_mem hqi hq T hz fun c => ?_
  obtain ⟨⟨h0, h1⟩, hb⟩ := ent_idem_bounds hqi hε hc c
  have hsplit : ent hqi (word K q qi n w * ε) c c = ent hqi ε c c +
      ∑ u, (ent hqi (word K q qi n w) c u - (if u = c then 1 else 0)) * ent hqi ε u c := by
    rw [ent_mul]
    simp only [sub_mul, Finset.sum_sub_distrib, ite_mul, one_mul, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, if_true]
    ring
  have hsmall : |∑ u, (ent hqi (word K q qi n w) c u - (if u = c then 1 else 0)) * ent hqi ε u c|
      ≤ dev q qi L := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans (le_trans (Finset.sum_le_sum fun u _ => ?_)
      (dev_pure hqi hq hw hL c))
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (hb u)
  rw [abs_le] at hsmall
  rw [hsplit]
  constructor <;> linarith [hsmall.1, hsmall.2]

/-! ## 5. The cluster terms -/

/-- **The trace cluster term** `W_m` of a family `t` of numbers indexed by sets of nucleons:
`W_m = ∑_{|S| = m} ∑_{∅ ≠ T ⊆ S} (-1)^{|S| - |T|} t T`. -/
def clusterTerm {A : ℕ} (t : Finset (Fin A) → K) (m : ℕ) : K :=
  ∑ S ∈ Finset.powersetCard m Finset.univ,
    ∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * t T

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem sum_signs {A : ℕ} (S : Finset (Fin A)) (hS : S.Nonempty) :
    ∑ T ∈ S.powerset.erase ∅, (-1 : K) ^ (S.card - T.card) = -(-1) ^ S.card := by
  have h1 : ∑ T ∈ S.powerset, (-1 : K) ^ (S.card - T.card) = 0 := by
    have h := Finset.sum_powerset_neg_one_pow_card_of_nonempty hS
    have e : ∀ T ∈ S.powerset, (-1 : K) ^ (S.card - T.card) =
        (-1) ^ S.card * (((-1 : ℤ) ^ T.card : ℤ) : K) := fun T hT => by
      have hle := Finset.card_le_card (Finset.mem_powerset.mp hT)
      push_cast
      rw [← pow_add]
      exact (neg_one_pow_congr (by constructor <;> intro h <;>
        simp only [Nat.even_iff] at * <;> omega))
    rw [Finset.sum_congr rfl e, ← Finset.mul_sum, ← Int.cast_sum, h, Int.cast_zero, mul_zero]
  have h2 := Finset.add_sum_erase S.powerset (fun T => (-1 : K) ^ (S.card - T.card))
    (Finset.empty_mem_powerset S)
  rw [h1] at h2
  simp only [Finset.card_empty, Nat.sub_zero] at h2
  linear_combination h2

/-- One set `S` of `m` nucleons contributes `(-1)^{m+1}` up to `(2^m - 1) η`. -/
theorem cluster_inner {A m : ℕ} (hm : 1 ≤ m) {t : Finset (Fin A) → K} {η : K}
    (ht : ∀ T, T.Nonempty → |t T - 1| ≤ η) {S : Finset (Fin A)} (hS : S.card = m) :
    |(∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * t T) + (-1) ^ m|
      ≤ (2 ^ m - 1) * η := by
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  have e : (∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * t T) + (-1) ^ m =
      ∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * (t T - 1) := by
    have h := sum_signs (K := K) S hne
    have h' : ∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * (t T - 1) =
        (∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * t T) -
          ∑ T ∈ S.powerset.erase ∅, (-1 : K) ^ (S.card - T.card) := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun T _ => by ring
    rw [h', h, hS]; ring
  rw [e]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  have hb : ∀ T ∈ S.powerset.erase ∅, |(-1) ^ (S.card - T.card) * (t T - 1)| ≤ η := fun T hT => by
    rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
    exact ht T (Finset.nonempty_iff_ne_empty.mpr (Finset.ne_of_mem_erase hT))
  refine (Finset.sum_le_sum hb).trans (le_of_eq ?_)
  rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.empty_mem_powerset S),
    Finset.card_powerset, hS, nsmul_eq_mul, Nat.cast_sub Nat.one_le_two_pow]
  push_cast; ring

/-- **The cluster terms leave `[-η, 1 + η]`** when all traces are within `η` of `1`. -/
theorem clusterTerm_outside {A m : ℕ} (h1 : 1 ≤ m) (hmA : m ≤ A) (hexc : Even m ∨ m < A)
    {t : Finset (Fin A) → K} {η : K} (h0 : 0 ≤ η) (hη : 2 ^ A * η < 1)
    (ht : ∀ T, T.Nonempty → |t T - 1| ≤ η) :
    clusterTerm t m < -η ∨ 1 + η < clusterTerm t m := by
  have hcard : (Finset.powersetCard m (Finset.univ : Finset (Fin A))).card = A.choose m := by
    rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  have hin : ∀ S ∈ Finset.powersetCard m (Finset.univ : Finset (Fin A)),
      |(∑ T ∈ S.powerset.erase ∅, (-1) ^ (S.card - T.card) * t T) + (-1) ^ m|
        ≤ (2 ^ m - 1) * η := fun S hS => cluster_inner h1 ht (Finset.mem_powersetCard.mp hS).2
  have hpow : ∀ k ≤ A, (2 : K) ^ k * η < 1 := fun k hk =>
    (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ one_le_two hk) h0).trans_lt hη
  rcases Nat.even_or_odd m with he | ho
  · left
    have hC : (1 : K) ≤ (A.choose m : K) := by exact_mod_cast Nat.choose_pos hmA
    have hs : clusterTerm t m ≤ ∑ _S ∈ Finset.powersetCard m (Finset.univ : Finset (Fin A)),
        (-1 + (2 ^ m - 1) * η) := Finset.sum_le_sum fun S hS => by
      have h := (abs_le.mp (hin S hS)).2
      rw [he.neg_one_pow] at h; linarith
    rw [Finset.sum_const, hcard, nsmul_eq_mul] at hs
    have := hpow m hmA
    nlinarith
  · right
    have hlt : m < A := hexc.resolve_left (Nat.not_even_iff_odd.mpr ho)
    have hC : (2 : K) ≤ (A.choose m : K) := by
      have : 2 ≤ A.choose m := by
        obtain ⟨a, rfl⟩ : ∃ a, A = a + 1 := ⟨A - 1, by omega⟩
        obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
        rw [Nat.choose_succ_succ']
        have h2 := Nat.choose_pos (show k ≤ a by omega)
        have h3 := Nat.choose_pos (show k + 1 ≤ a by omega)
        omega
      exact_mod_cast this
    have hs : ∑ _S ∈ Finset.powersetCard m (Finset.univ : Finset (Fin A)),
        (1 - (2 ^ m - 1) * η) ≤ clusterTerm t m := Finset.sum_le_sum fun S hS => by
      have h := (abs_le.mp (hin S hS)).1
      rw [ho.neg_one_pow] at h; linarith
    rw [Finset.sum_const, hcard, nsmul_eq_mul] at hs
    have h3 := hpow (m + 1) hlt
    rw [pow_succ] at h3
    nlinarith

/-! ## 6. The theorem -/

include hqi in
/-- Near `q = 1` the deviation is at most `2 ^ (L + 1) (q - 1)`. -/
theorem dev_le_of_near (hq : 1 ≤ q) (L : ℕ) (h : 2 * (q - 1) ≤ 1) :
    0 ≤ dev q qi L ∧ dev q qi L ≤ 2 ^ (L + 1) * (q - 1) := by
  obtain ⟨h0, h1⟩ := qi_bounds hqi hq
  have hd : q - qi ≤ 2 * (q - 1) := by nlinarith [mul_nonneg h0.le (sq_nonneg (q - 1))]
  have hd0 : 0 ≤ q - qi := by linarith
  have key : (1 + (q - qi)) ^ L ≤ 1 + (2 ^ L - 1) * (q - qi) := by
    induction L with
    | zero => simp
    | succ L ih =>
        have h2 : (0 : K) ≤ 2 ^ L - 1 := sub_nonneg.mpr (one_le_pow₀ one_le_two)
        have h3 := mul_le_mul_of_nonneg_right ih (by linarith : 0 ≤ 1 + (q - qi))
        have h4 := mul_nonneg (mul_nonneg h2 hd0) (by linarith : 0 ≤ 1 - (q - qi))
        rw [pow_succ, pow_succ]
        linarith
  refine ⟨sub_nonneg.mpr (one_le_pow₀ (by linarith)), ?_⟩
  have := mul_le_mul_of_nonneg_left hd (by positivity : (0 : K) ≤ 2 ^ L)
  unfold dev; rw [pow_succ]; linarith

include hqi in
/-- **The cluster terms of the trace are not the trace on a central idempotent.**

`b T` is a pure braid word for every set `T` of nucleons, and `w` a pure braid word on any number
of strands, all with at most `L` letters. For `q ≥ 1` with `2 ^ (A + L + 1) (q - 1) < 1` and for
`1 ≤ m ≤ A`, except when `m = A` is odd, no central idempotent `ε` has `W_m = tr (w ε)`. -/
theorem clusterTerm_ne_tr_mul_idempotent {A m L : ℕ} (h1 : 1 ≤ m) (hmA : m ≤ A)
    (hexc : Even m ∨ m < A) (hq : 1 ≤ q) (hnear : 2 ^ (A + L + 1) * (q - 1) < 1)
    (T : MarkovTraceFamily K q qi z) (hz : z * (1 + q ^ 2) = q ^ 3)
    (strands : Finset (Fin A) → ℕ) (b : (S : Finset (Fin A)) → List (Fin (strands S) × Bool))
    (hb : ∀ S, IsPure (b S)) (hbL : ∀ S, (b S).length ≤ L)
    {w : List (Fin n × Bool)} (hw : IsPure w) (hwL : w.length ≤ L)
    {ε : Hecke K q qi n} (hε : ε * ε = ε) (hc : ∀ x, ε * x = x * ε) :
    clusterTerm (fun S => T.tr (strands S) (word K q qi (strands S) (b S))) m ≠
      T.tr n (word K q qi n w * ε) := by
  have hq1 : 0 ≤ q - 1 := sub_nonneg.mpr hq
  have h2 : 2 * (q - 1) ≤ 1 := by
    have h := mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ (one_le_two : (1 : K) ≤ 2) (by omega : 1 ≤ A + L + 1)) hq1
    rw [pow_one] at h; exact (h.trans_lt hnear).le
  obtain ⟨hd0, hd⟩ := dev_le_of_near hqi hq L h2
  have hη : 2 ^ A * dev q qi L < 1 := by
    have h := mul_le_mul_of_nonneg_left hd (by positivity : (0 : K) ≤ 2 ^ A)
    rw [← mul_assoc, ← pow_add] at h
    exact h.trans_lt hnear
  have hout := clusterTerm_outside h1 hmA hexc hd0 hη
    (t := fun S => T.tr (strands S) (word K q qi (strands S) (b S)))
    fun S _ => tr_pure hqi hq T hz (hb S) (hbL S)
  obtain ⟨hlo, hhi⟩ := tr_pure_mul_idem hqi hq T hz hw hwL hε hc
  intro e
  rw [e] at hout
  rcases hout with h | h
  · exact absurd hlo (not_le.mpr h)
  · exact absurd hhi (not_le.mpr h)

/-- The three-strand Borromean word `(σ₀ σ₁⁻¹)³` is pure. -/
theorem borromean_isPure :
    IsPure (n := 2) [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)] := by
  unfold IsPure strandPerm; decide

/-- The free two-nucleon word, two Borromean words side by side on six strands, is pure. -/
theorem free_deuteron_isPure :
    IsPure (n := 5) [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false),
      (3, true), (4, false), (3, true), (4, false), (3, true), (4, false)] := by
  unfold IsPure strandPerm; decide

end HeckeTemperleyLieb.ClusterTermNotLevelTerm
