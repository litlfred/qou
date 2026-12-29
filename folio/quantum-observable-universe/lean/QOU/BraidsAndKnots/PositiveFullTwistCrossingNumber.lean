import HeckeTemperleyLieb.HomflyFullTwist
import QOU.BraidsAndKnots.LinkCarrierHomfly
import Mathlib.NumberTheory.Padics.PadicNorm

/-!
# The least crossings and strands of a positive braid containing a full twist

Let `β` be a positive braid with `c` letters on `n + 1` strands that contains the full twist `Δ²`,
that is `β = α Δ²` with `α` positive.  Every braid whose closure is the closure of `β` has at least
`n + 1` strands, and every word for it has at least `c` letters (`strands_le`, `length_le`).

The torus link `T(n + 1, k)` with `k ≥ n + 1` is the closure of `(σ₀ ⋯ σ_{n-1})^k`, which contains the
full twist because `(σ₀ ⋯ σ_{n-1})^(n+1) = Δ²`.  So it has braid index `n + 1`, and no closed braid
representing it has fewer than `n k` crossings (`torus_least`).  For `T(3,5)` these numbers are `3`
and `10` (`torus_three_five_least`).

## Proof

Write `P` for the HOMFLY polynomial, an invariant of the closure.  For a braid with `n' + 1` strands,
`c'` letters and exponent sum `e'`, the powers of `v` in `P` lie between `e' - n'` and `e' + n'`, and
the degree of `P` in `z` is at most `c' - n'`.  For `β` all three bounds are attained:

* the coefficient of `v^(c - n)` has degree exactly `c - n` in `z`, because `P = 1` at `v = q⁻¹`;
* the coefficient of `v^(c + n)` is `(-z⁻¹)^n τ(β)`, and `τ(α Δ Δ) > 0` when `z > 0`.

So `2 n ≤ 2 n'` and `c - n ≤ c' - n'`.  The two conditions are read off at `q = -1/2`, `z = 3/2`,
where `z` is positive and the degree in `z` is measured by the power of `2` in the denominator.

-- Ref: [murasugi1996] K. Murasugi, Knot Theory and Its Applications, Birkhäuser, 1996.
-- Ref: [franks1987] J. Franks, R. F. Williams, Braids and the Jones polynomial, Trans. Amer. Math.
--   Soc. 303 (1987) 97–108.
-- Ref: [morton1986] H. R. Morton, Seifert circles and knot polynomials, Math. Proc. Cambridge
--   Philos. Soc. 99 (1986) 107–109.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.BraidMonoidTwist
open QOU.SchurWeyl.HomflyMFW QOU.SchurWeyl.HomflyDegree

/-! ## Braid words -/

/-- The braid of a signed letter. -/
def letterBraid {n : ℕ} : Letter n → Braid n
  | (i, true) => σ i
  | (i, false) => (σ i)⁻¹

/-- The braid of a signed word. -/
def wordBraid {n : ℕ} (w : List (Letter n)) : Braid n := (w.map letterBraid).prod

/-- The signed word of a word without inverse letters. -/
def pos {n : ℕ} (u : List (Fin n)) : List (Letter n) := u.map fun i => (i, true)

theorem wordBraid_append {n : ℕ} (u w : List (Letter n)) :
    wordBraid (u ++ w) = wordBraid u * wordBraid w := by simp [wordBraid]

theorem writhe_wordBraid {n : ℕ} (w : List (Letter n)) :
    Multiplicative.toAdd (writhe n (wordBraid w)) = expSum w := by
  induction w with
  | nil => simp [wordBraid, expSum]
  | cons l w ih =>
    obtain ⟨i, b⟩ := l
    have e : wordBraid ((i, b) :: w) = letterBraid (i, b) * wordBraid w := by simp [wordBraid]
    have e' : expSum ((i, b) :: w) = (if b then 1 else -1) + expSum w := by simp [expSum]
    rw [e, e', map_mul, toAdd_mul, ih]
    cases b <;> simp [letterBraid]

section Hecke

variable {K : Type*} [CommRing K] (q qi zinv : K) (hqi : q * qi = 1)

theorem heckeRep_wordBraid {n : ℕ} (w : List (Letter n)) :
    (heckeRep q qi hqi n (wordBraid w) : Hecke K q qi n) = wordImage q qi n w := by
  induction w with
  | nil => simp [wordBraid, wordImage]
  | cons l w ih =>
    obtain ⟨i, b⟩ := l
    have e : wordBraid ((i, b) :: w) = letterBraid (i, b) * wordBraid w := by simp [wordBraid]
    have e' : wordImage q qi n ((i, b) :: w)
        = letterImage q qi n (i, b) * wordImage q qi n w := by simp [wordImage]
    rw [e, e', map_mul, Units.val_mul, ih]
    congr 1
    cases b
    · have h : (heckeRep q qi hqi n (σ i) : Hecke K q qi n) * letterImage q qi n (i, false) = 1 := by
        rw [heckeRep_σ]
        exact σ_mul_σInv K q qi n hqi i
      rw [letterBraid, map_inv]
      exact Units.inv_eq_of_mul_eq_one_right h
    · rw [letterBraid, heckeRep_σ, letterImage]

theorem homflyBraid_wordBraid {n : ℕ} (w : List (Letter n)) :
    homflyBraid q qi zinv hqi ⟨n, wordBraid w⟩ = homfly zinv q qi n w := by
  rw [homflyBraid, homfly, heckeRep_wordBraid, writhe_wordBraid]

end Hecke

theorem wordImage_pos {K : Type*} [CommRing K] (q qi : K) {n : ℕ} (u : List (Fin n)) :
    wordImage q qi n (pos u) = posWord q qi n u := by
  simp [wordImage, pos, posWord, Function.comp_def, letterImage]

theorem pos_true {n : ℕ} (u : List (Fin n)) : ∀ l ∈ pos u, l.2 = true := by
  intro l hl
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hl
  rfl

theorem pos_length {n : ℕ} (u : List (Fin n)) : (pos u).length = u.length := List.length_map _

/-- Every braid is the braid of a word. -/
theorem wordBraid_surjective {n : ℕ} (b : Braid n) : ∃ w : List (Letter n), wordBraid w = b := by
  let S : Subgroup (Braid n) :=
    { carrier := {b | ∃ w : List (Letter n), wordBraid w = b}
      mul_mem' := by
        rintro _ _ ⟨u, rfl⟩ ⟨w, rfl⟩
        exact ⟨u ++ w, wordBraid_append u w⟩
      one_mem' := ⟨[], rfl⟩
      inv_mem' := by
        rintro _ ⟨w, rfl⟩
        induction w with
        | nil => exact ⟨[], by simp [wordBraid]⟩
        | cons l w ih =>
          obtain ⟨u, hu⟩ := ih
          obtain ⟨i, b⟩ := l
          refine ⟨u ++ [(i, !b)], ?_⟩
          have e : wordBraid ((i, b) :: w) = letterBraid (i, b) * wordBraid w := by
            simp [wordBraid]
          rw [wordBraid_append, hu, e, mul_inv_rev]
          cases b <;> simp [wordBraid, letterBraid] }
  have h : S = ⊤ := top_le_iff.mp <| by
    rw [← PresentedGroup.closure_range_of (rels n), Subgroup.closure_le]
    rintro _ ⟨i, rfl⟩
    exact ⟨[(i, true)], by simp [wordBraid, letterBraid, σ]⟩
  exact (h ▸ Subgroup.mem_top b : b ∈ S)

/-! ## The full twist -/

/-- The generators of the braid group as a sequence, `1` beyond the last one. -/
def gen (n i : ℕ) : Braid n := if h : i < n then σ ⟨i, h⟩ else 1

theorem gen_braid (n : ℕ) : ∀ i, i + 1 < n →
    gen n i * gen n (i + 1) * gen n i = gen n (i + 1) * gen n i * gen n (i + 1) := by
  intro i hi
  simp only [gen, dif_pos hi, dif_pos (show i < n by omega)]
  exact σ_braid _ _ rfl

theorem gen_far (n : ℕ) : ∀ i j, j + 2 ≤ i → i < n → gen n i * gen n j = gen n j * gen n i := by
  intro i j hij hi
  simp only [gen, dif_pos hi, dif_pos (show j < n by omega)]
  exact (σ_comm _ _ hij).symm

/-- The half twist `Δ` on `n + 1` strands. -/
def braidHalfTwist (n : ℕ) : Braid n := halfTwist (gen n) (n + 1)

/-- The full twist `Δ²` on `n + 1` strands. -/
def braidFullTwist (n : ℕ) : Braid n := braidHalfTwist n * braidHalfTwist n

theorem heckeRep_halfTwist {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1) (n : ℕ) :
    (heckeRep q qi hqi n (braidHalfTwist n) : Hecke K q qi n) = stdElt n (top n) := by
  have hg : ∀ i, (heckeRep q qi hqi n (gen n i) : Hecke K q qi n) = heckeGen K q qi n i := by
    intro i
    by_cases h : i < n
    · rw [gen, dif_pos h, heckeRep_σ, heckeGen, dif_pos h]
    · rw [gen, dif_neg h, heckeGen, dif_neg h, map_one, Units.val_one]
  have hd : ∀ k, (heckeRep q qi hqi n (desc (gen n) k) : Hecke K q qi n)
      = desc (heckeGen K q qi n) k := by
    intro k
    induction k with
    | zero => rw [desc, map_one, Units.val_one]; rfl
    | succ k ih => rw [desc, map_mul, Units.val_mul, hg, ih]; rfl
  have hh : ∀ k, (heckeRep q qi hqi n (halfTwist (gen n) k) : Hecke K q qi n)
      = halfTwist (heckeGen K q qi n) k := by
    intro k
    induction k with
    | zero => rw [halfTwist, map_one, Units.val_one]; rfl
    | succ k ih => rw [halfTwist, map_mul, Units.val_mul, ih, hd]; rfl
  rw [braidHalfTwist, hh, halfTwist_eq_stdElt]

/-! ## Degrees at `q = -1/2` -/

/-- A rational number has degree at most `d` if its `2`-adic absolute value is at most `2^d`. -/
def twoAdic : DegreeFiltration ℚ where
  F d :=
    { carrier := {x | padicNorm 2 x ≤ (2 : ℚ) ^ d}
      add_mem' := fun {a b} ha hb => padicNorm.nonarchimedean.trans (max_le ha hb)
      zero_mem' := by
        change padicNorm 2 0 ≤ _
        rw [padicNorm.zero]; positivity
      neg_mem' := fun {a} ha => by
        change padicNorm 2 (-a) ≤ _
        rw [padicNorm.neg]; exact ha }
  mono := fun {a b} h x (hx : padicNorm 2 x ≤ (2 : ℚ) ^ a) =>
    show padicNorm 2 x ≤ (2 : ℚ) ^ b from hx.trans (zpow_le_zpow_right₀ (by norm_num) h)
  one_mem := by change padicNorm 2 1 ≤ _; simp
  mul_mem := fun {a b x y} hx hy => by
    change padicNorm 2 (x * y) ≤ _
    rw [padicNorm.mul, zpow_add₀ (by norm_num)]
    exact mul_le_mul hx hy (padicNorm.nonneg _) (by positivity)

theorem mem_twoAdic {d : ℤ} {x : ℚ} : x ∈ twoAdic.F d ↔ padicNorm 2 x ≤ (2 : ℚ) ^ d := Iff.rfl

theorem padicNorm_two : padicNorm 2 (2 : ℚ) = 1 / 2 := by
  have := padicNorm.padicNorm_p (p := 2) (by norm_num)
  simpa using this

/-- `q = -1/2`. -/
def qPoint : ℚˣ := ⟨-1 / 2, -2, by norm_num, by norm_num⟩

theorem qPoint_mem : (qPoint : ℚ) ∈ twoAdic.F 1 := by
  rw [mem_twoAdic]
  change padicNorm 2 (-1 / 2) ≤ _
  rw [neg_div, padicNorm.neg, padicNorm.div, padicNorm_two, padicNorm.one]; norm_num

theorem qPoint_inv_mem : ((qPoint⁻¹ : ℚˣ) : ℚ) ∈ twoAdic.F (-1) := by
  rw [mem_twoAdic]
  change padicNorm 2 (-2) ≤ _
  rw [padicNorm.neg, padicNorm_two]; norm_num

theorem two_thirds_mem : (2 / 3 : ℚ) ∈ twoAdic.F (-1) := by
  have h3 : padicNorm 2 (3 : ℚ) = 1 := by
    have := (padicNorm.nat_eq_one_iff (p := 2) 3).mpr (by decide)
    exact_mod_cast this
  rw [mem_twoAdic, padicNorm.div, padicNorm_two, h3]; norm_num

theorem one_not_mem : (1 : ℚ) ∉ twoAdic.F (-1) := by
  rw [mem_twoAdic, padicNorm.one]; norm_num

theorem qPoint_sub : ((qPoint : ℚ) - ((qPoint⁻¹ : ℚˣ) : ℚ)) = 3 / 2 := by
  change (-1 / 2 - -2 : ℚ) = _; norm_num

/-! ## Least strands and least crossings -/

/-- `P` at `q = -1/2`. -/
noncomputable abbrev P (n : ℕ) (w : List (Letter n)) : LaurentPolynomial ℚ :=
  homfly (2 / 3 : ℚ) (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) n w

theorem P_eq_of_close {n n' : ℕ} {w : List (Letter n)} {w' : List (Letter n')}
    (h : close ⟨n, wordBraid w⟩ = close ⟨n', wordBraid w'⟩) : P n w = P n' w' := by
  have := homflyBraid_eq_of_markovEquiv (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) (2 / 3) qPoint.mul_inv
    (by rw [qPoint_sub]; norm_num) ((close_eq_iff _ _).mp h)
  rwa [homflyBraid_wordBraid, homflyBraid_wordBraid] at this

/-- A positive braid `α Δ²` attains the upper end of the Morton–Franks–Williams window. -/
theorem P_top_ne_zero {n : ℕ} (w a : List (Fin n))
    (h : wordBraid (pos w) = wordBraid (pos a) * braidFullTwist n) :
    (P n (pos w)).coeff (expSum (pos w) + n) ≠ 0 := by
  have hz : (0 : ℚ) < (qPoint : ℚ) - ((qPoint⁻¹ : ℚˣ) : ℚ) := by rw [qPoint_sub]; norm_num
  have e : wordImage (qPoint : ℚ) ((qPoint⁻¹ : ℚˣ) : ℚ) n (pos w)
      = posWord _ _ n a * stdElt n (top n) * stdElt n (top n) := by
    rw [← heckeRep_wordBraid _ _ qPoint.mul_inv, h, braidFullTwist, map_mul, map_mul, Units.val_mul,
      Units.val_mul, heckeRep_halfTwist, heckeRep_wordBraid, wordImage_pos, mul_assoc]
  rw [homfly_top, e]
  exact mul_ne_zero (pow_ne_zero _ (by norm_num)) (symTrace_pos qPoint.mul_inv hz n a).ne'

/-- The lower end of the window is attained by every positive braid. -/
theorem P_bottom_not_mem {n : ℕ} (w : List (Fin n)) :
    (P n (pos w)).coeff ((w.length : ℤ) - n) ∉ twoAdic.F ((w.length : ℤ) - n - 1) := by
  have := bottom_not_mem (Φ := twoAdic) (zinv := 2 / 3) qPoint qPoint_mem qPoint_inv_mem
    (by rw [qPoint_sub]; norm_num) two_thirds_mem one_not_mem (pos_true w)
  rwa [pos_length] at this

/-- **Least number of strands.**  If a positive braid contains the full twist, then every braid with
the same closure has at least as many strands. -/
theorem strands_le {n n' : ℕ} (w a : List (Fin n))
    (h : wordBraid (pos w) = wordBraid (pos a) * braidFullTwist n) (b : Braid n')
    (hb : close ⟨n', b⟩ = close ⟨n, wordBraid (pos w)⟩) : n ≤ n' := by
  obtain ⟨w', rfl⟩ := wordBraid_surjective b
  have hP := P_eq_of_close hb
  have h1 : (P n (pos w)).coeff ((w.length : ℤ) - n) ≠ 0 := fun h0 =>
    P_bottom_not_mem w (h0 ▸ (twoAdic.F _).zero_mem)
  have h2 := P_top_ne_zero w a h
  rw [← hP] at h1 h2
  have w1 := (homfly_window _ _ _ n' w' _ (Finsupp.mem_support_iff.mpr h1)).1
  have w2 := (homfly_window _ _ _ n' w' _ (Finsupp.mem_support_iff.mpr h2)).2
  rw [expSum_eq_length (pos_true w), pos_length] at w2
  omega

/-- Crossings minus strands is least for a positive braid. -/
theorem crossings_sub_strands_le {n n' : ℕ} (w : List (Fin n)) (w' : List (Letter n'))
    (hb : close ⟨n', wordBraid w'⟩ = close ⟨n, wordBraid (pos w)⟩) :
    (w.length : ℤ) - n ≤ w'.length - n' := by
  have := length_sub_le (Φ := twoAdic) (zinv := 2 / 3) qPoint qPoint_mem qPoint_inv_mem
    (by rw [qPoint_sub]; norm_num) two_thirds_mem one_not_mem (pos_true w) (P_eq_of_close hb)
  rwa [pos_length] at this

/-- **Least number of crossings.**  If a positive braid contains the full twist, then every braid word
with the same closure has at least as many letters. -/
theorem length_le {n n' : ℕ} (w a : List (Fin n))
    (h : wordBraid (pos w) = wordBraid (pos a) * braidFullTwist n) (w' : List (Letter n'))
    (hb : close ⟨n', wordBraid w'⟩ = close ⟨n, wordBraid (pos w)⟩) : w.length ≤ w'.length := by
  have h1 := strands_le w a h _ hb
  have h2 := crossings_sub_strands_le w w' hb
  omega

/-! ## Torus links -/

/-- The word `(σ₀ σ₁ ⋯ σ_{n-1})^k`, whose closure is the torus link `T(n + 1, k)`. -/
def torusWord (n k : ℕ) : List (Fin n) := (List.replicate k (List.finRange n)).flatten

theorem torusWord_length (n k : ℕ) : (torusWord n k).length = k * n := by
  simp [torusWord]

theorem torusWord_add (n j k : ℕ) : torusWord n (j + k) = torusWord n j ++ torusWord n k := by
  rw [torusWord, torusWord, torusWord, ← List.replicate_append_replicate, List.flatten_append]

theorem wordBraid_finRange (n : ℕ) : wordBraid (pos (List.finRange n)) = asc (gen n) n := by
  have key : ∀ k, asc (gen n) k = ((List.range k).map (gen n)).prod := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [asc, ih, List.range_succ, List.map_append, List.prod_append]; simp
  have hr : (List.finRange n).map (fun i : Fin n => (i : ℕ)) = List.range n :=
    List.ext_getElem (by simp) fun i _ _ => by simp
  rw [key, ← hr, List.map_map, wordBraid, pos, List.map_map]
  congr 1
  refine List.map_congr_left fun i _ => ?_
  simp [letterBraid, gen]

theorem wordBraid_torusWord (n k : ℕ) : wordBraid (pos (torusWord n k)) = asc (gen n) n ^ k := by
  induction k with
  | zero => simp [torusWord, pos, wordBraid]
  | succ k ih =>
    have e : pos (torusWord n (k + 1)) = pos (torusWord n k) ++ pos (List.finRange n) := by
      rw [torusWord_add]; simp [pos, torusWord]
    rw [e, wordBraid_append, ih, wordBraid_finRange, pow_succ]

/-- `(σ₀ ⋯ σ_{n-1})^(j + n + 1) = (σ₀ ⋯ σ_{n-1})^j Δ²`. -/
theorem torusWord_fullTwist (n j : ℕ) : wordBraid (pos (torusWord n (j + (n + 1))))
    = wordBraid (pos (torusWord n j)) * braidFullTwist n := by
  rw [wordBraid_torusWord, wordBraid_torusWord, pow_add,
    ascPow_eq_halfTwist_sq (gen_braid n) (gen_far n) n le_rfl]; rfl

/-- **Torus links.**  For `k ≥ n + 1` every closed braid that represents `T(n + 1, k)` has at least
`n + 1` strands and at least `k n` crossings.  The word `torusWord n k` attains both. -/
theorem torus_least {n k n' : ℕ} (hk : n + 1 ≤ k) (w' : List (Letter n'))
    (hb : close ⟨n', wordBraid w'⟩ = close ⟨n, wordBraid (pos (torusWord n k))⟩) :
    n + 1 ≤ n' + 1 ∧ k * n ≤ w'.length := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  have h := torusWord_fullTwist n j
  refine ⟨Nat.succ_le_succ (strands_le _ _ h _ hb), ?_⟩
  rw [← torusWord_length]
  exact length_le _ _ h w' hb

/-- **The torus knot `T(3,5)`**, the closure of `(σ₀ σ₁)^5`: every closed braid representing it has at
least three strands and at least ten crossings, and `(σ₀ σ₁)^5` has exactly these numbers. -/
theorem torus_three_five_least :
    (torusWord 2 5).length = 10 ∧ ∀ (n' : ℕ) (w' : List (Letter n')),
      close ⟨n', wordBraid w'⟩ = close ⟨2, wordBraid (pos (torusWord 2 5))⟩ →
        3 ≤ n' + 1 ∧ 10 ≤ w'.length :=
  ⟨torusWord_length 2 5, fun _ w' hb => torus_least (n := 2) (k := 5) (by norm_num) w' hb⟩

/-- **Positive closed braids with a full twist are minimal.**

1. If `w` is a positive word on `n + 1` strands whose braid is `α Δ²` with `α` positive, then every
   braid word with the same closure has at least `n + 1` strands and at least as many letters as `w`.
2. For `k ≥ n + 1` this applies to `(σ₀ ⋯ σ_{n-1})^k`, which has `k n` letters.
3. For `T(3,5)` the numbers are `3` strands and `10` letters. -/
theorem positive_fullTwist_least :
    (∀ (n : ℕ) (w a : List (Fin n)), wordBraid (pos w) = wordBraid (pos a) * braidFullTwist n →
      ∀ (n' : ℕ) (w' : List (Letter n')),
        close ⟨n', wordBraid w'⟩ = close ⟨n, wordBraid (pos w)⟩ →
          n + 1 ≤ n' + 1 ∧ w.length ≤ w'.length) ∧
    (∀ n k : ℕ, n + 1 ≤ k → (torusWord n k).length = k * n ∧
      ∀ (n' : ℕ) (w' : List (Letter n')),
        close ⟨n', wordBraid w'⟩ = close ⟨n, wordBraid (pos (torusWord n k))⟩ →
          n + 1 ≤ n' + 1 ∧ k * n ≤ w'.length) ∧
    ((torusWord 2 5).length = 10 ∧ ∀ (n' : ℕ) (w' : List (Letter n')),
      close ⟨n', wordBraid w'⟩ = close ⟨2, wordBraid (pos (torusWord 2 5))⟩ →
        3 ≤ n' + 1 ∧ 10 ≤ w'.length) :=
  ⟨fun _ w a h _ w' hb => ⟨Nat.succ_le_succ (strands_le w a h _ hb), length_le w a h w' hb⟩,
    fun n k hk => ⟨torusWord_length n k, fun _ w' hb => torus_least hk w' hb⟩,
    torus_three_five_least⟩

end QOU.LinkCarrier
