/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import HeckeTemperleyLieb.OcneanuTraceAnyRing
import HeckeTemperleyLieb.HeckeMatsumoto
import QOU.MassTheory.BorromeanLPStability

/-!
# Stability of a braid word, without coordinates

Let `H = Hecke K q qi n` be the Hecke algebra on `n + 1` strands and `tr` the Markov trace with
parameter `z`. An element `x` is **stable** when `0 ≤ tr (T_v x)` for every permutation braid
`T_v` (`StableElt`): the positive braids in which two strands cross at most once. No basis is
expanded and no matrix is formed. An atom word is stable when its element is (`StableWord`).

* `stableElt_iff_reduced`: it is enough to test the products along reduced words, and any
  reduced word for `v` gives the same test (Matsumoto).
* `stableElt_iff_table`: **the matrix form is a theorem.** If `x = Σ_w c_w T_w`, then `x` is
  stable iff `0 ≤ Σ_w tr(T_v T_w) c_w` for every `v`. `stableElt_iff_coord` applies it to the
  coordinates of `x` in the standard basis.
* `tr_conj`: conjugate words have the same trace, as they must, having the same closure.
* `stableWord_proton_iff`: for the proton word `(σ₀σ₁⁻¹)³` stability is the six inequalities of
  `BorromeanNF.BorromeanLPStableAt`, so `borromean_lpStable_zD_iff` applies to it.
* `stableWord_proton`, `not_stableWord_protonConj`, `tr_protonConj`: at `q = 13/10`,
  `z = q³/(q² + 1)`, the proton word is stable and its conjugate by `σ₀³`, a word with the same
  closed braid, is not. So stability belongs to the word, not to the closed braid.

LaTeX labels: `def:lp-stable`, `def:stable-atom`, `def:unstable-atom`,
`prop:stability-matrix-form`, `prop:stability-depends-on-word`

-- Ref: [elrifai-morton1994] (permutation braids)
-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (Thm 4.4.6)
-/

set_option autoImplicit false

namespace QOU.BraidKnot

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset
  QOU.SchurWeyl.OcneanuTraceAnyRing QOU.SchurWeyl.HeckeInclusion Equiv

variable {K : Type*} [CommRing K] {q qi : K} {n : ℕ}

/-! ## The definition -/

/-- **Stable element.** Every pairing `tr (T_v x)` with a permutation braid is nonnegative. -/
def StableElt [LE K] (z : K) (x : Hecke K q qi n) : Prop :=
  ∀ v : Perm (Fin (n + 1)), 0 ≤ tr q qi z n (stdElt n v * x)

/-- A letter of an atom word: a strand position and the weights of `σᵢ` and `σᵢ⁻¹`. A crossing
has weights `(1, 0)` or `(0, 1)`; a trace-averaged connector has two equal weights with sum `1`. -/
abbrev Letter (K : Type*) (n : ℕ) := Fin n × K × K

/-- The positive crossing `σᵢ`. -/
def pos (i : Fin n) : Letter K n := (i, 1, 0)

/-- The negative crossing `σᵢ⁻¹`. -/
def neg (i : Fin n) : Letter K n := (i, 0, 1)

variable (q qi) in
/-- The element of a letter. -/
def letterElt (l : Letter K n) : Hecke K q qi n :=
  l.2.1 • σ K q qi n l.1 + l.2.2 • σInv K q qi n l.1

variable (q qi) in
/-- The element `T_K` of an atom word. -/
def wordElt (w : List (Letter K n)) : Hecke K q qi n := (w.map (letterElt q qi)).prod

variable (q qi) in
/-- **Stable word.** The element of the word is stable. -/
def StableWord [LE K] (z : K) (w : List (Letter K n)) : Prop := StableElt z (wordElt q qi w)

@[simp] theorem letterElt_pos (i : Fin n) : letterElt q qi (pos i) = σ K q qi n i := by
  simp [letterElt, pos]

@[simp] theorem letterElt_neg (i : Fin n) : letterElt q qi (neg i) = σInv K q qi n i := by
  simp [letterElt, neg]

/-! ## Independence of choices, and the matrix form -/

/-- **Any reduced words will do.** `x` is stable iff its pairing with the product along every
reduced positive word is nonnegative. -/
theorem stableElt_iff_reduced [LE K] (z : K) (x : Hecke K q qi n) :
    StableElt z x ↔ ∀ u : List (Fin n), u.length = ninv ((u.map adjT).prod) →
      0 ≤ tr q qi z n ((u.map (σ K q qi n)).prod * x) := by
  constructor
  · intro h u hu
    rw [prod_σ_of_reduced n u hu]
    exact h _
  · intro h v
    rw [stdElt_eq_prod_word]
    exact h _ (by rw [stdWord_prod_eq, stdWord_length])

/-- **The matrix form.** For `x = Σ_w c_w T_w`, stability is the componentwise inequality for
the table of pairings `tr (T_v T_w)`. -/
theorem stableElt_iff_table [LE K] (z : K) (c : Perm (Fin (n + 1)) → K) :
    StableElt z (∑ w, c w • stdElt (K := K) (q := q) (qi := qi) n w) ↔
      ∀ v, 0 ≤ ∑ w, tr q qi z n (stdElt n v * stdElt n w) * c w := by
  refine forall_congr' fun v => ?_
  rw [Finset.mul_sum, map_sum]
  simp only [mul_smul_comm, map_smul, smul_eq_mul, mul_comm]

/-- The matrix form in the coordinates of `x` on the standard basis. -/
theorem stableElt_iff_coord [LE K] (z : K) (x : Hecke K q qi n) :
    StableElt z x ↔ ∀ v, 0 ≤ ∑ w, tr q qi z n (stdElt n v * stdElt n w)
      * (stdBasisAny q qi n).repr x w := by
  rw [← stableElt_iff_table]
  have h := (stdBasisAny q qi n).sum_repr x
  simp only [stdBasisAny_apply] at h
  rw [h]

theorem tr_mul_comm (z : K) (x y : Hecke K q qi n) :
    tr q qi z n (x * y) = tr q qi z n (y * x) := (cyc_sym q qi z n).1 x y

/-- Conjugate elements have the same trace. -/
theorem tr_conj (z : K) (g g' x : Hecke K q qi n) (h : g' * g = 1) :
    tr q qi z n (g * x * g') = tr q qi z n x := by
  rw [tr_mul_comm, ← mul_assoc, h, one_mul]

/-! ## Three strands -/

section Three

open QOU.BorromeanNF

/-- The Markov trace on normal-form coordinates of `H₃(q)`. -/
def coordTr (z h : K) (v : Coord K) : K :=
  v.e + z * v.a + z * v.b + z ^ 2 * v.ab + z ^ 2 * v.ba + (h * z ^ 2 + z) * v.aba

/-- `σ₀` on three strands. -/
abbrev a₀ (q qi : K) : Hecke K q qi 2 := σ K q qi 2 0

/-- `σ₁` on three strands. -/
abbrev a₁ (q qi : K) : Hecke K q qi 2 := σ K q qi 2 1

theorem tr_a₀ (z : K) : tr q qi z 2 (a₀ q qi) = z := by
  have h1 := tr_incl q qi z 1 (σ K q qi 1 0)
  rw [heckeIncl_σ] at h1
  have h2 := tr_markov q qi z 0 1
  rw [map_one, one_mul, tr_one, mul_one] at h2
  exact h1.trans h2

theorem tr_mul_a₁ (z : K) (x : Hecke K q qi 1) :
    tr q qi z 2 (heckeIncl K q qi 1 x * a₁ q qi) = z * tr q qi z 1 x := tr_markov q qi z 1 x

theorem incl_σ : heckeIncl K q qi 1 (σ K q qi 1 0) = a₀ q qi := heckeIncl_σ K q qi 1 0

theorem tr_σ_one (z : K) : tr q qi z 1 (σ K q qi 1 0) = z := by
  have h2 := tr_markov q qi z 0 1
  rwa [map_one, one_mul, tr_one, mul_one] at h2

theorem tr_a₁ (z : K) : tr q qi z 2 (a₁ q qi) = z := by
  have h := tr_mul_a₁ (q := q) (qi := qi) z 1
  rwa [map_one, one_mul, tr_one, mul_one] at h

theorem tr_a₀a₁ (z : K) : tr q qi z 2 (a₀ q qi * a₁ q qi) = z ^ 2 := by
  rw [← incl_σ, tr_mul_a₁, tr_σ_one, sq]

theorem tr_a₀a₁a₀ (hqi : q * qi = 1) (z : K) :
    tr q qi z 2 (a₀ q qi * a₁ q qi * a₀ q qi) = (q - qi) * z ^ 2 + z := by
  rw [tr_mul_comm, ← mul_assoc, σ_quadratic_qou K q qi 2 hqi, add_mul, smul_mul_assoc, one_mul,
    map_add, map_smul, tr_a₀a₁, tr_a₁, smul_eq_mul]

/-- The trace of an element of `H₃(q)` from its coordinates. -/
theorem tr_eval (hqi : q * qi = 1) (z : K) (v : Coord K) :
    tr q qi z 2 (eval (a₀ q qi) (a₁ q qi) v) = coordTr z (q - qi) v := by
  simp only [eval, map_add, map_smul, smul_eq_mul, tr_one, tr_a₀, tr_a₁, tr_a₀a₁,
    tr_a₀a₁a₀ hqi, tr_mul_comm z (a₁ q qi) (a₀ q qi), coordTr]
  ring

/-- The six permutations of three strands, each with a reduced word. -/
theorem perm_three (v : Perm (Fin 3)) :
    ∃ u ∈ ([[], [0], [1], [0, 1], [1, 0], [0, 1, 0]] : List (List (Fin 2))),
      u.length = ninv ((u.map adjT).prod) ∧ (u.map adjT).prod = v := by
  revert v; decide

theorem reduced_three : ∀ u ∈ ([[], [0], [1], [0, 1], [1, 0], [0, 1, 0]] : List (List (Fin 2))),
    u.length = ninv ((u.map adjT).prod) := by decide

/-- **Stability on three strands** is six inequalities on the coordinates. -/
theorem stableElt_eval_iff [LE K] (hqi : q * qi = 1) (z : K) (v : Coord K) :
    StableElt z (eval (a₀ q qi) (a₁ q qi) v) ↔
      0 ≤ coordTr z (q - qi) v ∧ 0 ≤ coordTr z (q - qi) (rs1 (q - qi) v) ∧
      0 ≤ coordTr z (q - qi) (rs2 (q - qi) v) ∧
      0 ≤ coordTr z (q - qi) (rs2 (q - qi) (rs1 (q - qi) v)) ∧
      0 ≤ coordTr z (q - qi) (rs1 (q - qi) (rs2 (q - qi) v)) ∧
      0 ≤ coordTr z (q - qi) (rs1 (q - qi) (rs2 (q - qi) (rs1 (q - qi) v))) := by
  have h1 := σ_quadratic_qou K q qi 2 hqi 0
  have h2 := σ_quadratic_qou K q qi 2 hqi 1
  have hb : a₀ q qi * a₁ q qi * a₀ q qi = a₁ q qi * a₀ q qi * a₁ q qi :=
    σ_braid K q qi 2 0 (by decide)
  have e1 := eval_rs1 (q - qi) (a₀ q qi) (a₁ q qi) h1
  have e2 := eval_rs2 (q - qi) (a₀ q qi) (a₁ q qi) h2 hb
  have key : StableElt z (eval (a₀ q qi) (a₁ q qi) v) ↔
      ∀ u ∈ ([[], [0], [1], [0, 1], [1, 0], [0, 1, 0]] : List (List (Fin 2))),
        0 ≤ tr q qi z 2 ((u.map (σ K q qi 2)).prod * eval (a₀ q qi) (a₁ q qi) v) := by
    constructor
    · exact fun h u hu => (stableElt_iff_reduced z _).1 h u (reduced_three u hu)
    · intro h w
      obtain ⟨u, hu, hl, rfl⟩ := perm_three w
      rw [← prod_σ_of_reduced 2 u hl]
      exact h u hu
  rw [key]
  simp only [List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true,
    List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, one_mul]
  simp only [tr_mul_comm z _ (eval (a₀ q qi) (a₁ q qi) v), ← mul_assoc, ← e1, ← e2, tr_eval hqi]

/-- The proton word `(σ₀σ₁⁻¹)³`. -/
def protonWord : List (Letter K 2) := [pos 0, neg 1, pos 0, neg 1, pos 0, neg 1]

/-- The proton word conjugated by `σ₀³`. -/
def protonConj : List (Letter K 2) :=
  [pos 0, pos 0, pos 0] ++ protonWord ++ [neg 0, neg 0, neg 0]

theorem wordElt_append (u w : List (Letter K n)) :
    wordElt q qi (u ++ w) = wordElt q qi u * wordElt q qi w := by simp [wordElt]

theorem wordElt_proton (hqi : q * qi = 1) :
    wordElt q qi protonWord = eval (a₀ q qi) (a₁ q qi) (borromeanPow (q - qi) 3) := by
  have hb : a₀ q qi * a₁ q qi * a₀ q qi = a₁ q qi * a₀ q qi * a₁ q qi :=
    σ_braid K q qi 2 0 (by decide)
  rw [eval_borromeanPow (q - qi) _ _ (σ_quadratic_qou K q qi 2 hqi 0)
    (σ_quadratic_qou K q qi 2 hqi 1) hb]
  simp only [wordElt, protonWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
    letterElt_pos, letterElt_neg, mul_one, σInv, pow_succ, pow_zero, one_mul, mul_assoc]

/-- **The proton word.** Its stability is the six inequalities already settled in
`BorromeanLPStability`, for every `q` with inverse `qi` and every `z`. -/
theorem stableWord_proton_iff [LinearOrder K] (hqi : q * qi = 1) (z : K) :
    StableWord q qi z (protonWord : List (Letter K 2)) ↔ BorromeanLPStableAt z (q - qi) := by
  rw [StableWord, wordElt_proton hqi, stableElt_eval_iff hqi, lpStableAt_iff_channel]
  have six : ∀ P : Fin 6 → Prop, (∀ i, P i) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 ∧ P 4 ∧ P 5 := fun P =>
    ⟨fun h => ⟨h 0, h 1, h 2, h 3, h 4, h 5⟩, fun ⟨h0, h1, h2, h3, h4, h5⟩ i => by
      fin_cases i
      exacts [h0, h1, h2, h3, h4, h5]⟩
  rw [six]
  generalize q - qi = h
  have e0 : coordTr z h (borromeanPow h 3) = channel z h 0 := by
    rw [channel_eq_0, borromeanPow_three]; simp only [coordTr]; ring
  have e1 : coordTr z h (rs1 h (borromeanPow h 3)) = channel z h 1 := by
    rw [channel_eq_1, borromeanPow_three]; simp only [coordTr, rs1]; ring
  have e2 : coordTr z h (rs2 h (borromeanPow h 3)) = channel z h 2 := by
    rw [channel_eq_2, borromeanPow_three]; simp only [coordTr, rs2]; ring
  have e3 : coordTr z h (rs2 h (rs1 h (borromeanPow h 3))) = channel z h 3 := by
    rw [channel_eq_3, borromeanPow_three]; simp only [coordTr, rs1, rs2]; ring
  have e4 : coordTr z h (rs1 h (rs2 h (borromeanPow h 3))) = channel z h 4 := by
    rw [channel_eq_4, borromeanPow_three]; simp only [coordTr, rs1, rs2]; ring
  have e5 : coordTr z h (rs1 h (rs2 h (rs1 h (borromeanPow h 3)))) = channel z h 5 := by
    rw [channel_eq_5, borromeanPow_three]; simp only [coordTr, rs1, rs2]; ring
  rw [e0, e1, e2, e3, e4, e5]

/-! ## One closed braid, two answers -/

/-- Right multiplication by `σ₀⁻¹ = σ₀ − h` on coordinates. -/
def rs1inv (h : K) (v : Coord K) : Coord K :=
  let w := rs1 h v
  ⟨w.e - h * v.e, w.a - h * v.a, w.b - h * v.b, w.ab - h * v.ab, w.ba - h * v.ba,
    w.aba - h * v.aba⟩

theorem eval_rs1inv {A : Type*} [Ring A] [Algebra K A] (h : K) (s1 s2 : A)
    (h1 : s1 * s1 = h • s1 + 1) (v : Coord K) :
    eval s1 s2 (rs1inv h v) = eval s1 s2 v * (s1 - h • (1 : A)) := by
  have hl : eval s1 s2 (rs1inv h v) = eval s1 s2 (rs1 h v) - h • eval s1 s2 v := by
    simp only [eval, rs1inv, sub_smul, mul_smul, smul_add]
    abel
  rw [hl, eval_rs1 h s1 s2 h1, mul_sub, mul_smul_comm, mul_one]

/-- The words `σ₀⁻³` and `σ₀³` are inverse to each other. -/
theorem conjugators_inverse (hqi : q * qi = 1) :
    wordElt q qi [neg 0, neg 0, neg 0] * wordElt q qi [pos 0, pos 0, pos 0]
      = (1 : Hecke K q qi 2) := by
  have e := σInv_mul_σ K q qi 2 hqi 0
  have e' : ∀ x, σInv K q qi 2 0 * (σ K q qi 2 0 * x) = x := fun x => by
    rw [← mul_assoc, e, one_mul]
  simp [wordElt, mul_assoc, e, e']

/-- The conjugated proton word has the same trace as the proton word: the two have the same
closed braid. -/
theorem tr_protonConj (hqi : q * qi = 1) (z : K) :
    tr q qi z 2 (wordElt q qi protonConj) = tr q qi z 2 (wordElt q qi protonWord) := by
  rw [protonConj, wordElt_append, wordElt_append, tr_conj z _ _ _ (conjugators_inverse hqi)]

/-- Coordinates of the conjugated proton word. -/
def protonConjCoord (h : K) : Coord K :=
  rs1inv h (rs1inv h (rs1inv h (rs2inv h (rs1 h (rs2inv h (rs1 h (rs2inv h (rs1 h
    (rs1 h (rs1 h (rs1 h one)))))))))))

theorem wordElt_protonConj (hqi : q * qi = 1) :
    wordElt q qi protonConj = eval (a₀ q qi) (a₁ q qi) (protonConjCoord (q - qi)) := by
  have hb : a₀ q qi * a₁ q qi * a₀ q qi = a₁ q qi * a₀ q qi * a₁ q qi :=
    σ_braid K q qi 2 0 (by decide)
  have h1 := σ_quadratic_qou K q qi 2 hqi 0
  have h2 := σ_quadratic_qou K q qi 2 hqi 1
  have h0 : eval (a₀ q qi) (a₁ q qi) (one : Coord K) = 1 := by simp [eval, one]
  simp only [protonConjCoord, eval_rs1inv (q - qi) _ _ h1, eval_rs1 (q - qi) _ _ h1,
    eval_rs2inv (q - qi) _ _ h2 hb, h0]
  simp only [wordElt, protonConj, protonWord, List.cons_append, List.nil_append,
    List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, letterElt_pos, letterElt_neg,
    mul_one, one_mul, σInv, mul_assoc]

/-- At `q = 13/10` and `z = q³/(q² + 1) = 2197/2690` the proton word is stable. -/
theorem stableWord_proton :
    StableWord (13 / 10 : ℚ) (10 / 13) (2197 / 2690) protonWord := by
  rw [stableWord_proton_iff (by norm_num)]
  exact (borromean_lpStable_zD_iff (13 / 10 : ℚ) (10 / 13) (2197 / 2690) (by norm_num)
    (by norm_num) (by norm_num)).2 (by norm_num [sigmaPoly])

/-- At the same `q` and `z` its conjugate by `σ₀³` is not: the pairing with `σ₁σ₀` is
negative. -/
theorem not_stableWord_protonConj :
    ¬ StableWord (13 / 10 : ℚ) (10 / 13) (2197 / 2690) protonConj := by
  rw [StableWord, wordElt_protonConj (by norm_num), stableElt_eval_iff (by norm_num)]
  rintro ⟨-, -, -, -, h, -⟩
  revert h
  norm_num [protonConjCoord, coordTr, rs1, rs2, rs1inv, rs2inv, one]

end Three

end QOU.BraidKnot
