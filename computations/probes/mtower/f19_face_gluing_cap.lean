/-
Face-gluing cap (bean: see the probe brief in f19_face_gluing_cap.md).

Two results, both sorry-free.

1. `H₃`, two-row block, convention D.  The face projector `P₋ = (q − σ)/[2]`
   is an idempotent, satisfies the Temperley–Lieb relation
   `P₋⁰ P₋¹ P₋⁰ = [2]⁻² P₋⁰`, and the convention-D Markov trace is
   multiplicative on it: `τ(P₋⁰ P₋¹) = τ(P₋⁰) τ(P₋¹)`,
   `τ(P₋⁰ P₋¹ P₋⁰) = τ(P₋⁰) / [2]²`, with `τ(P₋) = [2]⁻²`.
   So in the log chart, chained face projectors are exactly additive:
   no connected three-body term.  Generic field, no ordering.

2. Cap.  Any energy that is a constant per glued face gives, for a cluster of
   `A` cells, at most `C(A,2)` times the energy of one face, because two
   distinct cells of a simplicial complex share at most one face (a simple
   graph on the cells).  At `A = 4` the cap is `6`.

Scope.  Result 1 is the smallest case of Jones' multiplicativity of the
Markov trace at the Jones point.
-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
Result 2 covers every rule that is a constant per face (every TL-monomial
gluing, by 1); it says nothing about non-monomial elements.  No measured value
enters these statements.
-/
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic

namespace QOU.MassTheory.FaceGluingCap

open Matrix

section Hecke
variable {R : Type*} [Field R]

/-- `[2]_q = q + q⁻¹`. -/
def two (q : R) : R := q + q⁻¹

/-- `σ₀` on the two-row block of `H₃`: `q` times reduced Burau at `t = q⁻²`. -/
def s0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![-q⁻¹, q; 0, q]

/-- `σ₁` on the two-row block of `H₃`. -/
def s1 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; q⁻¹, -q⁻¹]

/-- The face projector `P₋ = (q − σ)/[2]`. -/
def P (q : R) (s : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  (two q)⁻¹ • (q • (1 : Matrix (Fin 2) (Fin 2) R) - s)

/-- Convention-D two-row weight `y_(2,1) = q²/(q²+1)²`.  `P₋` vanishes on the
one-row block, and `y_(1³) = 0`, so on `P₋`-words `τ = y_(2,1) · trace`. -/
def y21 (q : R) : R := q ^ 2 / (q ^ 2 + 1) ^ 2

def tauD (q : R) (x : Matrix (Fin 2) (Fin 2) R) : R := y21 q * x.trace

variable (q : R) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
include hq hq2

private lemma two_ne : two q ≠ 0 := by
  unfold two; intro h; apply hq2
  have : q * (q + q⁻¹) = q ^ 2 + 1 := by field_simp
  rw [← this, h, mul_zero]

omit hq2 in
theorem braid : s0 q * s1 q * s0 q = s1 q * s0 q * s1 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s0, s1, Matrix.mul_apply, Fin.sum_univ_two] <;> (try field_simp) <;> (try ring_nf) <;> (try simp)

theorem P0_idem : P q (s0 q) * P q (s0 q) = P q (s0 q) := by
  have h2 := two_ne q hq hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, s0, two, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

theorem P1_idem : P q (s1 q) * P q (s1 q) = P q (s1 q) := by
  have h2 := two_ne q hq hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, s1, two, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp

/-- Temperley–Lieb relation for the face projectors. -/
theorem TL_relation :
    P q (s0 q) * P q (s1 q) * P q (s0 q) = ((two q) ^ 2)⁻¹ • P q (s0 q) := by
  have h2 := two_ne q hq hq2
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [P, s0, s1, two, Matrix.mul_apply, Fin.sum_univ_two] <;> (try field_simp) <;> (try ring_nf) <;> (try simp)

theorem tau_P0 : tauD q (P q (s0 q)) = ((two q) ^ 2)⁻¹ := by
  have h2 := two_ne q hq hq2
  simp [tauD, y21, P, s0, two, Matrix.trace_fin_two]; field_simp; ring

theorem tau_P1 : tauD q (P q (s1 q)) = ((two q) ^ 2)⁻¹ := by
  have h2 := two_ne q hq hq2
  simp [tauD, y21, P, s1, two, Matrix.trace_fin_two]; field_simp; ring

/-- Multiplicativity on two overlapping faces. -/
theorem tau_P0P1 :
    tauD q (P q (s0 q) * P q (s1 q)) = tauD q (P q (s0 q)) * tauD q (P q (s1 q)) := by
  have h2 := two_ne q hq hq2
  simp [tauD, y21, P, s0, s1, two, Matrix.trace_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two]
  field_simp; ring

theorem tau_P0P1P0 :
    tauD q (P q (s0 q) * P q (s1 q) * P q (s0 q)) = tauD q (P q (s0 q)) / (two q) ^ 2 := by
  rw [TL_relation q hq hq2]
  simp [tauD, Matrix.trace_smul, div_eq_mul_inv]; ring

end Hecke

section Cap
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A rule that assigns a constant energy `ε` to every glued face. -/
def faceEnergy {α : Type*} [Fintype α] (G : SimpleGraph α) [DecidableRel G.Adj]
    (ε : K) : K :=
  ε * G.edgeFinset.card

/-- The cap: a per-face-constant rule on `A` cells gives at most `C(A,2)` faces'
worth of energy. -/
theorem faceEnergy_le_choose {A : ℕ} (G : SimpleGraph (Fin A)) [DecidableRel G.Adj]
    {ε : K} (hε : 0 ≤ ε) :
    faceEnergy G ε ≤ (A.choose 2 : K) * ε := by
  unfold faceEnergy
  have h := G.card_edgeFinset_le_card_choose_two
  simp only [Fintype.card_fin] at h
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast h) hε

/-- At four cells the cap is six. -/
theorem faceEnergy_four_le_six (G : SimpleGraph (Fin 4)) [DecidableRel G.Adj]
    {ε : K} (hε : 0 ≤ ε) : faceEnergy G ε ≤ 6 * ε := by
  simpa [show Nat.choose 4 2 = 6 from rfl] using faceEnergy_le_choose G hε

end Cap

end QOU.MassTheory.FaceGluingCap
