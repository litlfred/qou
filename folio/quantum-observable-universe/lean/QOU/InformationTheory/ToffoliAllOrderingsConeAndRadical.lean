/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All-Eight-Ordering $q$-Toffoli Cone Positivity, $8\times 8 \leftrightarrow 6$-Dim Index Map, and Convention-D Radical (`qou-0pnj`)

Resolves the open algebraic and index-space items of bean `qou-0pnj` for
[`prop:toffoli-lp-stability`](../../../quantum-observable-universe/information-theory/toffoli-lp-stability.md)
purely over generic commutative rings (`[CommRing R]`), ordered commutative rings, and ordered
fields (`0` `Real.*`, `0 sorry`, `0` custom axioms).

-- Ref: [jones1987] Jones, Ann. Math. 126, 335 (1987)
-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/toffoli-lp-stability.ts
-/

set_option autoImplicit false

namespace QOU.InformationTheory

open scoped BigOperators

/-! ## §1. Exact $H_3(q)$ Toffoli Elements & $8\times 8 \leftrightarrow 6$-Dim Map (`[CommRing R]`) -/

section CommRingCore

variable {R : Type*} [CommRing R]

/-- Doubled crossing coefficients `(2c, 2d) ∈ ℤ[h]²` for strand types `ti, tj : Bool`
(`true = proton`, `false = neutron`). -/
def crossing2 (ti tj : Bool) (h : R) : R × R :=
  match ti, tj with
  | true, true => (2, 0)
  | false, false => (2, -(2 * h))
  | _, _ => (2, -h)

/-- Generator-`0` chain element `4 · (a₀, b₀)` on `(k₀, k₁, k₂)` reduced by `σ₀² = h σ₀ + 1`. -/
def chain0Scaled (k0 k1 k2 : Bool) (h : R) : R × R :=
  let (c1, d1) := crossing2 k0 k1 h
  let (c2, d2) := crossing2 k0 k2 h
  (c1 * c2 * h + c1 * d2 + d1 * c2, c1 * c2 + d1 * d2)

/-- Generator-`1` chain element `2 · (a₁, b₁)` on `(k₁, k₂)`. -/
def chain1Scaled (k1 k2 : Bool) (h : R) : R × R :=
  crossing2 k1 k2 h

/-- Scaled 6-basis normal-form vector `8 · t(k₀, k₁, k₂) ∈ R⁶` in basis
`[(), (0,), (1,), (0,1), (1,0), (0,1,0)]`. -/
def toffoli8NF (k0 k1 k2 : Bool) (h : R) : Fin 6 → R
  | 0 => (chain0Scaled k0 k1 k2 h).2 * (chain1Scaled k1 k2 h).2
  | 1 => (chain0Scaled k0 k1 k2 h).1 * (chain1Scaled k1 k2 h).2
  | 2 => (chain0Scaled k0 k1 k2 h).2 * (chain1Scaled k1 k2 h).1
  | 3 => (chain0Scaled k0 k1 k2 h).1 * (chain1Scaled k1 k2 h).1
  | 4 => 0
  | 5 => 0

/-- All 8 strand-type orderings have vanishing `σ₁σ₀` (`4`) and `σ₀σ₁σ₀` (`5`) coordinates. -/
theorem toffoli8NF_vanishes_Lminus_and_hopf (k0 k1 k2 : Bool) (h : R) :
    toffoli8NF k0 k1 k2 h 4 = 0 ∧ toffoli8NF k0 k1 k2 h 5 = 0 :=
  ⟨rfl, rfl⟩

/-- Exact $6\times 6$ $H_3(q)$ Markov–Gram matrix `G_{ij} = tr_M(b_i · b_j)` in `(z, h)` over `R`. -/
def gramMatrixZH (z h : R) : Fin 6 → Fin 6 → R
  | 0, 0 => 1
  | 0, 1 => z
  | 0, 2 => z
  | 0, 3 => z^2
  | 0, 4 => z^2
  | 0, 5 => h*z^2 + z
  | 1, 0 => z
  | 1, 1 => h*z + 1
  | 1, 2 => z^2
  | 1, 3 => h*z^2 + z
  | 1, 4 => h*z^2 + z
  | 1, 5 => h^2*z^2 + h*z + z^2
  | 2, 0 => z
  | 2, 1 => z^2
  | 2, 2 => h*z + 1
  | 2, 3 => h*z^2 + z
  | 2, 4 => h*z^2 + z
  | 2, 5 => h^2*z^2 + h*z + z^2
  | 3, 0 => z^2
  | 3, 1 => h*z^2 + z
  | 3, 2 => h*z^2 + z
  | 3, 3 => h^2*z^2 + h*z + z^2
  | 3, 4 => h^2*z^2 + 2*h*z + 1
  | 3, 5 => h^3*z^2 + h^2*z + 2*h*z^2 + z
  | 4, 0 => z^2
  | 4, 1 => h*z^2 + z
  | 4, 2 => h*z^2 + z
  | 4, 3 => h^2*z^2 + 2*h*z + 1
  | 4, 4 => h^2*z^2 + h*z + z^2
  | 4, 5 => h^3*z^2 + h^2*z + 2*h*z^2 + z
  | 5, 0 => h*z^2 + z
  | 5, 1 => h^2*z^2 + h*z + z^2
  | 5, 2 => h^2*z^2 + h*z + z^2
  | 5, 3 => h^3*z^2 + h^2*z + 2*h*z^2 + z
  | 5, 4 => h^3*z^2 + h^2*z + 2*h*z^2 + z
  | 5, 5 => h^4*z^2 + h^3*z + 3*h^2*z^2 + 3*h*z + 1

theorem gramMatrixZH_symm (z h : R) (i j : Fin 6) :
    gramMatrixZH z h i j = gramMatrixZH z h j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- Scaled traced volume `4 · V̂₀(k₀, k₁, k₂) = z · (4 a₀) + (4 b₀)`. -/
def tracedVol0_4 (k0 k1 k2 : Bool) (z h : R) : R :=
  z * (chain0Scaled k0 k1 k2 h).1 + (chain0Scaled k0 k1 k2 h).2

/-- Scaled traced volume `2 · V̂₁(k₁, k₂) = z · (2 a₁) + (2 b₁)`. -/
def tracedVol1_2 (k1 k2 : Bool) (z h : R) : R :=
  z * (chain1Scaled k1 k2 h).1 + (chain1Scaled k1 k2 h).2

/-- Diagonal $8\times 8$ transfer-matrix entry `8 · M_{k,k} = (4 V̂₀(k)) · (2 V̂₁(k))`. -/
def diagTransfer8 (k0 k1 k2 : Bool) (z h : R) : R :=
  tracedVol0_4 k0 k1 k2 z h * tracedVol1_2 k1 k2 z h

/-- Off-diagonal $8\times 8$ target-flip entry `8 · M_{m,k}`. -/
def offDiagTransfer8 (k0 k1 k2 m0 m1 m2 : Bool) (z h : R) : R :=
  tracedVol1_2 k1 k2 z h * (tracedVol0_4 k0 k1 k2 z h - tracedVol0_4 m0 m1 m2 z h) +
    tracedVol0_4 k0 k1 k2 z h * (tracedVol1_2 k1 k2 z h - tracedVol1_2 m1 m2 z h)

/-- **Exact Diagonal Index-Space Bridge (`coneRow0_eq_diagTransfer8`):**
For every strand-type ordering `(k₀, k₁, k₂) ∈ Bool³` and every `z, h : R`, row `0` of
`gramMatrixZH z h · toffoli8NF k₀ k₁ k₂ h` equals `diagTransfer8 k₀ k₁ k₂ z h` (`8 · M_{k,k}`). -/
theorem coneRow0_eq_diagTransfer8 (k0 k1 k2 : Bool) (z h : R) :
    (∑ j : Fin 6, gramMatrixZH z h 0 j * toffoli8NF k0 k1 k2 h j) =
      diagTransfer8 k0 k1 k2 z h := by
  rw [Fin.sum_univ_six]
  dsimp only [gramMatrixZH, toffoli8NF, diagTransfer8, tracedVol0_4, tracedVol1_2]
  ring

/-- **Exact Off-Diagonal Target-Flip Index-Space Bridge (`offDiagTransfer8_eq_coneRow0_diff_add_cross`):**
For any source/target pair `(k, m)`, `8 · M_{m,k}` equals row `0` of the cone difference
`gramMatrixZH z h · (toffoli8NF k - toffoli8NF m)` plus `(4 ΔV̂₀) · (2 ΔV̂₁)`. -/
theorem offDiagTransfer8_eq_coneRow0_diff_add_cross
    (k0 k1 k2 m0 m1 m2 : Bool) (z h : R) :
    offDiagTransfer8 k0 k1 k2 m0 m1 m2 z h =
      (∑ j : Fin 6,
        gramMatrixZH z h 0 j * (toffoli8NF k0 k1 k2 h j - toffoli8NF m0 m1 m2 h j)) +
      (tracedVol0_4 k0 k1 k2 z h - tracedVol0_4 m0 m1 m2 z h) *
        (tracedVol1_2 k1 k2 z h - tracedVol1_2 m1 m2 z h) := by
  have hk := coneRow0_eq_diagTransfer8 k0 k1 k2 z h
  have hm := coneRow0_eq_diagTransfer8 m0 m1 m2 z h
  have hsub :
      (∑ j : Fin 6,
        gramMatrixZH z h 0 j * (toffoli8NF k0 k1 k2 h j - toffoli8NF m0 m1 m2 h j)) =
      diagTransfer8 k0 k1 k2 z h - diagTransfer8 m0 m1 m2 z h := by
    simp_rw [mul_sub, Finset.sum_sub_distrib, hk, hm]
  rw [hsub]
  unfold offDiagTransfer8 diagTransfer8
  ring

/-- **Algebraic Origin of the Antisymmetry Defect (`antisymmetry_defect8_eq_four_h_sq_z`):**
Summing the `6 ↔ 7` target-flip entries `(true, true, false) ↔ (true, true, true)` cancels the
linear cone-row difference identically and leaves `8(P_{6,7} + P_{7,6}) = 4 h² z`. -/
theorem antisymmetry_defect8_eq_four_h_sq_z (z h : R) :
    offDiagTransfer8 true true true true true false z h +
      offDiagTransfer8 true true false true true true z h = 4 * h ^ 2 * z := by
  unfold offDiagTransfer8 tracedVol0_4 tracedVol1_2 chain0Scaled chain1Scaled crossing2
  ring

/-! ## §2. Convention-D $(1^3)$ Radical & Non-Degenerate Quotient Orthogonality (`[CommRing R]`) -/

/-- Denominator-cleared convention-D Markov–Gram matrix `(q² + 1)² · G_D(q)` in `ℤ[q]`. -/
def gramConvDCleared (q : R) : Fin 6 → Fin 6 → R
  | 0, 0 => q^4 + 2*q^2 + 1
  | 0, 1 => q^5 + q^3
  | 0, 2 => q^5 + q^3
  | 0, 3 => q^6
  | 0, 4 => q^6
  | 0, 5 => q^7 + q^3
  | 1, 0 => q^5 + q^3
  | 1, 1 => q^6 + q^4 + q^2 + 1
  | 1, 2 => q^6
  | 1, 3 => q^7 + q^3
  | 1, 4 => q^7 + q^3
  | 1, 5 => q^8 + q^4 - q^2
  | 2, 0 => q^5 + q^3
  | 2, 1 => q^6
  | 2, 2 => q^6 + q^4 + q^2 + 1
  | 2, 3 => q^7 + q^3
  | 2, 4 => q^7 + q^3
  | 2, 5 => q^8 + q^4 - q^2
  | 3, 0 => q^6
  | 3, 1 => q^7 + q^3
  | 3, 2 => q^7 + q^3
  | 3, 3 => q^8 + q^4 - q^2
  | 3, 4 => q^8 + 2*q^4 + 1
  | 3, 5 => q^9 + q^5 - q^3 + q
  | 4, 0 => q^6
  | 4, 1 => q^7 + q^3
  | 4, 2 => q^7 + q^3
  | 4, 3 => q^8 + 2*q^4 + 1
  | 4, 4 => q^8 + q^4 - q^2
  | 4, 5 => q^9 + q^5 - q^3 + q
  | 5, 0 => q^7 + q^3
  | 5, 1 => q^8 + q^4 - q^2
  | 5, 2 => q^8 + q^4 - q^2
  | 5, 3 => q^9 + q^5 - q^3 + q
  | 5, 4 => q^9 + q^5 - q^3 + q
  | 5, 5 => q^10 + q^6 + 2*q^2

/-- Antisymmetric $(1^3)$ Young idempotent radical generator `v_{(1^3)}(q) = (q³, -q², -q², q, q, -1)`. -/
def antisymVec (q : R) : Fin 6 → R
  | 0 => q ^ 3
  | 1 => -(q ^ 2)
  | 2 => -(q ^ 2)
  | 3 => q
  | 4 => q
  | 5 => -1

theorem gramConvDCleared_symm (q : R) (i j : Fin 6) :
    gramConvDCleared q i j = gramConvDCleared q j i := by
  fin_cases i <;> fin_cases j <;> rfl

/-- **Exact Convention-D Gram Radical Identity (`gramConvDCleared_mul_antisymVec_eq_zero`):**
Over any commutative ring `R`, `gramConvDCleared q` annihilates `antisymVec q` in every row. -/
theorem gramConvDCleared_mul_antisymVec_eq_zero (q : R) (i : Fin 6) :
    (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0 := by
  fin_cases i <;>
  · rw [Fin.sum_univ_six]
    dsimp only [gramConvDCleared, antisymVec]
    ring

/-- **Radical Orthogonality of Every Cone Vector (`coneConvDCleared_orthogonal_to_antisymRadical`):**
For every NF coordinate vector `v : Fin 6 → R`, `gramConvDCleared q · v` is orthogonal to `antisymVec q`. -/
theorem coneConvDCleared_orthogonal_to_antisymRadical (q : R) (v : Fin 6 → R) :
    (∑ i : Fin 6, antisymVec q i * (∑ j : Fin 6, gramConvDCleared q i j * v j)) = 0 := by
  calc
    (∑ i : Fin 6, antisymVec q i * (∑ j : Fin 6, gramConvDCleared q i j * v j))
      = ∑ j : Fin 6, v j * (∑ i : Fin 6, gramConvDCleared q j i * antisymVec q i) := by
          simp_rw [Fin.sum_univ_six]
          dsimp only [gramConvDCleared, antisymVec]
          ring
    _ = ∑ j : Fin 6, v j * 0 := by
          refine Finset.sum_congr rfl (fun j _ => ?_)
          rw [gramConvDCleared_mul_antisymVec_eq_zero q j]
    _ = 0 := by simp

/-- Denominator-cleared Toffoli NF vector `8 · q³ · t(k₀, k₁, k₂, q)` in `ℤ[q]⁶`. -/
def toffoli8NFCleared (k0 k1 k2 : Bool) (q : R) : Fin 6 → R :=
  let hq := q ^ 2 - 1
  match k0, k1, k2 with
  | false, false, false => fun
      | 0 => -(8 * hq ^ 3 + 8 * q ^ 2 * hq)
      | 1 => 8 * q * hq ^ 2
      | 2 => 8 * q * hq ^ 2 + 8 * q ^ 3
      | 3 => -(8 * q ^ 2 * hq)
      | 4 => 0
      | 5 => 0
  | false, false, true => fun
      | 0 => -(2 * hq ^ 3 + 4 * q ^ 2 * hq)
      | 1 => 2 * q * hq ^ 2
      | 2 => 4 * q * hq ^ 2 + 8 * q ^ 3
      | 3 => -(4 * q ^ 2 * hq)
      | 4 => 0
      | 5 => 0
  | false, true, false => fun
      | 0 => -(2 * hq ^ 3 + 4 * q ^ 2 * hq)
      | 1 => 2 * q * hq ^ 2
      | 2 => 4 * q * hq ^ 2 + 8 * q ^ 3
      | 3 => -(4 * q ^ 2 * hq)
      | 4 => 0
      | 5 => 0
  | false, true, true => fun
      | 0 => 0
      | 1 => 0
      | 2 => 2 * q * hq ^ 2 + 8 * q ^ 3
      | 3 => 0
      | 4 => 0
      | 5 => 0
  | true, false, false => fun
      | 0 => -(2 * hq ^ 3 + 8 * q ^ 2 * hq)
      | 1 => 0
      | 2 => 2 * q * hq ^ 2 + 8 * q ^ 3
      | 3 => 0
      | 4 => 0
      | 5 => 0
  | true, false, true => fun
      | 0 => -(4 * q ^ 2 * hq)
      | 1 => -(2 * q * hq ^ 2)
      | 2 => 8 * q ^ 3
      | 3 => 4 * q ^ 2 * hq
      | 4 => 0
      | 5 => 0
  | true, true, false => fun
      | 0 => -(4 * q ^ 2 * hq)
      | 1 => -(2 * q * hq ^ 2)
      | 2 => 8 * q ^ 3
      | 3 => 4 * q ^ 2 * hq
      | 4 => 0
      | 5 => 0
  | true, true, true => fun
      | 0 => 0
      | 1 => 0
      | 2 => 8 * q ^ 3
      | 3 => 8 * q ^ 2 * hq
      | 4 => 0
      | 5 => 0

end CommRingCore

/-! ## §3. Strict Positivity of All $8 \times 6 = 48$ Cone Entries on $q > 1$ -/

section OrderedConePositivity

private lemma coneConvDCleared_pos_k0
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared false false false (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (16 + 32 * u + 48 * u ^ 2 + 32 * u ^ 3 + 8 * u ^ 4) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (8 + 8 * u) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (32 + 128 * u + 272 * u ^ 2 + 368 * u ^ 3 + 320 * u ^ 4 + 176 * u ^ 5 + 56 * u ^ 6 + 8 * u ^ 7) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (16 + 96 * u + 272 * u ^ 2 + 480 * u ^ 3 + 568 * u ^ 4 + 448 * u ^ 5 + 224 * u ^ 6 + 64 * u ^ 7 + 8 * u ^ 8) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (16 + 48 * u + 56 * u ^ 2 + 32 * u ^ 3 + 8 * u ^ 4) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared false false false (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared false false false (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared false false false (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared false false false (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared false false false (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared false false false (1 + u) 5) =
        (8 + 40 * u + 80 * u ^ 2 + 80 * u ^ 3 + 40 * u ^ 4 + 8 * u ^ 5) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k1
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared false false true (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (16 + 72 * u + 180 * u ^ 2 + 288 * u ^ 3 + 316 * u ^ 4 + 236 * u ^ 5 + 114 * u ^ 6 + 32 * u ^ 7 + 4 * u ^ 8) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (8 + 40 * u + 112 * u ^ 2 + 208 * u ^ 3 + 272 * u ^ 4 + 256 * u ^ 5 + 168 * u ^ 6 + 72 * u ^ 7 + 18 * u ^ 8 + 2 * u ^ 9) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (32 + 160 * u + 408 * u ^ 2 + 672 * u ^ 3 + 774 * u ^ 4 + 642 * u ^ 5 + 378 * u ^ 6 + 150 * u ^ 7 + 36 * u ^ 8 + 4 * u ^ 9) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (16 + 112 * u + 360 * u ^ 2 + 704 * u ^ 3 + 932 * u ^ 4 + 876 * u ^ 5 + 594 * u ^ 6 + 288 * u ^ 7 + 96 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (16 + 88 * u + 252 * u ^ 2 + 480 * u ^ 3 + 652 * u ^ 4 + 652 * u ^ 5 + 482 * u ^ 6 + 256 * u ^ 7 + 92 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared false false true (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared false false true (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared false false true (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared false false true (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared false false true (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared false false true (1 + u) 5) =
        (8 + 72 * u + 296 * u ^ 2 + 736 * u ^ 3 + 1234 * u ^ 4 + 1470 * u ^ 5 + 1274 * u ^ 6 + 806 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k2
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared false true false (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (16 + 72 * u + 180 * u ^ 2 + 288 * u ^ 3 + 316 * u ^ 4 + 236 * u ^ 5 + 114 * u ^ 6 + 32 * u ^ 7 + 4 * u ^ 8) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (8 + 40 * u + 112 * u ^ 2 + 208 * u ^ 3 + 272 * u ^ 4 + 256 * u ^ 5 + 168 * u ^ 6 + 72 * u ^ 7 + 18 * u ^ 8 + 2 * u ^ 9) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (32 + 160 * u + 408 * u ^ 2 + 672 * u ^ 3 + 774 * u ^ 4 + 642 * u ^ 5 + 378 * u ^ 6 + 150 * u ^ 7 + 36 * u ^ 8 + 4 * u ^ 9) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (16 + 112 * u + 360 * u ^ 2 + 704 * u ^ 3 + 932 * u ^ 4 + 876 * u ^ 5 + 594 * u ^ 6 + 288 * u ^ 7 + 96 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (16 + 88 * u + 252 * u ^ 2 + 480 * u ^ 3 + 652 * u ^ 4 + 652 * u ^ 5 + 482 * u ^ 6 + 256 * u ^ 7 + 92 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared false true false (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared false true false (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared false true false (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared false true false (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared false true false (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared false true false (1 + u) 5) =
        (8 + 72 * u + 296 * u ^ 2 + 736 * u ^ 3 + 1234 * u ^ 4 + 1470 * u ^ 5 + 1274 * u ^ 6 + 806 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k3
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared false true true (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (16 + 112 * u + 360 * u ^ 2 + 704 * u ^ 3 + 932 * u ^ 4 + 876 * u ^ 5 + 594 * u ^ 6 + 288 * u ^ 7 + 96 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (8 + 72 * u + 296 * u ^ 2 + 736 * u ^ 3 + 1234 * u ^ 4 + 1470 * u ^ 5 + 1274 * u ^ 6 + 806 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (32 + 192 * u + 592 * u ^ 2 + 1200 * u ^ 3 + 1736 * u ^ 4 + 1856 * u ^ 5 + 1484 * u ^ 6 + 884 * u ^ 7 + 384 * u ^ 8 + 116 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (16 + 128 * u + 496 * u ^ 2 + 1232 * u ^ 3 + 2172 * u ^ 4 + 2840 * u ^ 5 + 2804 * u ^ 6 + 2096 * u ^ 7 + 1174 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (16 + 128 * u + 496 * u ^ 2 + 1232 * u ^ 3 + 2172 * u ^ 4 + 2840 * u ^ 5 + 2804 * u ^ 6 + 2096 * u ^ 7 + 1174 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared false true true (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared false true true (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared false true true (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared false true true (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared false true true (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared false true true (1 + u) 5) =
        (8 + 104 * u + 536 * u ^ 2 + 1616 * u ^ 3 + 3314 * u ^ 4 + 4966 * u ^ 5 + 5630 * u ^ 6 + 4898 * u ^ 7 + 3270 * u ^ 8 + 1654 * u ^ 9 + 616 * u ^ 10 + 160 * u ^ 11 + 26 * u ^ 12 + 2 * u ^ 13) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k4
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared true false false (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (16 + 48 * u + 72 * u ^ 2 + 64 * u ^ 3 + 36 * u ^ 4 + 12 * u ^ 5 + 2 * u ^ 6) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (8 + 40 * u + 88 * u ^ 2 + 112 * u ^ 3 + 90 * u ^ 4 + 46 * u ^ 5 + 14 * u ^ 6 + 2 * u ^ 7) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (32 + 160 * u + 384 * u ^ 2 + 576 * u ^ 3 + 592 * u ^ 4 + 432 * u ^ 5 + 224 * u ^ 6 + 80 * u ^ 7 + 18 * u ^ 8 + 2 * u ^ 9) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (16 + 112 * u + 360 * u ^ 2 + 704 * u ^ 3 + 932 * u ^ 4 + 876 * u ^ 5 + 594 * u ^ 6 + 288 * u ^ 7 + 96 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (16 + 112 * u + 360 * u ^ 2 + 704 * u ^ 3 + 932 * u ^ 4 + 876 * u ^ 5 + 594 * u ^ 6 + 288 * u ^ 7 + 96 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared true false false (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared true false false (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared true false false (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared true false false (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared true false false (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared true false false (1 + u) 5) =
        (8 + 72 * u + 296 * u ^ 2 + 736 * u ^ 3 + 1234 * u ^ 4 + 1470 * u ^ 5 + 1274 * u ^ 6 + 806 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k5
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared true false true (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (16 + 88 * u + 252 * u ^ 2 + 480 * u ^ 3 + 652 * u ^ 4 + 652 * u ^ 5 + 482 * u ^ 6 + 256 * u ^ 7 + 92 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (8 + 72 * u + 272 * u ^ 2 + 640 * u ^ 3 + 1052 * u ^ 4 + 1260 * u ^ 5 + 1120 * u ^ 6 + 736 * u ^ 7 + 348 * u ^ 8 + 112 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (32 + 192 * u + 568 * u ^ 2 + 1104 * u ^ 3 + 1554 * u ^ 4 + 1646 * u ^ 5 + 1330 * u ^ 6 + 814 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (16 + 128 * u + 496 * u ^ 2 + 1232 * u ^ 3 + 2172 * u ^ 4 + 2840 * u ^ 5 + 2804 * u ^ 6 + 2096 * u ^ 7 + 1174 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (16 + 152 * u + 604 * u ^ 2 + 1456 * u ^ 3 + 2452 * u ^ 4 + 3064 * u ^ 5 + 2916 * u ^ 6 + 2128 * u ^ 7 + 1178 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared true false true (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared true false true (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared true false true (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared true false true (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared true false true (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared true false true (1 + u) 5) =
        (8 + 104 * u + 536 * u ^ 2 + 1616 * u ^ 3 + 3314 * u ^ 4 + 4966 * u ^ 5 + 5630 * u ^ 6 + 4898 * u ^ 7 + 3270 * u ^ 8 + 1654 * u ^ 9 + 616 * u ^ 10 + 160 * u ^ 11 + 26 * u ^ 12 + 2 * u ^ 13) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k6
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared true true false (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (16 + 88 * u + 252 * u ^ 2 + 480 * u ^ 3 + 652 * u ^ 4 + 652 * u ^ 5 + 482 * u ^ 6 + 256 * u ^ 7 + 92 * u ^ 8 + 20 * u ^ 9 + 2 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (8 + 72 * u + 272 * u ^ 2 + 640 * u ^ 3 + 1052 * u ^ 4 + 1260 * u ^ 5 + 1120 * u ^ 6 + 736 * u ^ 7 + 348 * u ^ 8 + 112 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (32 + 192 * u + 568 * u ^ 2 + 1104 * u ^ 3 + 1554 * u ^ 4 + 1646 * u ^ 5 + 1330 * u ^ 6 + 814 * u ^ 7 + 366 * u ^ 8 + 114 * u ^ 9 + 22 * u ^ 10 + 2 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (16 + 128 * u + 496 * u ^ 2 + 1232 * u ^ 3 + 2172 * u ^ 4 + 2840 * u ^ 5 + 2804 * u ^ 6 + 2096 * u ^ 7 + 1174 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (16 + 152 * u + 604 * u ^ 2 + 1456 * u ^ 3 + 2452 * u ^ 4 + 3064 * u ^ 5 + 2916 * u ^ 6 + 2128 * u ^ 7 + 1178 * u ^ 8 + 480 * u ^ 9 + 136 * u ^ 10 + 24 * u ^ 11 + 2 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared true true false (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared true true false (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared true true false (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared true true false (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared true true false (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared true true false (1 + u) 5) =
        (8 + 104 * u + 536 * u ^ 2 + 1616 * u ^ 3 + 3314 * u ^ 4 + 4966 * u ^ 5 + 5630 * u ^ 6 + 4898 * u ^ 7 + 3270 * u ^ 8 + 1654 * u ^ 9 + 616 * u ^ 10 + 160 * u ^ 11 + 26 * u ^ 12 + 2 * u ^ 13) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm

private lemma coneConvDCleared_pos_k7
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {u : R} (hu : 0 < u) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared (1 + u) i j * toffoli8NFCleared true true true (1 + u) j := by
  fin_cases i <;> rw [Fin.sum_univ_six]
  · have h_eq :
        (gramConvDCleared (1 + u) 0 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 0 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 0 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 0 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 0 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 0 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (16 + 128 * u + 480 * u ^ 2 + 1120 * u ^ 3 + 1800 * u ^ 4 + 2064 * u ^ 5 + 1688 * u ^ 6 + 960 * u ^ 7 + 360 * u ^ 8 + 80 * u ^ 9 + 8 * u ^ 10) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 1 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 1 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 1 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 1 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 1 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 1 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (8 + 104 * u + 528 * u ^ 2 + 1520 * u ^ 3 + 2880 * u ^ 4 + 3856 * u ^ 5 + 3752 * u ^ 6 + 2648 * u ^ 7 + 1320 * u ^ 8 + 440 * u ^ 9 + 88 * u ^ 10 + 8 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 2 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 2 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 2 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 2 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 2 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 2 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (32 + 224 * u + 800 * u ^ 2 + 1888 * u ^ 3 + 3200 * u ^ 4 + 4032 * u ^ 5 + 3808 * u ^ 6 + 2656 * u ^ 7 + 1320 * u ^ 8 + 440 * u ^ 9 + 88 * u ^ 10 + 8 * u ^ 11) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 3 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 3 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 3 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 3 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 3 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 3 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (16 + 144 * u + 680 * u ^ 2 + 2080 * u ^ 3 + 4408 * u ^ 4 + 6736 * u ^ 5 + 7608 * u ^ 6 + 6400 * u ^ 7 + 3968 * u ^ 8 + 1760 * u ^ 9 + 528 * u ^ 10 + 96 * u ^ 11 + 8 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 4 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 4 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 4 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 4 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 4 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 4 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (16 + 192 * u + 896 * u ^ 2 + 2528 * u ^ 3 + 4968 * u ^ 4 + 7184 * u ^ 5 + 7832 * u ^ 6 + 6464 * u ^ 7 + 3976 * u ^ 8 + 1760 * u ^ 9 + 528 * u ^ 10 + 96 * u ^ 11 + 8 * u ^ 12) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm
  · have h_eq :
        (gramConvDCleared (1 + u) 5 0 * toffoli8NFCleared true true true (1 + u) 0 +
         gramConvDCleared (1 + u) 5 1 * toffoli8NFCleared true true true (1 + u) 1 +
         gramConvDCleared (1 + u) 5 2 * toffoli8NFCleared true true true (1 + u) 2 +
         gramConvDCleared (1 + u) 5 3 * toffoli8NFCleared true true true (1 + u) 3 +
         gramConvDCleared (1 + u) 5 4 * toffoli8NFCleared true true true (1 + u) 4 +
         gramConvDCleared (1 + u) 5 5 * toffoli8NFCleared true true true (1 + u) 5) =
        (8 + 136 * u + 800 * u ^ 2 + 2752 * u ^ 3 + 6488 * u ^ 4 + 11144 * u ^ 5 + 14344 * u ^ 6 + 14008 * u ^ 7 + 10368 * u ^ 8 + 5728 * u ^ 9 + 2288 * u ^ 10 + 624 * u ^ 11 + 104 * u ^ 12 + 8 * u ^ 13) := by
      dsimp only [gramConvDCleared, toffoli8NFCleared]
      ring
    exact lt_of_lt_of_eq (by positivity) h_eq.symm


/-- Over any ordered commutative ring `R`, every entry `(i : Fin 6)` of
`gramConvDCleared q · toffoli8NFCleared k₀ k₁ k₂ q` is strictly positive whenever `1 < q`. -/
theorem coneConvDCleared_pos_of_one_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 1 < q) (k0 k1 k2 : Bool) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j := by
  set u : R := q - 1
  have hu : 0 < u := sub_pos.mpr hq
  have hqu : q = 1 + u := by unfold u; ring
  rw [hqu]
  cases k0 <;> cases k1 <;> cases k2
  · exact coneConvDCleared_pos_k0 hu i
  · exact coneConvDCleared_pos_k1 hu i
  · exact coneConvDCleared_pos_k2 hu i
  · exact coneConvDCleared_pos_k3 hu i
  · exact coneConvDCleared_pos_k4 hu i
  · exact coneConvDCleared_pos_k5 hu i
  · exact coneConvDCleared_pos_k6 hu i
  · exact coneConvDCleared_pos_k7 hu i

/-- Exact convention-D Markov–Gram matrix `G_D(q)` over any field `F`. -/
def gramConvD {F : Type*} [Field F] (q : F) : Fin 6 → Fin 6 → F :=
  gramMatrixZH (q ^ 3 / (q ^ 2 + 1)) (q - 1 / q)

/-- Exact unscaled $6$-basis Toffoli coordinate vector `t(k₀, k₁, k₂, q)` over any field `F`. -/
def toffoliNF {F : Type*} [Field F] (k0 k1 k2 : Bool) (q : F) : Fin 6 → F :=
  fun j => toffoli8NF k0 k1 k2 (q - 1 / q) j / 8

set_option maxHeartbeats 1600000 in
theorem gramConvD_eq_cleared {F : Type*} [Field F] {q : F}
    (hq : q ≠ 0) (hd : q ^ 2 + 1 ≠ 0) (i j : Fin 6) :
    gramConvD q i j = gramConvDCleared q i j / (q ^ 2 + 1) ^ 2 := by
  have ev : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ hd
  have eu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  fin_cases i <;> fin_cases j <;>
  · dsimp only [gramConvD, gramMatrixZH, gramConvDCleared]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, one_mul]
    first
      | ring1
      | linear_combination (-2*q^4*(q ^ 2 + 1)⁻¹ + 2*q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - q^2*(q ^ 2 + 1)⁻¹ - (q ^ 2 + 1)⁻¹ - 1) * ev + (-2*q^6*(q ^ 2 + 1)⁻¹^2 + q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^4*(q ^ 2 + 1)⁻¹^2 - 2*q^2*(q ^ 2 + 1)⁻¹^2) * eu
      | linear_combination (-q^2*(q ^ 2 + 1)⁻¹ - (q ^ 2 + 1)⁻¹ - 1) * ev
      | linear_combination (-q^3*(q ^ 2 + 1)⁻¹) * ev
      | linear_combination (-q^3*(q ^ 2 + 1)⁻¹) * ev + (-q^5*(q ^ 2 + 1)⁻¹^2) * eu
      | linear_combination (-q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - q^2*(q ^ 2 + 1)⁻¹ - (q ^ 2 + 1)⁻¹ - 1) * ev + (-q^4*(q ^ 2 + 1)⁻¹^2 - q^2*(q ^ 2 + 1)⁻¹^2) * eu
      | linear_combination (-q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹*(q ^ 2 + 1)⁻¹) * ev + (-2*q^6*(q ^ 2 + 1)⁻¹^2 + q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^2*(q ^ 2 + 1)⁻¹^2) * eu
      | linear_combination (-q^5*(q ^ 2 + 1)⁻¹ + 2*q^4*q⁻¹*(q ^ 2 + 1)⁻¹ - q^3*q⁻¹^2*(q ^ 2 + 1)⁻¹ - q^3*(q ^ 2 + 1)⁻¹) * ev + (-3*q^7*(q ^ 2 + 1)⁻¹^2 + 3*q^6*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^5*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q^5*(q ^ 2 + 1)⁻¹^2 - 2*q^3*(q ^ 2 + 1)⁻¹^2 + q^2*q⁻¹*(q ^ 2 + 1)⁻¹^2 + q*(q ^ 2 + 1)⁻¹^2) * eu
      | linear_combination (-q^6*(q ^ 2 + 1)⁻¹ + 3*q^5*q⁻¹*(q ^ 2 + 1)⁻¹ - 3*q^4*q⁻¹^2*(q ^ 2 + 1)⁻¹ - 3*q^4*(q ^ 2 + 1)⁻¹ + q^3*q⁻¹^3*(q ^ 2 + 1)⁻¹ + 3*q^3*q⁻¹*(q ^ 2 + 1)⁻¹ - q^2*(q ^ 2 + 1)⁻¹ - (q ^ 2 + 1)⁻¹ - 1) * ev + (-4*q^8*(q ^ 2 + 1)⁻¹^2 + 6*q^7*q⁻¹*(q ^ 2 + 1)⁻¹^2 - 4*q^6*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - 3*q^6*(q ^ 2 + 1)⁻¹^2 + q^5*q⁻¹^3*(q ^ 2 + 1)⁻¹^2 + 2*q^5*q⁻¹*(q ^ 2 + 1)⁻¹^2 - 4*q^4*(q ^ 2 + 1)⁻¹^2 + 3*q^3*q⁻¹*(q ^ 2 + 1)⁻¹^2 - q^2*q⁻¹^2*(q ^ 2 + 1)⁻¹^2 - q*q⁻¹*(q ^ 2 + 1)⁻¹^2 - (q ^ 2 + 1)⁻¹^2) * eu

set_option maxHeartbeats 1600000 in
theorem toffoliNF_eq_cleared {F : Type*} [Field F] {q : F}
    (hq : q ≠ 0) (h8 : (8 : F) ≠ 0) (k0 k1 k2 : Bool) (j : Fin 6) :
    toffoliNF k0 k1 k2 q j = toffoli8NFCleared k0 k1 k2 q j / (8 * q ^ 3) := by
  have et : (8 : F) * (8 : F)⁻¹ = 1 := mul_inv_cancel₀ h8
  have eu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  cases k0 <;> cases k1 <;> cases k2 <;> fin_cases j <;>
  · dsimp only [toffoliNF, toffoli8NF, toffoli8NFCleared, chain0Scaled, chain1Scaled, crossing2]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, one_mul]
    first
      | ring1
      | linear_combination (-2*q^4*(8 : F)⁻¹*q⁻¹^2 - 2*q^3*(8 : F)⁻¹*q⁻¹ + 4*q^2*(8 : F)⁻¹*q⁻¹^2 - 2*q^2*(8 : F)⁻¹ + 4*q*(8 : F)⁻¹*q⁻¹ - 2*(8 : F)⁻¹*q⁻¹^2) * eu
      | linear_combination (-2*q^4*(8 : F)⁻¹*q⁻¹^2 - 2*q^3*(8 : F)⁻¹*q⁻¹ - 4*q^2*(8 : F)⁻¹*q⁻¹^2 - 2*q^2*(8 : F)⁻¹ - 4*q*(8 : F)⁻¹*q⁻¹ - 2*(8 : F)⁻¹*q⁻¹^2 - 8*(8 : F)⁻¹) * eu
      | linear_combination (-4*q^3*(8 : F)⁻¹*q⁻¹^2 - 4*q^2*(8 : F)⁻¹*q⁻¹ + 4*q*(8 : F)⁻¹*q⁻¹^2 - 4*q*(8 : F)⁻¹ + 4*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (-4*q^4*(8 : F)⁻¹*q⁻¹^2 - 4*q^3*(8 : F)⁻¹*q⁻¹ - 4*q^2*(8 : F)⁻¹ - 4*(8 : F)⁻¹*q⁻¹^2 - 8*(8 : F)⁻¹) * eu
      | linear_combination (-8*q^2*(8 : F)⁻¹*q⁻¹^2 - 8*q*(8 : F)⁻¹*q⁻¹ - 8*(8 : F)⁻¹) * eu
      | linear_combination (-8*q^3*(8 : F)⁻¹*q⁻¹^2 - 8*q^2*(8 : F)⁻¹*q⁻¹ + 8*q*(8 : F)⁻¹*q⁻¹^2 - 8*q*(8 : F)⁻¹ + 8*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (-8*q^4*(8 : F)⁻¹*q⁻¹^2 - 8*q^3*(8 : F)⁻¹*q⁻¹ + 16*q^2*(8 : F)⁻¹*q⁻¹^2 - 8*q^2*(8 : F)⁻¹ + 16*q*(8 : F)⁻¹*q⁻¹ - 8*(8 : F)⁻¹*q⁻¹^2) * eu
      | linear_combination (-8*q^4*(8 : F)⁻¹*q⁻¹^2 - 8*q^3*(8 : F)⁻¹*q⁻¹ + 8*q^2*(8 : F)⁻¹*q⁻¹^2 - 8*q^2*(8 : F)⁻¹ + 8*q*(8 : F)⁻¹*q⁻¹ - 8*(8 : F)⁻¹*q⁻¹^2 - 8*(8 : F)⁻¹) * eu
      | linear_combination (2*q^4*(8 : F)⁻¹*q⁻¹^2 + 2*q^3*(8 : F)⁻¹*q⁻¹ - 4*q^2*(8 : F)⁻¹*q⁻¹^2 + 2*q^2*(8 : F)⁻¹ - 4*q*(8 : F)⁻¹*q⁻¹ + 2*(8 : F)⁻¹*q⁻¹^2) * eu
      | linear_combination (2*q^5*(8 : F)⁻¹*q⁻¹^2 + 2*q^4*(8 : F)⁻¹*q⁻¹ + 2*q^3*(8 : F)⁻¹*q⁻¹^2 + 2*q^3*(8 : F)⁻¹ + 2*q^2*(8 : F)⁻¹*q⁻¹ - 2*q*(8 : F)⁻¹*q⁻¹^2 + 8*q*(8 : F)⁻¹ - 8*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (2*q^5*(8 : F)⁻¹*q⁻¹^2 + 2*q^4*(8 : F)⁻¹*q⁻¹ - 2*q^3*(8 : F)⁻¹*q⁻¹^2 + 2*q^3*(8 : F)⁻¹ - 2*q^2*(8 : F)⁻¹*q⁻¹ + 2*q*(8 : F)⁻¹*q⁻¹^2 + 4*q*(8 : F)⁻¹ - 4*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (4*q^3*(8 : F)⁻¹*q⁻¹^2 + 4*q^2*(8 : F)⁻¹*q⁻¹ - 4*q*(8 : F)⁻¹*q⁻¹^2 + 4*q*(8 : F)⁻¹ - 4*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (8*q^3*(8 : F)⁻¹*q⁻¹^2 + 8*q^2*(8 : F)⁻¹*q⁻¹ - 8*q*(8 : F)⁻¹*q⁻¹^2 + 8*q*(8 : F)⁻¹ - 8*(8 : F)⁻¹*q⁻¹) * eu
      | linear_combination (8*q^5*(8 : F)⁻¹*q⁻¹^2 + 8*q^4*(8 : F)⁻¹*q⁻¹ - 16*q^3*(8 : F)⁻¹*q⁻¹^2 + 8*q^3*(8 : F)⁻¹ - 16*q^2*(8 : F)⁻¹*q⁻¹ + 16*q*(8 : F)⁻¹*q⁻¹^2 + 8*q*(8 : F)⁻¹ - 8*(8 : F)⁻¹*q⁻¹) * eu

/-- **Canonical Convention-D Toffoli LP-Cone Theorem (`toffoli_all_eight_orderings_cone_pos_of_one_lt`):**
Over any ordered field `F` and every substrate parameter `1 < q`, all $6$ Markov–Gram cone
components `(G_D(q) · t(k₀, k₁, k₂, q))_i` are **strictly positive** across all $8$ strand-type
orderings `(k₀, k₁, k₂) : Bool³`. -/
-- Label: prop:toffoli-lp-stability
-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/toffoli-lp-stability.ts
theorem toffoli_all_eight_orderings_cone_pos_of_one_lt
    {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    {q : F} (hq : 1 < q) (k0 k1 k2 : Bool) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramConvD q i j * toffoliNF k0 k1 k2 q j := by
  have hq0 : (0 : F) < q := lt_trans zero_lt_one hq
  have hq_ne : q ≠ 0 := ne_of_gt hq0
  have hd_pos : (0 : F) < q ^ 2 + 1 := by positivity
  have hd_ne : q ^ 2 + 1 ≠ 0 := ne_of_gt hd_pos
  have h8_pos : (0 : F) < 8 := by norm_num
  have h8_ne : (8 : F) ≠ 0 := ne_of_gt h8_pos
  have hden_pos : (0 : F) < 8 * q ^ 3 * (q ^ 2 + 1) ^ 2 := by positivity
  have h_num : 0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j :=
    coneConvDCleared_pos_of_one_lt hq k0 k1 k2 i
  have h_rel :
      (∑ j : Fin 6, gramConvD q i j * toffoliNF k0 k1 k2 q j) =
      (∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) /
        (8 * q ^ 3 * (q ^ 2 + 1) ^ 2) := by
    have hterm : ∀ j : Fin 6,
        gramConvD q i j * toffoliNF k0 k1 k2 q j =
          (gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) *
            ((8 * q ^ 3 * (q ^ 2 + 1) ^ 2)⁻¹) := by
      intro j
      rw [gramConvD_eq_cleared hq_ne hd_ne i j, toffoliNF_eq_cleared hq_ne h8_ne k0 k1 k2 j]
      simp only [div_eq_mul_inv, mul_inv]
      ring
    simp_rw [hterm, Fin.sum_univ_six, div_eq_mul_inv]
    ring
  rw [h_rel]
  exact div_pos h_num hden_pos

end OrderedConePositivity

end QOU.InformationTheory
