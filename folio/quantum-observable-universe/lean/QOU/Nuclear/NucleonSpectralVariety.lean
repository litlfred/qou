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
* `charB_coup`, `trace_jet_relation`: for every `A`, the character of a nucleon pattern expands in
  irreducible characters with the Clebsch–Gordan multiplicities `coup`, and any block traces of the form
  `T J = Σ_r coup(pattern A r) J · E r` satisfy `Σ_J T J · χ_J^{(i)}(0) = 0` for all `i < A`.
  `coup_eq_M_le_three` identifies `coup` with the path counts `M` for `A ≤ 3` (by `decide`).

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
vanishing jets, read in the basis of the `U J`. Section `CharacterExpansion` below proves this for
every `A`: `charB_coup` expands the character of a nucleon pattern with the Clebsch–Gordan
multiplicities `coup`, and `trace_jet_relation` gives the relations among the block traces. -/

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

section CharacterExpansion
open Polynomial

/-- Character of a multiplicity vector supported below `B`. -/
noncomputable def charB (B : ℕ) (f : ℕ → ℤ) : ℤ[X] := ∑ J ∈ Finset.range B, f J • U J

/-- Tensoring with spin 1/2 (twice-spin 1): `J ↦ J ± 1`. -/
def step1 (f : ℕ → ℤ) (J : ℕ) : ℤ := (if 1 ≤ J then f (J - 1) else 0) + f (J + 1)

theorem charB_step1 (B : ℕ) (f : ℕ → ℤ) (hf : ∀ J, B ≤ J → f J = 0) :
    charB (B + 1) (step1 f) = U 1 * charB B f := by
  unfold charB step1
  simp only [add_smul, Finset.sum_add_distrib, Finset.mul_sum]
  -- first sum: shift
  have h1 : ∑ J ∈ Finset.range (B + 1), (if 1 ≤ J then f (J - 1) else 0) • U J
      = ∑ J ∈ Finset.range B, f J • U (J + 1) := by
    rw [Finset.sum_range_succ']
    simp
  -- second sum
  have h2 : ∑ J ∈ Finset.range (B + 1), f (J + 1) • U J
      = ∑ J ∈ Finset.range B, (if 1 ≤ J then f J • U (J - 1) else 0) := by
    rw [Finset.sum_range_succ, hf (B + 1) (by omega), zero_smul, add_zero]
    cases B with
    | zero => simp
    | succ B =>
      rw [Finset.sum_range_succ' (fun J => if 1 ≤ J then f J • U (J - 1) else 0)]
      simp only [le_add_iff_nonneg_left, zero_le, if_true, Nat.add_sub_cancel, nonpos_iff_eq_zero,
        one_ne_zero, if_false, add_zero]
      rw [Finset.sum_range_succ, hf (B + 1) le_rfl, zero_smul, add_zero]
  rw [h1, h2, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun J _ => ?_)
  rcases J with _ | J
  · simp [U, mul_comm]
  · simp only [Nat.add_sub_cancel, le_add_iff_nonneg_left, zero_le, if_true]
    rw [mul_smul_comm, U_one_mul, smul_add]

theorem step1_support (B : ℕ) (f : ℕ → ℤ) (hf : ∀ J, B ≤ J → f J = 0) :
    ∀ J, B + 1 ≤ J → step1 f J = 0 := by
  intro J hJ
  unfold step1
  rw [hf (J + 1) (by omega), if_pos (by omega), hf (J - 1) (by omega)]; simp

theorem charB_extend (B : ℕ) (g : ℕ → ℤ) (hg : ∀ J, B ≤ J → g J = 0) :
    ∀ k, charB (B + k) g = charB B g
  | 0 => rfl
  | (k + 1) => by
      unfold charB at *
      rw [← add_assoc, Finset.sum_range_succ, hg (B + k) (by omega), zero_smul, add_zero]
      exact charB_extend B g hg k

/-- Tensoring with spin 3/2 (twice-spin 3): `U 3 = U 1 ^ 3 − 2 U 1`. -/
def step3 (f : ℕ → ℤ) (J : ℕ) : ℤ := step1 (step1 (step1 f)) J - 2 * step1 f J

theorem U_three_cube : U 3 = U 1 * (U 1 * U 1) - 2 * U 1 := by
  simp only [U]; ring

theorem charB_sub (B : ℕ) (f g : ℕ → ℤ) : charB B (fun J => f J - g J) = charB B f - charB B g := by
  unfold charB; rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl (fun J _ => sub_smul _ _ _)

theorem charB_two_mul (B : ℕ) (f : ℕ → ℤ) : charB B (fun J => 2 * f J) = 2 * charB B f := by
  unfold charB; rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun J _ => ?_)
  rw [zsmul_eq_mul, zsmul_eq_mul]; push_cast; ring

theorem charB_step3 (B : ℕ) (f : ℕ → ℤ) (hf : ∀ J, B ≤ J → f J = 0) :
    charB (B + 3) (step3 f) = U 3 * charB B f := by
  have h1 := step1_support B f hf
  have h2 : ∀ J, B + 2 ≤ J → step1 (step1 f) J = 0 := step1_support (B + 1) _ h1
  unfold step3
  rw [charB_sub, charB_two_mul, show B + 3 = (B + 2) + 1 from rfl, charB_step1 (B + 2) _ h2,
    show B + 2 = (B + 1) + 1 from rfl, charB_step1 (B + 1) _ h1, charB_step1 B f hf,
    show B + 1 + 1 + 1 = (B + 1) + 2 from rfl, charB_extend (B + 1) _ h1 2, charB_step1 B f hf,
    U_three_cube]
  ring

/-- Multiplicities of the U_q(sl₂) spins in a tensor product of nucleon spins (twice-spin 1 or 3),
computed by Clebsch–Gordan. -/
def coup : List ℕ → ℕ → ℤ
  | [] => fun J => if J = 0 then 1 else 0
  | s :: l => if s = 1 then step1 (coup l) else step3 (coup l)

theorem coup_support : ∀ (l : List ℕ) (J : ℕ), 3 * l.length + 1 ≤ J → coup l J = 0
  | [], J, hJ => by simp [coup]; omega
  | s :: l, J, hJ => by
      have ih := coup_support l
      simp only [List.length_cons] at hJ
      unfold coup
      split_ifs
      · exact step1_support (3 * l.length + 1) _ ih J (by omega)
      · unfold step3
        have a := step1_support _ _ ih
        have b := step1_support _ _ a
        have c := step1_support _ _ b
        rw [c J (by omega), a J (by omega)]; simp

/-- The character of a nucleon pattern, expanded in irreducible characters, has the Clebsch–Gordan
multiplicities `coup l` as coefficients. -/
theorem charB_coup : ∀ l : List ℕ, (∀ s ∈ l, s = 1 ∨ s = 3) →
    charB (3 * l.length + 1) (coup l) = (l.map U).prod
  | [], _ => by simp [charB, coup, U]
  | s :: l, hl => by
      have ih := charB_coup l (fun t ht => hl t (by simp [ht]))
      have hs := hl s (by simp)
      simp only [List.length_cons, List.map_cons, List.prod_cons]
      unfold coup
      rcases hs with rfl | rfl
      · rw [if_pos rfl, show 3 * (l.length + 1) + 1 = (3 * l.length + 1 + 1) + 2 by ring,
          charB_extend _ _ (step1_support _ _ (coup_support l)) 2,
          charB_step1 _ _ (coup_support l), ih]
      · rw [if_neg (by norm_num), show 3 * (l.length + 1) + 1 = (3 * l.length + 1) + 3 by ring,
          charB_step3 _ _ (coup_support l), ih]

/-- The jet weight of the spin-`J/2` character at the element of order 4. -/
noncomputable def jetWeight (i J : ℕ) : ℤ := (derivative^[i] (U J)).eval 0

theorem jet_relation (l : List ℕ) (hl : ∀ s ∈ l, s = 1 ∨ s = 3) (i : ℕ) (hi : i < l.length) :
    ∑ J ∈ Finset.range (3 * l.length + 1), coup l J * jetWeight i J = 0 := by
  have hc := congrArg (fun p => (derivative^[i] p).eval 0) (charB_coup l hl)
  simp only [charB, iterate_derivative_sum, eval_finset_sum, iterate_derivative_smul, eval_smul,
    smul_eq_mul] at hc
  rw [show ∑ J ∈ Finset.range (3 * l.length + 1), coup l J * jetWeight i J
      = ∑ J ∈ Finset.range (3 * l.length + 1), coup l J * (derivative^[i] (U J)).eval 0 from rfl, hc]
  have h := X_pow_dvd_nucleon_character l hl
  rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative, zero_add]
  rw [X_pow_dvd_iff] at h
  rw [h i hi, smul_zero]

/-- The nucleon pattern with `r` p21 nucleons (twice-spin 1) and `A − r` p3 nucleons (twice-spin 3). -/
def pattern (A r : ℕ) : List ℕ := List.replicate r 1 ++ List.replicate (A - r) 3

/-- **Linear relations among the two-row block traces, every `A`.** If the trace on spin `J/2` is
`T J = Σ_{r ≤ A} coup (pattern A r) J · E r` for any values `E r` in a commutative ring (the
symmetric nucleon sums), then `Σ_J T J · jetWeight i J = 0` for every `i < A`. -/
theorem trace_jet_relation {R : Type*} [CommRing R] (A : ℕ) (E : ℕ → R) (i : ℕ) (hi : i < A) :
    ∑ J ∈ Finset.range (3 * A + 1),
      (∑ r ∈ Finset.range (A + 1), (coup (pattern A r) J : R) * E r) * (jetWeight i J : R) = 0 := by
  simp only [Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero (fun r hr => ?_)
  have hr' : r ≤ A := Nat.lt_succ_iff.mp (Finset.mem_range.mp hr)
  have hlen : (pattern A r).length = A := by simp [pattern]; omega
  have hpat : ∀ s ∈ pattern A r, s = 1 ∨ s = 3 := by
    intro s hs
    simp only [pattern, List.mem_append, List.mem_replicate] at hs
    rcases hs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp
  have h := jet_relation (pattern A r) hpat i (by omega)
  rw [hlen] at h
  have h' := congrArg (Int.cast : ℤ → R) h
  push_cast at h'
  calc ∑ J ∈ Finset.range (3 * A + 1), (coup (pattern A r) J : R) * E r * (jetWeight i J : R)
      = E r * ∑ J ∈ Finset.range (3 * A + 1), (coup (pattern A r) J : R) * (jetWeight i J : R) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl (fun J _ => by ring)
    _ = 0 := by rw [h', mul_zero]

/-- The Clebsch–Gordan multiplicities agree with the path-count multiplicities `M` used above
(checked for `A ≤ 3`, every pattern and every spin). -/
theorem coup_eq_M_le_three :
    ∀ A ∈ Finset.range 4, ∀ r ∈ Finset.range (A + 1), ∀ J ∈ Finset.range (3 * A + 1),
      coup (pattern A r) J = M A r J := by
  decide +kernel

/-- Tensoring with spin 1/2: the triangle-rule count `coupleStep 1` is the shift operator `step1`. -/
theorem coupleStep_one (f : ℕ → ℕ) (J : ℕ) :
    (coupleStep 1 f J : ℤ) = step1 (fun J => (f J : ℤ)) J := by
  unfold coupleStep step1
  rw [← Finset.sum_filter]
  rcases J with _ | n
  · have h : (Finset.range (0 + 1 + 1)).filter
        (fun J₀ => J₀ + 1 ≥ 0 ∧ 0 + 1 ≥ J₀ ∧ J₀ + 0 ≥ 1 ∧ (J₀ + 1 + 0) % 2 = 0) = {1} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]; omega
    rw [h]; simp
  · have h : (Finset.range (n + 1 + 1 + 1)).filter
        (fun J₀ => J₀ + 1 ≥ n + 1 ∧ n + 1 + 1 ≥ J₀ ∧ J₀ + (n + 1) ≥ 1 ∧ (J₀ + 1 + (n + 1)) % 2 = 0)
        = {n, n + 2} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton]; omega
    rw [h, Finset.sum_pair (by omega)]; simp

/-- Tensoring with spin 3/2: the triangle-rule count `coupleStep 3` is `step3 = step1³ − 2 step1`. -/
theorem coupleStep_three (f : ℕ → ℕ) (J : ℕ) :
    (coupleStep 3 f J : ℤ) = step3 (fun J => (f J : ℤ)) J := by
  unfold coupleStep step3 step1
  rw [← Finset.sum_filter]
  rcases J with _ | _ | _ | n
  · have h : (Finset.range (0 + 3 + 1)).filter
        (fun J₀ => J₀ + 3 ≥ 0 ∧ 0 + 3 ≥ J₀ ∧ J₀ + 0 ≥ 3 ∧ (J₀ + 3 + 0) % 2 = 0) = {3} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_singleton]; omega
    rw [h]; simp; ring
  · have h : (Finset.range (0 + 1 + 3 + 1)).filter
        (fun J₀ => J₀ + 3 ≥ 0 + 1 ∧ 0 + 1 + 3 ≥ J₀ ∧ J₀ + (0 + 1) ≥ 3 ∧ (J₀ + 3 + (0 + 1)) % 2 = 0)
        = {2, 4} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton]; omega
    rw [h, Finset.sum_pair (by omega)]; simp; ring
  · have h : (Finset.range (0 + 1 + 1 + 3 + 1)).filter
        (fun J₀ => J₀ + 3 ≥ 0 + 1 + 1 ∧ 0 + 1 + 1 + 3 ≥ J₀ ∧ J₀ + (0 + 1 + 1) ≥ 3 ∧
          (J₀ + 3 + (0 + 1 + 1)) % 2 = 0) = {1, 3, 5} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton]; omega
    rw [h, Finset.sum_insert (by decide), Finset.sum_pair (by omega)]; simp; ring
  · have h : (Finset.range (n + 1 + 1 + 1 + 3 + 1)).filter
        (fun J₀ => J₀ + 3 ≥ n + 1 + 1 + 1 ∧ n + 1 + 1 + 1 + 3 ≥ J₀ ∧ J₀ + (n + 1 + 1 + 1) ≥ 3 ∧
          (J₀ + 3 + (n + 1 + 1 + 1)) % 2 = 0) = {n, n + 2, n + 4, n + 6} := by
      ext J₀; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_insert,
        Finset.mem_singleton]; omega
    rw [h, Finset.sum_insert (by simp), Finset.sum_insert (by simp), Finset.sum_pair (by omega)]
    simp only [show n + 1 + 1 + 1 = n + 3 from rfl]
    simp [show ∀ m : ℕ, m + 3 - 1 = m + 2 from fun m => rfl, show ∀ m : ℕ, m + 2 - 1 = m + 1 from fun m => rfl]
    ring_nf

/-- **Clebsch–Gordan = triangle-rule path counts, every pattern.** For every list of nucleon
twice-spins (each 1 or 3), the Clebsch–Gordan multiplicities `coup` equal the path counts `couple`. -/
theorem coup_eq_couple : ∀ l : List ℕ, (∀ s ∈ l, s = 1 ∨ s = 3) → ∀ J, coup l J = couple l J
  | [], _, J => by by_cases h : J = 0 <;> simp [coup, couple, h]
  | s :: l, hl, J => by
      have ih : coup l = fun J => (couple l J : ℤ) :=
        funext (coup_eq_couple l (fun t ht => hl t (by simp [ht])))
      rcases hl s (by simp) with rfl | rfl
      · simp only [coup, couple, if_pos rfl, ih]; exact (coupleStep_one _ J).symm
      · simp only [coup, couple, if_neg (show (3 : ℕ) ≠ 1 by norm_num), ih]
        exact (coupleStep_three _ J).symm

/-- **The Clebsch–Gordan multiplicities equal the path-count multiplicities `M`, every `A`.** -/
theorem coup_eq_M (A r J : ℕ) : coup (pattern A r) J = M A r J := by
  have hpat : ∀ s ∈ pattern A r, s = 1 ∨ s = 3 := by
    intro s hs
    simp only [pattern, List.mem_append, List.mem_replicate] at hs
    rcases hs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp
  rw [coup_eq_couple _ hpat]; rfl

/-- Triangle indicator: twice-spin `J` occurs (once) in `m/2 ⊗ n/2`. -/
def triF (m n : ℕ) (J : ℕ) : ℤ :=
  if J ≤ m + n ∧ m ≤ n + J ∧ n ≤ m + J ∧ (m + n + J) % 2 = 0 then 1 else 0

theorem triF_support (m n : ℕ) : ∀ J, m + n + 1 ≤ J → triF m n J = 0 := by
  intro J hJ; unfold triF; rw [if_neg]; omega

theorem triF_step (m n J : ℕ) : step1 (triF (m + 1) n) J - triF m n J = triF (m + 2) n J := by
  unfold step1 triF
  split_ifs <;> omega

theorem triF_one (n J : ℕ) : step1 (triF 0 n) J = triF 1 n J := by
  unfold step1 triF
  split_ifs <;> omega

theorem charB_triF_zero (n : ℕ) : charB (0 + n + 1) (triF 0 n) = U n := by
  unfold charB
  rw [Finset.sum_eq_single n]
  · simp only [triF]; rw [if_pos (by omega)]; simp
  · intro J _ hJ; simp [triF]; omega
  · intro h; simp at h

/-- **Clebsch–Gordan rule for characters.** `U m · U n = Σ_J [triangle(m, n, J)] U J`, over `ℤ[X]`:
`m/2 ⊗ n/2 = ⊕ J/2` for `|m − n| ≤ J ≤ m + n`, `J ≡ m + n (mod 2)`. -/
theorem U_mul_U : ∀ m n : ℕ, U m * U n = charB (m + n + 1) (triF m n)
  | 0, n => by rw [charB_triF_zero]; simp [U]
  | 1, n => by
      have h := charB_step1 (0 + n + 1) (triF 0 n) (triF_support 0 n)
      rw [charB_triF_zero] at h
      rw [show 1 + n + 1 = 0 + n + 1 + 1 by ring, ← h]
      unfold charB; exact Finset.sum_congr rfl (fun J _ => by rw [triF_one])
  | m + 2, n => by
      have h1 := U_mul_U (m + 1) n
      have h0 := U_mul_U m n
      have hs := charB_step1 (m + 1 + n + 1) (triF (m + 1) n) (triF_support (m + 1) n)
      have hU : U (m + 2) = U 1 * U (m + 1) - U m := by rw [U_one_mul]; ring
      rw [hU, sub_mul, mul_assoc, h1, ← hs, h0,
        show m + 2 + n + 1 = m + 1 + n + 1 + 1 by ring,
        show m + 1 + n + 1 + 1 = (m + n + 1) + 2 by ring,
        ← charB_extend (m + n + 1) (triF m n) (triF_support m n) 2, ← charB_sub,
        show m + n + 1 + 2 = m + 1 + n + 1 + 1 by ring]
      unfold charB; exact Finset.sum_congr rfl (fun J _ => by simp only [triF_step])

/-- Fusion multiplicities of two character expansions. -/
def fuse (B C : ℕ) (f g : ℕ → ℤ) (J : ℕ) : ℤ :=
  ∑ j₁ ∈ Finset.range B, ∑ j₂ ∈ Finset.range C, f j₁ * g j₂ * triF j₁ j₂ J

/-- **Cluster fusion, character level.** The product of two character expansions is the character
expansion with the Clebsch–Gordan fusion multiplicities: the identity behind `cluster_fusion.py`, where a
bonded cluster's spin characters are fused with the spectator nucleons' characters. -/
theorem charB_mul_charB (B C : ℕ) (f g : ℕ → ℤ) :
    charB B f * charB C g = charB (B + C) (fuse B C f g) := by
  have key : ∀ j₁ ∈ Finset.range B, ∀ j₂ ∈ Finset.range C,
      (f j₁ • U j₁) * (g j₂ • U j₂) = charB (B + C) (fun J => f j₁ * g j₂ * triF j₁ j₂ J) := by
    intro j₁ h₁ j₂ h₂
    rw [Finset.mem_range] at h₁ h₂
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show j₁ + j₂ + 1 ≤ B + C by omega)
    rw [smul_mul_smul_comm, U_mul_U, hk, ← charB_extend _ _ (triF_support j₁ j₂) k]
    unfold charB; rw [Finset.smul_sum]
    exact Finset.sum_congr rfl (fun J _ => by rw [smul_smul])
  unfold charB fuse
  rw [Finset.sum_mul_sum]
  rw [Finset.sum_congr rfl (fun j₁ h₁ => Finset.sum_congr rfl (fun j₂ h₂ => key j₁ h₁ j₂ h₂))]
  unfold charB
  simp only [Finset.sum_smul]
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl (fun j₁ _ => ?_)
  conv_rhs => rw [Finset.sum_comm]

/-- Evaluating the character expansion at any point `x` of a commutative ring: at `x = q + q⁻¹`,
`(U J).eval₂ x = [J+1]_q` is the quantum dimension, so the quantum dimension of a nucleon pattern is the
product of the nucleon quantum dimensions, and the Markov trace of a free nucleus (convention D weights
`[J+1]/[2]^{3A}`) is the product of the nucleon Markov traces (`cluster_fusion.py`, F2). -/
theorem charB_coup_eval {R : Type*} [CommRing R] (x : R) (l : List ℕ) (hl : ∀ s ∈ l, s = 1 ∨ s = 3) :
    ∑ J ∈ Finset.range (3 * l.length + 1), (coup l J : R) * (U J).eval₂ (Int.castRingHom R) x =
      (l.map (fun s => (U s).eval₂ (Int.castRingHom R) x)).prod := by
  have h := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) x) (charB_coup l hl)
  simp only [charB, map_sum, zsmul_eq_mul, map_mul, map_intCast, map_list_prod, List.map_map,
    coe_eval₂RingHom] at h
  exact h

end CharacterExpansion

end QOU.Nuclear.NucleonSpectralVariety
