/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic

/-!
# QOU.Nuclear.NucleonSpectralVariety — spectral coordinates of nucleon blocks

Owner, 2026-12-04 7:22 PM ET: "So we have relations on spectral coordinates? So they live on a
(q-formal) algebraic variety or scheme?" Card (Carl's tap, 7:25 PM ET): compute the map and its relations,
and state them in Lean.

**Setting (human statement).** On a two-row block `S^λ` of `H_{3A}`, a nucleus word `x = x₁ ⊗ ⋯ ⊗ x_A`
splits into nucleon blocks (`computations/probes/nucleon_blocks/`, PR #11652). Each nucleon contributes
either the scalar `u_a` (type p3) or a `2 × 2` block `B_a` (type p21), and the multiplicity of a pattern
with `r` p21 nucleons in spin `j` is the U_q(sl₂) coupling count `M(j, r)`. So

  `tr_λ(x^k) = Σ_S M(j, |S|) · ∏_{a ∈ S} tr(B_a^k) · ∏_{a ∉ S} u_a^k`.

**What is proved here, over any commutative ring `R`.**

* `trace_pow_eq_chebP`: for any `2 × 2` matrix `B`, `tr(B^k) = P_k(tr B, det B)` with
  `P₀ = 2, P₁ = c, P_{k+2} = c P_{k+1} − d P_k` (2 × 2 Cayley–Hamilton). So every power trace of a
  p21 block is a polynomial in the one coordinate `c = tr B` once `d = det B` is fixed.
* `det_list_prod_of_det_eq_neg_one`: a product of `ℓ` matrices of determinant `−1` has determinant
  `(−1)^ℓ` (each seminormal generator `σ^{±1}` has eigenvalues `q, −q⁻¹`, so the p21 block of a braid
  word of length `ℓ` has `det = (−1)^ℓ`).
* `trace_kronecker_pow`: `tr((A ⊗ B)^k) = tr(A^k) · tr(B^k)` — power traces of a nucleon block are
  products of nucleon power traces.
* `blockTrace_eq_chebP`: the block trace above depends on the p21 blocks only through
  `(tr B_a, det B_a)`, i.e. through the spectral coordinates.
* `blockTrace_perm`: it is symmetric under relabelling the nucleons, so it factors through the
  symmetric quotient (coordinates: elementary symmetric functions of the nucleon coordinates).
* `linear_relation_A2` … `linear_relation_A5`: the coupling counts `M(j, r)` satisfy
  exactly the linear relations found by `spectral_variety.py` (Weyl-character jets of SU(2) at the
  element of order 4), checked by `decide`. Hence the same relations hold among the block traces
  `tr_λ(x^k)` for every `k`, because these are `Σ_r M(j_λ, r) E_r^{(k)}`.
* `nucleon_character_jet_vanishes`: the reason, for every `A` — the SU(2) character of an `A`-nucleon
  pattern is divisible by `χ_{1/2}^A`, so its jets of order `< A` vanish at the element of order 4.

No `sorry`, no axioms, no measured values. Archimedean step: none (all statements are ring identities).

-- Ref: [leitner2026] bean qou-brng; PR #11652; PR #11644 (BlockSimilarityInvariants)
-/

namespace QOU.Nuclear.NucleonSpectralVariety

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- `P_k(c, d)`: the power traces of a `2 × 2` matrix with trace `c` and determinant `d`. -/
def chebP (c d : R) : ℕ → R
  | 0 => 2
  | 1 => c
  | (k + 2) => c * chebP c d (k + 1) - d * chebP c d k

/-- Cayley–Hamilton for `2 × 2` matrices over a commutative ring. -/
theorem mul_self_fin_two (M : Matrix (Fin 2) (Fin 2) R) :
    M * M = M.trace • M - M.det • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two, det_fin_two] <;> ring

/-- The power-trace recursion of a `2 × 2` matrix. -/
theorem trace_pow_add_two (M : Matrix (Fin 2) (Fin 2) R) (k : ℕ) :
    (M ^ (k + 2)).trace = M.trace * (M ^ (k + 1)).trace - M.det * (M ^ k).trace := by
  have h : M ^ (k + 2) = M.trace • M ^ (k + 1) - M.det • M ^ k := by
    rw [show k + 2 = k + 1 + 1 from rfl, pow_succ, pow_succ, mul_assoc, mul_self_fin_two, mul_sub,
      mul_smul_comm, mul_smul_comm, mul_one]
  rw [h, trace_sub, trace_smul, trace_smul, smul_eq_mul, smul_eq_mul]

/-- Every power trace of a `2 × 2` matrix is `P_k(tr, det)`. -/
theorem trace_pow_eq_chebP (M : Matrix (Fin 2) (Fin 2) R) :
    ∀ k, (M ^ k).trace = chebP M.trace M.det k
  | 0 => by simp [chebP, trace_one]
  | 1 => by simp [chebP]
  | (k + 2) => by
      rw [trace_pow_add_two, trace_pow_eq_chebP M (k + 1), trace_pow_eq_chebP M k]
      rfl

/-- A product of matrices each of determinant `−1` has determinant `(−1)^length`. -/
theorem det_list_prod_of_det_eq_neg_one {n : Type*} [Fintype n] [DecidableEq n]
    (l : List (Matrix n n R)) (h : ∀ S ∈ l, S.det = -1) : l.prod.det = (-1) ^ l.length := by
  induction l with
  | nil => simp
  | cons S l ih =>
      rw [List.prod_cons, det_mul, h S (by simp), ih (fun T hT => h T (by simp [hT])),
        List.length_cons, pow_succ]
      ring

/-- Kronecker products commute with powers. -/
theorem kronecker_pow {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) : ∀ k : ℕ, (A ⊗ₖ B) ^ k = (A ^ k) ⊗ₖ (B ^ k)
  | 0 => by simp
  | (k + 1) => by rw [pow_succ, kronecker_pow A B k, ← mul_kronecker_mul, ← pow_succ, ← pow_succ]

/-- Power traces of a Kronecker product are products of power traces. -/
theorem trace_kronecker_pow {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) (k : ℕ) :
    ((A ⊗ₖ B) ^ k).trace = (A ^ k).trace * (B ^ k).trace := by
  rw [kronecker_pow, trace_kronecker]

/-- The two-row block trace of `x^k` assembled from nucleon blocks: `mult r` is the coupling count of
a pattern with `r` p21 nucleons, `u a` the p3 scalar and `B a` the p21 block of nucleon `a`. -/
def blockTrace {A : ℕ} (mult : ℕ → R) (u : Fin A → R) (B : Fin A → Matrix (Fin 2) (Fin 2) R)
    (k : ℕ) : R :=
  ∑ S : Finset (Fin A), mult S.card * (∏ a ∈ S, (B a ^ k).trace) * ∏ a ∈ Sᶜ, u a ^ k

/-- The block trace depends on each p21 block only through its spectral coordinates `(tr, det)`. -/
theorem blockTrace_eq_chebP {A : ℕ} (mult : ℕ → R) (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (k : ℕ) :
    blockTrace mult u B k =
      ∑ S : Finset (Fin A), mult S.card * (∏ a ∈ S, chebP (B a).trace (B a).det k) *
        ∏ a ∈ Sᶜ, u a ^ k := by
  simp only [blockTrace, trace_pow_eq_chebP]

/-- Relabelling the nucleons does not change the block trace (the coupling count depends only on how
many nucleons are p21). So the block traces are symmetric functions of the nucleon spectral coordinates:
the spectral data of a nucleus lives on the quotient by the symmetric group, coordinatised by the
elementary symmetric functions of the `(u_a, tr B_a, det B_a)`. -/
theorem blockTrace_perm {A : ℕ} (mult : ℕ → R) (u : Fin A → R)
    (B : Fin A → Matrix (Fin 2) (Fin 2) R) (σ : Equiv.Perm (Fin A)) (k : ℕ) :
    blockTrace mult (u ∘ σ) (B ∘ σ) k = blockTrace mult u B k := by
  unfold blockTrace
  refine Fintype.sum_equiv (Equiv.finsetCongr σ) _ _ (fun S => ?_)
  simp only [Equiv.finsetCongr_apply, Finset.card_map, Function.comp_apply]
  have hc : (Finset.map σ.toEmbedding S)ᶜ = Finset.map σ.toEmbedding Sᶜ := by
    ext a
    simp only [Finset.mem_compl, Finset.mem_map_equiv]
  rw [Finset.prod_map, hc, Finset.prod_map]
  simp

/-- One U_q(sl₂) coupling step on twice-spins: from the distribution `f` over twice-spins `J₀`, tensor
with twice-spin `s`; `J` is reached from `J₀` iff `|J₀ − s| ≤ J ≤ J₀ + s` with `J ≡ J₀ + s (mod 2)`. -/
def coupleStep (s : ℕ) (f : ℕ → ℕ) (J : ℕ) : ℕ :=
  ∑ J₀ ∈ Finset.range (J + s + 1),
    if (J₀ + s ≥ J ∧ J + s ≥ J₀ ∧ J₀ + J ≥ s ∧ (J₀ + s + J) % 2 = 0) then f J₀ else 0

/-- Coupling count: multiplicity of twice-spin `J` in the tensor product of the given twice-spins. -/
def couple : List ℕ → ℕ → ℕ
  | [] => fun J => if J = 0 then 1 else 0
  | s :: l => coupleStep s (couple l)

/-- `M(J, r)` for `A` nucleons: `r` of type p21 (twice-spin 1), `A − r` of type p3 (twice-spin 3). -/
def M (A r J : ℕ) : ℤ := couple (List.replicate r 1 ++ List.replicate (A - r) 3) J

/-- A = 2 (λ = (6), (5,1), (4,2), (3,3), twice-spin 6, 4, 2, 0): `−T₆ + T₄ − T₂ + T₀ = 0`,
the value of the SU(2) character at the element of order 4. -/
theorem linear_relation_A2 : ∀ r ∈ Finset.range 3, -M 2 r 6 + M 2 r 4 - M 2 r 2 + M 2 r 0 = 0 := by
  decide

/-- A = 3 (twice-spin 9, 7, 5, 3, 1): `5T₉ − 4T₇ + 3T₅ − 2T₃ + T₁ = 0` (first derivative of the
character at the element of order 4). -/
theorem linear_relation_A3 :
    ∀ r ∈ Finset.range 4, 5 * M 3 r 9 - 4 * M 3 r 7 + 3 * M 3 r 5 - 2 * M 3 r 3 + M 3 r 1 = 0 := by
  decide

/-- A = 4 (twice-spin 12, 10, …, 0): the two relations (value and second derivative at order 4). -/
theorem linear_relation_A4 :
    (∀ r ∈ Finset.range 5,
      M 4 r 12 - M 4 r 10 + M 4 r 8 - M 4 r 6 + M 4 r 4 - M 4 r 2 + M 4 r 0 = 0) ∧
    (∀ r ∈ Finset.range 5,
      -42 * M 4 r 12 + 30 * M 4 r 10 - 20 * M 4 r 8 + 12 * M 4 r 6 - 6 * M 4 r 4 + 2 * M 4 r 2 = 0) := by
  decide

/-- A = 5 (twice-spin 15, 13, …, 1): the two relations (first and third derivative at order 4). -/
theorem linear_relation_A5 :
    (∀ r ∈ Finset.range 6,
      -8 * M 5 r 15 + 7 * M 5 r 13 - 6 * M 5 r 11 + 5 * M 5 r 9 - 4 * M 5 r 7 + 3 * M 5 r 5
        - 2 * M 5 r 3 + M 5 r 1 = 0) ∧
    (∀ r ∈ Finset.range 6,
      504 * M 5 r 15 - 336 * M 5 r 13 + 210 * M 5 r 11 - 120 * M 5 r 9 + 60 * M 5 r 7
        - 24 * M 5 r 5 + 6 * M 5 r 3 = 0) := by
  decide +kernel

/-! ### Why the relations hold: every nucleon character is divisible by `χ_{1/2}`

With `X = χ_{1/2}`, the SU(2) character of twice-spin `n` is the Chebyshev polynomial `U n`
(`U 0 = 1, U 1 = X, U (n+2) = X U (n+1) − U n`), and Clebsch–Gordan reads `U 1 · U (n+1) = U (n+2) + U n`.
Both nucleon types have odd twice-spin (p21: 1, p3: 3), and `X` divides `U 1` and `U 3`. So the
character `∏_a U s_a` of any `A`-nucleon pattern is divisible by `X^A`, and every derivative of order
`< A` vanishes at `X = 0` (the SU(2) element of order 4). The linear relations above are these
vanishing jets, read in the basis of the `U J`. The step "multiplicities `M` = coefficients of
`∏ U s_a` in the `U J` basis" is checked by `decide` above for `A ≤ 5` and numerically to `A = 10`
(`spectral_variety.py`, V2); its general Lean proof is open. -/

open Polynomial in
/-- SU(2) character of twice-spin `n` as a polynomial in `X = χ_{1/2}`. -/
noncomputable def U : ℕ → ℤ[X]
  | 0 => 1
  | 1 => X
  | (n + 2) => X * U (n + 1) - U n

open Polynomial in
/-- Clebsch–Gordan with the spin-1/2 character. -/
theorem U_one_mul (n : ℕ) : U 1 * U (n + 1) = U (n + 2) + U n := by
  simp only [U]; ring

open Polynomial in
theorem U_three : U 3 = X * (X ^ 2 - 2) := by
  simp only [U]; ring

open Polynomial in
/-- Both nucleon characters (twice-spin 1 and 3) are divisible by `χ_{1/2}`. -/
theorem X_dvd_U_nucleon (s : ℕ) (hs : s = 1 ∨ s = 3) : (X : ℤ[X]) ∣ U s := by
  rcases hs with rfl | rfl
  · exact ⟨1, by simp [U]⟩
  · rw [U_three]; exact dvd_mul_right _ _

open Polynomial in
/-- The character of an `A`-nucleon pattern is divisible by `χ_{1/2}^A`. -/
theorem X_pow_dvd_nucleon_character (l : List ℕ) (hl : ∀ s ∈ l, s = 1 ∨ s = 3) :
    (X : ℤ[X]) ^ l.length ∣ (l.map U).prod := by
  induction l with
  | nil => simp
  | cons s l ih =>
      rw [List.map_cons, List.prod_cons, List.length_cons, pow_succ']
      exact mul_dvd_mul (X_dvd_U_nucleon s (hl s (by simp))) (ih fun t ht => hl t (by simp [ht]))

open Polynomial in
/-- Hence every derivative of order `< A` of an `A`-nucleon character vanishes at the element of
order 4 (`χ_{1/2} = 0`). -/
theorem nucleon_character_jet_vanishes (l : List ℕ) (hl : ∀ s ∈ l, s = 1 ∨ s = 3) (i : ℕ)
    (hi : i < l.length) : (derivative^[i] (l.map U).prod).eval 0 = 0 := by
  have h := X_pow_dvd_nucleon_character l hl
  rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative, zero_add]
  rw [X_pow_dvd_iff] at h
  rw [h i hi, smul_zero]

end QOU.Nuclear.NucleonSpectralVariety
