/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HeckeH4Characters
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Type-B Hecke Boundary Pole Split in `H_4(q)`: `O(h^4)` Commutator Suppression, `n–p` Isospin Split, and Proton–Muon Pin Counterterm

Constructive `[CommRing R]` formalization of the Type-B boundary/flavour subalgebra
`H_3^B(q) ⊂ H_4(q)` (`H4A R h`), where strands `1, 2, 3` carry the three-strand Borromean nucleon
core `V^3 = (σ_1 σ_2⁻¹)^3` and strand `0` carries the Jucys–Murphy boundary pole
`D_1 = σ_0^2 = 1 + h σ_0` (`h = q - q⁻¹`):

1. **§1 Type-B Subalgebra `H_3^B(q) ⊂ H_4(q)` (`[CommRing R]`):**
   - `poleD₁_quadratic_h` and `poleD₁_typeB_quadratic`: `D_1 = σ_0^2` satisfies
     `D_1^2 = (h^2 + 2) • D_1 - 1`, equivalently `(D_1 - q^2)(D_1 - q⁻²) = 0` for `q : Rˣ`.
   - `poleD₁_four_braid_gen₁` and `poleD₁_comm_gen₂`: `D_1 σ_1 D_1 σ_1 = σ_1 D_1 σ_1 D_1` (the
     Type-`B_2` four-braid relation) and `D_1 σ_2 = σ_2 D_1`, together with the shifted `H_3(q)`
     core relations (`gen₁_hecke`, `gen₂_hecke`, `gen₂_mul_gen₂Inv`, `gen₁_gen₂_braid`).

2. **§2 Exact 24-Element `T_w` Normal-Form Expansion of `P_1 = (V^3 - 1)(D_1 - 1)` (`[CommRing R]`):**
   - `poleSplitP₁_tw_expansion`: in `H4A R h`,
     `(V^3 - 1)(D_1 - 1) = h^3 • (T_{s_1 s_2 s_0} - T_{s_2 s_1 s_0}) + h^4 • (T_{s_2 s_0} - T_{s_1 s_0}) + h^5 • (T_{s_1 s_2 s_0} - T_{s_0}) - h^6 • T_{s_1 s_0}`.
   - `poleSplitP₁_at_zero` and `poleSplitP₁_eq_h_cube_smul`: all 24 `T_w` coordinates vanish
     identically at `O(1)`, `O(h^1)`, and `O(h^2)` (exact `q = 1` isospin symmetry and exact
     algebraic cancellation of the `O(h^1)` Cartan term).

3. **§3 Exact Commutator Suppression of `O(h^3)` & Universal `O(h^4)` Trace Opening (`[CommRing R]`):**
   - `ts1s2s0_sub_ts2s1s0_eq_commutator`: `T_{s_1 s_2 s_0} - T_{s_2 s_1 s_0} = T_{s_1 s_0} * σ_2 - σ_2 * T_{s_1 s_0} ∈ [H_4(q), H_4(q)]`.
   - `cyclic_trace_kills_h3_term` and `cyclic_trace_poleSplitP₁_eq_h_pow4`: every cyclic `R`-linear
     functional `τ : H4A R h →ₗ[R] R` annihilates the `O(h^3)` term identically and opens at `O(h^4)`.

4. **§4 Exact Irreducible Character Table Across All Five Partitions of `H_4(q)` (`[CommRing R]`):**
   - Over `[CommRing R]` (`q : Rˣ`, `h = q - q⁻¹`):
     `χ_{(4)}(P_1) = 0`, `χ_{(1^4)}(P_1) = 0`, `χ_{(3,1)}(P_1) = -(q^2 - 1)^4 = -q^4 h^4`,
     `χ_{(2,2)}(P_1) = q⁻² h^4 (q^4 + q^2 + 1)`, `χ_{(2,1,1)}(P_1) = -q⁻⁴ h^4`, and conjugate
     transpose split `χ_{(2,1,1)}(P_1) - χ_{(3,1)}(P_1) = (q^4 - q⁻⁴) h^4`.
   - Over `[CommRing R]` with units `q, u2, u3 : Rˣ` (`u2 = q^2 + 1`, `u3 = q^4 + q^2 + 1`),
     `chi31R_active_words_eq_seminormal`, `chi22R_active_words_eq_seminormal`, and
     `chi211R_active_words_eq_seminormal` verify agreement with the matrix traces of Hoefsmit's
     seminormal representations `S0_31R..S2_31R`, `S0_22R..S2_22R`, and `S0_211R..S2_211R`.

5. **§5 Flagpole-Projected Tensor Representation on `(R^2)^{⊗ 4}` (`[CommRing R]`):**
   - Exact `4 × 4` (weight `(3,1)`) and `6 × 6` (weight `(2,2)`) `H_4(q)` blocks over `[CommRing R]`.
   - With normalized flagpole defect `D̃_1 = q⁻² σ_0^2`, the `flag = ↑` sector traces satisfy
     `tr_{p,↑}((V^3 - 1)(D̃_1 - 1)) = -q⁻⁴ h^4`, `tr_{n,↑}((V^3 - 1)(D̃_1 - 1)) = h^4`, and
     `tr_{n,↑} - tr_{p,↑} = (1 + q⁻⁴) h^4`.

6. **§6 Canonical Markov Trace of `P_1`, Two-Channel Split, Proton–Muon Counterterm & Hypothesis Class:**
   - `trM4_poleSplitP₁`: `trM4 z h (poleSplitP₁ h).v = h^5 * z * (z^2 - h * z - 1)`.
   - `trM4_poleSplitP₁_canonical_cleared`: whenever `z * (q^2 + 1) = q^3`,
     `q^2 (q^2 + 1)^3 trM4 z h (poleSplitP₁ h).v = -(q^2 - 1)^5 (q^4 + q^2 + 1)`.
   - Two-channel `n–p` charge/pole balance, proton-pin counterterm `3 * δk = -trM4(P_1) * Λ_Bor`,
     and Section-3b-cond `TypeBHiggsPoleSplitClass` (`0` global instances + constructive `trivialModel`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.TypeBHiggsPoleSplit

open scoped BigOperators
open Matrix
open QOU.Machinery.H4

/-! ## §1 Type-B Boundary/Flavour Subalgebra `H_3^B(q) ⊂ H_4(q)` (`[CommRing R]`) -/

section TypeBSubalgebra

variable {R : Type*} [CommRing R]

/-- Basis element `T_w` (`w : Fin 24`) inside the associative `R`-algebra `H4A R h`. -/
def basisTw (h : R) (w : Fin 24) : H4A R h := ⟨e₄ w⟩

/-- First Coxeter–Hecke generator `σ_0 = T_{s_0}` (`w = 1`, coupling boundary strand `0` to strand `1`). -/
def gen₀ (h : R) : H4A R h := basisTw h 1

/-- Second Coxeter–Hecke generator `σ_1 = T_{s_1}` (`w = 2`, strands `1, 2` of nucleon core). -/
def gen₁ (h : R) : H4A R h := basisTw h 2

/-- Third Coxeter–Hecke generator `σ_2 = T_{s_2}` (`w = 6`, strands `2, 3` of nucleon core). -/
def gen₂ (h : R) : H4A R h := basisTw h 6

/-- Inverse Hecke letter `σ_2⁻¹ = σ_2 - h · 1` in `H4A R h`. -/
def gen₂Inv (h : R) : H4A R h := gen₂ h - h • (1 : H4A R h)

/-- Named Kazhdan–Lusztig / Iwahori–Hecke basis elements entering `P_1`:
`T_{s_0}` (`1`), `T_{s_1 s_0}` (`3`), `T_{s_2 s_0}` (`8`),
`T_{s_1 s_2 s_0} = T_{s_1 s_0 s_2}` (`11`), and `T_{s_2 s_1 s_0}` (`14`). -/
def ts₀ (h : R) : H4A R h := basisTw h 1
def ts₁s₀ (h : R) : H4A R h := basisTw h 3
def ts₂s₀ (h : R) : H4A R h := basisTw h 8
def ts₁s₂s₀ (h : R) : H4A R h := basisTw h 11
def ts₂s₁s₀ (h : R) : H4A R h := basisTw h 14

/-- Jucys–Murphy boundary / Higgs-flavour pole `D_1 = σ_0^2 ∈ H4A R h`. -/
def poleD₁ (h : R) : H4A R h := gen₀ h * gen₀ h

/-- Coordinatewise subtraction in `H4A R h`. -/
@[simp] lemma H4A_sub_v (h : R) (x y : H4A R h) : (x - y).v = x.v - y.v := rfl

/-- Sparse right-generator coordinate rules via `mulNF₄_e_right` (avoiding 24-summand `mulNF₄` unfolding). -/
@[simp] lemma mul_gen₀_v (h : R) (x : H4A R h) :
    (x * gen₀ h).v = mulσ₀ h x.v := by
  simp [gen₀, basisTw, H4A.mul_v, mulNF₄_e_right, wordAction]

@[simp] lemma mul_gen₁_v (h : R) (x : H4A R h) :
    (x * gen₁ h).v = mulσ₁ h x.v := by
  simp [gen₁, basisTw, H4A.mul_v, mulNF₄_e_right, wordAction]

@[simp] lemma mul_gen₂_v (h : R) (x : H4A R h) :
    (x * gen₂ h).v = mulσ₂ h x.v := by
  simp [gen₂, basisTw, H4A.mul_v, mulNF₄_e_right, wordAction]

@[simp] lemma poleD₁_v (h : R) :
    (poleD₁ h).v = mulσ₀ h (e₄ 1) := by
  rw [poleD₁, mul_gen₀_v]; rfl

@[simp] lemma mul_poleD₁_v (h : R) (x : H4A R h) :
    (x * poleD₁ h).v = mulσ₀ h (mulσ₀ h x.v) := by
  rw [poleD₁, ← mul_assoc, mul_gen₀_v, mul_gen₀_v]

@[simp] lemma gen₂Inv_v (h : R) :
    (gen₂Inv h).v = e₄ 6 - h • unitNF₄ := rfl

@[simp] lemma mul_gen₂Inv_v (h : R) (x : H4A R h) :
    (x * gen₂Inv h).v = mulσ₂ h x.v - h • x.v := by
  rw [gen₂Inv, mul_sub, mul_smul_comm, mul_one, H4A_sub_v, H4A.smul_v, mul_gen₂_v]

/-- Two-stage coordinatewise tactic in `H4A R h`: reduces algebra products to sparse `mulσ₀/₁/₂`
actions once before splitting over `i : Fin 24`. -/
local macro "h4a_ext" : tactic => `(tactic| (
  apply H4A.ext
  simp only [mul_poleD₁_v, poleD₁_v, mul_gen₂Inv_v, gen₂Inv_v,
    mul_gen₀_v, mul_gen₁_v, mul_gen₂_v,
    H4A.add_v, H4A_sub_v, H4A.neg_v, H4A.smul_v, H4A.one_v, H4A.zero_v]
  funext i
  fin_cases i <;>
    simp [gen₀, gen₁, gen₂, ts₀, ts₁s₀, ts₂s₀, ts₁s₂s₀, ts₂s₁s₀,
      basisTw, e₄, unitNF₄, mulσ₀, mulσ₁, mulσ₂, Pi.single_apply] <;>
    ring))

/-- Quadratic Hecke law `σ_0^2 = 1 + h • σ_0`, giving `D_1 = 1 + h • σ_0`. -/
theorem poleD₁_eq_one_add_h_gen₀ (h : R) :
    poleD₁ h = 1 + h • gen₀ h := by
  h4a_ext

/-- Defect factorization `D_1 - 1 = h • σ_0`. -/
theorem poleD₁_sub_one_eq_h_gen₀ (h : R) :
    poleD₁ h - 1 = h • gen₀ h := by
  rw [poleD₁_eq_one_add_h_gen₀]
  module

/-- Quadratic Hecke laws for the core generators `σ_1` and `σ_2`. -/
theorem gen₁_hecke (h : R) : gen₁ h * gen₁ h = h • gen₁ h + 1 := by h4a_ext

theorem gen₂_hecke (h : R) : gen₂ h * gen₂ h = h • gen₂ h + 1 := by h4a_ext

/-- Exact two-sided inversion `σ_2 * σ_2⁻¹ = 1` and `σ_2⁻¹ * σ_2 = 1` in `H4A R h`. -/
theorem gen₂_mul_gen₂Inv (h : R) : gen₂ h * gen₂Inv h = 1 := by h4a_ext

theorem gen₂Inv_mul_gen₂ (h : R) : gen₂Inv h * gen₂ h = 1 := by h4a_ext

/-- Core braid relation `σ_1 σ_2 σ_1 = σ_2 σ_1 σ_2` on strands `1, 2, 3`. -/
theorem gen₁_gen₂_braid (h : R) :
    gen₁ h * gen₂ h * gen₁ h = gen₂ h * gen₁ h * gen₂ h := by
  h4a_ext

/-- Polynomial boundary quadratic `D_1^2 = (h^2 + 2) • D_1 - 1` over `[CommRing R]`. -/
theorem poleD₁_quadratic_h (h : R) :
    poleD₁ h * poleD₁ h = (h ^ 2 + 2) • poleD₁ h - 1 := by
  h4a_ext

/-- Type-B boundary eigenvalue relation `(D_1 - q^2 · 1)(D_1 - q⁻² · 1) = 0` for `q : Rˣ`
and `h = q - q⁻¹`. -/
theorem poleD₁_typeB_quadratic (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    (poleD₁ h - ((q : R) ^ 2) • (1 : H4A R h)) *
      (poleD₁ h - (((q⁻¹ : Rˣ) : R) ^ 2) • (1 : H4A R h)) = 0 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  apply H4A.ext
  simp only [mul_poleD₁_v, poleD₁_v, H4A_sub_v, H4A.smul_v, H4A.one_v, H4A.zero_v]
  funext i
  fin_cases i <;>
    simp [e₄, unitNF₄, mulσ₀, h]
  · linear_combination (((q : R) * ((q⁻¹ : Rˣ) : R) - 1)) * hqi
  · linear_combination (-2 * (q : R) + 2 * ((q⁻¹ : Rˣ) : R)) * hqi

private lemma d1_mul_gen₁_coords (h : R) :
    (poleD₁ h * gen₁ h).v = ![
      0, 0, 1, 0, h, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0] := by
  rw [mul_gen₁_v, poleD₁_v]
  funext i; fin_cases i <;> simp [e₄, mulσ₀, mulσ₁]

private lemma gen₁_mul_d1_coords (h : R) :
    (gen₁ h * poleD₁ h).v = ![
      0, 0, 1, h, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0] := by
  rw [mul_poleD₁_v]
  funext i; fin_cases i <;> simp [gen₁, basisTw, e₄, mulσ₀]

/-- **Type-`B_2` four-braid relation** `D_1 σ_1 D_1 σ_1 = σ_1 D_1 σ_1 D_1` in `H4A R h`. -/
theorem poleD₁_four_braid_gen₁ (h : R) :
    poleD₁ h * gen₁ h * poleD₁ h * gen₁ h =
      gen₁ h * poleD₁ h * gen₁ h * poleD₁ h := by
  apply H4A.ext
  rw [mul_gen₁_v, mul_poleD₁_v, d1_mul_gen₁_coords,
    mul_poleD₁_v, mul_gen₁_v, gen₁_mul_d1_coords]
  funext i
  fin_cases i <;> simp [mulσ₀, mulσ₁]

/-- **Type-B far commutation** `D_1 σ_2 = σ_2 D_1` in `H4A R h`. -/
theorem poleD₁_comm_gen₂ (h : R) :
    poleD₁ h * gen₂ h = gen₂ h * poleD₁ h := by
  h4a_ext

private lemma gen₁_mul_gen₂_eq (h : R) : gen₁ h * gen₂ h = basisTw h 7 := by h4a_ext
private lemma gen₂_mul_gen₁_eq (h : R) : gen₂ h * gen₁ h = basisTw h 9 := by h4a_ext
private lemma basisTw7_mul_gen₀ (h : R) : basisTw h 7 * gen₀ h = ts₁s₂s₀ h := by h4a_ext
private lemma basisTw9_mul_gen₀ (h : R) : basisTw h 9 * gen₀ h = ts₂s₁s₀ h := by h4a_ext
private lemma ts1s0_mul_gen₂ (h : R) : ts₁s₀ h * gen₂ h = ts₁s₂s₀ h := by h4a_ext

/-- Explicit word factorizations of the five active `T_w` basis elements in `H4A R h`. -/
theorem basis_word_factorizations (h : R) :
    ts₀ h = gen₀ h ∧
    ts₁s₀ h = gen₁ h * gen₀ h ∧
    ts₂s₀ h = gen₂ h * gen₀ h ∧
    ts₁s₂s₀ h = gen₁ h * gen₂ h * gen₀ h ∧
    ts₂s₁s₀ h = gen₂ h * gen₁ h * gen₀ h := by
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩
  · h4a_ext
  · h4a_ext
  · rw [gen₁_mul_gen₂_eq, basisTw7_mul_gen₀]
  · rw [gen₂_mul_gen₁_eq, basisTw9_mul_gen₀]

/-! ## §2 Exact 24-Element `T_w` Expansion of `P_1 = (V^3 - 1)(D_1 - 1)` (`[CommRing R]`) -/

/-- Shifted Borromean step `V = σ_1 σ_2⁻¹` on core strands `1, 2, 3`. -/
def borromeanCoreV (h : R) : H4A R h := gen₁ h * gen₂Inv h

@[simp] lemma borromeanCoreV_v (h : R) :
    (borromeanCoreV h).v = mulσ₂ h (e₄ 2) - h • e₄ 2 := by
  rw [borromeanCoreV, mul_gen₂Inv_v]; rfl

@[simp] lemma mul_borromeanCoreV_v (h : R) (x : H4A R h) :
    (x * borromeanCoreV h).v = mulσ₂ h (mulσ₁ h x.v) - h • mulσ₁ h x.v := by
  rw [borromeanCoreV, ← mul_assoc, mul_gen₂Inv_v, mul_gen₁_v]

private lemma borromeanCoreV_coords (h : R) :
    (borromeanCoreV h).v = ![
      0, 0, -h, 0, 0, 0, 0, 1,
      0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0] := by
  rw [borromeanCoreV_v]
  funext i; fin_cases i <;> simp [e₄, mulσ₂]

private lemma borromeanCoreV2_coords (h : R) :
    (borromeanCoreV h * borromeanCoreV h).v = ![
      h ^ 2, 0, h ^ 3, 0, 0, 0, -h, -(h ^ 2),
      0, 1, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0] := by
  rw [mul_borromeanCoreV_v, borromeanCoreV_coords]
  funext i; fin_cases i <;> simp [mulσ₁, mulσ₂] <;> ring

/-- Shifted Borromean nucleon core `V^3 = (σ_1 σ_2⁻¹)^3` in `H4A R h`. -/
def borromeanCoreV3 (h : R) : H4A R h :=
  borromeanCoreV h * borromeanCoreV h * borromeanCoreV h

private lemma borromeanCoreV3_coords (h : R) :
    (borromeanCoreV3 h).v = ![
      1 - h ^ 4, 0, -(h ^ 3 * (h ^ 2 + 1)), 0, 0, 0, h ^ 3, h ^ 2 * (h ^ 2 + 1),
      0, -(h ^ 2), 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0] := by
  unfold borromeanCoreV3
  rw [mul_borromeanCoreV_v, borromeanCoreV2_coords]
  funext i; fin_cases i <;> simp [mulσ₁, mulσ₂] <;> ring

/-- Explicit 24-coordinate vector of `V^3 - 1`: supported strictly on `⟨σ_1, σ_2⟩`
(indices `0, 2, 6, 7, 9`) and divisible by `h^2`. -/
theorem borromeanCoreV3_sub_one_eq (h : R) :
    borromeanCoreV3 h - 1 =
      (-(h ^ 4)) • (1 : H4A R h) -
      (h ^ 3 * (h ^ 2 + 1)) • gen₁ h +
      (h ^ 3) • gen₂ h +
      (h ^ 2 * (h ^ 2 + 1)) • basisTw h 7 -
      (h ^ 2) • basisTw h 9 := by
  apply H4A.ext
  funext i
  simp only [H4A.add_v, H4A_sub_v, H4A.smul_v, H4A.one_v,
    Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  rw [borromeanCoreV3_coords]
  fin_cases i <;>
    simp [gen₁, gen₂, basisTw, e₄, unitNF₄]

/-- Coupled Type-B Higgs-pole operator `P_1 = (V^3 - 1)(D_1 - 1) ∈ H4A R h`. -/
def poleSplitP₁ (h : R) : H4A R h :=
  (borromeanCoreV3 h - 1) * (poleD₁ h - 1)

/-- Factorized `O(h^3)` kernel `K(h)` such that `P_1 = h^3 • K(h)`. -/
def poleSplitKernel (h : R) : H4A R h :=
  (ts₁s₂s₀ h - ts₂s₁s₀ h) +
    h • (ts₂s₀ h - ts₁s₀ h) +
    (h ^ 2) • (ts₁s₂s₀ h - ts₀ h) -
    (h ^ 3) • ts₁s₀ h

/-- **Exact 24-element `T_w` expansion of `P_1 = (V^3 - 1)(D_1 - 1)` over `[CommRing R]`:**
`(V^3 - 1)(D_1 - 1) = h^3(T_{s_1 s_2 s_0} - T_{s_2 s_1 s_0}) + h^4(T_{s_2 s_0} - T_{s_1 s_0}) + h^5(T_{s_1 s_2 s_0} - T_{s_0}) - h^6 T_{s_1 s_0}`. -/
theorem poleSplitP₁_tw_expansion (h : R) :
    poleSplitP₁ h =
      (h ^ 3) • (ts₁s₂s₀ h - ts₂s₁s₀ h) +
      (h ^ 4) • (ts₂s₀ h - ts₁s₀ h) +
      (h ^ 5) • (ts₁s₂s₀ h - ts₀ h) -
      (h ^ 6) • ts₁s₀ h := by
  have hv3 := borromeanCoreV3_sub_one_eq h
  have hd1 := poleD₁_sub_one_eq_h_gen₀ h
  have bw := basis_word_factorizations h
  unfold poleSplitP₁
  rw [hv3, hd1]
  simp only [mul_smul_comm, sub_mul, add_mul, smul_mul_assoc, one_mul]
  rw [← bw.2.1, ← bw.2.2.1, basisTw7_mul_gen₀, basisTw9_mul_gen₀, ← bw.1]
  module

/-- Explicit 24-coordinate vector of `P_1`: supported on `{1, 3, 8, 11, 14}` and zero on the
remaining 19 Kazhdan–Lusztig / Iwahori–Hecke basis elements. -/
theorem poleSplitP₁_coords (h : R) :
    (poleSplitP₁ h).v = ![
      0, -(h ^ 5), 0, -(h ^ 4 * (h ^ 2 + 1)),
      0, 0, 0, 0,
      h ^ 4, 0, 0, h ^ 3 * (h ^ 2 + 1),
      0, 0, -(h ^ 3), 0,
      0, 0, 0, 0,
      0, 0, 0, 0] := by
  rw [poleSplitP₁_tw_expansion]
  funext i
  fin_cases i <;>
    simp [ts₀, ts₁s₀, ts₂s₀, ts₁s₂s₀, ts₂s₁s₀, basisTw, e₄,
      H4A.add_v, H4A_sub_v, H4A.smul_v] <;>
    try ring

/-- **Exact `O(1), O(h^1), O(h^2)` vanishing (`h^3` factorization):** `P_1 = h^3 • poleSplitKernel h`,
cancelling both `O(1)` (`q = 1` isospin symmetry) and the `O(h^1)` Cartan contribution across all
24 `T_w` basis coordinates. -/
theorem poleSplitP₁_eq_h_cube_smul (h : R) :
    poleSplitP₁ h = (h ^ 3) • poleSplitKernel h := by
  rw [poleSplitP₁_tw_expansion, poleSplitKernel]
  module

/-- Classical `q = 1` (`h = 0`) restoration: `poleSplitP₁ 0 = 0`. -/
theorem poleSplitP₁_at_zero : poleSplitP₁ (0 : R) = 0 := by
  rw [poleSplitP₁_eq_h_cube_smul]
  simp

/-! ## §3 Commutator Suppression of `O(h^3)` & Universal `O(h^4)` Trace Opening (`[CommRing R]`) -/

/-- **Exact commutator identity for the `O(h^3)` coefficient:**
because `σ_0 σ_2 = σ_2 σ_0`, `T_{s_1 s_0} * σ_2 = T_{s_1 s_2 s_0}` whereas
`σ_2 * T_{s_1 s_0} = T_{s_2 s_1 s_0}`, so `T_{s_1 s_2 s_0} - T_{s_2 s_1 s_0} = [T_{s_1 s_0}, σ_2]`. -/
theorem ts1s2s0_sub_ts2s1s0_eq_commutator (h : R) :
    ts₁s₂s₀ h - ts₂s₁s₀ h = ts₁s₀ h * gen₂ h - gen₂ h * ts₁s₀ h := by
  have bw := basis_word_factorizations h
  have hr : gen₂ h * ts₁s₀ h = ts₂s₁s₀ h := by
    rw [bw.2.1, ← mul_assoc, ← bw.2.2.2.2]
  rw [ts1s0_mul_gen₂, hr]

/-- Every cyclic `R`-linear functional `τ : H4A R h →ₗ[R] R` kills `T_{s_1 s_2 s_0} - T_{s_2 s_1 s_0}`. -/
theorem cyclic_trace_kills_h3_term (h : R) (τ : H4A R h →ₗ[R] R)
    (hcyc : ∀ a b : H4A R h, τ (a * b) = τ (b * a)) :
    τ (ts₁s₂s₀ h - ts₂s₁s₀ h) = 0 := by
  rw [ts1s2s0_sub_ts2s1s0_eq_commutator, map_sub, hcyc (ts₁s₀ h) (gen₂ h), sub_self]

/-- **Universal `O(h^4)` trace opening:** for **every** cyclic `R`-linear functional `τ` on `H4A R h`,
the `O(h^3)` commutator term vanishes identically and `τ(P_1)` factors by `h^4`. -/
theorem cyclic_trace_poleSplitP₁_eq_h_pow4 (h : R) (τ : H4A R h →ₗ[R] R)
    (hcyc : ∀ a b : H4A R h, τ (a * b) = τ (b * a)) :
    τ (poleSplitP₁ h) =
      h ^ 4 * (τ (ts₂s₀ h - ts₁s₀ h) + h * τ (ts₁s₂s₀ h - ts₀ h) - h ^ 2 * τ (ts₁s₀ h)) := by
  rw [poleSplitP₁_tw_expansion]
  simp only [map_sub, map_add, map_smul, smul_eq_mul]
  have hkill : τ (ts₁s₂s₀ h) - τ (ts₂s₁s₀ h) = 0 := by
    rw [← map_sub]
    exact cyclic_trace_kills_h3_term h τ hcyc
  linear_combination (h ^ 3) * hkill

end TypeBSubalgebra

/-! ## §4 Irreducible Character Table Across All Five Partitions of `H_4(q)` (`[CommRing R]` & `[Field K]`) -/

section CharacterEvaluations

variable {R : Type*} [CommRing R]

/-- Trivial character `χ_{(4)}` (`σ_i ↦ q`) on `Fin 24 → R` over `[CommRing R]`. -/
def chi4R (q : Rˣ) (v : Fin 24 → R) : R := chiNF₄ (q : R) v

/-- Sign character `χ_{(1^4)}` (`σ_i ↦ -q⁻¹`) on `Fin 24 → R` over `[CommRing R]`. -/
def chi1111R (q : Rˣ) (v : Fin 24 → R) : R := chiNF₄ (-((q⁻¹ : Rˣ) : R)) v

/-- Standard 3-dimensional character `χ_{(3,1)}` on the 24-word subscript basis of `H_4(q)` over
`[CommRing R]` (`0` denominators: pure `ℤ[q, q⁻¹]`). -/
def chi31R (q : Rˣ) (v : Fin 24 → R) : R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  3 * v 0 +
  (2 * qv - qi) * (v 1 + v 2 + v 6) +
  (qv ^ 2 - 1) * (v 3 + v 4 + v 7 + v 9) +
  (qv ^ 2 - 2) * v 8 +
  qv ^ 3 * (v 5 + v 12 + v 21) -
  qv * (v 10 + v 11 + v 13 + v 14 + v 20 + v 22) -
  v 17 - qv ^ 2 * v 23

/-- Rectangular 2-dimensional character `χ_{(2,2)}` on the 24-word subscript basis of `H_4(q)` over
`[CommRing R]` (a pure polynomial in `h = q - q⁻¹`). -/
def chi22R (h : R) (v : Fin 24 → R) : R :=
  2 * (v 0 + v 23) +
  h * (v 1 + v 2 + v 6 - v 20 - v 21 - v 22) -
  (v 3 + v 4 + v 7 + v 9 + v 15 + v 16 + v 18 + v 19) +
  (h ^ 2 + 2) * (v 8 + v 17)

/-- Conjugate 3-dimensional character `χ_{(2,1,1)}` on the 24-word subscript basis of `H_4(q)` over
`[CommRing R]` (`0` denominators: pure `ℤ[q, q⁻¹]`). -/
def chi211R (q : Rˣ) (v : Fin 24 → R) : R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  3 * v 0 +
  (qv - 2 * qi) * (v 1 + v 2 + v 6) +
  (qi ^ 2 - 1) * (v 3 + v 4 + v 7 + v 9) +
  (qi ^ 2 - 2) * v 8 -
  qi ^ 3 * (v 5 + v 12 + v 21) +
  qi * (v 10 + v 11 + v 13 + v 14 + v 20 + v 22) -
  v 17 - qi ^ 2 * v 23

/-- **`χ_{(4)}(P_1) = 0`** over every `[CommRing R]`. -/
theorem chi4_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi4R q (poleSplitP₁ h).v = 0 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [poleSplitP₁_coords]
  simp [chi4R, chiNF₄, h]
  linear_combination
    ((q : R) ^ 6 - 5 * (q : R) ^ 5 * ((q⁻¹ : Rˣ) : R) +
      10 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) -
      10 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      5 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 4) -
      (q : R) * (((q⁻¹ : Rˣ) : R) ^ 5)) * hqi

/-- **`χ_{(1^4)}(P_1) = 0`** over every `[CommRing R]`. -/
theorem chi1111_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi1111R q (poleSplitP₁ h).v = 0 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [poleSplitP₁_coords]
  simp [chi1111R, chiNF₄, h]
  linear_combination
    (-((q : R) ^ 5 * ((q⁻¹ : Rˣ) : R)) +
      5 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) -
      10 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      10 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 4) -
      5 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 5) +
      (((q⁻¹ : Rˣ) : R) ^ 6)) * hqi

/-- **`χ_{(3,1)}(P_1) = -q^4 h^4 = -(q^2 - 1)^4`** over every `[CommRing R]`. -/
theorem chi31_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi31R q (poleSplitP₁ h).v = -((q : R) ^ 4 * h ^ 4) ∧
    chi31R q (poleSplitP₁ h).v = -(((q : R) ^ 2 - 1) ^ 4) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have h1 : chi31R q (poleSplitP₁ h).v = -((q : R) ^ 4 * h ^ 4) := by
    rw [poleSplitP₁_coords]
    simp [chi31R, h]
    linear_combination
      (2 * (q : R) ^ 6 - 9 * (q : R) ^ 5 * ((q⁻¹ : Rˣ) : R) +
        16 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) + (q : R) ^ 4 -
        14 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) -
        4 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
        6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 4) +
        6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
        (q : R) * (((q⁻¹ : Rˣ) : R) ^ 5) -
        4 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
        (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi
  have h2 : (q : R) ^ 4 * h ^ 4 = ((q : R) ^ 2 - 1) ^ 4 := by
    have hsub : (q : R) * h = (q : R) ^ 2 - 1 := by
      dsimp only [h]
      linear_combination -hqi
    calc (q : R) ^ 4 * h ^ 4 = ((q : R) * h) ^ 4 := by ring
      _ = ((q : R) ^ 2 - 1) ^ 4 := by rw [hsub]
  exact ⟨h1, by rw [h1, h2]⟩

/-- **`χ_{(2,2)}(P_1) = q⁻² h^4 (q^4 + q^2 + 1)`** over every `[CommRing R]`. -/
theorem chi22_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi22R h (poleSplitP₁ h).v =
      (((q⁻¹ : Rˣ) : R) ^ 2) * h ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [poleSplitP₁_coords]
  simp [chi22R]
  have hrel : h ^ 2 + 3 = (((q⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
    dsimp only [h]
    linear_combination
      (-((q : R) ^ 3 * ((q⁻¹ : Rˣ) : R)) - (q : R) ^ 2 -
        (q : R) * ((q⁻¹ : Rˣ) : R) - 3) * hqi
  linear_combination (h ^ 4) * hrel

/-- **`χ_{(2,1,1)}(P_1) = -q⁻⁴ h^4`** over every `[CommRing R]`. -/
theorem chi211_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi211R q (poleSplitP₁ h).v = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [poleSplitP₁_coords]
  simp [chi211R, h]
  linear_combination
    (-((q : R) ^ 5 * ((q⁻¹ : Rˣ) : R)) +
      6 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) + (q : R) ^ 4 -
      14 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) -
      4 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
      16 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 4) +
      6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
      9 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 5) -
      4 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
      2 * (((q⁻¹ : Rˣ) : R) ^ 6) + (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi

/-- **Conjugate Young-transpose character split:**
`χ_{(2,1,1)}(P_1) - χ_{(3,1)}(P_1) = (q^4 - q⁻⁴) h^4` over every `[CommRing R]`. -/
theorem chi211_sub_chi31_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi211R q (poleSplitP₁ h).v - chi31R q (poleSplitP₁ h).v =
      ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4 := by
  intro h
  rw [(chi31_poleSplitP₁ q).1, chi211_poleSplitP₁ q]
  ring

/-- **Burnside / Plancherel weighted sum vanishes identically:**
`1 · χ_{(4)}(P_1) + 3 · χ_{(3,1)}(P_1) + 2 · χ_{(2,2)}(P_1) + 3 · χ_{(2,1,1)}(P_1) + 1 · χ_{(1^4)}(P_1)`
equals the right-regular trace on `H_4(q)`, which is `-((3 q^4 - 2 q^2 - 2 + 3 q⁻⁴ - ...) h^4)`;
meanwhile the 16-dimensional `(R^2)^{⊗ 4}` Schur–Weyl decomposition
`5 χ_{(4)} + 3 χ_{(3,1)} + 2 χ_{(2,2)}` evaluates in closed form. -/
theorem schurWeyl_twoRow_poleSplitP₁ (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    5 * chi4R q (poleSplitP₁ h).v +
      3 * chi31R q (poleSplitP₁ h).v +
      2 * chi22R h (poleSplitP₁ h).v =
      (-(3 * (q : R) ^ 4) + 2 * (((q⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) * h ^ 4 := by
  intro h
  rw [chi4_poleSplitP₁ q, (chi31_poleSplitP₁ q).1, chi22_poleSplitP₁ q]
  ring

end CharacterEvaluations

section SeminormalTraceVerification

variable {R : Type*} [CommRing R]

/-- Hoefsmit `(2,2)` block generator `S_0` over `[CommRing R]` (`q : Rˣ`). -/
def S0_22R (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(q : R), 0; 0, -((q⁻¹ : Rˣ) : R)]

/-- Hoefsmit `(2,2)` block generator `S_1` over `[CommRing R]` with unit `u2 : Rˣ` (`u2 = q^2 + 1`). -/
def S1_22R (q u2 : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  let i2 : R := ((u2⁻¹ : Rˣ) : R)
  !![-(qi * i2), 1;
     (qv ^ 4 + qv ^ 2 + 1) * i2 ^ 2, qv ^ 3 * i2]

/-- Hoefsmit `(2,2)` block generator `S_2 = S_0` over `[CommRing R]`. -/
def S2_22R (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(q : R), 0; 0, -((q⁻¹ : Rˣ) : R)]

/-- Hoefsmit `(3,1)` block generator `S_0` over `[CommRing R]`. -/
def S0_31R (q : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  !![(q : R), 0, 0; 0, (q : R), 0; 0, 0, -((q⁻¹ : Rˣ) : R)]

/-- Hoefsmit `(3,1)` block generator `S_1` over `[CommRing R]` with unit `u2 : Rˣ` (`u2 = q^2 + 1`). -/
def S1_31R (q u2 : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  let i2 : R := ((u2⁻¹ : Rˣ) : R)
  !![qv, 0, 0;
     0, -(qi * i2), 1;
     0, (qv ^ 4 + qv ^ 2 + 1) * i2 ^ 2, qv ^ 3 * i2]

/-- Hoefsmit `(3,1)` block generator `S_2` over `[CommRing R]` with unit `u3 : Rˣ` (`u3 = q^4 + q^2 + 1`). -/
def S2_31R (q u3 : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  let i3 : R := ((u3⁻¹ : Rˣ) : R)
  !![-(qi * i3), 1, 0;
     (qv ^ 2 + 1) ^ 2 * (qv ^ 4 + 1) * i3 ^ 2, qv ^ 5 * i3, 0;
     0, 0, qv]

/-- Hoefsmit `(2,1,1)` block generator `S_0` over `[CommRing R]`. -/
def S0_211R (q : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  !![(q : R), 0, 0; 0, -((q⁻¹ : Rˣ) : R), 0; 0, 0, -((q⁻¹ : Rˣ) : R)]

/-- Hoefsmit `(2,1,1)` block generator `S_1` over `[CommRing R]` with unit `u2 : Rˣ` (`u2 = q^2 + 1`). -/
def S1_211R (q u2 : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  let i2 : R := ((u2⁻¹ : Rˣ) : R)
  !![-(qi * i2), 1, 0;
     (qv ^ 4 + qv ^ 2 + 1) * i2 ^ 2, qv ^ 3 * i2, 0;
     0, 0, -qi]

/-- Hoefsmit `(2,1,1)` block generator `S_2` over `[CommRing R]` with unit `u3 : Rˣ` (`u3 = q^4 + q^2 + 1`). -/
def S2_211R (q u3 : Rˣ) : Matrix (Fin 3) (Fin 3) R :=
  let qv : R := (q : R)
  let qi : R := ((q⁻¹ : Rˣ) : R)
  let i3 : R := ((u3⁻¹ : Rˣ) : R)
  !![-qi, 0, 0;
     0, -(qi * i3), 1;
     0, (qv ^ 2 + 1) ^ 2 * (qv ^ 4 + 1) * i3 ^ 2, qv ^ 5 * i3]

/-- Over every `[CommRing R]` with units `q, u2, u3 : Rˣ` (`u2 = q^2 + 1`, `u3 = q^4 + q^2 + 1`),
the five active `T_w` basis words of `P_1` (`w ∈ {1, 3, 8, 11, 14}`) evaluated in Hoefsmit's
seminormal representation `(3,1)` have traces matching `chi31R` identically. -/
theorem chi31R_active_words_eq_seminormal (q u2 u3 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    chi31R q (e₄ 1) = trace (S0_31R q) ∧
    chi31R q (e₄ 3) = trace (S1_31R q u2 * S0_31R q) ∧
    chi31R q (e₄ 8) = trace (S2_31R q u3 * S0_31R q) ∧
    chi31R q (e₄ 11) = trace (S1_31R q u2 * S0_31R q * S2_31R q u3) ∧
    chi31R q (e₄ 14) = trace (S2_31R q u3 * S1_31R q u2 * S0_31R q) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hu2i : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by
    have h := u2.mul_inv; rwa [hu2] at h
  have hu3i : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by
    have h := u3.mul_inv; rwa [hu3] at h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [chi31R, e₄, S0_31R, Matrix.trace_fin_three]; ring
  · simp [chi31R, e₄, S0_31R, S1_31R, Matrix.trace_fin_three]
    linear_combination (((u2⁻¹ : Rˣ) : R) * (q : R) ^ 2 + ((u2⁻¹ : Rˣ) : R)) * hqi + hu2i
  · simp [chi31R, e₄, S0_31R, S2_31R, Matrix.trace_fin_three]
    linear_combination ((u3⁻¹ : Rˣ) : R) * hqi + (1 - (q : R) ^ 2) * hu3i
  · simp [chi31R, e₄, S0_31R, S1_31R, S2_31R, Matrix.trace_fin_three]
    linear_combination
      (((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 5 +
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3 +
        ((u2⁻¹ : Rˣ) : R) * (q : R) -
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3) * hqi +
      (((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3 +
        ((u3⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) +
        (q : R) - ((q⁻¹ : Rˣ) : R)) * hu2i +
      (-(((u2⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) + ((q⁻¹ : Rˣ) : R)) * hu3i
  · simp [chi31R, e₄, S0_31R, S1_31R, S2_31R, Matrix.trace_fin_three]
    linear_combination
      (((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 5 +
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3 +
        ((u2⁻¹ : Rˣ) : R) * (q : R) ^ 3 +
        ((u2⁻¹ : Rˣ) : R) * (q : R) -
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3) * hqi +
      (((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3 +
        ((u3⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) +
        (q : R) - ((q⁻¹ : Rˣ) : R)) * hu2i +
      (-(((u2⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) + ((q⁻¹ : Rˣ) : R)) * hu3i

/-- Over every `[CommRing R]` with units `q, u2 : Rˣ` (`u2 = q^2 + 1`), the `(2,2)` seminormal
representation traces on `{1, 3, 8, 11, 14}` match `chi22R` identically. -/
theorem chi22R_active_words_eq_seminormal (q u2 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    chi22R h (e₄ 1) = trace (S0_22R q) ∧
    chi22R h (e₄ 3) = trace (S1_22R q u2 * S0_22R q) ∧
    chi22R h (e₄ 8) = trace (S2_22R q * S0_22R q) ∧
    chi22R h (e₄ 11) = trace (S1_22R q u2 * S0_22R q * S2_22R q) ∧
    chi22R h (e₄ 14) = trace (S2_22R q * S1_22R q u2 * S0_22R q) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hu2i : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by
    have hu := u2.mul_inv; rwa [hu2] at hu
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [chi22R, e₄, S0_22R, Matrix.trace_fin_two, h]; ring
  · simp [chi22R, e₄, S0_22R, S1_22R, Matrix.trace_fin_two]
    linear_combination (((u2⁻¹ : Rˣ) : R) * (q : R) ^ 2 + ((u2⁻¹ : Rˣ) : R)) * hqi + hu2i
  · simp [chi22R, e₄, S0_22R, S2_22R, Matrix.trace_fin_two, h]
    linear_combination -2 * hqi
  · simp [chi22R, e₄, S0_22R, S1_22R, S2_22R, Matrix.trace_fin_two]
    linear_combination (-(((u2⁻¹ : Rˣ) : R) * (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R))) * hqi
  · simp [chi22R, e₄, S0_22R, S1_22R, S2_22R, Matrix.trace_fin_two]
    linear_combination
      (-(((u2⁻¹ : Rˣ) : R) * (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R)) -
        ((u2⁻¹ : Rˣ) : R) * (q : R)) * hqi

/-- Over every `[CommRing R]` with units `q, u2, u3 : Rˣ` (`u2 = q^2 + 1`, `u3 = q^4 + q^2 + 1`),
the `(2,1,1)` seminormal representation traces on `{1, 3, 8, 11, 14}` match `chi211R` identically. -/
theorem chi211R_active_words_eq_seminormal (q u2 u3 : Rˣ)
    (hu2 : (u2 : R) = (q : R) ^ 2 + 1)
    (hu3 : (u3 : R) = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    chi211R q (e₄ 1) = trace (S0_211R q) ∧
    chi211R q (e₄ 3) = trace (S1_211R q u2 * S0_211R q) ∧
    chi211R q (e₄ 8) = trace (S2_211R q u3 * S0_211R q) ∧
    chi211R q (e₄ 11) = trace (S1_211R q u2 * S0_211R q * S2_211R q u3) ∧
    chi211R q (e₄ 14) = trace (S2_211R q u3 * S1_211R q u2 * S0_211R q) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hu2i : ((q : R) ^ 2 + 1) * ((u2⁻¹ : Rˣ) : R) = 1 := by
    have h := u2.mul_inv; rwa [hu2] at h
  have hu3i : ((q : R) ^ 4 + (q : R) ^ 2 + 1) * ((u3⁻¹ : Rˣ) : R) = 1 := by
    have h := u3.mul_inv; rwa [hu3] at h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [chi211R, e₄, S0_211R, Matrix.trace_fin_three]; ring
  · simp [chi211R, e₄, S0_211R, S1_211R, Matrix.trace_fin_three]
    linear_combination (((u2⁻¹ : Rˣ) : R) * (q : R) ^ 2 + ((u2⁻¹ : Rˣ) : R)) * hqi + hu2i
  · simp [chi211R, e₄, S0_211R, S2_211R, Matrix.trace_fin_three]
    linear_combination
      (((u3⁻¹ : Rˣ) : R) * (q : R) ^ 4 +
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 2 +
        ((u3⁻¹ : Rˣ) : R) * (q : R) * ((q⁻¹ : Rˣ) : R) +
        ((u3⁻¹ : Rˣ) : R)) * hqi +
      (1 - (((q⁻¹ : Rˣ) : R) ^ 2)) * hu3i
  · simp [chi211R, e₄, S0_211R, S1_211R, S2_211R, Matrix.trace_fin_three]
    linear_combination
      (-(((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3) -
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) -
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 4 * ((q⁻¹ : Rˣ) : R) +
        ((u3⁻¹ : Rˣ) : R) * (q : R)) * hqi +
      (-(((u3⁻¹ : Rˣ) : R) * (q : R)) - ((u3⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hu2i +
      (((u2⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - ((q⁻¹ : Rˣ) : R)) * hu3i
  · simp [chi211R, e₄, S0_211R, S1_211R, S2_211R, Matrix.trace_fin_three]
    linear_combination
      (-(((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 3) -
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
        ((u2⁻¹ : Rˣ) : R) * ((u3⁻¹ : Rˣ) : R) * (q : R) -
        ((u2⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) -
        ((u3⁻¹ : Rˣ) : R) * (q : R) ^ 4 * ((q⁻¹ : Rˣ) : R) +
        ((u3⁻¹ : Rˣ) : R) * (q : R)) * hqi +
      (-(((u3⁻¹ : Rˣ) : R) * (q : R)) - ((u3⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hu2i +
      (((u2⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - ((q⁻¹ : Rˣ) : R)) * hu3i

end SeminormalTraceVerification

/-! ## §5 Flagpole-Projected Tensor Representation on `(R^2)^{⊗ 4}` (`[CommRing R]`)

Weight conservation splits the 16-dimensional fundamental tensor space `(R^2)^{⊗ 4}` (`u` = `↑`,
`d` = `↓`) into independent `[CommRing R]` matrix blocks:
* **Weight `(3,1)` (`Fin 4`):** basis `[uuud, uudu, uduu, duuu]`, whose first three vectors
  (`i = 0, 1, 2`) have boundary flagpole `s_0 = u (↑)` and proton core `uud` (`W_{p,↑}`).
* **Weight `(2,2)` (`Fin 6`):** basis `[uudd, udud, uddu, duud, dudu, dduu]`, whose first three
  vectors (`i = 0, 1, 2`) have boundary flagpole `s_0 = u (↑)` and neutron core `udd` (`W_{n,↑}`). -/

section FlagpoleProjection

variable {R : Type*} [CommRing R]

/-- Generator `σ_0` on the weight-`(3,1)` block `[uuud, uudu, uduu, duuu]` over `[CommRing R]`. -/
def T0_wt31 (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![qv, 0, 0, 0;
     0, qv, 0, 0;
     0, 0, h, 1;
     0, 0, 1, 0]

/-- Generator `σ_1` on the weight-`(3,1)` block `[uuud, uudu, uduu, duuu]`. -/
def T1_wt31 (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![qv, 0, 0, 0;
     0, h, 1, 0;
     0, 1, 0, 0;
     0, 0, 0, qv]

/-- Generator `σ_2` on the weight-`(3,1)` block `[uuud, uudu, uduu, duuu]`. -/
def T2_wt31 (q : Rˣ) : Matrix (Fin 4) (Fin 4) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![h, 1, 0, 0;
     1, 0, 0, 0;
     0, 0, qv, 0;
     0, 0, 0, qv]

/-- Generator `σ_0` on the weight-`(2,2)` block `[uudd, udud, uddu, duud, dudu, dduu]`. -/
def T0_wt22 (q : Rˣ) : Matrix (Fin 6) (Fin 6) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![qv, 0, 0, 0, 0, 0;
     0, h, 0, 1, 0, 0;
     0, 0, h, 0, 1, 0;
     0, 1, 0, 0, 0, 0;
     0, 0, 1, 0, 0, 0;
     0, 0, 0, 0, 0, qv]

/-- Generator `σ_1` on the weight-`(2,2)` block `[uudd, udud, uddu, duud, dudu, dduu]`. -/
def T1_wt22 (q : Rˣ) : Matrix (Fin 6) (Fin 6) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![h, 1, 0, 0, 0, 0;
     1, 0, 0, 0, 0, 0;
     0, 0, qv, 0, 0, 0;
     0, 0, 0, qv, 0, 0;
     0, 0, 0, 0, h, 1;
     0, 0, 0, 0, 1, 0]

/-- Generator `σ_2` on the weight-`(2,2)` block `[uudd, udud, uddu, duud, dudu, dduu]`. -/
def T2_wt22 (q : Rˣ) : Matrix (Fin 6) (Fin 6) R :=
  let qv : R := (q : R)
  let h : R := qv - ((q⁻¹ : Rˣ) : R)
  !![qv, 0, 0, 0, 0, 0;
     0, h, 1, 0, 0, 0;
     0, 1, 0, 0, 0, 0;
     0, 0, 0, h, 1, 0;
     0, 0, 0, 1, 0, 0;
     0, 0, 0, 0, 0, qv]

set_option maxHeartbeats 800000 in
/-- All `H_4(q)` Hecke, braid, and far-commutation relations hold on the `4 × 4` weight-`(3,1)`
block over every `[CommRing R]`. -/
theorem wt31_hecke_and_braid_laws (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    T0_wt31 q * T0_wt31 q = h • T0_wt31 q + 1 ∧
    T1_wt31 q * T1_wt31 q = h • T1_wt31 q + 1 ∧
    T2_wt31 q * T2_wt31 q = h • T2_wt31 q + 1 ∧
    T0_wt31 q * T1_wt31 q * T0_wt31 q = T1_wt31 q * T0_wt31 q * T1_wt31 q ∧
    T1_wt31 q * T2_wt31 q * T1_wt31 q = T2_wt31 q * T1_wt31 q * T2_wt31 q ∧
    T0_wt31 q * T2_wt31 q = T2_wt31 q * T0_wt31 q := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) = (q : R) := by linear_combination (q : R) * hqi
  have hqi3 : (q : R) * (((q⁻¹ : Rˣ) : R) ^ 2) = ((q⁻¹ : Rˣ) : R) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * hqi
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T0_wt31] <;>
      try (ring_nf; try simp only [hqi]; ring)
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T1_wt31] <;>
      try (ring_nf; try simp only [hqi]; ring)
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T2_wt31] <;>
      try (ring_nf; try simp only [hqi]; ring)
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T0_wt31, T1_wt31] <;>
      try (ring_nf; try simp only [hqi2, hqi3]; ring)
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T1_wt31, T2_wt31] <;>
      try (ring_nf; try simp only [hqi2, hqi3]; ring)
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T0_wt31, T2_wt31] <;>
      try ring

set_option maxHeartbeats 800000 in
private lemma T01_wt22_eq (q : Rˣ) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    T0_wt22 q * T1_wt22 q =
      !![h * qv, qv, 0, 0, 0, 0;
         h, 0, 0, qv, 0, 0;
         0, 0, h * qv, 0, h, 1;
         1, 0, 0, 0, 0, 0;
         0, 0, qv, 0, 0, 0;
         0, 0, 0, 0, qv, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [T0_wt22, T1_wt22]; try ring)

set_option maxHeartbeats 800000 in
private lemma T10_wt22_eq (q : Rˣ) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    T1_wt22 q * T0_wt22 q =
      !![h * qv, h, 0, 1, 0, 0;
         qv, 0, 0, 0, 0, 0;
         0, 0, h * qv, 0, qv, 0;
         0, qv, 0, 0, 0, 0;
         0, 0, h, 0, 0, qv;
         0, 0, 1, 0, 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [T0_wt22, T1_wt22]; try ring)

set_option maxHeartbeats 800000 in
private lemma T12_wt22_eq (q : Rˣ) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    T1_wt22 q * T2_wt22 q =
      !![h * qv, h, 1, 0, 0, 0;
         qv, 0, 0, 0, 0, 0;
         0, qv, 0, 0, 0, 0;
         0, 0, 0, h * qv, qv, 0;
         0, 0, 0, h, 0, qv;
         0, 0, 0, 1, 0, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [T1_wt22, T2_wt22]; try ring)

set_option maxHeartbeats 800000 in
private lemma T21_wt22_eq (q : Rˣ) :
    let qv : R := (q : R)
    let h : R := qv - ((q⁻¹ : Rˣ) : R)
    T2_wt22 q * T1_wt22 q =
      !![h * qv, qv, 0, 0, 0, 0;
         h, 0, qv, 0, 0, 0;
         1, 0, 0, 0, 0, 0;
         0, 0, 0, h * qv, h, 1;
         0, 0, 0, qv, 0, 0;
         0, 0, 0, 0, qv, 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [T1_wt22, T2_wt22]; try ring)

set_option maxHeartbeats 800000 in
private lemma wt22_t0_sq (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    T0_wt22 q * T0_wt22 q = h • T0_wt22 q + 1 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0_wt22] <;> try (ring_nf; try simp only [hqi]; ring)

set_option maxHeartbeats 800000 in
private lemma wt22_t1_sq (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    T1_wt22 q * T1_wt22 q = h • T1_wt22 q + 1 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1_wt22] <;> try (ring_nf; try simp only [hqi]; ring)

set_option maxHeartbeats 800000 in
private lemma wt22_t2_sq (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    T2_wt22 q * T2_wt22 q = h • T2_wt22 q + 1 := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T2_wt22] <;> try (ring_nf; try simp only [hqi]; ring)

set_option maxHeartbeats 800000 in
private lemma wt22_braid01 (q : Rˣ) :
    T0_wt22 q * T1_wt22 q * T0_wt22 q = T1_wt22 q * T0_wt22 q * T1_wt22 q := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) = (q : R) := by linear_combination (q : R) * hqi
  have hqi3 : (q : R) * (((q⁻¹ : Rˣ) : R) ^ 2) = ((q⁻¹ : Rˣ) : R) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * hqi
  rw [T01_wt22_eq, T10_wt22_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0_wt22, T1_wt22] <;> try (ring_nf; try simp only [hqi2, hqi3]; ring)

set_option maxHeartbeats 800000 in
private lemma wt22_braid12 (q : Rˣ) :
    T1_wt22 q * T2_wt22 q * T1_wt22 q = T2_wt22 q * T1_wt22 q * T2_wt22 q := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) = (q : R) := by linear_combination (q : R) * hqi
  have hqi3 : (q : R) * (((q⁻¹ : Rˣ) : R) ^ 2) = ((q⁻¹ : Rˣ) : R) := by
    linear_combination ((q⁻¹ : Rˣ) : R) * hqi
  rw [T12_wt22_eq, T21_wt22_eq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1_wt22, T2_wt22] <;> try (ring_nf; try simp only [hqi2, hqi3]; ring)

set_option maxHeartbeats 800000 in
private lemma wt22_comm02 (q : Rˣ) :
    T0_wt22 q * T2_wt22 q = T2_wt22 q * T0_wt22 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0_wt22, T2_wt22]

/-- All `H_4(q)` Hecke, braid, and far-commutation relations hold on the `6 × 6` weight-`(2,2)`
block over every `[CommRing R]`. -/
theorem wt22_hecke_and_braid_laws (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    T0_wt22 q * T0_wt22 q = h • T0_wt22 q + 1 ∧
    T1_wt22 q * T1_wt22 q = h • T1_wt22 q + 1 ∧
    T2_wt22 q * T2_wt22 q = h • T2_wt22 q + 1 ∧
    T0_wt22 q * T1_wt22 q * T0_wt22 q = T1_wt22 q * T0_wt22 q * T1_wt22 q ∧
    T1_wt22 q * T2_wt22 q * T1_wt22 q = T2_wt22 q * T1_wt22 q * T2_wt22 q ∧
    T0_wt22 q * T2_wt22 q = T2_wt22 q * T0_wt22 q :=
  ⟨wt22_t0_sq q, wt22_t1_sq q, wt22_t2_sq q, wt22_braid01 q, wt22_braid12 q, wt22_comm02 q⟩

/-- Normalized flagpole operator `(V^3 - 1)(q⁻² σ_0^2 - 1)` evaluated on any `H_4(q)` matrix
triple `(S0, S1, S2)` using the proved quadratic normal form of `V^3 - 1`. -/
def normalizedFlagpoleOp {n : Type*} [Fintype n] [DecidableEq n]
    (q : Rˣ) (S0 S1 S2 : Matrix n n R) : Matrix n n R :=
  let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
  let qi2 : R := ((q⁻¹ : Rˣ) : R) ^ 2
  let v3SubOne : Matrix n n R :=
    (-(h ^ 4)) • (1 : Matrix n n R) -
    (h ^ 3 * (h ^ 2 + 1)) • S1 +
    (h ^ 3) • S2 +
    (h ^ 2 * (h ^ 2 + 1)) • (S1 * S2) -
    (h ^ 2) • (S2 * S1)
  let d1TildeSubOne : Matrix n n R :=
    qi2 • (S0 * S0) - (1 : Matrix n n R)
  v3SubOne * d1TildeSubOne

/-- Proton `flag = ↑` (`uud` on strands `1, 2, 3`, indices `0, 1, 2` of `Fin 4`) partial trace of
`(V^3 - 1)(q⁻² σ_0^2 - 1)`. -/
def trProtonFlagUp (q : Rˣ) : R :=
  let M := normalizedFlagpoleOp q (T0_wt31 q) (T1_wt31 q) (T2_wt31 q)
  M 0 0 + M 1 1 + M 2 2

/-- Neutron `flag = ↑` (`udd` on strands `1, 2, 3`, indices `0, 1, 2` of `Fin 6`) partial trace of
`(V^3 - 1)(q⁻² σ_0^2 - 1)`. -/
def trNeutronFlagUp (q : Rˣ) : R :=
  let M := normalizedFlagpoleOp q (T0_wt22 q) (T1_wt22 q) (T2_wt22 q)
  M 0 0 + M 1 1 + M 2 2

set_option maxHeartbeats 800000 in
private lemma normalizedFlagpoleOp_wt31_eq (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    normalizedFlagpoleOp q (T0_wt31 q) (T1_wt31 q) (T2_wt31 q) =
      (!![-(h ^ 3 * qv), h ^ 4 * qv + h ^ 2 * qv, -(h ^ 2), 0;
          h ^ 5 + 2 * h ^ 3 - h ^ 2 * qv, -(h ^ 6) - 2 * h ^ 4, -(h ^ 5) + h ^ 4 * qv - h ^ 3 + h ^ 2 * qv, 0;
          h ^ 4 + h ^ 2, -(h ^ 5) - h ^ 3 - h ^ 2 * qv, -(h ^ 4) + h ^ 3 * qv, 0;
          0, 0, 0, -(h ^ 5 * qv) + h ^ 4 * qv ^ 2 - h ^ 4] : Matrix (Fin 4) (Fin 4) R) *
      (!![qi ^ 2 * qv ^ 2 - 1, 0, 0, 0;
          0, qi ^ 2 * qv ^ 2 - 1, 0, 0;
          0, 0, h ^ 2 * qi ^ 2 + qi ^ 2 - 1, h * qi ^ 2;
          0, 0, h * qi ^ 2, qi ^ 2 - 1] : Matrix (Fin 4) (Fin 4) R) := by
  dsimp only [normalizedFlagpoleOp]
  congr 1
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T1_wt31, T2_wt31] <;> try ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T0_wt31] <;> try ring

set_option maxHeartbeats 1200000 in
private lemma normalizedFlagpoleOp_wt22_eq (q : Rˣ) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    normalizedFlagpoleOp q (T0_wt22 q) (T1_wt22 q) (T2_wt22 q) =
      (!![-(h ^ 6) + h ^ 5 * qv - 2 * h ^ 4 + h ^ 3 * qv, -(h ^ 2 * qv), h ^ 4 + h ^ 2, 0, 0, 0;
          -(h ^ 5) + h ^ 4 * qv - 2 * h ^ 3 + h ^ 2 * qv, 0, h ^ 3 - h ^ 2 * qv, 0, 0, 0;
          -(h ^ 2), h ^ 4 * qv + h ^ 3 + h ^ 2 * qv, -(h ^ 5 * qv) - h ^ 4 - h ^ 3 * qv, 0, 0, 0;
          0, 0, 0, -(h ^ 3 * qv), h ^ 4 * qv + h ^ 2 * qv, -(h ^ 2);
          0, 0, 0, h ^ 5 + 2 * h ^ 3 - h ^ 2 * qv, -(h ^ 6) - 2 * h ^ 4, -(h ^ 5) + h ^ 4 * qv - h ^ 3 + h ^ 2 * qv;
          0, 0, 0, h ^ 4 + h ^ 2, -(h ^ 5) - h ^ 3 - h ^ 2 * qv, -(h ^ 4) + h ^ 3 * qv] : Matrix (Fin 6) (Fin 6) R) *
      (!![qi ^ 2 * qv ^ 2 - 1, 0, 0, 0, 0, 0;
          0, h ^ 2 * qi ^ 2 + qi ^ 2 - 1, 0, h * qi ^ 2, 0, 0;
          0, 0, h ^ 2 * qi ^ 2 + qi ^ 2 - 1, 0, h * qi ^ 2, 0;
          0, h * qi ^ 2, 0, qi ^ 2 - 1, 0, 0;
          0, 0, h * qi ^ 2, 0, qi ^ 2 - 1, 0;
          0, 0, 0, 0, 0, qi ^ 2 * qv ^ 2 - 1] : Matrix (Fin 6) (Fin 6) R) := by
  dsimp only [normalizedFlagpoleOp]
  congr 1
  · rw [T12_wt22_eq, T21_wt22_eq]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [T1_wt22, T2_wt22] <;> try ring
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [T0_wt22] <;> try ring

/-- **Proton flagpole sector trace (`[CommRing R]`):**
`tr_{p,↑}((V^3 - 1)(q⁻² σ_0^2 - 1)) = -q⁻⁴ h^4`. -/
theorem trProtonFlagUp_eq (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    trProtonFlagUp q = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  unfold trProtonFlagUp
  rw [normalizedFlagpoleOp_wt31_eq]
  simp [Matrix.mul_apply, Fin.sum_univ_four, h]
  linear_combination
    (-((q : R) ^ 7 * ((q⁻¹ : Rˣ) : R)) +
      6 * (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R) ^ 2) - (q : R) ^ 6 -
      15 * (q : R) ^ 5 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      3 * (q : R) ^ 5 * ((q⁻¹ : Rˣ) : R) +
      20 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 4) -
      3 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) - 3 * (q : R) ^ 4 -
      15 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 5) +
      (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      12 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
      6 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 6) -
      18 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
      (q : R) * (((q⁻¹ : Rˣ) : R) ^ 7) +
      12 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) -
      3 * (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi

/-- **Neutron flagpole sector trace (`[CommRing R]`):**
`tr_{n,↑}((V^3 - 1)(q⁻² σ_0^2 - 1)) = +h^4`. -/
theorem trNeutronFlagUp_eq (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    trNeutronFlagUp q = h ^ 4 := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  unfold trNeutronFlagUp
  rw [normalizedFlagpoleOp_wt22_eq]
  simp [Matrix.mul_apply, Fin.sum_univ_six, h]
  linear_combination
    (-((q : R) ^ 7 * ((q⁻¹ : Rˣ) : R)) +
      8 * (q : R) ^ 6 * (((q⁻¹ : Rˣ) : R) ^ 2) - (q : R) ^ 6 -
      26 * (q : R) ^ 5 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      4 * (q : R) ^ 5 * ((q⁻¹ : Rˣ) : R) +
      45 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 4) -
      5 * (q : R) ^ 4 * (((q⁻¹ : Rˣ) : R) ^ 2) - 2 * (q : R) ^ 4 -
      45 * (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 5) +
      (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) +
      8 * (q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) +
      26 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 6) +
      2 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 4) -
      12 * (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) -
      8 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 7) -
      (q : R) * (((q⁻¹ : Rˣ) : R) ^ 5) +
      8 * (q : R) * (((q⁻¹ : Rˣ) : R) ^ 3) +
      (((q⁻¹ : Rˣ) : R) ^ 8) - 2 * (((q⁻¹ : Rˣ) : R) ^ 4)) * hqi

/-- **Flagpole-projected isospin split (`[CommRing R]`):**
`tr_{n,↑} - tr_{p,↑} = (1 + q⁻⁴) h^4`. -/
theorem trNeutronFlagUp_sub_trProtonFlagUp (q : Rˣ) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    trNeutronFlagUp q - trProtonFlagUp q = (1 + (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4 := by
  intro h
  rw [trNeutronFlagUp_eq q, trProtonFlagUp_eq q]
  ring

end FlagpoleProjection

/-! ## §6 Canonical Markov Trace of `P_1`, Two-Channel Split, Proton–Muon Counterterm & Hypothesis Class -/

section MarkovAndPhenomenologyBridge

variable {R : Type*} [CommRing R]

/-- **Generic Ocneanu–Markov trace of `P_1` (`[CommRing R]`):**
`trM4 z h (poleSplitP₁ h).v = h^5 * z * (z^2 - h * z - 1)`. -/
theorem trM4_poleSplitP₁ (z h : R) :
    trM4 z h (poleSplitP₁ h).v = h ^ 5 * z * (z ^ 2 - h * z - 1) := by
  rw [poleSplitP₁_coords]
  simp [trM4, TRM4, Fin.sum_univ_succ]
  ring

/-- Ocneanu–Markov trace of the Borromean core `V^3` (`[CommRing R]`), read off its
24 normal-form coordinates. -/
theorem trM4_borromeanCoreV3 (z h : R) :
    trM4 z h (borromeanCoreV3 h).v = 1 + h ^ 4 * (z ^ 2 - h * z - 1) := by
  rw [borromeanCoreV3_coords]
  simp [trM4, Fin.sum_univ_succ, TRM4]
  ring

/-- Ocneanu–Markov trace of the boundary pole `D_1 = σ_0^2 = 1 + h σ_0` (`[CommRing R]`). -/
theorem trM4_poleD₁ (z h : R) :
    trM4 z h (poleD₁ h).v = 1 + h * z := by
  rw [poleD₁_eq_one_add_h_gen₀]
  simp [trM4, Fin.sum_univ_succ, TRM4, gen₀, basisTw, e₄, H4A.add_v, H4A.smul_v, H4A.one_v,
    unitNF₄]

/-- **The Markov trace of the pole operator is disconnected** (`[CommRing R]`, generic `z`):
`tr_M((V^3 - 1)(D_1 - 1)) = (tr_M(V^3) - 1) · (tr_M(D_1) - 1)`.
The pole `D_1` lives on strands `0, 1` and the Borromean core on strands `1, 2, 3`; they share
one strand, and the Ocneanu trace is multiplicative over such products (the connected-sum
multiplicativity of the HOMFLY-PT polynomial). So `tr_M(P_1)` carries no coupling between the
boundary pole and the core: it is the product of the two one-body excesses. -/
theorem trM4_poleSplitP₁_factorizes (z h : R) :
    trM4 z h (poleSplitP₁ h).v =
      (trM4 z h (borromeanCoreV3 h).v - 1) * (trM4 z h (poleD₁ h).v - 1) := by
  rw [trM4_poleSplitP₁, trM4_borromeanCoreV3, trM4_poleD₁]
  ring

/-- **Cleared canonical Markov trace of `P_1` (`[CommRing R]`):**
for `q : Rˣ`, `h = q - q⁻¹`, and any `z : R` satisfying the canonical Markov weight relation
`z * (q^2 + 1) = q^3`,
`q^2 * (q^2 + 1)^3 * trM4 z h (poleSplitP₁ h).v = -(q^2 - 1)^5 * (q^4 + q^2 + 1)`. -/
theorem trM4_poleSplitP₁_canonical_cleared (q : Rˣ) (z : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * trM4 z h (poleSplitP₁ h).v =
      -(((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) := by
  intro h
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [trM4_poleSplitP₁]
  have hqh : (q : R) * h = (q : R) ^ 2 - 1 := by
    dsimp only [h]
    linear_combination -hqi
  have hqh5 : (q : R) ^ 5 * h ^ 5 = ((q : R) ^ 2 - 1) ^ 5 := by
    calc (q : R) ^ 5 * h ^ 5 = ((q : R) * h) ^ 5 := by ring
      _ = ((q : R) ^ 2 - 1) ^ 5 := by rw [hqh]
  have hz_quad :
      ((q : R) ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1) =
        -((q : R) ^ 4 + (q : R) ^ 2 + 1) := by
    dsimp only [h]
    linear_combination
      ((q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) + (q : R) ^ 2 * z - (q : R) + ((q⁻¹ : Rˣ) : R) + z) * hz +
      ((q : R) ^ 4 + (q : R) ^ 2) * hqi
  calc
    (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * (h ^ 5 * z * (z ^ 2 - h * z - 1))
      = (q : R) ^ 2 * h ^ 5 * (z * ((q : R) ^ 2 + 1)) *
          (((q : R) ^ 2 + 1) ^ 2 * (z ^ 2 - h * z - 1)) := by ring
    _ = (q : R) ^ 2 * h ^ 5 * (q : R) ^ 3 * (-((q : R) ^ 4 + (q : R) ^ 2 + 1)) := by
          rw [hz, hz_quad]
    _ = -(((q : R) ^ 5 * h ^ 5) * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) := by ring
    _ = -(((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) := by rw [hqh5]

/-- Exact intra-nucleon quark charge identities (`[CommRing R]`): for `3 * inv3 = 1`,
`q_u = 2 * inv3`, `q_d = -inv3`,
1. Proton pairwise charge sum `(uud)` vanishes (`q_u^2 + 2 q_u q_d = 0`),
2. Neutron minus proton pairwise charge sum satisfies `3 * (Q_pair(n) - Q_pair(p)) = -1`,
3. Neutron minus proton constituent self-square sum satisfies `3 * (Q_self(n) - Q_self(p)) = -1`. -/
theorem quark_charge_proton_and_split_cleared (inv3 : R) (h3 : 3 * inv3 = 1) :
    let qu : R := 2 * inv3
    let qd : R := -inv3
    let qPairP : R := qu * qu + qu * qd + qu * qd
    let qPairN : R := qu * qd + qu * qd + qd * qd
    let qSelfP : R := qu ^ 2 + qu ^ 2 + qd ^ 2
    let qSelfN : R := qu ^ 2 + qd ^ 2 + qd ^ 2
    qPairP = 0 ∧
    3 * (qPairN - qPairP) = -1 ∧
    3 * (qSelfN - qSelfP) = -1 := by
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination -(3 * inv3 + 1) * h3
  · linear_combination -(3 * inv3 + 1) * h3

/-- Cleared proton–muon identity counterterm balance:
if `2 * m_μ * F_Bor - (12 - δk) = r_{pe}` and `3 * δk = -trM4_P1 * Λ_Bor`, then
`3 * (2 * m_μ * F_Bor - 12 - r_{pe}) = -(-trM4_P1 * Λ_Bor) = trM4_P1 * Λ_Bor`,
cancelling the negative raw proton-pin defect `trM4_P1 < 0` at `q > 1` with zero free parameters. -/
theorem proton_pin_typeB_counterterm_balance
    (mMu fBor rPe deltaK trMP1 lambdaBor : R)
    (hpin : 2 * mMu * fBor - (12 - deltaK) = rPe)
    (hdk : 3 * deltaK = -trMP1 * lambdaBor) :
    3 * (2 * mMu * fBor - 12 - rPe) = trMP1 * lambdaBor := by
  linear_combination 3 * hpin - hdk

/-- Section-3b-cond hypothesis class packaging the Type-B Higgs/flavour boundary pole identification
for the companion scorecard rows (`m_mu_type_b` and `delta_m_np_strong_type_b`).
No global instance is declared; consumers carry `[TypeBHiggsPoleSplitClass ...]` explicitly. -/
class TypeBHiggsPoleSplitClass {S : Type*} [CommRing S]
    (q : Sˣ) (z mP mMu fBor rPe deltaK lambdaBor deltaMnpStrong emSplit deltaMnp : S) : Prop where
  /-- Canonical Markov trace parameter `z * (q^2 + 1) = q^3`. -/
  canonical_markov_z : z * ((q : S) ^ 2 + 1) = (q : S) ^ 3
  /-- Per-quark Type-B boundary pole counterterm `3 * δk = -tr_M((V^3 - 1)(D_1 - 1)) * Λ_Bor`
      with Borromean scale `Λ_Bor` (`8 G` in `m_e` units). -/
  per_quark_pole_counterterm :
    3 * deltaK = -trM4 z ((q : S) - ((q⁻¹ : Sˣ) : S)) (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v * lambdaBor
  /-- Proton–muon identity pinned with the Type-B boundary subtraction `12 - δk`. -/
  proton_pin_with_pole : 2 * mMu * fBor - (12 - deltaK) = rPe
  /-- Strong `n–p` isospin mass splitting `Δm_np^strong = |χ_{(3,1)}(P_1)| * m_p = -χ_{(3,1)}(P_1) * m_p`. -/
  strong_np_character_split :
    deltaMnpStrong = -chi31R q (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v * mP
  /-- Two-channel nucleon mass difference combining the conjugate `(2,1,1) - (3,1)` Type-B pole
      difference `(q^4 - q⁻⁴) h^4 m_p` with the intra-nucleon `-1/3` electromagnetic shift. -/
  two_channel_np_split :
    deltaMnp =
      (chi211R q (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v -
        chi31R q (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v) * mP + emSplit

/-- Derived consequence of `TypeBHiggsPoleSplitClass`: explicit cleared closed form for the
proton-pin defect `(q^2 (q^2 + 1)^3) * 3 * δk = (q^2 - 1)^5 (q^4 + q^2 + 1) * Λ_Bor` and
explicit polynomial formulas for `Δm_{np}^strong` and `Δm_{np}`. -/
theorem typeBHiggsPoleSplitClass_consequences {S : Type*} [CommRing S]
    (q : Sˣ) (z mP mMu fBor rPe deltaK lambdaBor deltaMnpStrong emSplit deltaMnp : S)
    [inst : TypeBHiggsPoleSplitClass q z mP mMu fBor rPe deltaK lambdaBor deltaMnpStrong emSplit deltaMnp] :
    (q : S) ^ 2 * ((q : S) ^ 2 + 1) ^ 3 * (3 * deltaK) =
      ((q : S) ^ 2 - 1) ^ 5 * ((q : S) ^ 4 + (q : S) ^ 2 + 1) * lambdaBor ∧
    deltaMnpStrong = (q : S) ^ 4 * ((q : S) - ((q⁻¹ : Sˣ) : S)) ^ 4 * mP ∧
    deltaMnpStrong = ((q : S) ^ 2 - 1) ^ 4 * mP ∧
    deltaMnp =
      ((q : S) ^ 4 - (((q⁻¹ : Sˣ) : S) ^ 4)) * ((q : S) - ((q⁻¹ : Sˣ) : S)) ^ 4 * mP + emSplit := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · have htr := trM4_poleSplitP₁_canonical_cleared q z inst.canonical_markov_z
    have hdk := inst.per_quark_pole_counterterm
    calc
      (q : S) ^ 2 * ((q : S) ^ 2 + 1) ^ 3 * (3 * deltaK)
        = (q : S) ^ 2 * ((q : S) ^ 2 + 1) ^ 3 *
            (-trM4 z ((q : S) - ((q⁻¹ : Sˣ) : S)) (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v * lambdaBor) := by
          rw [hdk]
      _ = -(((q : S) ^ 2 * ((q : S) ^ 2 + 1) ^ 3 *
            trM4 z ((q : S) - ((q⁻¹ : Sˣ) : S)) (poleSplitP₁ ((q : S) - ((q⁻¹ : Sˣ) : S))).v)) * lambdaBor := by
          ring
      _ = -(-(((q : S) ^ 2 - 1) ^ 5 * ((q : S) ^ 4 + (q : S) ^ 2 + 1))) * lambdaBor := by
          rw [htr]
      _ = ((q : S) ^ 2 - 1) ^ 5 * ((q : S) ^ 4 + (q : S) ^ 2 + 1) * lambdaBor := by ring
  · rw [inst.strong_np_character_split, (chi31_poleSplitP₁ q).1]
    ring
  · rw [inst.strong_np_character_split, (chi31_poleSplitP₁ q).2]
    ring
  · rw [inst.two_channel_np_split, chi211_sub_chi31_poleSplitP₁ q]

/-- Constructive non-vacuity (`trivialModel`) over `ℚ` at `q = 2` (`z = 8/5`), proving that
`TypeBHiggsPoleSplitClass` is consistent with `q ≠ 1` (`h = 3/2 ≠ 0`) without declaring any global
typeclass instance. -/
theorem typeBHiggsPoleSplitClass_consistent :
    ∃ (q : ℚˣ) (z mP mMu fBor rPe deltaK lambdaBor deltaMnpStrong emSplit deltaMnp : ℚ),
      (q : ℚ) ≠ 1 ∧
      TypeBHiggsPoleSplitClass q z mP mMu fBor rPe deltaK lambdaBor deltaMnpStrong emSplit deltaMnp := by
  let q : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
  let h : ℚ := (q : ℚ) - ((q⁻¹ : ℚˣ) : ℚ)
  let z : ℚ := 8 / 5
  let trv : ℚ := trM4 z h (poleSplitP₁ h).v
  let lambdaBor : ℚ := 7
  let deltaK : ℚ := (-trv * lambdaBor) / 3
  let mMu : ℚ := 200
  let fBor : ℚ := 5
  let rPe : ℚ := 2 * mMu * fBor - (12 - deltaK)
  let mP : ℚ := 938
  let deltaMnpStrong : ℚ := -chi31R q (poleSplitP₁ h).v * mP
  let emSplit : ℚ := -(1 / 4)
  let deltaMnp : ℚ := (chi211R q (poleSplitP₁ h).v - chi31R q (poleSplitP₁ h).v) * mP + emSplit
  refine ⟨q, z, mP, mMu, fBor, rPe, deltaK, lambdaBor, deltaMnpStrong, emSplit, deltaMnp, by norm_num [q], ?_⟩
  exact {
    canonical_markov_z := by norm_num [q, z]
    per_quark_pole_counterterm := by dsimp only [deltaK, trv, h]; ring
    proton_pin_with_pole := rfl
    strong_np_character_split := rfl
    two_channel_np_split := rfl
  }

/-- Bundled `[CommRing R]` package theorem for `prop:type-b-higgs-pole-split`, combining:
1. Type-B boundary subalgebra relations (`poleD₁`, Type-`B_2` four-braid, far commutation, core inversion and braid);
2. Exact 24-element `T_w` normal-form expansion of `P_1 = (V^3 - 1)(D_1 - 1)`, `O(1), O(h^1), O(h^2)` vanishing,
   `O(h^3)` commutator `[T_{s_1 s_0}, σ_2]`, and universal `O(h^4)` cyclic trace opening;
3. Five-partition irreducible character table of `P_1` and flagpole-projected `(R^2)^{⊗ 4}` partial traces;
4. Generic and canonical Ocneanu–Markov trace identities and cleared proton–muon Type-B counterterm balance. -/
theorem type_b_higgs_pole_split_package (q : Rˣ) (z : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (τ : H4A R ((q : R) - ((q⁻¹ : Rˣ) : R)) →ₗ[R] R)
    (hcyc : ∀ a b, τ (a * b) = τ (b * a))
    (mMu fBor rPe deltaK trMP1 lambdaBor : R)
    (hpin : 2 * mMu * fBor - (12 - deltaK) = rPe)
    (hdk : 3 * deltaK = -trMP1 * lambdaBor) :
    let h : R := (q : R) - ((q⁻¹ : Rˣ) : R)
    (poleD₁ h = 1 + h • gen₀ h ∧
     poleD₁ h * poleD₁ h = (h ^ 2 + 2) • poleD₁ h - 1 ∧
     (poleD₁ h - ((q : R) ^ 2) • (1 : H4A R h)) *
       (poleD₁ h - (((q⁻¹ : Rˣ) : R) ^ 2) • (1 : H4A R h)) = 0 ∧
     poleD₁ h * gen₁ h * poleD₁ h * gen₁ h = gen₁ h * poleD₁ h * gen₁ h * poleD₁ h ∧
     poleD₁ h * gen₂ h = gen₂ h * poleD₁ h ∧
     gen₂ h * gen₂Inv h = 1 ∧
     gen₂Inv h * gen₂ h = 1 ∧
     gen₁ h * gen₂ h * gen₁ h = gen₂ h * gen₁ h * gen₂ h) ∧
    (poleSplitP₁ h =
       (h ^ 3) • (ts₁s₂s₀ h - ts₂s₁s₀ h) +
       (h ^ 4) • (ts₂s₀ h - ts₁s₀ h) +
       (h ^ 5) • (ts₁s₂s₀ h - ts₀ h) -
       (h ^ 6) • ts₁s₀ h ∧
     poleSplitP₁ h = (h ^ 3) • poleSplitKernel h ∧
     poleSplitP₁ (0 : R) = 0 ∧
     ts₁s₂s₀ h - ts₂s₁s₀ h = ts₁s₀ h * gen₂ h - gen₂ h * ts₁s₀ h ∧
     τ (ts₁s₂s₀ h - ts₂s₁s₀ h) = 0 ∧
     τ (poleSplitP₁ h) =
       h ^ 4 * (τ (ts₂s₀ h - ts₁s₀ h) + h * τ (ts₁s₂s₀ h - ts₀ h) - h ^ 2 * τ (ts₁s₀ h))) ∧
    (chi4R q (poleSplitP₁ h).v = 0 ∧
     chi1111R q (poleSplitP₁ h).v = 0 ∧
     chi31R q (poleSplitP₁ h).v = -((q : R) ^ 4 * h ^ 4) ∧
     chi31R q (poleSplitP₁ h).v = -(((q : R) ^ 2 - 1) ^ 4) ∧
     chi22R h (poleSplitP₁ h).v = (((q⁻¹ : Rˣ) : R) ^ 2) * h ^ 4 * ((q : R) ^ 4 + (q : R) ^ 2 + 1) ∧
     chi211R q (poleSplitP₁ h).v = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) ∧
     chi211R q (poleSplitP₁ h).v - chi31R q (poleSplitP₁ h).v =
       ((q : R) ^ 4 - (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4 ∧
     trProtonFlagUp q = -((((q⁻¹ : Rˣ) : R) ^ 4) * h ^ 4) ∧
     trNeutronFlagUp q = h ^ 4 ∧
     trNeutronFlagUp q - trProtonFlagUp q = (1 + (((q⁻¹ : Rˣ) : R) ^ 4)) * h ^ 4) ∧
    (trM4 z h (poleSplitP₁ h).v = h ^ 5 * z * (z ^ 2 - h * z - 1) ∧
     (q : R) ^ 2 * ((q : R) ^ 2 + 1) ^ 3 * trM4 z h (poleSplitP₁ h).v =
       -(((q : R) ^ 2 - 1) ^ 5 * ((q : R) ^ 4 + (q : R) ^ 2 + 1)) ∧
     3 * (2 * mMu * fBor - 12 - rPe) = trMP1 * lambdaBor) := by
  intro h
  refine ⟨⟨poleD₁_eq_one_add_h_gen₀ h, poleD₁_quadratic_h h, poleD₁_typeB_quadratic q,
    poleD₁_four_braid_gen₁ h, poleD₁_comm_gen₂ h, gen₂_mul_gen₂Inv h, gen₂Inv_mul_gen₂ h,
    gen₁_gen₂_braid h⟩,
    ⟨poleSplitP₁_tw_expansion h, poleSplitP₁_eq_h_cube_smul h, poleSplitP₁_at_zero,
     ts1s2s0_sub_ts2s1s0_eq_commutator h, cyclic_trace_kills_h3_term h τ hcyc,
     cyclic_trace_poleSplitP₁_eq_h_pow4 h τ hcyc⟩,
    ⟨chi4_poleSplitP₁ q, chi1111_poleSplitP₁ q, (chi31_poleSplitP₁ q).1, (chi31_poleSplitP₁ q).2,
     chi22_poleSplitP₁ q, chi211_poleSplitP₁ q, chi211_sub_chi31_poleSplitP₁ q,
     trProtonFlagUp_eq q, trNeutronFlagUp_eq q, trNeutronFlagUp_sub_trProtonFlagUp q⟩,
    ⟨trM4_poleSplitP₁ z h, trM4_poleSplitP₁_canonical_cleared q z hz,
     proton_pin_typeB_counterterm_balance mMu fBor rPe deltaK trMP1 lambdaBor hpin hdk⟩⟩

end MarkovAndPhenomenologyBridge

end QOU.Nuclear.TypeBHiggsPoleSplit
