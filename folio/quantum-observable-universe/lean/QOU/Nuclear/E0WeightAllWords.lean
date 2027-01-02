import HeckeTemperleyLieb.MarkovTraceClassicalLimit
import Mathlib.Data.Real.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.QStep
import Mathlib.Data.Rat.Cast.Lemmas

/-!
# Algebraic Jimbo State-Sum Trace & `q = 1` Classical Permutation Reduction

Algebraic core of `QOU.QBeta.E0WeightAllWords` (`bean qou-91w7`):

* `wordMat_one`: at `q = 1` the Jimbo `Ř` word matrix reduces to the permutation matrix of `wordPerm w`.
* `traceD_one` and `trClassical_pos`: at `q = 1` the state-sum trace equals `trClassical (wordPerm w) > 0`.
* `traceD_one_ne_weight_one`: algebraic evaluation obstruction at `q = 1` (`traceD 1 w > 0 = weight 1`).

The topological `q → 1⁺` continuity and `Tendsto` theorems (`traceD_continuousAt_one`,
`traceD_ne_of_tendsto_zero`, `traceD_ne_weight`, `skein_first_order`) live in
`QOU.Transcendental.Nuclear.E0WeightAllWordsReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.QBeta.E0WeightAllWords

open Equiv Matrix
open QOU.Braiding.ClassicalTrace

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- A colouring of the strands: one basis vector of `V^{⊗n}`, `V = ℝ²`. -/
abbrev Col (α : Type*) := α → Bool

/-- A letter of a braid word: a crossing of strands `a` and `b`, inverse if `inv`. -/
structure Letter (α : Type*) where
  a : α
  b : α
  inv : Bool

/-- `1` if `p`, else `0`. -/
def ind (p : Prop) [Decidable p] : ℝ := if p then 1 else 0

/-- Constant part of the letter matrix (row `y`, column `x`): the swap of mixed colours. -/
def e0 (l : Letter α) : Matrix (Col α) (Col α) ℝ := fun y x =>
  ind (x l.a ≠ x l.b ∧ y = x ∘ swap l.a l.b)

/-- Coefficient of `q`. -/
def e1 (l : Letter α) : Matrix (Col α) (Col α) ℝ := fun y x =>
  ind (x l.a = x l.b ∧ y = x) + ind (x l.a ≠ x l.b ∧ y = x ∧ x l.a = true)
    - ind (l.inv = true ∧ y = x)

/-- Coefficient of `q⁻¹`. -/
def e2 (l : Letter α) : Matrix (Col α) (Col α) ℝ := fun y x =>
  -ind (x l.a ≠ x l.b ∧ y = x ∧ x l.a = true) + ind (l.inv = true ∧ y = x)

/-- The Jimbo `Ř` (or `Ř − h` for an inverse letter) on the strands of `l`. -/
noncomputable def letter (q : ℝ) (l : Letter α) : Matrix (Col α) (Col α) ℝ :=
  e0 l + q • e1 l + q⁻¹ • e2 l

/-- The word matrix `ρ_q(β) = ρ_q(l₁) ρ_q(l₂) ⋯`. -/
noncomputable def wordMat (q : ℝ) (w : List (Letter α)) : Matrix (Col α) (Col α) ℝ :=
  (w.map (letter q)).prod

/-- The `K^{⊗n}` weight of a colouring: `q` per `false` strand, `q⁻¹` per `true` strand. -/
noncomputable def kw (q : ℝ) (x : Col α) : ℝ :=
  q ^ (Finset.univ.filter fun i => x i = false).card *
    q⁻¹ ^ (Finset.univ.filter fun i => x i = true).card

/-- The state-sum trace `T_β(q) = Tr(K^{⊗n} ρ_q(β)) / [2]^n`. -/
noncomputable def traceD (q : ℝ) (w : List (Letter α)) : ℝ :=
  (∑ x, kw q x * wordMat q w x x) / (q + q⁻¹) ^ Fintype.card α

/-- The permutation matrix `P_π`, row `y`, column `x`: `1` iff `y = x ∘ π`. -/
def permMat (π : Perm α) : Matrix (Col α) (Col α) ℝ := fun y x => ind (y = x ∘ π)

/-- The permutation of a word: `π_{l :: w} = π_w * swap a b`. -/
def wordPerm : List (Letter α) → Perm α
  | [] => 1
  | l :: w => wordPerm w * swap l.a l.b

omit [Fintype α] in
theorem comp_swap_of_eq {x : Col α} {a b : α} (h : x a = x b) : x ∘ swap a b = x := by
  funext i
  simp only [Function.comp_apply, swap_apply_def]
  split_ifs with h1 h2
  · subst h1; exact h.symm
  · subst h2; exact h
  · rfl

/-- At `q = 1` a letter is the permutation matrix of its transposition. -/
theorem letter_one (l : Letter α) : letter 1 l = permMat (swap l.a l.b) := by
  ext y x
  simp only [letter, e0, e1, e2, permMat, ind, inv_one, one_smul, Matrix.add_apply]
  by_cases hab : x l.a = x l.b
  · rw [comp_swap_of_eq hab]
    by_cases hy : y = x <;> simp [hab, hy]
  · by_cases hy : y = x
    · subst hy
      have hs : y ≠ y ∘ swap l.a l.b := by
        intro h; apply hab
        have := congrFun h l.a; simp at this; exact this
      cases ha : y l.a <;> cases hb : y l.b <;> rw [ha, hb] at hab <;>
        cases hi : l.inv <;> simp_all
    · by_cases hs : y = x ∘ swap l.a l.b
      · simp [hab, hs]; ring
      · simp [hab, hy, hs]

theorem permMat_mul (π ρ : Perm α) : permMat π * permMat ρ = permMat (ρ * π) := by
  ext y x
  simp only [Matrix.mul_apply, permMat, ind, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single (x ∘ ρ)]
  · simp only [if_true]
    congr 1
  · intro m _ hm; simp [hm]
  · intro h; exact absurd (Finset.mem_univ _) h

omit [DecidableEq α] in
theorem permMat_one : permMat (1 : Perm α) = 1 := by
  ext y x
  simp [permMat, ind, Matrix.one_apply]

/-- **At `q = 1` the word matrix is the permutation matrix of the word.** -/
theorem wordMat_one (w : List (Letter α)) : wordMat 1 w = permMat (wordPerm w) := by
  induction w with
  | nil => simp [wordMat, wordPerm, permMat_one]
  | cons l w ih =>
    simp only [wordMat, List.map_cons, List.prod_cons] at ih ⊢
    rw [ih, letter_one, permMat_mul, wordPerm]

omit [DecidableEq α] in
theorem kw_one (x : Col α) : kw 1 x = 1 := by simp [kw]

/-- The trace of a permutation matrix counts the colourings it fixes: the states. -/
theorem sum_permMat_diag (π : Perm α) :
    ∑ x, permMat π x x = (Fintype.card (States π) : ℝ) := by
  simp only [permMat, ind]
  rw [Finset.sum_boole, Fintype.card_subtype]
  congr 2
  ext x
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro h i; exact (congrFun h i).symm
  · intro h; funext i; exact (h i).symm

/-- **At `q = 1` the state sum is the classical trace `2^{c−n}` of the word's permutation.** -/
theorem traceD_one (w : List (Letter α)) :
    traceD 1 w = (trClassical (wordPerm w) : ℝ) := by
  unfold traceD trClassical
  simp only [kw_one, one_mul, wordMat_one, sum_permMat_diag, inv_one, Rat.cast_div,
    Rat.cast_pow, Rat.cast_natCast, Rat.cast_ofNat]
  norm_num

theorem trClassical_pos (π : Perm α) : 0 < trClassical π := by
  unfold trClassical
  have : 0 < Fintype.card (States π) :=
    Fintype.card_pos_iff.2 ⟨⟨fun _ => false, fun _ => rfl⟩⟩
  positivity

/-- E₀'s weight `w(q) = ℏ_q/q² = (q − 1)/q³`. -/
noncomputable def weight (q : ℝ) : ℝ := (q - 1) / q ^ 3

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : ℝ) : ℝ := QStep.stepBwd q⁻¹

/-- Algebraic obstruction at `q = 1`: `traceD 1 w > 0` whereas `weight 1 = 0`. -/
theorem traceD_one_ne_weight_one (w : List (Letter α)) :
    traceD 1 w ≠ weight 1 := by
  rw [traceD_one, show weight 1 = 0 by unfold weight; norm_num]
  exact_mod_cast (trClassical_pos (wordPerm w)).ne'

end QOU.QBeta.E0WeightAllWords
