import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic
import QOU.Core.QStep

/-!
# Closed form for the weak-vertex form factor `W(q) = tr_M((σ₀σ₁)⁵)` in `H₃(q)`

`rem:hadron-half-life-fermi` lists the weak-vertex form factor — the canonical Markov trace of
the `T(3,5)` torus braid `(σ₀σ₁)⁵ ∈ H₃(q)` — as an *open computation*, and `prop:hadron-half-life`'s
Lean (`BetaRateData.W2`, PR #6631) carries it as positive data with no closed form.  This file
supplies the closed form, derived through the Wedderburn decomposition of `H₃(q)`:

    W(q) = tr_M((σ₀σ₁)⁵) = q² (q¹² + q⁸ − 1) / (q² + 1)²          (convention D)

## The derivation, and what each theorem carries

`H₃(q) ≅ K ⊕ M₂(K) ⊕ K` (Wedderburn), with the trivial block `σᵢ ↦ q`, the sign block
`σᵢ ↦ −q⁻¹`, and the two-dimensional block in Young seminormal form — the same matrices as
`QOU.Archimedean.HeckeH3.stdRep3_gen0/1`, re-stated here over a generic field because the
convention-D Markov parameter `z = q³/(q² + 1)` needs `(q² + 1)⁻¹`, which the Laurent ring
`ℤ[t, t⁻¹]` of that file does not contain.

The canonical Markov trace (Ocneanu; convention D, owner ruling R1 2026-08-15) is the linear
functional on `H₃(q)` whose values on the six reduced-word basis elements are

    tr_M(1) = 1,  tr_M(σ₀) = tr_M(σ₁) = z,  tr_M(σ₀σ₁) = tr_M(σ₁σ₀) = z²,  tr_M(σ₀σ₁σ₀) = h z² + z

with `h = q − q⁻¹`, `z = q³/(q² + 1)` — exactly the table `pyhecke.gram.TR_M` and
`computations/markov/markov_trace_canonical.py` implement.  Being a trace, it is a linear
combination of the three irreducible characters, `tr_M = Σ_λ y_λ χ_λ`.  Solving the three
equations `tr_M(1) = 1`, `tr_M(σ₀) = z`, `tr_M(σ₀σ₁) = z²` for the weights gives

    y₍₃₎ = (q⁴ + 1)/(q² + 1)²,   y₍₂₁₎ = q²/(q² + 1)²,   y₍₁₁₁₎ = 0,

and `y₍₁₁₁₎ = 0` is the statement that convention D is the `SU(2)` (Temperley–Lieb) trace.
`ocneanuD_basis_*` below verifies that the functional built from these weights reproduces all
**six** basis values — three more than were used to solve for it, which is the check that the
weights are right.  A linear functional on the six-dimensional `H₃(q)` is determined by its
values on a basis, so that functional **is** `tr_M`; that last (standard) step — that the six
reduced words are a basis — is not formalised here and is the one thing the reader supplies.

On the `T(3,5)` braid: `(σ₀σ₁)³ = Δ²` is the full twist, which acts on the `(2,1)` block as the
identity (`stdGen_M_cubed_eq_one`, the generic-field form of
`QOU.Archimedean.HeckeH3.stdRep3_M_cubed_eq_one`), so `(σ₀σ₁)⁵` acts there as `(σ₀σ₁)²`, whose
trace is `−1` (`chi21_T35`); on the trivial block it is `q¹⁰`.  Hence

    W(q) = y₍₃₎ q¹⁰ − y₍₂₁₎ = q²(q¹² + q⁸ − 1)/(q² + 1)²                (`weakVertexTrace_eq`).

## Cross-check against the Jones polynomial

`T(3,5)` is the knot `10₁₂₄`, `V(t) = t⁴ + t⁶ − t¹⁰`.  The numerator of `W` is `q²² · V(q⁻²)`
(`weakVertexTrace_numerator_eq_jones`), the mirror/writhe normalisation of the Ocneanu trace of a
positive braid on three strands.  This is an identity of Laurent polynomials, independent of the
Wedderburn route, and pins the result to a published invariant.

## Value at the substrate

At the input `q₀`, `W(q₀) ≈ 1.18748` (an evaluation, with no Lean: owner card 2026-12-11).  The value
`≈ 0.7036` published in `obs:hadron-half-life-verification` is reproduced by neither convention's
Ocneanu trace (D: `1.1875`; C, `z = √q/(q+1)`: `0.9063`).  Its source — identified 2026-09-05,
bean `qou-ix74`, after this header first attributed it to the deprecated
`t35-full-calculation.py`, which was wrong — is the live `hecke_division` engine's former trace
rule: the Markov rotation applied without the Hecke relation, which collapses to
`Σ_w c_w z^{|w|}` over the reduced word and gives `0.70355` at `z_C` and `0.96844` at `z_D`
(the latter is what `t35-weak-vertex.witness.json` carried from 2026-08-29).  The engine now
delegates to the canonical recursion and returns this file's value.  The content was corrected in
PR #6689 (bean `qou-4x7c`).

Numerical provenance: `computations/markov/weak_vertex_t35_trace.py` (canonical `tr_M_word`,
sympy-exact and `mpmath` at the proton pin).

Refs:
- [jones1987] Hecke algebra representations of braid groups and link polynomials.
- [wenzl1988] Hecke algebras of type `A_n` and subfactors.
- [ram1997] Seminormal representations of Weyl groups and Iwahori–Hecke algebras.
-/

namespace QOU.Braiding.WeakVertexT35

open Matrix

/-! ## §0  The ring forms

Every identity of §1–§3 holds over a commutative ring `R` once `q` and `q² + 1` are units, with
`q⁻¹` read as `Ring.inverse q` and `x / y` as `x * Ring.inverse y`. The `R`-suffixed definitions
and theorems below carry that statement; the field-valued API of §1–§3 (kept unchanged, since
`TorusLinkElectroweakSchurRatio`, `AlphaEmT35Linchpin`, `WeakVertexTwoTerm` and others import it)
is derived from them through the bridges `stdGen0_eq_R`, `zD_eq_R`, … . -/

section RingForms

variable {R : Type*} [CommRing R]

/-- `σ₀` on the `(2,1)` block over a commutative ring. -/
noncomputable def stdGen0R (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![q, 1; 0, -Ring.inverse q]

/-- `σ₁` on the `(2,1)` block over a commutative ring. -/
noncomputable def stdGen1R (q : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-Ring.inverse q, 0; 1, q]

/-- Convention-D Markov parameter `z = q³ (q² + 1)⁻¹` over a commutative ring. -/
noncomputable def zDR (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Hecke parameter `h = q − q⁻¹` over a commutative ring. -/
noncomputable def hqR (q : R) : R := QStep.stepTwo q (Ring.inverse q)

/-- Wedderburn weight of the trivial block `(3)` over a commutative ring. -/
noncomputable def yTrivR (q : R) : R := (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- Wedderburn weight of the `(2,1)` block over a commutative ring. -/
noncomputable def yStdR (q : R) : R := q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)

/-- The Wedderburn functional over a commutative ring. -/
noncomputable def ocneanuDR (q : R) (a : R) (M : Matrix (Fin 2) (Fin 2) R) : R :=
  yTrivR q * a + yStdR q * M.trace

/-- The weak-vertex form factor `W(q) = q²(q¹² + q⁸ − 1)(q² + 1)⁻²` over a commutative ring. -/
noncomputable def weakVertexTraceR (q : R) : R :=
  q ^ 2 * (q ^ 12 + q ^ 8 - 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)

theorem stdGen0R_hecke (q : R) (hq : IsUnit q) :
    stdGen0R q * stdGen0R q = (q - Ring.inverse q) • stdGen0R q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stdGen0R, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem stdGen1R_hecke (q : R) (hq : IsUnit q) :
    stdGen1R q * stdGen1R q = (q - Ring.inverse q) • stdGen1R q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stdGen1R, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · ring
  · linear_combination (1) * e

theorem stdGenR_braid (q : R) (hq : IsUnit q) :
    stdGen0R q * stdGen1R q * stdGen0R q = stdGen1R q * stdGen0R q * stdGen1R q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stdGen0R, stdGen1R, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-q - Ring.inverse q) * e
  · linear_combination (-1) * e
  · linear_combination (1) * e
  · linear_combination (q + Ring.inverse q) * e

theorem stdGenR_M (q : R) (hq : IsUnit q) :
    stdGen0R q * stdGen1R q = !![0, q; -Ring.inverse q, -1] := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stdGen0R, stdGen1R, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-1) * e
  · linear_combination (1) * e

theorem stdGenR_M_cubed_eq_one (q : R) (hq : IsUnit q) :
    (stdGen0R q * stdGen1R q) ^ 3 = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [stdGenR_M q hq, pow_succ, sq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (1) * e
  · linear_combination (-q) * e
  · linear_combination (-Ring.inverse q) * e
  · linear_combination (2) * e

theorem stdGenR_M_pow_five (q : R) (hq : IsUnit q) :
    (stdGen0R q * stdGen1R q) ^ 5 = (stdGen0R q * stdGen1R q) ^ 2 := by
  rw [show 5 = 3 + 2 from rfl, pow_add, stdGenR_M_cubed_eq_one q hq, one_mul]

theorem chi21R_T35 (q : R) (hq : IsUnit q) :
    ((stdGen0R q * stdGen1R q) ^ 5).trace = -1 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [stdGenR_M_pow_five q hq, stdGenR_M q hq, sq, Matrix.trace_fin_two]
  simp [Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination (-2) * e

theorem ocneanuDR_basis_one (q : R) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q 1 1 = 1 := by
  have e := Ring.mul_inverse_cancel _ (h2.pow 2)
  simp only [ocneanuDR, yTrivR, yStdR, Matrix.trace_one, Fintype.card_fin]
  push_cast
  linear_combination e

theorem ocneanuDR_basis_sigma0 (q : R) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q q (stdGen0R q) = zDR q := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  simp only [ocneanuDR, yTrivR, yStdR, zDR, stdGen0R, Matrix.trace_fin_two_of, ← Ring.inverse_pow]
  · linear_combination (-q*Ring.inverse (q ^ 2 + 1)*(q^4*Ring.inverse (q ^ 2 + 1)
      + q^2*Ring.inverse (q ^ 2 + 1) - q^2 + Ring.inverse (q ^ 2 + 1))) * e
      + (q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)) * es

theorem ocneanuDR_basis_sigma1 (q : R) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q q (stdGen1R q) = zDR q := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  simp only [ocneanuDR, yTrivR, yStdR, zDR, stdGen1R, Matrix.trace_fin_two_of, ← Ring.inverse_pow]
  · linear_combination (-q*Ring.inverse (q ^ 2 + 1)*(q^4*Ring.inverse (q ^ 2 + 1)
      + q^2*Ring.inverse (q ^ 2 + 1) - q^2 + Ring.inverse (q ^ 2 + 1))) * e
      + (q^4*Ring.inverse q*Ring.inverse (q ^ 2 + 1)) * es

theorem ocneanuDR_basis_sigma01 (q : R) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q (q ^ 2) (stdGen0R q * stdGen1R q) = zDR q ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  simp only [ocneanuDR, yTrivR, yStdR, zDR, stdGenR_M q hq0, Matrix.trace_fin_two_of,
    ← Ring.inverse_pow]
  · ring

theorem ocneanuDR_basis_sigma10 (q : R) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q (q ^ 2) (stdGen1R q * stdGen0R q) = zDR q ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  simp only [ocneanuDR, yTrivR, yStdR, zDR, Matrix.trace_fin_two, stdGen0R, stdGen1R,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one, ← Ring.inverse_pow]
  · linear_combination (-2*q^2*Ring.inverse (q ^ 2 + 1)^2) * e

theorem ocneanuDR_basis_sigma010 (q : R) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ocneanuDR q (q ^ 3) (stdGen0R q * stdGen1R q * stdGen0R q) = hqR q * zDR q ^ 2 + zDR q := by
  have e := Ring.mul_inverse_cancel q hq0
  have es := Ring.mul_inverse_cancel _ h2
  simp only [ocneanuDR, yTrivR, yStdR, zDR, hqR, QStep.stepTwo, Matrix.trace_fin_two, stdGen0R,
    stdGen1R, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
    ← Ring.inverse_pow]
  · linear_combination (-q^2*Ring.inverse (q ^ 2 + 1)*(q^4*Ring.inverse q*Ring.inverse (q ^ 2
      + 1) + q^2*Ring.inverse q*Ring.inverse (q ^ 2 + 1) - q^2*Ring.inverse q
      + 2*q*Ring.inverse (q ^ 2 + 1) - q - Ring.inverse q*Ring.inverse (q ^ 2 + 1))) * e
      + (q^5*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)) * es

theorem weakVertexTraceR_eq (q : R) (hq0 : IsUnit q) :
    ocneanuDR q (q ^ 10) ((stdGen0R q * stdGen1R q) ^ 5) = weakVertexTraceR q := by
  simp only [ocneanuDR, yTrivR, yStdR, weakVertexTraceR, chi21R_T35 q hq0]
  ring

theorem weakVertexTraceR_eq_wedderburn (q : R) :
    weakVertexTraceR q = yTrivR q * q ^ 10 - yStdR q := by
  simp only [weakVertexTraceR, yTrivR, yStdR]
  ring

theorem weakVertexTraceR_numerator_eq_jones (q : R) (hq0 : IsUnit q) :
    q ^ 2 * (q ^ 12 + q ^ 8 - 1) =
      q ^ 22 * (Ring.inverse q ^ 8 + Ring.inverse q ^ 12 - Ring.inverse q ^ 20) := by
  have e := Ring.mul_inverse_cancel q hq0
  · linear_combination (q^2*(q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2
      + 1)*(q^16*Ring.inverse q^16 - q^16*Ring.inverse q^8 - q^16*Ring.inverse q^4
      + q^12*Ring.inverse q^12 - q^12*Ring.inverse q^4 - q^12 + q^8*Ring.inverse q^8 - q^8
      + q^4*Ring.inverse q^4 + 1)) * e

end RingForms

variable {K : Type*} [Field K]

/-! ## §1  The seminormal `(2,1)` block over a field -/

/-- `σ₀` on the `(2,1)` block, Young seminormal form: `⎡ q  1 ⎤ ⎣ 0  −q⁻¹ ⎦`. -/
noncomputable def stdGen0 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![q, 1; 0, -q⁻¹]

/-- `σ₁` on the `(2,1)` block, Young seminormal form: `⎡ −q⁻¹  0 ⎤ ⎣ 1  q ⎦`. -/
noncomputable def stdGen1 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-q⁻¹, 0; 1, q]

theorem stdGen0_eq_R (q : K) : stdGen0 q = stdGen0R q := by
  simp only [stdGen0, stdGen0R, Ring.inverse_eq_inv']

theorem stdGen1_eq_R (q : K) : stdGen1 q = stdGen1R q := by
  simp only [stdGen1, stdGen1R, Ring.inverse_eq_inv']

/-- Hecke quadratic relation for `σ₀`: `σ₀² = (q − q⁻¹) σ₀ + 1`. -/
theorem stdGen0_hecke (q : K) (hq : q ≠ 0) :
    stdGen0 q * stdGen0 q = (q - q⁻¹) • stdGen0 q + 1 := by
  simpa [stdGen0_eq_R, Ring.inverse_eq_inv'] using stdGen0R_hecke q hq.isUnit

/-- Hecke quadratic relation for `σ₁`. -/
theorem stdGen1_hecke (q : K) (hq : q ≠ 0) :
    stdGen1 q * stdGen1 q = (q - q⁻¹) • stdGen1 q + 1 := by
  simpa [stdGen1_eq_R, Ring.inverse_eq_inv'] using stdGen1R_hecke q hq.isUnit

/-- Braid relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` on the `(2,1)` block. -/
theorem stdGen_braid (q : K) (hq : q ≠ 0) :
    stdGen0 q * stdGen1 q * stdGen0 q = stdGen1 q * stdGen0 q * stdGen1 q := by
  simpa [stdGen0_eq_R, stdGen1_eq_R] using stdGenR_braid q hq.isUnit

/-- `σ₀σ₁` on the `(2,1)` block is `⎡ 0  q ⎤ ⎣ −q⁻¹  −1 ⎦`. -/
theorem stdGen_M (q : K) (hq : q ≠ 0) :
    stdGen0 q * stdGen1 q = !![0, q; -q⁻¹, -1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stdGen0, stdGen1, Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- **The full twist is trivial on `(2,1)`**: `(σ₀σ₁)³ = 1`, for every `q ≠ 0`.  This is the
`q`-independent fact behind the whole computation — `(σ₀σ₁)³ = Δ²` acts on the `(2,1)` block by
`q^{2·(content sum)}` and the content sum of `(2,1)` is `0`. -/
theorem stdGen_M_cubed_eq_one (q : K) (hq : q ≠ 0) :
    (stdGen0 q * stdGen1 q) ^ 3 = 1 := by
  rw [stdGen_M q hq, pow_succ, sq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- `(σ₀σ₁)⁵ = (σ₀σ₁)²` on the `(2,1)` block. -/
theorem stdGen_M_pow_five (q : K) (hq : q ≠ 0) :
    (stdGen0 q * stdGen1 q) ^ 5 = (stdGen0 q * stdGen1 q) ^ 2 := by
  have h3 := stdGen_M_cubed_eq_one q hq
  calc (stdGen0 q * stdGen1 q) ^ 5
      = (stdGen0 q * stdGen1 q) ^ 3 * (stdGen0 q * stdGen1 q) ^ 2 := by rw [← pow_add]
    _ = (stdGen0 q * stdGen1 q) ^ 2 := by rw [h3, one_mul]

/-- The `(2,1)` character of the `T(3,5)` braid: `χ₍₂₁₎((σ₀σ₁)⁵) = −1`, independent of `q`. -/
theorem chi21_T35 (q : K) (hq : q ≠ 0) :
    ((stdGen0 q * stdGen1 q) ^ 5).trace = -1 := by
  simpa [stdGen0_eq_R, stdGen1_eq_R] using chi21R_T35 q hq.isUnit

/-! ## §2  The convention-D Markov trace as a Wedderburn functional -/

/-- Convention-D Markov parameter `z = q³/(q² + 1)` (owner ruling R1, 2026-08-15). -/
noncomputable def zD (q : K) : K := q ^ 3 / (q ^ 2 + 1)

/-- Hecke parameter `h = q − q⁻¹`. -/
noncomputable def hq (q : K) : K := QStep.stepTwo q q⁻¹
/-- Wedderburn weight of the trivial block `(3)`. -/
noncomputable def yTriv (q : K) : K := (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2

/-- Wedderburn weight of the `(2,1)` block. -/
noncomputable def yStd (q : K) : K := q ^ 2 / (q ^ 2 + 1) ^ 2

/-- The Wedderburn functional `y₍₃₎ · χ₍₃₎ + y₍₂₁₎ · χ₍₂₁₎` (the sign block has weight `0`),
applied to an element given by its trivial-block value `a` and its `(2,1)`-block matrix `M`. -/
noncomputable def ocneanuD (q : K) (a : K) (M : Matrix (Fin 2) (Fin 2) K) : K :=
  yTriv q * a + yStd q * M.trace

theorem zD_eq_R (q : K) : zD q = zDR q := by
  simp only [zD, zDR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem hq_eq_R (q : K) : hq q = hqR q := by
  simp only [hq, hqR, Ring.inverse_eq_inv']

theorem ocneanuD_eq_R (q a : K) (M : Matrix (Fin 2) (Fin 2) K) : ocneanuD q a M = ocneanuDR q a M := by
  simp only [ocneanuD, ocneanuDR, yTriv, yTrivR, yStd, yStdR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- The weights sum to `1` with the sign block absent: `y₍₃₎ + 2 y₍₂₁₎ = 1`, i.e. `tr_M(1) = 1`. -/
theorem ocneanuD_basis_one (q : K) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q 1 1 = 1 := by
  rw [ocneanuD_eq_R]; exact ocneanuDR_basis_one q h2.isUnit

/-- `tr_M(σ₀) = z`. -/
theorem ocneanuD_basis_sigma0 (q : K) (hq0 : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q q (stdGen0 q) = zD q := by
  rw [ocneanuD_eq_R, stdGen0_eq_R, zD_eq_R]; exact ocneanuDR_basis_sigma0 q hq0.isUnit h2.isUnit

/-- `tr_M(σ₁) = z`. -/
theorem ocneanuD_basis_sigma1 (q : K) (hq0 : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q q (stdGen1 q) = zD q := by
  rw [ocneanuD_eq_R, stdGen1_eq_R, zD_eq_R]; exact ocneanuDR_basis_sigma1 q hq0.isUnit h2.isUnit

/-- `tr_M(σ₀σ₁) = z²`. -/
theorem ocneanuD_basis_sigma01 (q : K) (hq0 : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q (q ^ 2) (stdGen0 q * stdGen1 q) = zD q ^ 2 := by
  rw [ocneanuD_eq_R, stdGen0_eq_R, stdGen1_eq_R, zD_eq_R]
  exact ocneanuDR_basis_sigma01 q hq0.isUnit h2.isUnit

/-- `tr_M(σ₁σ₀) = z²`. -/
theorem ocneanuD_basis_sigma10 (q : K) (hq0 : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q (q ^ 2) (stdGen1 q * stdGen0 q) = zD q ^ 2 := by
  rw [ocneanuD_eq_R, stdGen0_eq_R, stdGen1_eq_R, zD_eq_R]
  exact ocneanuDR_basis_sigma10 q hq0.isUnit h2.isUnit

/-- `tr_M(σ₀σ₁σ₀) = h z² + z`. -/
theorem ocneanuD_basis_sigma010 (q : K) (hq0 : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q (q ^ 3) (stdGen0 q * stdGen1 q * stdGen0 q) = hq q * zD q ^ 2 + zD q := by
  rw [ocneanuD_eq_R, stdGen0_eq_R, stdGen1_eq_R, zD_eq_R, hq_eq_R]
  exact ocneanuDR_basis_sigma010 q hq0.isUnit h2.isUnit

/-! ## §3  The closed form -/

/-- The weak-vertex form factor `W(q) = q²(q¹² + q⁸ − 1)/(q² + 1)²`. -/
noncomputable def weakVertexTrace (q : K) : K :=
  q ^ 2 * (q ^ 12 + q ^ 8 - 1) / (q ^ 2 + 1) ^ 2

theorem weakVertexTrace_eq_R (q : K) : weakVertexTrace q = weakVertexTraceR q := by
  simp only [weakVertexTrace, weakVertexTraceR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Main result.** The convention-D Markov trace of the `T(3,5)` braid `(σ₀σ₁)⁵ ∈ H₃(q)` —
trivial-block value `q¹⁰`, `(2,1)`-block matrix `(σ₀σ₁)⁵` — is `q²(q¹² + q⁸ − 1)/(q² + 1)²`. -/
theorem weakVertexTrace_eq (q : K) (hq0 : q ≠ 0) (_h2 : q ^ 2 + 1 ≠ 0) :
    ocneanuD q (q ^ 10) ((stdGen0 q * stdGen1 q) ^ 5) = weakVertexTrace q := by
  rw [ocneanuD_eq_R, stdGen0_eq_R, stdGen1_eq_R, weakVertexTrace_eq_R]
  exact weakVertexTraceR_eq q hq0.isUnit

/-- The Wedderburn form of the answer: `W(q) = y₍₃₎ q¹⁰ − y₍₂₁₎`. -/
theorem weakVertexTrace_eq_wedderburn (q : K) (_h2 : q ^ 2 + 1 ≠ 0) :
    weakVertexTrace q = yTriv q * q ^ 10 - yStd q := by
  have := weakVertexTraceR_eq_wedderburn q
  simpa [weakVertexTrace_eq_R, yTriv, yTrivR, yStd, yStdR, Ring.inverse_eq_inv', div_eq_mul_inv]
    using this

/-- **Jones cross-check.** `T(3,5) = 10₁₂₄` has `V(t) = t⁴ + t⁶ − t¹⁰`; the numerator of `W` is
`q²² · V(q⁻²)`. -/
theorem weakVertexTrace_numerator_eq_jones (q : K) (hq0 : q ≠ 0) :
    q ^ 2 * (q ^ 12 + q ^ 8 - 1) = q ^ 22 * ((q⁻¹) ^ 8 + (q⁻¹) ^ 12 - (q⁻¹) ^ 20) := by
  simpa [Ring.inverse_eq_inv'] using weakVertexTraceR_numerator_eq_jones q hq0.isUnit

/-- `W(1) = 1/4`: at the classical point the `T(3,5)` trace collapses to the `SU(2)` weight
`y₍₃₎(1) − y₍₂₁₎(1) = 1/2 − 1/4`. -/
theorem weakVertexTrace_one : weakVertexTrace (1 : K) = 1 / 4 := by
  simp only [weakVertexTrace]
  norm_num

end QOU.Braiding.WeakVertexT35
