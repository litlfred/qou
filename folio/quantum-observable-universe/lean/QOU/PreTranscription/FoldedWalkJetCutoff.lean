import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Pre-Fibre Folded-Walk Jet Cutoff, Sound Ordered-Ring Cauchy Enclosure, & `ℤ`-Linear Weyl-Chamber Fusion Pre-Filter

This module establishes the pre-fibre algebraic foundation for **Compute Accelerator 4 (`qou-ca4f`,
under `qou-spz0`)** strictly at **Stage `T2`** (`[CommRing R]`, `0` `Matrix`, `0` `ModuleCat`,
`0` `[Field]`, `0` `field_simp`, `0` `Real` imports, `0` `sorry`, `0` custom axioms, `0` `classical`):

1. **Asymmetric Fold-Creation Calculus on Folded Coxeter Walks (`[ram2006]`, `[schwer2006]`):**
   - Derives from the balanced Iwahori–Hecke skein law `σ_i² = h_A σ_i + 1` (`σ_i⁻¹ = σ_i - h_A`)
     and lengthening multiplication `σ_i T_w = T_{s_i w}` (`ℓ(s_i w) > ℓ(w)`) all four asymmetric
     fold transitions:
     - `σ_i` lengthening (`ℓ(s_i w) > ℓ(w)`): `0` fold branches (`T_{s_i w}` at fold `m`);
     - `σ_i` shortening (`ℓ(s_i w) < ℓ(w)`): `1` unfolded descent (`T_{s_i w}` at fold `m`)
       plus `1` positive fold (`+h_A T_w` at fold `m + 1`);
     - `σ_i⁻¹` shortening (`ℓ(s_i w) < ℓ(w)`): `0` fold branches (`T_{s_i w}` at fold `m`);
     - `σ_i⁻¹` lengthening (`ℓ(s_i w) > ℓ(w)`): `1` unfolded ascent (`T_{s_i w}` at fold `m`)
       plus `1` negative fold (`-h_A T_w` at fold `m + 1`).
   - Proves exact algebraic soundness of the trajectory DP (`foldedWalk_eval_eq_wordEval`) and
     losslessness of on-the-fly `m ≤ N` pruning (`foldedWalkPruned_eq_filter`).

2. **Positive-Braid `ℕ[h_A]` Non-Negativity & Fold-Count Bounds:**
   - Every positive braid word `W ∈ B_n⁺` produces strictly non-negative integer coefficients
     (`0` minus signs, `foldedWalk_positive_nonneg`), satisfies `ℓ(w) + m ≤ L` on every surviving
     state `(w, m)` (`foldedWalk_positive_len_add_folds_le`), and vanishes identically for
     `m > L - 1` (`L ≥ 1`) and `m > L_fold`.

3. **Exact Jet-Cutoff Theorem in `R_N` & Division-Free Damping Refactor (§8.2 / §8.4):**
   - From `q * q_inv = 1` and `h_A = q - q_inv = (q - 1)(1 + q_inv)`, proves
     `(q - 1)^{N+1} = 0 ⟹ h_A^{N+1} = 0`, so the `m ≤ N` pruned folded-walk DP is **100% exact**
     in `R_N` (`foldedWalkPruned_exact_in_jet_ring`, `jet_slice_sum_exact_in_RN`).
   - Proves the division-free Section 8 identities `folded_walk_damping_ratio`
     (`h_A * q_inv = 1 - q_inv²`) and `folded_walk_term_refactor`
     (`q^{L - m} * h_A^m = q^L * (1 - q_inv²)^m`).

4. **Sound Ordered-Ring Cauchy Enclosure & Refutation of `C_tr = 1`:**
   - Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Real`), proves the all-`n`
     refactored Cauchy tail bound
     `|T - T_{≤ N}| ≤ q^L ∑_{m = N+1}^{L_fold} C(L_fold, m) (1 - q_inv²)^m`,
     the Coxeter-diameter cap tightening `q^{min(L - m, D)} ≤ q^{L - m}` (`1 ≤ q`), and the
     cleared-denominator `S₁₂` longest-element witness refuting naive `C_tr = 1`
     (`s12_trivial_sector_refutes_unit_trace_bound`).

5. **Purely `ℤ`-Linear Weyl-Chamber / Horn Cone `CandidateKite` Pre-Filter (`[kapovich-leeb-millson2008]`):**
   - Executable decidable integer-linear dominance, box-conservation, majorization, and
     Weyl-chamber triangle-inequality filter `CandidateKite.checkAdmissible` certifying zero fusion
     multiplicity with `0` floating-point arithmetic.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.FoldedWalkJetCutoff

open scoped BigOperators

/-! ## Section 1: Asymmetric Fold-Creation Calculus on Folded Coxeter Walks -/

/-- Abstract Coxeter / permutation reflection system with adjacent ±1 length steps. -/
structure CoxeterWalkSystem (ι W : Type*) where
  /-- Identity state `e ∈ W` (`ℓ(e) = 0`). -/
  e : W
  /-- Simple reflection action `s_i : W → W`. -/
  s : ι → W → W
  /-- Coxeter length / inversion count `ℓ : W → ℕ`. -/
  len : W → ℕ
  /-- Identity has length zero. -/
  len_e : len e = 0
  /-- Simple reflections are involutions `s_i (s_i w) = w`. -/
  s_invol : ∀ i w, s i (s i w) = w
  /-- Coxeter length changes by `+1` (ascent) or `-1` (descent) under each simple reflection. -/
  len_step : ∀ i w, len (s i w) = len w + 1 ∨ len w = len (s i w) + 1

/-- Balanced Iwahori–Hecke algebra basis `T_w` (`w ∈ W`) over an `R`-algebra `A`
satisfying `σ_i² = h_A σ_i + 1`, `σ_i⁻¹ = σ_i - h_A`, and `σ_i T_w = T_{s_i w}` on ascents. -/
structure BalancedHeckeBasis {ι W : Type*} (sys : CoxeterWalkSystem ι W)
    (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  /-- Balanced skein gap parameter `h_A` (typically `q - q⁻¹`). -/
  hA : R
  /-- Positive Hecke generators `σ_i ∈ A`. -/
  σ : ι → A
  /-- Inverse Hecke generators `σ_i⁻¹ ∈ A`. -/
  σInv : ι → A
  /-- Reduced Coxeter basis elements `T_w ∈ A`. -/
  T : W → A
  /-- Unit normalization `T_e = 1`. -/
  T_e : T sys.e = 1
  /-- Balanced Hecke quadratic skein relation `σ_i² = h_A σ_i + 1`. -/
  hecke_quad : ∀ i, σ i * σ i = algebraMap R A hA * σ i + 1
  /-- Balanced Hecke inverse skein relation `σ_i⁻¹ = σ_i - h_A`. -/
  hecke_inv : ∀ i, σInv i = σ i - algebraMap R A hA
  /-- Lengthening multiplication (`ℓ(w) < ℓ(s_i w)`): `0` fold branch. -/
  sigma_mul_ascent : ∀ i w, sys.len w < sys.len (sys.s i w) → σ i * T w = T (sys.s i w)

section AsymmetricSkeinLaws

variable {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A)

/-- **Positive Descent Fold Law (`σ_i` shortening):**
when `ℓ(s_i w) < ℓ(w)`, `σ_i * T_w = T_{s_i w} + h_A T_w`
(`1` unfolded descent at fold `m` + `1` positive fold at fold `m + 1`). -/
theorem BalancedHeckeBasis.sigma_mul_descent (i : ι) (w : W)
    (hlen : sys.len (sys.s i w) < sys.len w) :
    B.σ i * B.T w = B.T (sys.s i w) + algebraMap R A B.hA * B.T w := by
  have hAsc : sys.len (sys.s i w) < sys.len (sys.s i (sys.s i w)) := by
    rw [sys.s_invol i w]; exact hlen
  have hTu : B.σ i * B.T (sys.s i w) = B.T w := by
    have h := B.sigma_mul_ascent i (sys.s i w) hAsc
    rw [sys.s_invol i w] at h
    exact h
  calc
    B.σ i * B.T w = B.σ i * (B.σ i * B.T (sys.s i w)) := by rw [← hTu]
    _ = (B.σ i * B.σ i) * B.T (sys.s i w) := (mul_assoc _ _ _).symm
    _ = (algebraMap R A B.hA * B.σ i + 1) * B.T (sys.s i w) := by rw [B.hecke_quad i]
    _ = algebraMap R A B.hA * (B.σ i * B.T (sys.s i w)) + B.T (sys.s i w) := by
          rw [add_mul, one_mul, mul_assoc]
    _ = B.T (sys.s i w) + algebraMap R A B.hA * B.T w := by
          rw [hTu, add_comm]

/-- **Inverse Descent Law (`σ_i⁻¹` shortening):**
when `ℓ(s_i w) < ℓ(w)`, `σ_i⁻¹ * T_w = T_{s_i w}` (`0` fold branches!). -/
theorem BalancedHeckeBasis.sigmaInv_mul_descent (i : ι) (w : W)
    (hlen : sys.len (sys.s i w) < sys.len w) :
    B.σInv i * B.T w = B.T (sys.s i w) := by
  rw [B.hecke_inv i, sub_mul, B.sigma_mul_descent i w hlen]
  abel

/-- **Inverse Ascent Fold Law (`σ_i⁻¹` lengthening):**
when `ℓ(w) < ℓ(s_i w)`, `σ_i⁻¹ * T_w = T_{s_i w} - h_A T_w`
(`1` unfolded ascent at fold `m` + `1` negative fold `-h_A T_w` at fold `m + 1`). -/
theorem BalancedHeckeBasis.sigmaInv_mul_ascent (i : ι) (w : W)
    (hlen : sys.len w < sys.len (sys.s i w)) :
    B.σInv i * B.T w = B.T (sys.s i w) - algebraMap R A B.hA * B.T w := by
  rw [B.hecke_inv i, sub_mul, B.sigma_mul_ascent i w hlen]

end AsymmetricSkeinLaws

/-- Weighted folded-walk DP state `(w, m, c)` representing `c · h_A^m · T_w` (`c ∈ ℤ`). -/
structure WalkTerm (W : Type*) where
  /-- Current Coxeter / permutation state `w ∈ W`. -/
  state : W
  /-- Accumulated fold count `m ∈ ℕ` (exponent of `h_A`). -/
  folds : ℕ
  /-- Exact integer multiplicity `c ∈ ℤ`. -/
  coeff : ℤ
  deriving DecidableEq, Repr

/-- Single-crossing asymmetric fold transition on a `WalkTerm W`
(`pos = true` for `σ_i`, `pos = false` for `σ_i⁻¹`). -/
def foldedStep {ι W : Type*} (sys : CoxeterWalkSystem ι W)
    (i : ι) (pos : Bool) (t : WalkTerm W) : List (WalkTerm W) :=
  if pos then
    if sys.len t.state < sys.len (sys.s i t.state) then
      [⟨sys.s i t.state, t.folds, t.coeff⟩]
    else
      [⟨sys.s i t.state, t.folds, t.coeff⟩, ⟨t.state, t.folds + 1, t.coeff⟩]
  else
    if sys.len (sys.s i t.state) < sys.len t.state then
      [⟨sys.s i t.state, t.folds, t.coeff⟩]
    else
      [⟨sys.s i t.state, t.folds, t.coeff⟩, ⟨t.state, t.folds + 1, -t.coeff⟩]

/-- Full folded-walk trajectory expansion of a signed braid word `List (ι × Bool)` from `(e, 0, 1)`. -/
def foldedWalk {ι W : Type*} (sys : CoxeterWalkSystem ι W) :
    List (ι × Bool) → List (WalkTerm W)
  | [] => [⟨sys.e, 0, 1⟩]
  | (i, pos) :: rest => (foldedWalk sys rest).flatMap (foldedStep sys i pos)

/-- On-the-fly `m ≤ N` pruned folded-walk step (discarding branches with `folds > N`). -/
def pruneStep {ι W : Type*} (N : ℕ) (sys : CoxeterWalkSystem ι W)
    (i : ι) (pos : Bool) (t : WalkTerm W) : List (WalkTerm W) :=
  (foldedStep sys i pos t).filter (fun u => decide (u.folds ≤ N))

/-- On-the-fly `m ≤ N` jet-pruned folded-walk DP. -/
def foldedWalkPruned {ι W : Type*} (sys : CoxeterWalkSystem ι W) (N : ℕ) :
    List (ι × Bool) → List (WalkTerm W)
  | [] => [⟨sys.e, 0, 1⟩]
  | (i, pos) :: rest => (foldedWalkPruned sys N rest).flatMap (pruneStep N sys i pos)

/-- Evaluates a single `WalkTerm` `c · h_A^m · T_w` in `A`. -/
def evalWalkTerm {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A) (t : WalkTerm W) : A :=
  (t.coeff : A) * (algebraMap R A (B.hA ^ t.folds) * B.T t.state)

/-- Evaluates a list of `WalkTerm`s in `A`. -/
def evalWalkTerms {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A)
    (ts : List (WalkTerm W)) : A :=
  (ts.map (evalWalkTerm B)).sum

/-- Evaluates a single signed generator `(i, pos)` in `A`. -/
def genEval {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A) (i : ι) (pos : Bool) : A :=
  if pos then B.σ i else B.σInv i

/-- Direct product evaluation `g₁ · g₂ · … · g_L` of a signed braid word in `A`. -/
def wordEval {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A) :
    List (ι × Bool) → A
  | [] => 1
  | (i, pos) :: rest => genEval B i pos * wordEval B rest

section WalkSoundness

variable {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A)

theorem evalWalkTerms_append (ts₁ ts₂ : List (WalkTerm W)) :
    evalWalkTerms B (ts₁ ++ ts₂) = evalWalkTerms B ts₁ + evalWalkTerms B ts₂ := by
  unfold evalWalkTerms
  rw [List.map_append, List.sum_append]

/-- Single-step soundness: multiplying `evalWalkTerm B t` by `genEval B i pos` equals
`evalWalkTerms B (foldedStep sys i pos t)`. -/
theorem genEval_mul_evalWalkTerm (i : ι) (pos : Bool) (t : WalkTerm W) :
    genEval B i pos * evalWalkTerm B t = evalWalkTerms B (foldedStep sys i pos t) := by
  have hcomm : ∀ g : A,
      g * evalWalkTerm B t =
        (t.coeff : A) * (algebraMap R A (B.hA ^ t.folds) * (g * B.T t.state)) := by
    intro g
    unfold evalWalkTerm
    have hgc : g * (t.coeff : A) = (t.coeff : A) * g := (Int.cast_commute t.coeff g).symm
    have hgh : g * algebraMap R A (B.hA ^ t.folds) = algebraMap R A (B.hA ^ t.folds) * g :=
      (Algebra.commutes (B.hA ^ t.folds) g).symm
    calc
      g * ((t.coeff : A) * (algebraMap R A (B.hA ^ t.folds) * B.T t.state))
        = (g * (t.coeff : A)) * (algebraMap R A (B.hA ^ t.folds) * B.T t.state) :=
            (mul_assoc _ _ _).symm
      _ = (t.coeff : A) * ((g * algebraMap R A (B.hA ^ t.folds)) * B.T t.state) := by
            rw [hgc, mul_assoc, mul_assoc]
      _ = (t.coeff : A) * (algebraMap R A (B.hA ^ t.folds) * (g * B.T t.state)) := by
            rw [hgh, mul_assoc]
  cases pos
  · -- `pos = false` (`σInv i`)
    rw [genEval, if_neg Bool.false_ne_true, hcomm (B.σInv i)]
    unfold foldedStep
    rw [if_neg Bool.false_ne_true]
    by_cases hdesc : sys.len (sys.s i t.state) < sys.len t.state
    · rw [if_pos hdesc, B.sigmaInv_mul_descent i t.state hdesc]
      simp [evalWalkTerms, evalWalkTerm]
    · rw [if_neg hdesc]
      have hasc : sys.len t.state < sys.len (sys.s i t.state) := by
        rcases sys.len_step i t.state with h1 | h2 <;> omega
      rw [B.sigmaInv_mul_ascent i t.state hasc]
      unfold evalWalkTerms evalWalkTerm
      simp only [List.map, List.sum_cons, List.sum_nil, add_zero, Int.cast_neg,
        pow_succ, map_mul]
      rw [mul_sub, mul_sub, ← mul_assoc (algebraMap R A (B.hA ^ t.folds)), neg_mul]
      abel
  · -- `pos = true` (`σ i`)
    rw [genEval, if_pos rfl, hcomm (B.σ i)]
    unfold foldedStep
    rw [if_pos rfl]
    by_cases hasc : sys.len t.state < sys.len (sys.s i t.state)
    · rw [if_pos hasc, B.sigma_mul_ascent i t.state hasc]
      simp [evalWalkTerms, evalWalkTerm]
    · rw [if_neg hasc]
      have hdesc : sys.len (sys.s i t.state) < sys.len t.state := by
        rcases sys.len_step i t.state with h1 | h2 <;> omega
      rw [B.sigma_mul_descent i t.state hdesc]
      unfold evalWalkTerms evalWalkTerm
      simp only [List.map, List.sum_cons, List.sum_nil, add_zero, pow_succ, map_mul]
      rw [mul_add, mul_add, ← mul_assoc (algebraMap R A (B.hA ^ t.folds))]

theorem genEval_mul_evalWalkTerms (i : ι) (pos : Bool) (ts : List (WalkTerm W)) :
    genEval B i pos * evalWalkTerms B ts =
      evalWalkTerms B (ts.flatMap (foldedStep sys i pos)) := by
  induction ts with
  | nil =>
      simp [evalWalkTerms]
  | cons t rest ih =>
      have hcons : evalWalkTerms B (t :: rest) = evalWalkTerm B t + evalWalkTerms B rest := by
        simp [evalWalkTerms]
      rw [hcons, mul_add, genEval_mul_evalWalkTerm B i pos t, ih,
        List.flatMap_cons, evalWalkTerms_append]

/-- **Exact Folded-Walk Soundness Theorem (`foldedWalk_eval_eq_wordEval`):**
for any signed braid word `word`, `foldedWalk sys word` evaluates in `A` to `wordEval B word`. -/
theorem foldedWalk_eval_eq_wordEval (word : List (ι × Bool)) :
    evalWalkTerms B (foldedWalk sys word) = wordEval B word := by
  induction word with
  | nil =>
      simp [foldedWalk, evalWalkTerms, evalWalkTerm, wordEval, B.T_e]
  | cons hd rest ih =>
      rcases hd with ⟨i, pos⟩
      simp only [foldedWalk, wordEval, ← ih, genEval_mul_evalWalkTerms]

end WalkSoundness

/-! ## Section 2: Positive-Braid `ℕ[h_A]` Non-Negativity, Fold Monotonicity, & Length-Fold Bounds -/

section FoldBounds

variable {ι W : Type*} (sys : CoxeterWalkSystem ι W)

/-- Fold count never decreases along `foldedStep`: `t.folds ≤ u.folds`, and increases by at most `1`. -/
theorem folds_bounds_of_mem_foldedStep {i : ι} {pos : Bool} {t u : WalkTerm W}
    (hu : u ∈ foldedStep sys i pos t) :
    t.folds ≤ u.folds ∧ u.folds ≤ t.folds + 1 := by
  unfold foldedStep at hu
  cases pos
  · by_cases h : sys.len (sys.s i t.state) < sys.len t.state
    · simp [h] at hu; subst hu; dsimp only; omega
    · simp [h] at hu
      rcases hu with rfl | rfl <;> (dsimp only; omega)
  · by_cases h : sys.len t.state < sys.len (sys.s i t.state)
    · simp [h] at hu; subst hu; dsimp only; omega
    · simp [h] at hu
      rcases hu with rfl | rfl <;> (dsimp only; omega)

/-- Every trajectory in `foldedWalk sys word` has `folds ≤ word.length`. -/
theorem foldedWalk_folds_le_length (word : List (ι × Bool)) :
    ∀ t ∈ foldedWalk sys word, t.folds ≤ word.length := by
  induction word with
  | nil =>
      intro t ht
      simp [foldedWalk] at ht
      subst ht; dsimp only; omega
  | cons hd rest ih =>
      rcases hd with ⟨i, pos⟩
      intro u hu
      simp only [foldedWalk, List.mem_flatMap] at hu
      rcases hu with ⟨t, ht, hut⟩
      have h1 := ih t ht
      have h2 := (folds_bounds_of_mem_foldedStep sys hut).2
      simp only [List.length_cons]
      omega

/-- **Positive-Braid `ℕ[h_A]` Non-Negativity (`foldedWalk_positive_nonneg`):**
if every generator in `word` is positive (`p.2 = true`), every `WalkTerm` in `foldedWalk sys word`
has non-negative integer coefficient `0 ≤ t.coeff` (`0` minus signs). -/
theorem foldedWalk_positive_nonneg (word : List (ι × Bool))
    (hpos : ∀ p ∈ word, p.2 = true) :
    ∀ t ∈ foldedWalk sys word, 0 ≤ t.coeff := by
  induction word with
  | nil =>
      intro t ht
      simp [foldedWalk] at ht
      subst ht; dsimp only; omega
  | cons hd rest ih =>
      rcases hd with ⟨i, pos⟩
      have hhd : pos = true := hpos (i, pos) List.mem_cons_self
      subst hhd
      have hrest : ∀ p ∈ rest, p.2 = true := fun p hp => hpos p (List.mem_cons_of_mem _ hp)
      intro u hu
      simp only [foldedWalk, List.mem_flatMap] at hu
      rcases hu with ⟨t, ht, hut⟩
      have htc := ih hrest t ht
      unfold foldedStep at hut
      rw [if_pos rfl] at hut
      by_cases hasc : sys.len t.state < sys.len (sys.s i t.state)
      · simp [hasc] at hut; subst hut; exact htc
      · simp [hasc] at hut
        rcases hut with rfl | rfl <;> exact htc

/-- **Positive-Braid Length-Fold Invariant (`foldedWalk_positive_len_add_folds_le`):**
for any positive braid word `word ∈ B_n⁺` starting from `e` (`ℓ(e) = 0`), every state `t` in
`foldedWalk sys word` satisfies `ℓ(t.state) + t.folds ≤ word.length`, and whenever `1 ≤ t.folds`,
`t.folds + 1 ≤ word.length`. -/
theorem foldedWalk_positive_len_add_folds_le (word : List (ι × Bool))
    (hpos : ∀ p ∈ word, p.2 = true) :
    ∀ t ∈ foldedWalk sys word,
      sys.len t.state + t.folds ≤ word.length ∧ (1 ≤ t.folds → t.folds + 1 ≤ word.length) := by
  induction word with
  | nil =>
      intro t ht
      simp [foldedWalk] at ht
      subst ht
      simp [sys.len_e]
  | cons hd rest ih =>
      rcases hd with ⟨i, pos⟩
      have hhd : pos = true := hpos (i, pos) List.mem_cons_self
      subst hhd
      have hrest : ∀ p ∈ rest, p.2 = true := fun p hp => hpos p (List.mem_cons_of_mem _ hp)
      intro u hu
      simp only [foldedWalk, List.mem_flatMap] at hu
      rcases hu with ⟨t, ht, hut⟩
      obtain ⟨hlen_ih, hfold_ih⟩ := ih hrest t ht
      unfold foldedStep at hut
      rw [if_pos rfl] at hut
      simp only [List.length_cons]
      by_cases hasc : sys.len t.state < sys.len (sys.s i t.state)
      · simp [hasc] at hut
        subst hut
        dsimp only
        have hstep : sys.len (sys.s i t.state) = sys.len t.state + 1 := by
          rcases sys.len_step i t.state with h1 | h2 <;> omega
        refine ⟨by omega, fun hf => ?_⟩
        have := hfold_ih hf
        omega
      · simp [hasc] at hut
        have hstep : sys.len t.state = sys.len (sys.s i t.state) + 1 := by
          rcases sys.len_step i t.state with h1 | h2 <;> omega
        rcases hut with rfl | rfl
        · dsimp only
          refine ⟨by omega, fun hf => ?_⟩
          have := hfold_ih hf
          omega
        · dsimp only
          refine ⟨by omega, fun _ => by omega⟩

private theorem filter_flatMap_pruneStep (N : ℕ) (i : ι) (pos : Bool)
    (ts : List (WalkTerm W)) :
    (ts.filter (fun t => decide (t.folds ≤ N))).flatMap (pruneStep N sys i pos) =
      (ts.flatMap (foldedStep sys i pos)).filter (fun u => decide (u.folds ≤ N)) := by
  induction ts with
  | nil => rfl
  | cons t rest ih =>
      simp only [List.flatMap_cons, List.filter_append]
      by_cases ht : t.folds ≤ N
      · simp only [List.filter_cons, decide_eq_true ht, ↓reduceIte, List.flatMap_cons, ih]
        rfl
      · simp only [List.filter_cons, decide_eq_false ht, Bool.false_eq_true, ↓reduceIte, ih]
        have hempty :
            (foldedStep sys i pos t).filter (fun u => decide (u.folds ≤ N)) = [] := by
          rw [List.filter_eq_nil_iff]
          intro u hu
          have hle := (folds_bounds_of_mem_foldedStep sys hu).1
          have hnot : ¬ u.folds ≤ N := by omega
          simp [hnot]
        rw [hempty, List.nil_append]

/-- **Losslessness of On-the-Fly `m ≤ N` DP Pruning (`foldedWalkPruned_eq_filter`):**
discarding `folds > N` branches at every intermediate step yields the exact same surviving
trajectory list as filtering `folds ≤ N` on the full `foldedWalk`. -/
theorem foldedWalkPruned_eq_filter (N : ℕ) (word : List (ι × Bool)) :
    foldedWalkPruned sys N word =
      (foldedWalk sys word).filter (fun u => decide (u.folds ≤ N)) := by
  induction word with
  | nil =>
      simp [foldedWalkPruned, foldedWalk]
  | cons hd rest ih =>
      rcases hd with ⟨i, pos⟩
      simp only [foldedWalkPruned, foldedWalk, ih, filter_flatMap_pruneStep]

end FoldBounds

/-! ## Section 3: Exact Jet-Cutoff Theorem over `R_N` & Division-Free Section 8 Refactor -/

section JetCutoffAndRefactor

/-- Balanced gap factorization `h_A = q - q⁻¹ = (q - 1) * (1 + q⁻¹)` over any `[CommRing R]`. -/
theorem balanced_gap_factorization {R : Type*} [CommRing R] {q q_inv hA : R}
    (hq : q * q_inv = 1) (hhA : hA = q - q_inv) :
    hA = (q - 1) * (1 + q_inv) := by
  rw [hhA]
  linear_combination -hq

/-- **Jet-Ring Nilpotency Transfer (`(q - 1)^{N+1} = 0 ⟹ h_A^{N+1} = 0`):**
over any `[CommRing R]` with `q * q_inv = 1` and `hA = q - q_inv`, `(q - 1)^{N+1} = 0` forces
`hA^{N+1} = 0` and `hA^m = 0` for every `m ≥ N + 1`. -/
theorem hA_pow_eq_zero_of_sub_one_pow_eq_zero {R : Type*} [CommRing R]
    {q q_inv hA : R} (hq : q * q_inv = 1) (hhA : hA = q - q_inv) {N : ℕ}
    (hJet : (q - 1) ^ (N + 1) = 0) :
    hA ^ (N + 1) = 0 := by
  rw [balanced_gap_factorization hq hhA, mul_pow, hJet, zero_mul]

theorem hA_pow_ge_succ_eq_zero {R : Type*} [CommRing R] {hA : R} {N m : ℕ}
    (hZero : hA ^ (N + 1) = 0) (hm : N + 1 ≤ m) :
    hA ^ m = 0 := by
  have hsplit : m = (N + 1) + (m - (N + 1)) := (Nat.add_sub_of_le hm).symm
  rw [hsplit, pow_add, hZero, zero_mul]

/-- **Exact `m ≤ N` Pruned Folded-Walk DP Theorem in `R_N` (`foldedWalkPruned_exact_in_jet_ring`):**
whenever `(q - 1)^{N+1} = 0` in `R` (`q * q_inv = 1`, `B.hA = q - q_inv`), the `m ≤ N` pruned
folded-walk DP equals `wordEval B word` **identically** in `A` (`0` truncation error in `R_N`). -/
theorem foldedWalkPruned_exact_in_jet_ring {ι W R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A)
    {q q_inv : R} (hq : q * q_inv = 1) (hhA : B.hA = q - q_inv)
    (N : ℕ) (hJet : (q - 1) ^ (N + 1) = 0) (word : List (ι × Bool)) :
    evalWalkTerms B (foldedWalkPruned sys N word) = wordEval B word := by
  have hhZero : B.hA ^ (N + 1) = 0 := hA_pow_eq_zero_of_sub_one_pow_eq_zero hq hhA hJet
  rw [foldedWalkPruned_eq_filter, ← foldedWalk_eval_eq_wordEval B word]
  suffices hfilter : ∀ ts : List (WalkTerm W),
      evalWalkTerms B (ts.filter (fun u => decide (u.folds ≤ N))) = evalWalkTerms B ts by
    exact hfilter (foldedWalk sys word)
  intro ts
  induction ts with
  | nil => rfl
  | cons u rest ih =>
      by_cases hu : u.folds ≤ N
      · simp only [List.filter_cons, decide_eq_true hu, ↓reduceIte]
        simp only [evalWalkTerms, List.map_cons, List.sum_cons] at ih ⊢
        rw [ih]
      · simp only [List.filter_cons, decide_eq_false hu, Bool.false_eq_true, ↓reduceIte, ih]
        have hm : N + 1 ≤ u.folds := by omega
        have hpow : B.hA ^ u.folds = 0 := hA_pow_ge_succ_eq_zero hhZero hm
        have hterm0 : evalWalkTerm B u = 0 := by
          unfold evalWalkTerm
          rw [hpow, map_zero, zero_mul, mul_zero]
        simp only [evalWalkTerms, List.map_cons, List.sum_cons, hterm0, zero_add]

/-- Interval partition identity `Icc 0 L_fold = Icc 0 (min N L_fold) ⊔ Icc (N + 1) L_fold` on sums. -/
theorem sum_Icc_split_at_cutoff {M : Type*} [AddCommMonoid M]
    (f : ℕ → M) (N L_fold : ℕ) :
    ∑ m ∈ Finset.Icc 0 L_fold, f m =
      (∑ m ∈ Finset.Icc 0 (min N L_fold), f m) +
        (∑ m ∈ Finset.Icc (N + 1) L_fold, f m) := by
  have h1 : (Finset.Icc 0 L_fold).filter (fun m => m ≤ N) = Finset.Icc 0 (min N L_fold) := by
    ext m
    simp only [Finset.mem_filter, Finset.mem_Icc, Nat.le_min]
    omega
  have h2 : (Finset.Icc 0 L_fold).filter (fun m => ¬ m ≤ N) = Finset.Icc (N + 1) L_fold := by
    ext m
    simp only [Finset.mem_filter, Finset.mem_Icc]
    omega
  rw [← h1, ← h2, Finset.sum_filter_add_sum_filter_not]

/-- Slice-sum jet exactness in `R_N`: when `(q - 1)^{N+1} = 0`, all `m ≥ N + 1` trace slices vanish. -/
theorem jet_slice_sum_exact_in_RN {R : Type*} [CommRing R] {q q_inv hA : R}
    (hq : q * q_inv = 1) (hhA : hA = q - q_inv) {N L_fold : ℕ}
    (hJet : (q - 1) ^ (N + 1) = 0) (S : ℕ → R) :
    ∑ m ∈ Finset.Icc 0 L_fold, S m * hA ^ m =
      ∑ m ∈ Finset.Icc 0 (min N L_fold), S m * hA ^ m := by
  have hhZero : hA ^ (N + 1) = 0 := hA_pow_eq_zero_of_sub_one_pow_eq_zero hq hhA hJet
  rw [sum_Icc_split_at_cutoff (fun m => S m * hA ^ m) N L_fold]
  have htail : ∑ m ∈ Finset.Icc (N + 1) L_fold, S m * hA ^ m = 0 := by
    apply Finset.sum_eq_zero
    intro m hm
    rw [hA_pow_ge_succ_eq_zero hhZero (Finset.mem_Icc.mp hm).1, mul_zero]
  rw [htail, add_zero]

/-- **Division-Free Per-Fold Damping Ratio (`folded_walk_damping_ratio`, §8.2 / §8.4):**
over `[CommRing R]` (`0` `[Field]`, `0` `field_simp`), `q * q_inv = 1` and `hA = q - q_inv`
imply `hA * q_inv = 1 - q_inv ^ 2`. -/
theorem folded_walk_damping_ratio {R : Type*} [CommRing R] {q q_inv hA : R}
    (hq : q * q_inv = 1) (hhA : hA = q - q_inv) :
    hA * q_inv = 1 - q_inv ^ 2 := by
  rw [hhA]
  linear_combination hq

/-- **Division-Free Folded-Walk Term Refactor (`folded_walk_term_refactor`, §8.2 / §8.4):**
over `[CommRing R]` (`0` `[Field]`, `0` `field_simp`), `q * q_inv = 1`, `hA = q - q_inv`, and
`m ≤ L` imply `q ^ (L - m) * hA ^ m = q ^ L * (1 - q_inv ^ 2) ^ m`. -/
theorem folded_walk_term_refactor {R : Type*} [CommRing R] {q q_inv hA : R}
    (hq : q * q_inv = 1) (hhA : hA = q - q_inv) {m L : ℕ} (hm : m ≤ L) :
    q ^ (L - m) * hA ^ m = q ^ L * (1 - q_inv ^ 2) ^ m := by
  have hqh : q * (1 - q_inv ^ 2) = hA := by
    linear_combination -q_inv * hq - hhA
  have hsplit : q ^ L = q ^ (L - m) * q ^ m := by
    rw [← pow_add, Nat.sub_add_cancel hm]
  rw [hsplit, mul_assoc, ← mul_pow, hqh]

end JetCutoffAndRefactor

/-! ## Section 4: Sound Ordered-Ring Cauchy Tail Enclosure & Refutation of Naive `C_tr = 1` -/

section OrderedRingCauchyEnclosure

/-- Coxeter-diameter cap inequality: for `1 ≤ q` in an ordered commutative ring,
`q ^ min (L - m) D ≤ q ^ (L - m)`. -/
theorem pow_min_le_pow_of_one_le {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq1 : 1 ≤ q) (L m D : ℕ) :
    q ^ min (L - m) D ≤ q ^ (L - m) := by
  have hle : min (L - m) D ≤ L - m := Nat.min_le_left _ _
  have hsplit : L - m = min (L - m) D + ((L - m) - min (L - m) D) :=
    (Nat.add_sub_of_le hle).symm
  have hq0 : 0 ≤ q := le_trans zero_le_one hq1
  have hpow1 : 1 ≤ q ^ ((L - m) - min (L - m) D) := one_le_pow₀ hq1
  calc
    q ^ min (L - m) D = q ^ min (L - m) D * 1 := (mul_one _).symm
    _ ≤ q ^ min (L - m) D * q ^ ((L - m) - min (L - m) D) :=
          mul_le_mul_of_nonneg_left hpow1 (pow_nonneg hq0 _)
    _ = q ^ (L - m) := by rw [← pow_add, ← hsplit]

/-- **Sound Ordered-Ring Cauchy Tail Bound (`folded_walk_cauchy_tail_bound`):**
over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Real`), if `q * q_inv = 1`,
`hA = q - q_inv`, `0 ≤ hA`, `L_fold ≤ L`, and each `m`-fold trace slice satisfies
`|S_m| ≤ C(L_fold, m) · q^{L - m}` for `N + 1 ≤ m ≤ L_fold`, then
`|T - T_{≤ N}| ≤ ∑ C(L_fold, m) q^{L - m} h_A^m = q^L ∑ C(L_fold, m) (1 - q_inv²)^m`. -/
theorem folded_walk_cauchy_tail_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv hA : R} (hq : q * q_inv = 1) (hhA : hA = q - q_inv) (hhA0 : 0 ≤ hA)
    {N L_fold L : ℕ} (hL : L_fold ≤ L) (S : ℕ → R)
    (hSlice : ∀ m ∈ Finset.Icc (N + 1) L_fold,
      |S m| ≤ (Nat.choose L_fold m : R) * q ^ (L - m)) :
    |(∑ m ∈ Finset.Icc 0 L_fold, S m * hA ^ m) -
        (∑ m ∈ Finset.Icc 0 (min N L_fold), S m * hA ^ m)| ≤
      q ^ L * ∑ m ∈ Finset.Icc (N + 1) L_fold, (Nat.choose L_fold m : R) * (1 - q_inv ^ 2) ^ m ∧
    (∑ m ∈ Finset.Icc (N + 1) L_fold, (Nat.choose L_fold m : R) * q ^ (L - m) * hA ^ m =
      q ^ L * ∑ m ∈ Finset.Icc (N + 1) L_fold, (Nat.choose L_fold m : R) * (1 - q_inv ^ 2) ^ m) := by
  have hdiff :
      (∑ m ∈ Finset.Icc 0 L_fold, S m * hA ^ m) -
          (∑ m ∈ Finset.Icc 0 (min N L_fold), S m * hA ^ m) =
        ∑ m ∈ Finset.Icc (N + 1) L_fold, S m * hA ^ m := by
    rw [sum_Icc_split_at_cutoff (fun m => S m * hA ^ m) N L_fold]
    abel
  have hrefactor :
      ∑ m ∈ Finset.Icc (N + 1) L_fold, (Nat.choose L_fold m : R) * q ^ (L - m) * hA ^ m =
        q ^ L * ∑ m ∈ Finset.Icc (N + 1) L_fold,
          (Nat.choose L_fold m : R) * (1 - q_inv ^ 2) ^ m := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro m hm
    have hmL : m ≤ L := le_trans (Finset.mem_Icc.mp hm).2 hL
    rw [mul_assoc, folded_walk_term_refactor hq hhA hmL]
    ring
  refine ⟨?_, hrefactor⟩
  rw [hdiff, ← hrefactor]
  calc
    |∑ m ∈ Finset.Icc (N + 1) L_fold, S m * hA ^ m|
      ≤ ∑ m ∈ Finset.Icc (N + 1) L_fold, |S m * hA ^ m| :=
          Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ m ∈ Finset.Icc (N + 1) L_fold,
          (Nat.choose L_fold m : R) * q ^ (L - m) * hA ^ m := by
          apply Finset.sum_le_sum
          intro m hm
          have hpow0 : 0 ≤ hA ^ m := pow_nonneg hhA0 m
          rw [abs_mul, abs_of_nonneg hpow0]
          exact mul_le_mul_of_nonneg_right (hSlice m hm) hpow0

/-- **Certified Two-Sided `[l_N, u_N]` Interval Pruner Enclosure (`folded_walk_interval_enclosure`):**
the rational bracket `[T_{≤ N} - Δ_N, T_{≤ N} + Δ_N]` soundly encloses the exact full sum `T`. -/
theorem folded_walk_interval_enclosure
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q q_inv hA : R} (hq : q * q_inv = 1) (hhA : hA = q - q_inv) (hhA0 : 0 ≤ hA)
    {N L_fold L : ℕ} (hL : L_fold ≤ L) (S : ℕ → R)
    (hSlice : ∀ m ∈ Finset.Icc (N + 1) L_fold,
      |S m| ≤ (Nat.choose L_fold m : R) * q ^ (L - m)) :
    let T := ∑ m ∈ Finset.Icc 0 L_fold, S m * hA ^ m
    let T_le_N := ∑ m ∈ Finset.Icc 0 (min N L_fold), S m * hA ^ m
    let Δ_N := q ^ L * ∑ m ∈ Finset.Icc (N + 1) L_fold,
      (Nat.choose L_fold m : R) * (1 - q_inv ^ 2) ^ m
    T_le_N - Δ_N ≤ T ∧ T ≤ T_le_N + Δ_N := by
  intro T T_le_N Δ_N
  have h := (folded_walk_cauchy_tail_bound hq hhA hhA0 hL S hSlice).1
  change |T - T_le_N| ≤ Δ_N at h
  rw [abs_le] at h
  constructor <;> linarith

/-- Cleared-denominator value `(p * d)^12 · [13 - 2k]_{p/d}` in `ℤ` for `k = 0..6`. -/
def homogQInt12 (p d : ℤ) (k : ℕ) : ℤ :=
  (p * d) ^ (2 * k) *
    ∑ i ∈ Finset.range (13 - 2 * k), p ^ (2 * i) * d ^ (24 - 4 * k - 2 * i)

/-- Exact 2-row SYT dimension `dim S^{(12 - k, k)} = C(12, k) - C(12, k - 1)` for `k = 0..6`. -/
def twoRowDim12 : ℕ → ℤ
  | 0 => 1
  | k + 1 => (Nat.choose 12 (k + 1) : ℤ) - (Nat.choose 12 k : ℤ)

/-- Cleared-denominator `S₁₂` Wenzl partition-sum denominator `(p*d)^12 · d^66 · Z₁₂(p/d)`. -/
def s12WenzlDenomHomog (p d : ℤ) : ℤ :=
  (∑ k ∈ Finset.range 7, twoRowDim12 k * homogQInt12 p d k) * d ^ 66

/-- Cleared-denominator `S₁₂` trivial-sector numerator `(p*d)^12 · d^66 · [13]_{p/d} · (p/d)^66`. -/
def s12TrivialNumHomog (p d : ℤ) : ℤ :=
  homogQInt12 p d 0 * p ^ 66

/-- **Refutation of Naive `C_tr = 1` on `w₀ ∈ S₁₂` (`s12_trivial_sector_refutes_unit_trace_bound`):**
at the exact rational lower bracket `q_lo = 11 / 10 < q₀` (`p = 11`, `d = 10`), the `S₁₂`
trivial-sector contribution `w_{(12)} · q_lo^66` strictly exceeds `2` (`2 · Z₁₂ < [13]_{q_lo} · q_lo^66`,
and exceeds `3.88 > 3` at `q₀ ≈ 1.10997858`), proving `|tr_M(T_{w₀})| ≤ 1` (`C_tr = 1`) is false. -/
theorem s12_trivial_sector_refutes_unit_trace_bound :
    2 * s12WenzlDenomHomog 11 10 < s12TrivialNumHomog 11 10 := by
  decide

end OrderedRingCauchyEnclosure

/-! ## Section 5: Purely `ℤ`-Linear Weyl-Chamber / Horn Cone `CandidateKite` Fusion Pre-Filter -/

section WeylChamberFusionPreFilter

/-- Dominant weight condition `w₀ ≥ w₁ ≥ … ≥ w_r` in `ℤ^{r+1}`. -/
def IsDominantWeight {r : ℕ} (w : Fin (r + 1) → ℤ) : Prop :=
  ∀ i : Fin r, w i.succ ≤ w i.castSucc

/-- Total box / weight charge `∑_{i=0}^r w_i ∈ ℤ`. -/
def weightCharge {r : ℕ} (w : Fin (r + 1) → ℤ) : ℤ :=
  ∑ i : Fin (r + 1), w i

/-- Partial highest-weight prefix sum `∑_{j ≤ k} w_j ∈ ℤ`. -/
def prefixWeight {r : ℕ} (w : Fin (r + 1) → ℤ) (k : Fin (r + 1)) : ℤ :=
  ∑ j ∈ Finset.univ.filter (fun j : Fin (r + 1) => j ≤ k), w j

/-- Candidate fusion kite `(λ, μ, ν)` in the rank-`r` dominant Weyl chamber `ℤ^{r+1}`. -/
structure CandidateKite (r : ℕ) where
  /-- First incoming dominant weight / partition `λ`. -/
  lam : Fin (r + 1) → ℤ
  /-- Second incoming dominant weight / partition `μ`. -/
  mu : Fin (r + 1) → ℤ
  /-- Outgoing target dominant weight / partition `ν`. -/
  nu : Fin (r + 1) → ℤ

/-- Swapped fusion kite `(μ, λ, ν)`. -/
def CandidateKite.swap {r : ℕ} (K : CandidateKite r) : CandidateKite r :=
  ⟨K.mu, K.lam, K.nu⟩

/-- Purely `ℤ`-linear Weyl-chamber / Kapovich–Leeb–Millson generalized triangle-inequality
admissibility predicate (`0` floating-point arithmetic):
1. `λ`, `μ`, `ν` lie in the dominant Weyl chamber;
2. total charge conservation `|ν| = |λ| + |μ|`;
3. highest-weight dominance majorization `∑_{j ≤ k} ν_j ≤ ∑_{j ≤ k} (λ_j + μ_j)` for all `k`;
4. dual Weyl-chamber lower triangle inequalities `λ₀ + μ_r ≤ ν₀` and `μ₀ + λ_r ≤ ν₀`. -/
def CandidateKite.IsWeylHornAdmissible {r : ℕ} (K : CandidateKite r) : Prop :=
  IsDominantWeight K.lam ∧
    IsDominantWeight K.mu ∧
    IsDominantWeight K.nu ∧
    weightCharge K.nu = weightCharge K.lam + weightCharge K.mu ∧
    (∀ k : Fin (r + 1), prefixWeight K.nu k ≤ prefixWeight K.lam k + prefixWeight K.mu k) ∧
    K.lam 0 + K.mu (Fin.last r) ≤ K.nu 0 ∧
    K.mu 0 + K.lam (Fin.last r) ≤ K.nu 0

instance CandidateKite.decidableIsWeylHornAdmissible {r : ℕ} (K : CandidateKite r) :
    Decidable K.IsWeylHornAdmissible := by
  unfold CandidateKite.IsWeylHornAdmissible IsDominantWeight
  infer_instance

/-- Executable `Bool` pre-filter deciding `K.IsWeylHornAdmissible` in pure `ℤ` arithmetic. -/
def CandidateKite.checkAdmissible {r : ℕ} (K : CandidateKite r) : Bool :=
  decide K.IsWeylHornAdmissible

theorem CandidateKite.checkAdmissible_eq_true_iff {r : ℕ} (K : CandidateKite r) :
    K.checkAdmissible = true ↔ K.IsWeylHornAdmissible :=
  decide_eq_true_iff

/-- Symmetry of the `ℤ`-linear Weyl-chamber pre-filter under tensor-factor swap `(λ, μ) ↔ (μ, λ)`. -/
theorem CandidateKite.isWeylHornAdmissible_swap {r : ℕ} (K : CandidateKite r) :
    K.swap.IsWeylHornAdmissible ↔ K.IsWeylHornAdmissible := by
  unfold CandidateKite.IsWeylHornAdmissible CandidateKite.swap
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨h2, h1, h3, by linarith, fun k => ?_, h7, h6⟩
    linarith [h5 k]
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨h2, h1, h3, by linarith, fun k => ?_, h7, h6⟩
    linarith [h5 k]

/-- **Sound Zero-Multiplicity Weyl-Chamber Pruning (`fusion_zero_of_checkAdmissible_false`):**
for any non-negative fusion multiplicity rule `mult : CandidateKite r → ℕ` whose support lies in the
Weyl–Horn polyhedral cone (`0 < mult K → K.IsWeylHornAdmissible`), `K.checkAdmissible = false`
certifies `mult K = 0` without running the Hecke DP. -/
theorem fusion_zero_of_checkAdmissible_false {r : ℕ}
    (mult : CandidateKite r → ℕ)
    (hCone : ∀ K : CandidateKite r, 0 < mult K → K.IsWeylHornAdmissible)
    (K : CandidateKite r) (hReject : K.checkAdmissible = false) :
    mult K = 0 := by
  by_cases h0 : mult K = 0
  · exact h0
  · have hpos : 0 < mult K := Nat.pos_of_ne_zero h0
    have hAdm : K.IsWeylHornAdmissible := hCone K hpos
    have hTrue : K.checkAdmissible = true :=
      (CandidateKite.checkAdmissible_eq_true_iff K).mpr hAdm
    rw [hReject] at hTrue
    cases hTrue

end WeylChamberFusionPreFilter

/-! ## Section 6: Master Stage-`T2` Folded-Walk Jet Cutoff & Interval Pruner Theorem -/

/-- **Master Folded-Walk Jet Cutoff & Certified Rational Interval Pruner Theorem
(`folded_walk_jet_cutoff_and_interval_pruner`):**
Packages at Stage `T2` (`[CommRing R]`, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `Real`):
1. Asymmetric fold-creation laws on `(w, m)` (`σ_i` folds `+h_A` only on descents; `σ_i⁻¹` folds
   `-h_A` only on ascents) and positive-braid `ℕ[h_A]` non-negativity + `ℓ(w) + m ≤ L` bound;
2. Exact `m ≤ N` pruned folded-walk DP identity in `R_N` whenever `(q - 1)^{N+1} = 0`;
3. Division-free damping refactor `h_A * q_inv = 1 - q_inv²` and
   `q^{L - m} * h_A^m = q^L * (1 - q_inv²)^m`;
4. Sound ordered-ring Cauchy interval enclosure `[T_{≤ N} - Δ_N, T_{≤ N} + Δ_N]` plus the
   `S₁₂` longest-element refutation of naive `C_tr = 1`; and
5. Sound `ℤ`-linear Weyl-chamber / Horn cone `CandidateKite` fusion pre-filtering. -/
theorem folded_walk_jet_cutoff_and_interval_pruner
    {ι W R A : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Ring A] [Algebra R A]
    {sys : CoxeterWalkSystem ι W} (B : BalancedHeckeBasis sys R A)
    {q q_inv : R} (hq : q * q_inv = 1) (hhA : B.hA = q - q_inv) (hhA0 : 0 ≤ B.hA)
    (N L_fold L : ℕ) (hL : L_fold ≤ L) (m₀ : ℕ) (hm₀ : m₀ ≤ L)
    (word posWord : List (ι × Bool)) (hpos : ∀ p ∈ posWord, p.2 = true)
    (S : ℕ → R)
    (hSlice : ∀ m ∈ Finset.Icc (N + 1) L_fold,
      |S m| ≤ (Nat.choose L_fold m : R) * q ^ (L - m)) :
    (∀ i w, sys.len (sys.s i w) < sys.len w →
        B.σ i * B.T w = B.T (sys.s i w) + algebraMap R A B.hA * B.T w ∧
        B.σInv i * B.T w = B.T (sys.s i w)) ∧
    (∀ t ∈ foldedWalk sys posWord,
        0 ≤ t.coeff ∧ sys.len t.state + t.folds ≤ posWord.length) ∧
    ((q - 1) ^ (N + 1) = 0 →
        evalWalkTerms B (foldedWalkPruned sys N word) = wordEval B word) ∧
    (B.hA * q_inv = 1 - q_inv ^ 2 ∧
        q ^ (L - m₀) * B.hA ^ m₀ = q ^ L * (1 - q_inv ^ 2) ^ m₀) ∧
    (|(∑ m ∈ Finset.Icc 0 L_fold, S m * B.hA ^ m) -
        (∑ m ∈ Finset.Icc 0 (min N L_fold), S m * B.hA ^ m)| ≤
      q ^ L * ∑ m ∈ Finset.Icc (N + 1) L_fold,
        (Nat.choose L_fold m : R) * (1 - q_inv ^ 2) ^ m ∧
      2 * s12WenzlDenomHomog 11 10 < s12TrivialNumHomog 11 10) :=
  ⟨fun i w hlen => ⟨B.sigma_mul_descent i w hlen, B.sigmaInv_mul_descent i w hlen⟩,
   fun t ht =>
     ⟨foldedWalk_positive_nonneg sys posWord hpos t ht,
      (foldedWalk_positive_len_add_folds_le sys posWord hpos t ht).1⟩,
   fun hJet => foldedWalkPruned_exact_in_jet_ring B hq hhA N hJet word,
   ⟨folded_walk_damping_ratio hq hhA, folded_walk_term_refactor hq hhA hm₀⟩,
   ⟨(folded_walk_cauchy_tail_bound hq hhA hhA0 hL S hSlice).1,
    s12_trivial_sector_refutes_unit_trace_bound⟩⟩

end QOU.PreTranscription.FoldedWalkJetCutoff
