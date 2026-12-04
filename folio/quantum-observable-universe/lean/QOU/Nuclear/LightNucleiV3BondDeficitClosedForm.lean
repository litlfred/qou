/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.BorromeanMarkovTrace
import QOU.Nuclear.DeuteronBondDrop
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Light-Nuclei `V³` Bond Deficit Closed Form & Proton-`q₀` `0.0021 · E` Cap (`qou-7g4i`)

Derives from first principles on the Iwahori–Hecke permutation-basis Ocneanu/Markov trace
over arbitrary `[CommRing R]`, `[Field F]`, and strict ordered fields
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0 sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ` imports, `0` unproved trace hypotheses; Ref: bean `qou-7g4i`, parent `qou-myts`):

1. **§1 — Exact Generic-`(z, h)` Markov Traces of `V₀³` and `V₁³ · V₀³` over `[CommRing R]`:**
   - Evaluates on `H₃(q)` (`3! = 6` permutations) and `H₄(q)` (`4! = 24` permutations) the
     normalized Ocneanu/Markov trace of the single Borromean confinement core
     `V₀³ = (σ₀ σ₁⁻¹)³ = (σ₀ (σ₁ - h))³` and the two-core bonded word
     `V₁³ · V₀³ = (σ₁ (σ₂ - h))³ (σ₀ (σ₁ - h))³`, proving over arbitrary `[CommRing R]`
     (with `0` `[Field]` and `0` `2 ≠ 0` hypotheses):
     - `trV3Core z h = 1 + h⁴ (z² - h z - 1)`,
     - `trV3TwoBond z h = 1 + h⁴ (2 + h²) (z² - h z - 1)`,
     - `trV3Core z h - trV3TwoBond z h = -h⁴ (1 + h²) (z² - h z - 1)`.
   - Proves equivalence between the merging evaluator `ME` and the positive-word `trWord` sum
     (`me_eq_trWord_sum`), together with kernel-checked Hecke quadratic, braid, far-commutation,
     embedding stability, and top-strand Markov stabilisation identities on `H₄`.

2. **§2 — Convention-D Specialization (`z(q² + 1) = q³`), Unconditional Discharge of
   `DeuteronBondDrop`, & Denominator-Cleared `h⁴, h⁶` Jet:**
   - Proves over arbitrary `[CommRing R]` that under `q * qi = 1`, `z * (q² + 1) = q³`,
     `h = q - qi`, the `[2]_q² = h² + 4`-cleared Hecke quadratic defect equals `-[3]_q`:
     `(h² + 4) * (z² - h * z - 1) = -(3 + h²)` (`convD_hecke_quadratic_defect`).
   - Deduces `(h² + 4) * trV3Core z h = 4 + h² - 3h⁴ - h⁶` (certifying
     `QOU.BraidsAndKnots.IsBorromeanMarkovTrace h (trV3Core z h)`) and
     `(h² + 4) * trV3TwoBond z h = 4 + h² - 6h⁴ - 5h⁶ - h⁸`, whence
     `(h² + 4) * (trV3Core z h - trV3TwoBond z h) = h⁴ (1 + h²) (3 + h²)`.
   - Over `[Field F]`, discharges the trace hypotheses of `QOU.Nuclear.DeuteronBondDrop.one_sub_ratio`
     unconditionally (`v3_bond_deficit_closed_form_field`):
     `1 - trV3TwoBond z h / trV3Core z h = h⁴ (1 + h²) (3 + h²) / (4 + h² - 3h⁴ - h⁶)`,
     and proves the `ℝ`-free `h⁴, h⁶` remainder identity (`v3_bond_deficit_h4_h6_jet`).

3. **§3 — Strict Ordered-Field Proton-`q₀` Enclosure & Algebraic `B₂ < 0.0021 · E` No-Go:**
   - On the rational substrate bracket `110997 / 100000 ≤ q ≤ 110998 / 100000`, proves over any
     strict ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `Real.log`):
     - `1501 / 1000000 < 1 - r₂ < 1504 / 1000000 < 21 / 10000`,
     - `1503 / 1000000 < (1 - r₂) / r₂ < 1507 / 1000000 < 21 / 10000`,
     - for every energy unit `0 < E` and every readout `L : K → K` bounded above by the
       tangent/secant upper Padé envelope `L(1 / r₂) ≤ (1 - r₂) / r₂` (satisfied by both
       `1 - r₂` and `Real.log(1 / r₂)`), `E * L(1 / r₂) < (21 / 10000) * E = 0.0021 · E`.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-/

set_option autoImplicit false

namespace QOU.Nuclear.LightNucleiV3BondDeficitClosedForm

/-! ## §1. Self-Contained `[CommRing R]` Permutation-Basis Markov Trace & Generic-`(z, h)` `V³` Traces -/

section CommRingEvaluator

variable {R : Type*} [CommRing R]

/-- Swap entries at positions `i` and `i + 1` of a permutation in one-line notation. -/
def swapAt (w : List ℕ) (i : ℕ) : List ℕ :=
  (w.set i (w.getD (i + 1) 0)).set (i + 1) (w.getD i 0)

/-- Right-multiply a formal `R`-linear combination of permutation basis elements `T_w` by `T_{s_i}`
under the Iwahori–Hecke relation `T_{s_i}² = h T_{s_i} + 1`. -/
def mulGen (h : R) (e : List (R × List ℕ)) (i : ℕ) : List (R × List ℕ) :=
  e.flatMap fun p =>
    if p.2.getD i 0 < p.2.getD (i + 1) 0 then [(p.1, swapAt p.2 i)]
    else [(p.1 * h, p.2), (p.1, swapAt p.2 i)]

/-- Right-multiply by a list of positive generator indices. -/
def mulGens (h : R) (e : List (R × List ℕ)) (l : List ℕ) : List (R × List ℕ) :=
  l.foldl (mulGen h) e

/-- Structural Ocneanu/Markov trace on a permutation basis element `T_w` of `H_m(q)`. -/
def trBasis (z h : R) : ℕ → List ℕ → R
  | 0, _ => 1
  | m + 1, w =>
    if w.getD m 0 = m then trBasis z h m (w.take m)
    else
      let b := w.idxOf m
      let w' := (List.range' b (m - b)).foldl swapAt w
      let c := (List.range' b (m - 1 - b)).reverse
      z * ((mulGens h [(1, w'.take m)] c).map fun p => p.1 * trBasis z h m p.2).sum

/-- Normalized Ocneanu/Markov trace of a positive generator word on `σ₀, …, σ_{n-1}` in `H_{n+1}`. -/
def trWord (z h : R) (n : ℕ) (w : List ℕ) : R :=
  ((mulGens h [(1, List.range (n + 1))] w).map fun p => p.1 * trBasis z h (n + 1) p.2).sum

/-- Linear extension of `trBasis` to formal `R`-combinations in `H_N`. -/
def trSum (z h : R) (N : ℕ) (e : List (R × List ℕ)) : R :=
  (e.map fun p => p.1 * trBasis z h N p.2).sum

/-- Plain recursive trace of `e · ∏ (σ_i + b)` without term merging. -/
def P (z h : R) (N : ℕ) : List (R × List ℕ) → List (R × ℕ) → R
  | e, [] => trSum z h N e
  | e, (b, i) :: L => P z h N (mulGen h e i) L + b * P z h N e L

/-- Insert `(c, w)` into a formal sum, merging coefficients on identical permutations. -/
def addTerm (c : R) (w : List ℕ) : List (R × List ℕ) → List (R × List ℕ)
  | [] => [(c, w)]
  | (d, v) :: rest => if v = w then (d + c, v) :: rest else (d, v) :: addTerm c w rest

/-- Collect like permutation basis terms in a formal sum. -/
def collect (e : List (R × List ℕ)) : List (R × List ℕ) :=
  e.foldr (fun p acc => addTerm p.1 p.2 acc) []

/-- Multiply a formal sum by a single affine Hecke letter `σ_i + b` and merge like terms. -/
def stepL (h : R) (e : List (R × List ℕ)) (bi : R × ℕ) : List (R × List ℕ) :=
  collect (mulGen h e bi.2 ++ e.map fun p => (bi.1 * p.1, p.2))

/-- Merging Ocneanu/Markov evaluator on affine Hecke words `∏ (σ_i + b)`. -/
def ME (z h : R) (N : ℕ) (e : List (R × List ℕ)) (L : List (R × ℕ)) : R :=
  trSum z h N (L.foldl (stepL h) e)

/-- Expand `∏ (σ_i + b)` into a formal sum of positive words. -/
def subwords : List (R × ℕ) → List (R × List ℕ)
  | [] => [(1, [])]
  | (b, i) :: L =>
    (subwords L).map (fun p => (p.1, i :: p.2)) ++
      (subwords L).map (fun p => (b * p.1, p.2))

private lemma mulGen_cons (h : R) (e : List (R × List ℕ)) (p : R × List ℕ) (i : ℕ) :
    mulGen h (p :: e) i = mulGen h [p] i ++ mulGen h e i := by
  simp [mulGen, List.flatMap_cons]

private lemma mulGen_append (h : R) (e₁ e₂ : List (R × List ℕ)) (i : ℕ) :
    mulGen h (e₁ ++ e₂) i = mulGen h e₁ i ++ mulGen h e₂ i := by
  simp [mulGen, List.flatMap_append]

private lemma mulGen_scale (h b : R) (i : ℕ) : ∀ e : List (R × List ℕ),
    mulGen h (e.map fun p => (b * p.1, p.2)) i = (mulGen h e i).map fun p => (b * p.1, p.2)
  | [] => by simp [mulGen]
  | p :: e => by
    rw [List.map_cons, mulGen_cons, mulGen_cons h e p, mulGen_scale h b i e, List.map_append]
    congr 1
    simp only [mulGen, List.flatMap_cons, List.flatMap_nil, List.append_nil]
    split_ifs <;> simp [mul_assoc]

private lemma P_append (z h : R) (N : ℕ) : ∀ (L : List (R × ℕ)) (e₁ e₂ : List (R × List ℕ)),
    P z h N (e₁ ++ e₂) L = P z h N e₁ L + P z h N e₂ L
  | [], e₁, e₂ => by
    simp only [P, trSum, List.map_append]
    induction e₁ with
    | nil => simp
    | cons p e ih =>
      simp only [List.map_cons, List.cons_append, List.sum_cons] at ih ⊢
      rw [ih]; ring
  | (b, i) :: L, e₁, e₂ => by
    simp only [P]; rw [mulGen_append, P_append z h N L, P_append z h N L]; ring

private lemma P_scale (z h : R) (N : ℕ) (b : R) : ∀ (L : List (R × ℕ)) (e : List (R × List ℕ)),
    P z h N (e.map fun p => (b * p.1, p.2)) L = b * P z h N e L
  | [], e => by
    simp only [P, trSum]
    induction e with
    | nil => simp
    | cons p e ih =>
      simp only [List.map_cons, List.sum_cons] at ih ⊢
      rw [ih]; ring
  | (c, i) :: L, e => by
    simp only [P]; rw [mulGen_scale, P_scale z h N b L, P_scale z h N b L]; ring

private lemma P_single (z h : R) (N : ℕ) (L : List (R × ℕ)) (c : R) (w : List ℕ) :
    P z h N [(c, w)] L = c * P z h N [(1, w)] L := by
  simpa using P_scale z h N c L [(1, w)]

private lemma P_cons (z h : R) (N : ℕ) (L : List (R × ℕ)) (p : R × List ℕ) (e : List (R × List ℕ)) :
    P z h N (p :: e) L = P z h N [p] L + P z h N e L := by
  rw [← P_append]; rfl

private lemma P_nil (z h : R) (N : ℕ) : ∀ L : List (R × ℕ), P z h N [] L = 0
  | [] => by simp [P, trSum]
  | (_, i) :: L => by simp [P, mulGen, P_nil z h N L]

private lemma P_addTerm (z h : R) (N : ℕ) (L : List (R × ℕ)) (c : R) (w : List ℕ) :
    ∀ acc : List (R × List ℕ), P z h N (addTerm c w acc) L = P z h N [(c, w)] L + P z h N acc L
  | [] => by simp [addTerm, P_nil]
  | (d, v) :: rest => by
    by_cases hv : v = w
    · subst hv
      simp only [addTerm, if_true]
      rw [P_cons z h N L (d + c, v) rest, P_cons z h N L (d, v) rest,
        P_single z h N L (d + c), P_single z h N L d, P_single z h N L c]
      ring
    · simp only [addTerm, hv, if_false]
      rw [P_cons z h N L (d, v) (addTerm c w rest), P_addTerm z h N L c w rest,
        P_cons z h N L (d, v) rest]
      ring

private lemma P_collect (z h : R) (N : ℕ) (L : List (R × ℕ)) :
    ∀ e : List (R × List ℕ), P z h N (collect e) L = P z h N e L
  | [] => rfl
  | p :: e => by
    have ih := P_collect z h N L e
    simp only [collect, List.foldr_cons] at ih ⊢
    rw [P_addTerm, ih, P_cons z h N L p e]

/-- The merging evaluator `ME` equals the unmerged recursive trace `P` over any `[CommRing R]`. -/
theorem ME_eq_P (z h : R) (N : ℕ) : ∀ (L : List (R × ℕ)) (e : List (R × List ℕ)),
    ME z h N e L = P z h N e L
  | [], _ => rfl
  | (b, i) :: L, e => by
    simp only [ME, List.foldl_cons]
    have ih := ME_eq_P z h N L (stepL h e (b, i))
    simp only [ME] at ih
    rw [ih, stepL, P_collect, P_append, P_scale, P]

private lemma sum_map_append (f : R × List ℕ → R) (a b : List (R × List ℕ)) :
    ((a ++ b).map f).sum = (a.map f).sum + (b.map f).sum := by
  induction a with
  | nil => simp
  | cons p a ih => simp only [List.cons_append, List.map_cons, List.sum_cons, ih]; ring

private lemma sum_map_mul (b : R) (f : R × List ℕ → R) (a : List (R × List ℕ)) :
    (a.map fun p => b * f p).sum = b * (a.map f).sum := by
  induction a with
  | nil => simp
  | cons p a ih => simp only [List.map_cons, List.sum_cons, ih]; ring

/-- `P` expands into the sum over positive `subwords` of `trSum`. -/
theorem P_subwords (z h : R) (N : ℕ) (init : List (R × List ℕ)) :
    ∀ (L : List (R × ℕ)) (pre : List ℕ),
      P z h N (mulGens h init pre) L =
        ((subwords L).map fun p => p.1 * trSum z h N (mulGens h init (pre ++ p.2))).sum
  | [], pre => by simp [P, subwords]
  | (b, i) :: L, pre => by
    simp only [P, subwords]
    have h1 : mulGen h (mulGens h init pre) i = mulGens h init (pre ++ [i]) := by
      simp [mulGens, List.foldl_append]
    rw [h1, P_subwords z h N init L (pre ++ [i]), P_subwords z h N init L pre, sum_map_append]
    simp only [List.map_map, Function.comp_def, List.append_assoc, List.singleton_append]
    rw [← sum_map_mul]
    congr 1
    apply congrArg
    apply List.map_congr_left
    intro p _
    ring

/-- `ME` on `[(1, List.range (n + 1))]` equals the `subwords` expansion of `trWord` over `[CommRing R]`. -/
theorem me_eq_trWord_sum (z h : R) (n : ℕ) (L : List (R × ℕ)) :
    ME z h (n + 1) [(1, List.range (n + 1))] L =
      ((subwords L).map fun p => p.1 * trWord z h n p.2).sum := by
  have hs := P_subwords z h (n + 1) [(1, List.range (n + 1))] L []
  simp only [mulGens, List.foldl_nil, List.nil_append] at hs
  rw [ME_eq_P, hs]
  rfl

/-- Positive generator letter `σ_i` (`b = 0`) over `R`. -/
def lPos (i : ℕ) : R × ℕ := (0, i)

/-- Inverse generator letter `σ_i⁻¹ = σ_i - h` (`b = -h`) over `R`. -/
def lInv (h : R) (i : ℕ) : R × ℕ := (-h, i)

/-- The 6-letter Borromean confinement core word `V_k³ = (σ_k σ_{k+1}⁻¹)³` starting on strand `k`. -/
def v3Word (h : R) (k : ℕ) : List (R × ℕ) :=
  [lPos k, lInv h (k + 1), lPos k, lInv h (k + 1), lPos k, lInv h (k + 1)]

/-- Normalized 3-strand Ocneanu/Markov trace `tr₃(V₀³)` of a single Borromean core over `R`. -/
def trV3Core (z h : R) : R :=
  ME z h 3 [(1, [0, 1, 2])] (v3Word h 0)

/-- Normalized 4-strand Ocneanu/Markov trace `tr₄(V₁³ · V₀³)` of two bonded Borromean cores over `R`. -/
def trV3TwoBond (z h : R) : R :=
  ME z h 4 [(1, [0, 1, 2, 3])] (v3Word h 1 ++ v3Word h 0)

private theorem trB_zero (z h : R) (w : List ℕ) : trBasis z h 0 w = 1 := rfl

private theorem trB_cons (z h : R) (m a : ℕ) (l : List ℕ) :
    trBasis z h (m + 1) (a :: l) =
      if (a :: l).getD m 0 = m then trBasis z h m ((a :: l).take m)
      else
        z * ((mulGens h [(1, ((List.range' ((a :: l).idxOf m) (m - (a :: l).idxOf m)).foldl swapAt
          (a :: l)).take m)] (List.range' ((a :: l).idxOf m) (m - 1 - (a :: l).idxOf m)).reverse).map
            fun p => p.1 * trBasis z h m p.2).sum := by
  rw [trBasis]

/-- Decision-assisted `[CommRing R]` unfolding macro for concrete 3- and 4-strand Hecke words. -/
macro "hecke_me_eval" : tactic => `(tactic| (
  try simp only [trV3Core, trV3TwoBond, ME, v3Word, lPos, lInv,
    List.cons_append, List.nil_append, List.foldl_cons, List.foldl_nil]
  try simp (config := {decide := true}) only [stepL, collect, addTerm, mulGen, swapAt,
    List.flatMap_cons, List.flatMap_nil, List.map_cons, List.map_nil, List.cons_append,
    List.nil_append, List.foldr_cons, List.foldr_nil, List.getD_cons_zero, List.getD_cons_succ,
    List.set_cons_zero, List.set_cons_succ, List.append_nil, ite_true, ite_false,
    mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
  try simp only [trSum, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    mul_zero, zero_mul, add_zero, zero_add, mul_one, one_mul]
  try simp (config := {decide := true}) only [trB_zero, trB_cons, mulGens, mulGen, swapAt,
    List.range', List.idxOf, List.take, List.foldl_cons, List.foldl_nil, List.flatMap_cons,
    List.flatMap_nil, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
    List.getD_cons_zero, List.getD_cons_succ, List.set_cons_zero, List.set_cons_succ,
    List.reverse_cons, List.reverse_nil, List.cons_append, List.nil_append, List.append_nil,
    ite_true, ite_false, List.findIdx_cons, List.findIdx_nil, List.take_succ_cons,
    List.take_zero, cond_true, cond_false, Nat.reduceBEq, beq_self_eq_true,
    Nat.reduceSub, Nat.reduceAdd]
  try ring))

/-- Unit normalization, Hecke quadratic/braid/far relations, embedding stability, and top-strand
Markov stabilisation of `ME` on `H₄` (`[CommRing R]`). -/
theorem me_h4_hecke_and_markov_identities (z h : R) :
    ME z h 4 [(1, [0, 1, 2, 3])] [] = 1 ∧
    ME z h 4 [(1, [0, 1, 2, 3])] [lPos 1, lPos 1] =
      h * ME z h 4 [(1, [0, 1, 2, 3])] [lPos 1] + 1 ∧
    ME z h 4 [(1, [0, 1, 2, 3])] [lPos 0, lPos 1, lPos 0] =
      ME z h 4 [(1, [0, 1, 2, 3])] [lPos 1, lPos 0, lPos 1] ∧
    ME z h 4 [(1, [0, 1, 2, 3])] [lPos 1, lPos 2, lPos 1] =
      ME z h 4 [(1, [0, 1, 2, 3])] [lPos 2, lPos 1, lPos 2] ∧
    ME z h 4 [(1, [0, 1, 2, 3])] [lPos 0, lPos 2] =
      ME z h 4 [(1, [0, 1, 2, 3])] [lPos 2, lPos 0] ∧
    ME z h 4 [(1, [0, 1, 2, 3])] (v3Word h 0) = trV3Core z h ∧
    ME z h 4 [(1, [0, 1, 2, 3])] (v3Word h 0 ++ [lPos 2]) = z * trV3Core z h := by
  refine ⟨by hecke_me_eval, by hecke_me_eval, by hecke_me_eval, by hecke_me_eval,
    by hecke_me_eval, by hecke_me_eval, by hecke_me_eval⟩

set_option maxRecDepth 50000 in
set_option maxHeartbeats 800000 in
/-- **Generic-`(z, h)` 3-Strand Borromean Core Markov Trace (`[CommRing R]`, `0 [Field]`):**
`tr₃(V₀³) = 1 + h⁴ (z² - h z - 1)`. -/
theorem trV3Core_closed_form (z h : R) :
    trV3Core z h = 1 + h ^ 4 * (z ^ 2 - h * z - 1) := by
  hecke_me_eval

set_option maxRecDepth 50000 in
set_option maxHeartbeats 800000 in
/-- **Generic-`(z, h)` 4-Strand Two-Core Bonded Markov Trace (`[CommRing R]`, `0 [Field]`):**
`tr₄(V₁³ · V₀³) = 1 + h⁴ (2 + h²) (z² - h z - 1)`. -/
theorem trV3TwoBond_closed_form (z h : R) :
    trV3TwoBond z h = 1 + h ^ 4 * (2 + h ^ 2) * (z ^ 2 - h * z - 1) := by
  hecke_me_eval

/-- **Generic-`(z, h)` Single-Bond Markov Trace Drop (`[CommRing R]`):**
`tr₃(V₀³) - tr₄(V₁³ · V₀³) = -h⁴ (1 + h²) (z² - h z - 1)`. -/
theorem trV3Core_sub_trV3TwoBond (z h : R) :
    trV3Core z h - trV3TwoBond z h = -h ^ 4 * (1 + h ^ 2) * (z ^ 2 - h * z - 1) := by
  rw [trV3Core_closed_form, trV3TwoBond_closed_form]
  ring

/-- On the abelian/one-row locus `z² - h z - 1 = 0` (`z = q` or `z = -q⁻¹`), both `tr₃(V₀³)` and
`tr₄(V₁³ · V₀³)` equal `1` identically. -/
theorem trV3_vanishes_on_hecke_quadratic (z h : R) (hz : z ^ 2 - h * z - 1 = 0) :
    trV3Core z h = 1 ∧ trV3TwoBond z h = 1 := by
  rw [trV3Core_closed_form, trV3TwoBond_closed_form, hz]
  exact ⟨by ring, by ring⟩

end CommRingEvaluator

/-! ## §2. Convention-D Specialization (`z(q² + 1) = q³`) & Unconditional `1 - r₂` Closed Form -/

section ConventionDSpecialization

/-- **Convention-D Hecke Quadratic Defect Identity (`[CommRing R]`, division-free):**
Whenever `q * qi = 1`, `z * (q² + 1) = q³`, and `h = q - qi`, clearing `[2]_q² = h² + 4` gives
`(h² + 4) * (z² - h * z - 1) = -(3 + h²) = -[3]_q`. -/
theorem convD_hecke_quadratic_defect {R : Type*} [CommRing R]
    (q qi z h : R) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hh : h = q - qi) :
    (h ^ 2 + 4) * (z ^ 2 - h * z - 1) = -(3 + h ^ 2) := by
  have hzero : (h ^ 2 + 4) * (z ^ 2 - h * z - 1) + (3 + h ^ 2) = 0 := by
    linear_combination
      (h ^ 2 * q ^ 2 * qi * z - h ^ 2 * q * qi * z ^ 2 + h ^ 2 * q * z - h ^ 2 * z ^ 2 +
        h * q ^ 2 * qi ^ 2 * z - h * q * qi ^ 2 * z ^ 2 + h * q ^ 2 * qi * 0 +
        h * q * qi * z - 2 * h * qi * z ^ 2 + 2 * h * z + q ^ 2 * qi ^ 2 +
        2 * q ^ 2 * qi * z - q * qi ^ 2 * z - 2 * q * qi * z ^ 2 + q * qi +
        2 * q * z - 2 * qi * z - 4 * z ^ 2 + 1) * hq +
      (qi ^ 2 * (h ^ 2 * z + h * qi * z + qi + 2 * z)) * hz +
      (z * (-h ^ 2 - h * qi ^ 2 * z + h * qi - qi ^ 2 - 2 * qi * z - 2)) * hh
  exact eq_neg_of_add_eq_zero_left hzero

/-- **Convention-D Denominator-Cleared `V₀³`, `V₁³ · V₀³`, and Deficit Identities (`[CommRing R]`):**
Under `q * qi = 1`, `z * (q² + 1) = q³`, `h = q - qi`:
1. `(h² + 4) * tr₃(V₀³) = 4 + h² - 3h⁴ - h⁶` (bridging directly to
   `QOU.BraidsAndKnots.IsBorromeanMarkovTrace h (trV3Core z h)`),
2. `(h² + 4) * tr₄(V₁³ · V₀³) = 4 + h² - 6h⁴ - 5h⁶ - h⁸`,
3. `(h² + 4) * (tr₃(V₀³) - tr₄(V₁³ · V₀³)) = h⁴ (1 + h²) (3 + h²)`,
4. `(4 + h² - 3h⁴ - h⁶) * (tr₃(V₀³) - tr₄(V₁³ · V₀³)) = h⁴ (1 + h²) (3 + h²) * tr₃(V₀³)`. -/
theorem v3BondDeficit_convD_commRing {R : Type*} [CommRing R]
    (q qi z h : R) (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hh : h = q - qi) :
    (h ^ 2 + 4) * trV3Core z h = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 ∧
    QOU.BraidsAndKnots.IsBorromeanMarkovTrace h (trV3Core z h) ∧
    (h ^ 2 + 4) * trV3TwoBond z h = 4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8 ∧
    (h ^ 2 + 4) * (trV3Core z h - trV3TwoBond z h) = h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) ∧
    (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) * (trV3Core z h - trV3TwoBond z h) =
      h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) * trV3Core z h := by
  have hdef := convD_hecke_quadratic_defect q qi z h hq hz hh
  have hc1 : (h ^ 2 + 4) * trV3Core z h = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 := by
    rw [trV3Core_closed_form]
    calc
      (h ^ 2 + 4) * (1 + h ^ 4 * (z ^ 2 - h * z - 1))
          = (h ^ 2 + 4) + h ^ 4 * ((h ^ 2 + 4) * (z ^ 2 - h * z - 1)) := by ring
      _ = (h ^ 2 + 4) + h ^ 4 * (-(3 + h ^ 2)) := by rw [hdef]
      _ = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 := by ring
  have hc2 : (h ^ 2 + 4) * trV3TwoBond z h = 4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8 := by
    rw [trV3TwoBond_closed_form]
    calc
      (h ^ 2 + 4) * (1 + h ^ 4 * (2 + h ^ 2) * (z ^ 2 - h * z - 1))
          = (h ^ 2 + 4) + h ^ 4 * (2 + h ^ 2) * ((h ^ 2 + 4) * (z ^ 2 - h * z - 1)) := by ring
      _ = (h ^ 2 + 4) + h ^ 4 * (2 + h ^ 2) * (-(3 + h ^ 2)) := by rw [hdef]
      _ = 4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8 := by ring
  have hc3 : (h ^ 2 + 4) * (trV3Core z h - trV3TwoBond z h) = h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) := by
    linear_combination hc1 - hc2
  have hc4 : (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) * (trV3Core z h - trV3TwoBond z h) =
      h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) * trV3Core z h := by
    calc
      (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) * (trV3Core z h - trV3TwoBond z h)
          = ((h ^ 2 + 4) * trV3Core z h) * (trV3Core z h - trV3TwoBond z h) := by rw [hc1]
      _ = ((h ^ 2 + 4) * (trV3Core z h - trV3TwoBond z h)) * trV3Core z h := by ring
      _ = h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) * trV3Core z h := by rw [hc3]
  refine ⟨hc1, ?_, hc2, hc3, hc4⟩
  unfold QOU.BraidsAndKnots.IsBorromeanMarkovTrace
    QOU.BraidsAndKnots.trM_borromean_den QOU.BraidsAndKnots.trM_borromean_num
  exact hc1

/-- **Unconditional `[Field F]` Closed Form of `1 - r₂` (`qou-7g4i`):**
At `z_D = q³ / (q² + 1)` and `h = q - q⁻¹`, the normalized Markov ratio
`r₂ := tr₄(V₁³ · V₀³) / tr₃(V₀³)` satisfies
`1 - r₂ = h⁴ (1 + h²) (3 + h²) / (4 + h² - 3h⁴ - h⁶)`
with both trace hypotheses of `QOU.Nuclear.DeuteronBondDrop.one_sub_ratio` proved directly from
`trV3Core` and `trV3TwoBond`. -/
theorem v3_bond_deficit_closed_form_field {F : Type*} [Field F] (q : F)
    (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hden : 4 + (q - q⁻¹) ^ 2 - 3 * (q - q⁻¹) ^ 4 - (q - q⁻¹) ^ 6 ≠ 0) :
    let h := q - q⁻¹
    let z := q ^ 3 / (q ^ 2 + 1)
    1 - trV3TwoBond z h / trV3Core z h =
      h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) / (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) := by
  intro h z
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hz : z * (q ^ 2 + 1) = q ^ 3 := div_mul_cancel₀ (q ^ 3) hq2
  have hh2_4 : h ^ 2 + 4 ≠ 0 := by
    have heq : h ^ 2 + 4 = (q ^ 2 + 1) ^ 2 / q ^ 2 := by
      unfold h
      field_simp [hq]
      ring
    rw [heq]
    exact div_ne_zero (pow_ne_zero 2 hq2) (pow_ne_zero 2 hq)
  obtain ⟨hc1, _, hc2, _, hc4⟩ := v3BondDeficit_convD_commRing q q⁻¹ z h hqi hz rfl
  generalize ht1_gen : trV3Core z h = t₁ at hc1 hc4 ⊢
  generalize ht4_gen : trV3TwoBond z h = t₄ at hc2 hc4 ⊢
  have h4h : 4 + h ^ 2 ≠ 0 := by
    intro h0; apply hh2_4; linear_combination h0
  have ht1 : t₁ = 1 - (h ^ 2) ^ 2 * (3 + h ^ 2) / (4 + h ^ 2) := by
    rw [one_sub_div h4h, eq_div_iff h4h]
    linear_combination hc1
  have ht4 : t₄ = 1 - (h ^ 2) ^ 2 * (3 + h ^ 2) * (2 + h ^ 2) / (4 + h ^ 2) := by
    rw [one_sub_div h4h, eq_div_iff h4h]
    linear_combination hc2
  have hd1 : 4 + h ^ 2 - 3 * (h ^ 2) ^ 2 - (h ^ 2) ^ 3 ≠ 0 := by
    intro h0; apply hden; linear_combination h0
  have hmain := QOU.Nuclear.DeuteronBondDrop.one_sub_ratio (h ^ 2) t₁ t₄
    (isUnit_iff_ne_zero.mpr h4h) (isUnit_iff_ne_zero.mpr hd1)
    (by rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]; exact ht1)
    (by rw [Ring.inverse_eq_inv', ← div_eq_mul_inv]; exact ht4)
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hmain
  have hnum_pow : (h ^ 2) ^ 2 * (1 + h ^ 2) * (3 + h ^ 2) = h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) := by
    ring
  have hden_pow : 4 + h ^ 2 - 3 * (h ^ 2) ^ 2 - (h ^ 2) ^ 3 = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 := by
    ring
  rw [hmain, hnum_pow, hden_pow]

/-- **`ℝ`-Free `[Field F]` `h⁴, h⁶` Jet Identity for `1 - r₂`:**
Generalizes `QOU.Nuclear.BondH4Additivity.one_sub_r₂_expansion` to any field `[Field F]` with
`(4 : F) ≠ 0`, isolating the leading `(3 / 4) h⁴` and `(13 / 16) h⁶` coefficients. -/
theorem v3_bond_deficit_h4_h6_jet {F : Type*} [Field F] (h : F)
    (h4 : (4 : F) ≠ 0) (hd : 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 ≠ 0) :
    h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) / (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) - (3 / 4) * h ^ 4 =
      h ^ 6 * (13 + 13 * h ^ 2 + 3 * h ^ 4) / (4 * (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)) := by
  set D : F := 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6
  have h4d : 4 * D ≠ 0 := mul_ne_zero h4 hd
  apply mul_left_cancel₀ h4d
  have hL1 : (4 * D) * (h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) / D) =
      4 * (h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2)) := by
    rw [mul_assoc, mul_div_cancel₀ _ hd]
  have hL2 : (4 * D) * ((3 / 4 : F) * h ^ 4) = D * (3 * h ^ 4) := by
    calc
      (4 * D) * ((3 / 4 : F) * h ^ 4) = D * ((4 * (3 / 4 : F)) * h ^ 4) := by ring
      _ = D * (3 * h ^ 4) := by rw [mul_div_cancel₀ (3 : F) h4]
  rw [mul_sub, hL1, hL2, mul_div_cancel₀ _ h4d]
  unfold D
  ring

end ConventionDSpecialization

/-! ## §3. Strict Ordered-Field Proton-`q₀` Enclosure & Algebraic `B₂ < 0.0021 · E` No-Go -/

section ProtonEnclosureAndCap

/-- Exact rational closed-form expression for `1 - r₂(h)` over a field `K`. -/
def v3BondDeficit {K : Type*} [Field K] (h : K) : K :=
  h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) / (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)

/-- Exact rational closed-form expression for `r₂(h)` over a field `K`. -/
def v3BondRatio {K : Type*} [Field K] (h : K) : K :=
  (4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8) / (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)

/-- **Proton-`q₀` Rational Enclosure & `B₂ < 0.0021 · E` Single-Bond No-Go (`qou-7g4i`, `0` `Real.log`):**
Over any strict ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, for every
`q : K` in the rational proton-pin enclosure `110997 / 100000 ≤ q ≤ 110998 / 100000`, writing
`h := q - q⁻¹`, `z := q³ / (q² + 1)`, and `r₂ := trV3TwoBond z h / trV3Core z h`:
1. `0 < trV3Core z h`, `0 < r₂`, `r₂ < 1`, and `1 - r₂ = v3BondDeficit h`;
2. `(1501 / 1000000 : K) < 1 - r₂` and `1 - r₂ < (1504 / 1000000 : K) < (21 / 10000 : K)`;
3. `(1503 / 1000000 : K) < (1 - r₂) / r₂` and `(1 - r₂) / r₂ < (1507 / 1000000 : K) < (21 / 10000 : K)`;
4. For every energy scale `0 < E` and every readout `L : K → K` satisfying the convex upper-Padé
   bound `L (1 / r₂) ≤ (1 - r₂) / r₂` (satisfied in particular by both `L u = 1 - 1 / u` and any
   logarithm `ln(1 / r₂) ≤ (1 - r₂) / r₂`), `E * L (1 / r₂) < (21 / 10000 : K) * E`. -/
theorem v3_bond_deficit_proton_enclosure {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] {q : K}
    (hq_lo : (110997 / 100000 : K) ≤ q) (hq_hi : q ≤ (110998 / 100000 : K)) :
    let h := q - q⁻¹
    let z := q ^ 3 / (q ^ 2 + 1)
    let r₂ := trV3TwoBond z h / trV3Core z h
    0 < trV3Core z h ∧
    0 < r₂ ∧ r₂ < 1 ∧
    1 - r₂ = v3BondDeficit h ∧
    (1501 / 1000000 : K) < 1 - r₂ ∧ 1 - r₂ < (1504 / 1000000 : K) ∧
    (1503 / 1000000 : K) < (1 - r₂) / r₂ ∧ (1 - r₂) / r₂ < (1507 / 1000000 : K) ∧
    1 - r₂ < (21 / 10000 : K) ∧ (1 - r₂) / r₂ < (21 / 10000 : K) ∧
    (∀ (E : K) (L : K → K), 0 < E → L (1 / r₂) ≤ (1 - r₂) / r₂ →
      E * L (1 / r₂) < (21 / 10000 : K) * E) := by
  intro h z r₂
  set qL : K := 110997 / 100000
  set qU : K := 110998 / 100000
  have hqL_pos : 0 < qL := by norm_num [qL]
  have hq_pos : 0 < q := lt_of_lt_of_le hqL_pos hq_lo
  have hq_ne : q ≠ 0 := hq_pos.ne'
  have hq2_pos : 0 < q ^ 2 + 1 := by positivity
  have hqi_le : q⁻¹ ≤ qL⁻¹ := inv_anti₀ hqL_pos hq_lo
  have hqi_ge : qU⁻¹ ≤ q⁻¹ := inv_anti₀ hq_pos hq_hi
  have hh_ge : qL - qL⁻¹ ≤ h := sub_le_sub hq_lo hqi_le
  have hh_le : h ≤ qU - qU⁻¹ := sub_le_sub hq_hi hqi_ge
  have hh_gt : (20904 / 100000 : K) < h := lt_of_lt_of_le (by norm_num [qL]) hh_ge
  have hh_lt : h < (20907 / 100000 : K) := lt_of_le_of_lt hh_le (by norm_num [qU])
  have hh_pos : 0 < h := lt_trans (by norm_num) hh_gt
  set x : K := h ^ 2
  set xL : K := (20904 / 100000) ^ 2
  set xU : K := (20907 / 100000) ^ 2
  have hxL_pos : 0 < xL := by norm_num [xL]
  have hx_gt : xL < x := pow_lt_pow_left₀ hh_gt (by norm_num) (by decide)
  have hx_lt : x < xU := pow_lt_pow_left₀ hh_lt hh_pos.le (by decide)
  have hx_pos : 0 < x := lt_trans hxL_pos hx_gt
  have hx_le : x ≤ xU := hx_lt.le
  have hx_ge : xL ≤ x := hx_gt.le
  have hx2_le : x ^ 2 ≤ xU ^ 2 := pow_le_pow_left₀ hx_pos.le hx_le 2
  have hx2_ge : xL ^ 2 ≤ x ^ 2 := pow_le_pow_left₀ hxL_pos.le hx_ge 2
  have hx3_le : x ^ 3 ≤ xU ^ 3 := pow_le_pow_left₀ hx_pos.le hx_le 3
  have hx3_ge : xL ^ 3 ≤ x ^ 3 := pow_le_pow_left₀ hxL_pos.le hx_ge 3
  have hx4_le : x ^ 4 ≤ xU ^ 4 := pow_le_pow_left₀ hx_pos.le hx_le 4
  have hx4_ge : xL ^ 4 ≤ x ^ 4 := pow_le_pow_left₀ hxL_pos.le hx_ge 4
  -- Bounds on `num = x^2 * (1 + x) * (3 + x)`
  have h13_ge : (1 + xL) * (3 + xL) ≤ (1 + x) * (3 + x) :=
    mul_le_mul (by linarith) (by linarith) (by norm_num [xL]) (by linarith)
  have h13_le : (1 + x) * (3 + x) ≤ (1 + xU) * (3 + xU) :=
    mul_le_mul (by linarith) (by linarith) (by linarith) (by norm_num [xU])
  have hnum_ge : xL ^ 2 * ((1 + xL) * (3 + xL)) ≤ x ^ 2 * ((1 + x) * (3 + x)) :=
    mul_le_mul hx2_ge h13_ge (by norm_num [xL]) (sq_nonneg x)
  have hnum_le : x ^ 2 * ((1 + x) * (3 + x)) ≤ xU ^ 2 * ((1 + xU) * (3 + xU)) :=
    mul_le_mul hx2_le h13_le (by positivity) (by norm_num [xU])
  -- Bounds on `denFree = 4 + x - 3*x^2 - x^3` and `denBond = 4 + x - 6*x^2 - 5*x^3 - x^4`
  have hdf_ge : 4 + xL - 3 * xU ^ 2 - xU ^ 3 ≤ 4 + x - 3 * x ^ 2 - x ^ 3 := by linarith
  have hdf_le : 4 + x - 3 * x ^ 2 - x ^ 3 ≤ 4 + xU - 3 * xL ^ 2 - xL ^ 3 := by linarith
  have hdb_ge : 4 + xL - 6 * xU ^ 2 - 5 * xU ^ 3 - xU ^ 4 ≤
      4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4 := by linarith
  have hdb_le : 4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4 ≤
      4 + xU - 6 * xL ^ 2 - 5 * xL ^ 3 - xL ^ 4 := by linarith
  have hdf_pos : 0 < 4 + x - 3 * x ^ 2 - x ^ 3 :=
    lt_of_lt_of_le (by norm_num [xL, xU]) hdf_ge
  have hdb_pos : 0 < 4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4 :=
    lt_of_lt_of_le (by norm_num [xL, xU]) hdb_ge
  -- Rewrite powers of `h` in terms of `x = h^2`
  have hdf_eq : 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 = 4 + x - 3 * x ^ 2 - x ^ 3 := by
    unfold x; ring
  have hdb_eq : 4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8 =
      4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4 := by
    unfold x; ring
  have hnum_eq : h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2) = x ^ 2 * ((1 + x) * (3 + x)) := by
    unfold x; ring
  have hden_ne : 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 ≠ 0 := by
    rw [hdf_eq]; exact hdf_pos.ne'
  -- Closed form of `1 - r₂` and positivity of `trV3Core z h` and `r₂`
  have hclosed : 1 - r₂ = v3BondDeficit h :=
    v3_bond_deficit_closed_form_field q hq_ne hq2_pos.ne' hden_ne
  obtain ⟨hc1, _, hc2, _, _⟩ :=
    v3BondDeficit_convD_commRing q q⁻¹ z h (mul_inv_cancel₀ hq_ne)
      (div_mul_cancel₀ (q ^ 3) hq2_pos.ne') rfl
  have hh24_pos : 0 < h ^ 2 + 4 := by positivity
  have hcore_pos : 0 < trV3Core z h := by
    have hmul_pos : 0 < (h ^ 2 + 4) * trV3Core z h := by rw [hc1, hdf_eq]; exact hdf_pos
    exact (pos_iff_pos_of_mul_pos hmul_pos).mp hh24_pos
  have hbond_pos : 0 < trV3TwoBond z h := by
    have hmul_pos : 0 < (h ^ 2 + 4) * trV3TwoBond z h := by rw [hc2, hdb_eq]; exact hdb_pos
    exact (pos_iff_pos_of_mul_pos hmul_pos).mp hh24_pos
  have hr2_pos : 0 < r₂ := div_pos hbond_pos hcore_pos
  generalize hr2_gen : r₂ = r at hclosed hr2_pos ⊢
  generalize ht3_gen : trV3Core z h = t₃ at hcore_pos ⊢
  clear hc1 hc2 hbond_pos hr2_gen ht3_gen
  -- Rational interval bounds on `v3BondDeficit h`
  have hdef_x : v3BondDeficit h =
      (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
    unfold v3BondDeficit
    rw [hnum_eq, hdf_eq]
  have hdef_lb :
      (xL ^ 2 * ((1 + xL) * (3 + xL))) / (4 + xU - 3 * xL ^ 2 - xL ^ 3) ≤ v3BondDeficit h := by
    rw [hdef_x]
    calc
      (xL ^ 2 * ((1 + xL) * (3 + xL))) / (4 + xU - 3 * xL ^ 2 - xL ^ 3)
          ≤ (x ^ 2 * ((1 + x) * (3 + x))) / (4 + xU - 3 * xL ^ 2 - xL ^ 3) :=
            div_le_div_of_nonneg_right hnum_ge (by norm_num [xL, xU])
      _ ≤ (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 3 * x ^ 2 - x ^ 3) :=
            div_le_div_of_nonneg_left (by positivity) hdf_pos hdf_le
  have hdef_ub :
      v3BondDeficit h ≤ (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + xL - 3 * xU ^ 2 - xU ^ 3) := by
    rw [hdef_x]
    calc
      (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 3 * x ^ 2 - x ^ 3)
          ≤ (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + x - 3 * x ^ 2 - x ^ 3) :=
            div_le_div_of_nonneg_right hnum_le hdf_pos.le
      _ ≤ (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + xL - 3 * xU ^ 2 - xU ^ 3) :=
            div_le_div_of_nonneg_left (by norm_num [xU]) (by norm_num [xL, xU]) hdf_ge
  have h1_gt : (1501 / 1000000 : K) < 1 - r := by
    rw [hclosed]
    exact lt_of_lt_of_le (by norm_num [xL, xU]) hdef_lb
  have h1_lt : 1 - r < (1504 / 1000000 : K) := by
    rw [hclosed]
    exact lt_of_le_of_lt hdef_ub (by norm_num [xL, xU])
  have hr2_lt1 : r < 1 := sub_pos.mp (lt_trans (by norm_num) h1_gt)
  -- Rational interval bounds on `(1 - r) / r`
  have hexc_eq : (1 - r) / r =
      (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4) := by
    have hr2_val : r = (4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
      have hsub : r = 1 - v3BondDeficit h := by rw [← hclosed, sub_sub_cancel]
      rw [hsub, hdef_x, one_sub_div hdf_pos.ne']
      congr 1
      ring
    rw [hclosed, hdef_x, hr2_val, div_div_div_cancel_right₀ hdf_pos.ne']
  have hexc_lb :
      (xL ^ 2 * ((1 + xL) * (3 + xL))) / (4 + xU - 6 * xL ^ 2 - 5 * xL ^ 3 - xL ^ 4) ≤
        (1 - r) / r := by
    rw [hexc_eq]
    calc
      (xL ^ 2 * ((1 + xL) * (3 + xL))) / (4 + xU - 6 * xL ^ 2 - 5 * xL ^ 3 - xL ^ 4)
          ≤ (x ^ 2 * ((1 + x) * (3 + x))) / (4 + xU - 6 * xL ^ 2 - 5 * xL ^ 3 - xL ^ 4) :=
            div_le_div_of_nonneg_right hnum_ge (by norm_num [xL, xU])
      _ ≤ (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4) :=
            div_le_div_of_nonneg_left (by positivity) hdb_pos hdb_le
  have hexc_ub :
      (1 - r) / r ≤
        (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + xL - 6 * xU ^ 2 - 5 * xU ^ 3 - xU ^ 4) := by
    rw [hexc_eq]
    calc
      (x ^ 2 * ((1 + x) * (3 + x))) / (4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4)
          ≤ (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + x - 6 * x ^ 2 - 5 * x ^ 3 - x ^ 4) :=
            div_le_div_of_nonneg_right hnum_le hdb_pos.le
      _ ≤ (xU ^ 2 * ((1 + xU) * (3 + xU))) / (4 + xL - 6 * xU ^ 2 - 5 * xU ^ 3 - xU ^ 4) :=
            div_le_div_of_nonneg_left (by norm_num [xU]) (by norm_num [xL, xU]) hdb_ge
  have hexc_gt : (1503 / 1000000 : K) < (1 - r) / r :=
    lt_of_lt_of_le (by norm_num [xL, xU]) hexc_lb
  have hexc_lt : (1 - r) / r < (1507 / 1000000 : K) :=
    lt_of_le_of_lt hexc_ub (by norm_num [xL, xU])
  have h1_cap : 1 - r < (21 / 10000 : K) := lt_trans h1_lt (by norm_num)
  have hexc_cap : (1 - r) / r < (21 / 10000 : K) := lt_trans hexc_lt (by norm_num)
  refine ⟨hcore_pos, hr2_pos, hr2_lt1, hclosed, h1_gt, h1_lt, hexc_gt, hexc_lt, h1_cap, hexc_cap, ?_⟩
  intro E L hE hL
  have hle : E * L (1 / r) ≤ E * ((1 - r) / r) := mul_le_mul_of_nonneg_left hL hE.le
  have hlt : E * ((1 - r) / r) < (21 / 10000 : K) * E := by
    have hmul := mul_lt_mul_of_pos_left hexc_cap hE
    rwa [mul_comm E (21 / 10000 : K)] at hmul
  exact lt_of_le_of_lt hle hlt

/-- **Master Package (`lightNuclei_v3_bond_deficit_package`, `qou-7g4i`):**
Collects the `[CommRing R]` generic-`(z, h)` `V³` trace evaluations, the convention-D cleared
identities, the unconditional `[Field F]` closed form of `1 - r₂`, and the strict ordered-field
proton-`q₀` `0.0021 · E` single-bond cap. -/
theorem lightNuclei_v3_bond_deficit_package.{u} :
    (∀ {R : Type u} [CommRing R] (z h : R),
      trV3Core z h = 1 + h ^ 4 * (z ^ 2 - h * z - 1) ∧
      trV3TwoBond z h = 1 + h ^ 4 * (2 + h ^ 2) * (z ^ 2 - h * z - 1) ∧
      trV3Core z h - trV3TwoBond z h = -h ^ 4 * (1 + h ^ 2) * (z ^ 2 - h * z - 1)) ∧
    (∀ {R : Type u} [CommRing R] (q qi z h : R),
      q * qi = 1 → z * (q ^ 2 + 1) = q ^ 3 → h = q - qi →
      (h ^ 2 + 4) * trV3Core z h = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6 ∧
      (h ^ 2 + 4) * trV3TwoBond z h = 4 + h ^ 2 - 6 * h ^ 4 - 5 * h ^ 6 - h ^ 8 ∧
      (h ^ 2 + 4) * (trV3Core z h - trV3TwoBond z h) = h ^ 4 * (1 + h ^ 2) * (3 + h ^ 2)) ∧
    (∀ {F : Type u} [Field F] (q : F),
      q ≠ 0 → q ^ 2 + 1 ≠ 0 →
      4 + (q - q⁻¹) ^ 2 - 3 * (q - q⁻¹) ^ 4 - (q - q⁻¹) ^ 6 ≠ 0 →
      1 - trV3TwoBond (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) /
            trV3Core (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) =
        v3BondDeficit (q - q⁻¹)) ∧
    (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K},
      (110997 / 100000 : K) ≤ q → q ≤ (110998 / 100000 : K) →
      let h := q - q⁻¹
      let z := q ^ 3 / (q ^ 2 + 1)
      let r₂ := trV3TwoBond z h / trV3Core z h
      (1501 / 1000000 : K) < 1 - r₂ ∧ 1 - r₂ < (1504 / 1000000 : K) ∧
      (1 - r₂) / r₂ < (21 / 10000 : K) ∧
      (∀ (E : K) (L : K → K), 0 < E → L (1 / r₂) ≤ (1 - r₂) / r₂ →
        E * L (1 / r₂) < (21 / 10000 : K) * E)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R _ z h
    exact ⟨trV3Core_closed_form z h, trV3TwoBond_closed_form z h, trV3Core_sub_trV3TwoBond z h⟩
  · intro R _ q qi z h hq hz hh
    obtain ⟨hc1, _, hc2, hc3, _⟩ := v3BondDeficit_convD_commRing q qi z h hq hz hh
    exact ⟨hc1, hc2, hc3⟩
  · intro F _ q hq hq2 hden
    exact v3_bond_deficit_closed_form_field q hq hq2 hden
  · intro K _ _ _ q hlo hhi
    obtain ⟨_, _, _, _, h1_gt, h1_lt, _, _, _, hexc_cap, hcap⟩ :=
      v3_bond_deficit_proton_enclosure hlo hhi
    exact ⟨h1_gt, h1_lt, hexc_cap, hcap⟩

end ProtonEnclosureAndCap

end QOU.Nuclear.LightNucleiV3BondDeficitClosedForm
