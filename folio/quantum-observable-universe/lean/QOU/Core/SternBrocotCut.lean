/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.StagedSurrealLawvereCut
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# QOU.Core.SternBrocotCut — continued fractions as words, and their Lawvere cuts

A positive rational is reached from `1` by a finite word in the two maps
`L : x ↦ x / (1 + x)` and `R : x ↦ 1 + x`, and a continued fraction
`[a₀; a₁, a₂, …]` is the word `R^{a₀} L^{a₁} R^{a₂} ⋯` (Stern–Brocot). Acting on
projective pairs `(numerator, denominator)`, the words need no field of fractions:
the pair `(a, b)` stands for `a / b`, and a word is a `2 × 2` matrix.

This file proves, with no `Frac`, no `Coev` and no `sorry`:

* **§1 (any commutative ring).** `R = !![1,1;0,1]`, `L = !![1,0;1,1]`, the braid
  relation `R L⁻¹ R = L⁻¹ R L⁻¹`, non-commutativity `R L ≠ L R`, and inversion
  `x ↦ 1/x` (the swap `J`) conjugating `L` into `R`, so inversion exchanges the two
  legs of a cut.
* **§2 (the q-deformation, any commutative ring).** The Morier-Genoud–Ovsienko
  matrices `R_q = !![q,1;0,1]`, `L_q = !![q,0;q,1]`. With `L_q^♮ = !![1,0;-q,q]` the
  adjugate of `L_q` (`L_q · L_q^♮ = q · 1`), the braid relation holds exactly:
  `R_q L_q^♮ R_q = L_q^♮ R_q L_q^♮`. This is the reduced Burau representation of
  `B₃` at `t = -q` (`σ₁ ↦ R_q`, `σ₂ ↦ L_q^♮`), the two-row block of the Hecke
  algebra `H₃(q)`. With `L_q⁻¹` in place of the adjugate the relation holds only up
  to the scalar `q`.
* **§3 (a counterexample).** Stern–Brocot birthdays are incompatible with Conway's
  genetic addition: `1/3 = {0 | 1/2}` in the Stern–Brocot tree, the genetic sum
  `1/3 + 1/3` is `{1/3 | 5/6}`, and the simplest (least-denominator) rational in
  `(1/3, 5/6)` is `1/2 ≠ 2/3`.
* **§4 (Stern–Brocot staged cuts).** Every infinite Stern–Brocot path in `(0, 1)`
  defines a `StagedCut` whose brackets are the two Farey parents of the stage-`N`
  node and whose birthday is the word length; its width is exactly `1/(c d)`, at
  most `1/(N+1)`, so the limit cut is **located with no `Coev`**.

Not formalised here: that `w ↦ w · 1` is a bijection from words onto `ℚ_{>0}`
(Stern 1858, Brocot 1861); the Morier-Genoud–Ovsienko stabilisation of `[x]_q` for
irrational `x`; any Lagrangian-correspondence or 2-Calabi–Yau categorification.

No empirical value enters this file.

-- Ref: [conway1976] Conway, On Numbers and Games (1976)
-- Ref: [lawvere1973] Lawvere, Rend. Sem. Mat. Fis. Milano 43 (1973) 135-166
-/

set_option autoImplicit false

namespace QOU.Core
namespace SternBrocotCut

open Matrix
open QOU.Core.LawvereCut
open QOU.Core.StagedSurrealLawvereCut

/-! ## §1 Classical generators over any commutative ring -/

section Classical

variable {R : Type*} [CommRing R]

/-- Translation `x ↦ 1 + x`. -/
def matR : Matrix (Fin 2) (Fin 2) R := !![1, 1; 0, 1]

/-- Mediant step `x ↦ x / (1 + x)`. -/
def matL : Matrix (Fin 2) (Fin 2) R := !![1, 0; 1, 1]

/-- Inverse of `matL`, `x ↦ x / (1 - x)`. -/
def matLinv : Matrix (Fin 2) (Fin 2) R := !![1, 0; -1, 1]

/-- Inversion `x ↦ 1 / x` on projective pairs: swap numerator and denominator. -/
def matJ : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, 0]

theorem matL_mul_matLinv : (matL : Matrix (Fin 2) (Fin 2) R) * matLinv = 1 := by
  simp [matL, matLinv, Matrix.mul_fin_two, Matrix.one_fin_two]

theorem matLinv_mul_matL : (matLinv : Matrix (Fin 2) (Fin 2) R) * matL = 1 := by
  simp [matL, matLinv, Matrix.mul_fin_two, Matrix.one_fin_two]

/-- **Braid relation** for `σ₁ ↦ R`, `σ₂ ↦ L⁻¹`. Both sides equal `!![0,1;-1,0]`. -/
theorem braid_relation :
    (matR : Matrix (Fin 2) (Fin 2) R) * matLinv * matR = matLinv * matR * matLinv := by
  simp [matR, matLinv, Matrix.mul_fin_two]

theorem braid_relation_eq_S :
    (matR : Matrix (Fin 2) (Fin 2) R) * matLinv * matR = !![0, 1; -1, 0] := by
  simp [matR, matLinv, Matrix.mul_fin_two]

/-- `R L = !![2,1;1,1]`: the image of the chiral vertex `σ₁ σ₂⁻¹`; its continued
fraction is `[1; 1, 1, …]`. -/
theorem matR_mul_matL : (matR : Matrix (Fin 2) (Fin 2) R) * matL = !![2, 1; 1, 1] := by
  simp [matR, matL, Matrix.mul_fin_two]; norm_num

theorem matL_mul_matR : (matL : Matrix (Fin 2) (Fin 2) R) * matR = !![1, 1; 1, 2] := by
  simp [matR, matL, Matrix.mul_fin_two]; norm_num

/-- **Non-commutativity**: `R L ≠ L R` over any nontrivial commutative ring. -/
theorem matR_mul_matL_ne [Nontrivial R] :
    (matR : Matrix (Fin 2) (Fin 2) R) * matL ≠ matL * matR := by
  rw [matR_mul_matL, matL_mul_matR]
  intro h
  have h01 := congrFun (congrFun h 0) 0
  simp at h01
  have : (2 : R) - 1 = 0 := by rw [h01]; ring
  norm_num at this

/-- The braid relation needs `L⁻¹`: with `L` itself, `R L R ≠ L R L` over `ℤ`. -/
theorem matR_matL_matR_ne :
    (matR : Matrix (Fin 2) (Fin 2) ℤ) * matL * matR ≠ matL * matR * matL := by
  intro h
  have h01 := congrFun (congrFun h 0) 1
  simp [matR, matL, Matrix.mul_fin_two] at h01

theorem matJ_mul_matJ : (matJ : Matrix (Fin 2) (Fin 2) R) * matJ = 1 := by
  simp [matJ, Matrix.mul_fin_two, Matrix.one_fin_two]

/-- **Inversion swaps the legs**: conjugating the mediant step by `x ↦ 1/x` gives the
translation, `J L J = R`. -/
theorem matJ_conj_matL : (matJ : Matrix (Fin 2) (Fin 2) R) * matL * matJ = matR := by
  simp [matJ, matL, matR, Matrix.mul_fin_two]

theorem matJ_conj_matR : (matJ : Matrix (Fin 2) (Fin 2) R) * matR * matJ = matL := by
  simp [matJ, matL, matR, Matrix.mul_fin_two]

end Classical

/-! ## §2 Morier-Genoud–Ovsienko q-matrices and the Burau representation -/

section QDeformed

variable {R : Type*} [CommRing R] (q : R)

/-- `R_q`: `x ↦ q x + 1`. -/
def matRq : Matrix (Fin 2) (Fin 2) R := !![q, 1; 0, 1]

/-- `L_q`: `x ↦ q x / (q x + 1)`. -/
def matLq : Matrix (Fin 2) (Fin 2) R := !![q, 0; q, 1]

/-- The adjugate of `L_q`, a division-free stand-in for `q · L_q⁻¹`. -/
def matLqAdj : Matrix (Fin 2) (Fin 2) R := !![1, 0; -q, q]

theorem matLq_mul_matLqAdj : matLq q * matLqAdj q = !![q, 0; 0, q] := by
  simp [matLq, matLqAdj, Matrix.mul_fin_two]

theorem matLqAdj_mul_matLq : matLqAdj q * matLq q = !![q, 0; 0, q] := by
  simp [matLq, matLqAdj, Matrix.mul_fin_two]

/-- **Exact q-braid relation** (division-free): `R_q L_q^♮ R_q = L_q^♮ R_q L_q^♮`. -/
theorem q_braid_relation :
    matRq q * matLqAdj q * matRq q = matLqAdj q * matRq q * matLqAdj q := by
  simp [matRq, matLqAdj, Matrix.mul_fin_two]

/-- The reduced Burau matrices of `B₃` at parameter `t`. -/
def burau₁ (t : R) : Matrix (Fin 2) (Fin 2) R := !![-t, 1; 0, 1]

def burau₂ (t : R) : Matrix (Fin 2) (Fin 2) R := !![1, 0; t, -t]

/-- At `t = -q` the reduced Burau representation is `(R_q, L_q^♮)`. -/
theorem burau_at_neg_q :
    burau₁ (-q) = matRq q ∧ burau₂ (-q) = matLqAdj q := by
  simp [burau₁, burau₂, matRq, matLqAdj]

theorem burau_braid_relation (t : R) :
    burau₁ t * burau₂ t * burau₁ t = burau₂ t * burau₁ t * burau₂ t := by
  simp [burau₁, burau₂, Matrix.mul_fin_two]

/-- `[1/2]_q = q / (1 + q)`: `L_q` sends the pair `(1, 1)` to `(q, q + 1)`. -/
theorem matLq_mulVec_one : matLq q *ᵥ ![1, 1] = ![q, q + 1] := by
  simp [matLq, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  ext i; fin_cases i <;> simp

/-- `[3/2]_q = (1 + q + q²) / (1 + q)`: `R_q L_q` sends `(1, 1)` to that pair. -/
theorem matRq_matLq_mulVec_one :
    (matRq q * matLq q) *ᵥ ![1, 1] = ![q ^ 2 + q + 1, q + 1] := by
  simp [matRq, matLq, Matrix.mul_fin_two, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  ext i; fin_cases i <;> simp <;> ring

end QDeformed

/-! ## §3 Stern–Brocot birthdays break Conway's genetic addition -/

section Counterexample

/-- In the Stern–Brocot tree `1/3` is born between its parents `0/1` and `1/2`. -/
theorem one_third_parents : (0 : ℚ) < 1 / 3 ∧ (1 : ℚ) / 3 < 1 / 2 := by norm_num

/-- The genetic sum `1/3 + 1/3 = {0 + 1/3 | 1/2 + 1/3}` has the gap `(1/3, 5/6)`,
which contains the true sum `2/3`. -/
theorem genetic_gap_contains_sum : (1 : ℚ) / 3 < 2 / 3 ∧ (2 : ℚ) / 3 < 5 / 6 := by norm_num

/-- No integer lies in `(1/3, 5/6)`: every rational in the gap has denominator `≥ 2`. -/
theorem no_integer_in_gap (n : ℤ) (h1 : (1 : ℚ) / 3 < n) (h2 : (n : ℚ) < 5 / 6) : False := by
  have a : (0 : ℚ) < n := by linarith
  have b : (n : ℚ) < 1 := by linarith
  have a' : 0 < n := by exact_mod_cast a
  have b' : n < 1 := by exact_mod_cast b
  omega

/-- `2/3` has no representation `n/k` with `1 ≤ k ≤ 2`. -/
theorem two_thirds_ne_of_den_le_two (n : ℤ) (k : ℕ) (hk1 : 1 ≤ k) (hk2 : k ≤ 2) :
    (n : ℚ) / k ≠ 2 / 3 := by
  intro h
  have hk : (k : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  rw [div_eq_div_iff hk (by norm_num)] at h
  have h' : n * 3 = 2 * (k : ℤ) := by exact_mod_cast h
  omega

/-- **Counterexample.** The genetic gap `(1/3, 5/6)` of `1/3 + 1/3` contains no
integer and contains `1/2 = 1/2` (denominator `2`), while the true sum `2/3` needs
denominator `3`. So the Stern–Brocot-simplest filler of the gap is `1/2 ≠ 2/3`. -/
theorem sternBrocot_genetic_sum_counterexample :
    ((1 : ℚ) / 3 < 1 / 2 ∧ (1 : ℚ) / 2 < 5 / 6) ∧
    (∀ n : ℤ, ¬ ((1 : ℚ) / 3 < n ∧ (n : ℚ) < 5 / 6)) ∧
    ((1 : ℚ) / 2 = ((1 : ℤ) : ℚ) / ((2 : ℕ) : ℚ)) ∧
    (∀ (n : ℤ) (k : ℕ), 1 ≤ k → k ≤ 2 → (n : ℚ) / k ≠ 2 / 3) ∧
    (1 : ℚ) / 2 ≠ 2 / 3 :=
  ⟨by norm_num, fun n h => no_integer_in_gap n h.1 h.2, by norm_num,
    two_thirds_ne_of_den_le_two, by norm_num⟩

end Counterexample

/-! ## §4 Stern–Brocot paths as staged Lawvere cuts -/

section Staged

/-- A Stern–Brocot node in `(0,1)` as its parent pair: the matrix `!![a,b;c,d]`,
with lower parent `b/d` and upper parent `a/c`. -/
structure Node where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ

/-- One step: `true` = `R` (move right: lower parent becomes the mediant),
`false` = `L` (move left: upper parent becomes the mediant). -/
def Node.step (n : Node) : Bool → Node
  | true => ⟨n.a, n.a + n.b, n.c, n.c + n.d⟩
  | false => ⟨n.a + n.b, n.b, n.c + n.d, n.d⟩

/-- The root of `(0,1)`: parents `0/1` and `1/1` (the matrix `L`). -/
def Node.root : Node := ⟨1, 0, 1, 1⟩

/-- Unimodularity and positive denominators. -/
def Node.Good (n : Node) : Prop := n.a * n.d = n.b * n.c + 1 ∧ 1 ≤ n.c ∧ 1 ≤ n.d

theorem Node.root_good : Node.root.Good := by simp [Node.root, Node.Good]

theorem Node.step_good {n : Node} (h : n.Good) (x : Bool) : (n.step x).Good := by
  obtain ⟨hdet, hc, hd⟩ := h
  cases x <;> simp only [Node.step, Node.Good] <;> refine ⟨?_, by omega, by omega⟩ <;>
    nlinarith [hdet]

/-- The stage-`N` node of the path `w`. -/
def nodeAt (w : ℕ → Bool) : ℕ → Node
  | 0 => Node.root
  | N + 1 => (nodeAt w N).step (w N)

theorem nodeAt_good (w : ℕ → Bool) (N : ℕ) : (nodeAt w N).Good := by
  induction N with
  | zero => exact Node.root_good
  | succ N ih => exact Node.step_good ih _

def Node.lo (n : Node) : ℚ := (n.b : ℚ) / n.d
def Node.hi (n : Node) : ℚ := (n.a : ℚ) / n.c

/-- The cross-multiplied determinant over `ℚ`. -/
theorem Node.det_q {n : Node} (h : n.Good) :
    (n.a : ℚ) * n.d = (n.b : ℚ) * n.c + 1 := by exact_mod_cast h.1

/-- Width of a unimodular node: `a/c − b/d = 1/(c d)`. -/
theorem Node.hi_sub_lo {n : Node} (h : n.Good) : n.hi - n.lo = 1 / ((n.c : ℚ) * n.d) := by
  have hc : (0 : ℚ) < n.c := by exact_mod_cast h.2.1
  have hd : (0 : ℚ) < n.d := by exact_mod_cast h.2.2
  have := Node.det_q h
  unfold Node.hi Node.lo
  rw [div_sub_div _ _ hc.ne' hd.ne']
  congr 1
  linarith

theorem Node.lo_le_hi {n : Node} (h : n.Good) : n.lo ≤ n.hi := by
  have hc : (0 : ℚ) < n.c := by exact_mod_cast h.2.1
  have hd : (0 : ℚ) < n.d := by exact_mod_cast h.2.2
  have := Node.hi_sub_lo h
  have : 0 ≤ n.hi - n.lo := by rw [this]; positivity
  linarith

theorem Node.lo_le_step_lo {n : Node} (h : n.Good) (x : Bool) : n.lo ≤ (n.step x).lo := by
  have hc : (0 : ℚ) < n.c := by exact_mod_cast h.2.1
  have hd : (0 : ℚ) < n.d := by exact_mod_cast h.2.2
  have hdet := Node.det_q h
  cases x
  · simp [Node.step, Node.lo]
  · simp only [Node.step, Node.lo]; push_cast
    rw [div_le_div_iff₀ hd (by positivity)]
    nlinarith

theorem Node.step_hi_le_hi {n : Node} (h : n.Good) (x : Bool) : (n.step x).hi ≤ n.hi := by
  have hc : (0 : ℚ) < n.c := by exact_mod_cast h.2.1
  have hd : (0 : ℚ) < n.d := by exact_mod_cast h.2.2
  have hdet := Node.det_q h
  cases x
  · simp only [Node.step, Node.hi]; push_cast
    rw [div_le_div_iff₀ (by positivity) hc]
    nlinarith
  · simp [Node.step, Node.hi]

/-- Each step adds at least one to `c + d`, so `N + 2 ≤ c + d` at stage `N`. -/
theorem nodeAt_cd_sum (w : ℕ → Bool) (N : ℕ) : N + 2 ≤ (nodeAt w N).c + (nodeAt w N).d := by
  induction N with
  | zero => simp [nodeAt, Node.root]
  | succ N ih =>
    obtain ⟨_, hc, hd⟩ := nodeAt_good w N
    simp only [nodeAt]
    cases w N <;> simp only [Node.step] <;> omega

theorem nodeAt_cd_prod (w : ℕ → Bool) (N : ℕ) : N + 1 ≤ (nodeAt w N).c * (nodeAt w N).d := by
  have hs := nodeAt_cd_sum w N
  obtain ⟨_, hc, hd⟩ := nodeAt_good w N
  nlinarith

/-- **The Stern–Brocot staged cut** of an infinite path `w` in `(0,1)`. Stage `N`
is the interval between the two Farey parents of the stage-`N` node; the birthday
is the word length `N + 1` (the root is the word `L`); the algebraic degree is `1`;
the height is the mediant denominator `c + d`. -/
def stagedCut (w : ℕ → Bool) : StagedCut where
  cut N := Cut.ofInterval (nodeAt w N).lo (nodeAt w N).hi (Node.lo_le_hi (nodeAt_good w N))
  lo N := (nodeAt w N).lo
  hi N := (nodeAt w N).hi
  lo_mem _ := le_rfl
  hi_mem _ := le_rfl
  lo_mono := monotone_nat_of_le_succ fun N => Node.lo_le_step_lo (nodeAt_good w N) (w N)
  hi_anti := antitone_nat_of_succ_le fun N => Node.step_hi_le_hi (nodeAt_good w N) (w N)
  birthday N := N + 1
  algDegree _ := 1
  stageHeight N := (nodeAt w N).c + (nodeAt w N).d

/-- The stage width is exactly the Farey width `1/(c d)`. -/
theorem stagedCut_width (w : ℕ → Bool) (N : ℕ) :
    (stagedCut w).width N = 1 / (((nodeAt w N).c : ℚ) * (nodeAt w N).d) :=
  Node.hi_sub_lo (nodeAt_good w N)

theorem stagedCut_width_le (w : ℕ → Bool) (N : ℕ) :
    (stagedCut w).width N ≤ 1 / ((N : ℚ) + 1) := by
  rw [stagedCut_width]
  have h := nodeAt_cd_prod w N
  have h' : ((N : ℚ) + 1) ≤ ((nodeAt w N).c : ℚ) * (nodeAt w N).d := by exact_mod_cast h
  exact one_div_le_one_div_of_le (by positivity) h'

/-- The limit cut of a path: lower probes below some stage bracket, upper probes
above some stage bracket. -/
def limitCut (w : ℕ → Bool) : Cut ℚ where
  lower x := ∃ N, x ≤ (stagedCut w).lo N
  upper x := ∃ N, (stagedCut w).hi N ≤ x
  lower_down _ _ h := fun ⟨N, hN⟩ => ⟨N, le_trans h hN⟩
  upper_up _ _ h := fun ⟨N, hN⟩ => ⟨N, le_trans hN h⟩
  ev _ _ := fun ⟨M, hM⟩ ⟨N, hN⟩ => le_trans hM (le_trans ((stagedCut w).cross_stage_ev M N) hN)

/-- **Every Stern–Brocot path is a located cut, with no `Coev`.** -/
theorem limitCut_located (w : ℕ → Bool) : (limitCut w).Located := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨(stagedCut w).lo N, (stagedCut w).hi N, ⟨N, le_rfl⟩, ⟨N, le_rfl⟩, ?_⟩
  have := stagedCut_width_le w N
  unfold StagedCut.width at this
  linarith

end Staged

end SternBrocotCut
end QOU.Core
