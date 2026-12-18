/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.InformationTheory.ToffoliTransferAmplitudes
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.IntermediateValue

/-!
# `prop:toffoli-lp-stability`: the six rows of the all-proton cone vector

Completes item 4 of
[`prop:toffoli-lp-stability`](../../../information-theory/toffoli-lp-stability.md) for the
all-proton ordering `(1, 1, 1)`, from the definitions of
`QOU.InformationTheory.ToffoliAllOrderingsConeAndRadical` (`gramMatrixZH`, `toffoli8NF`); no
value is assumed. With `z = q³/(q² + 1)` and `h = q − q⁻¹` (entered as witnesses `qi`, `di`):

* rows `0, 2, 3` of `G t` are `q³(q⁴+1)`, `(q⁴+1)²`, `q(q⁸+q⁴−q²+1)` over `(q²+1)²`, positive for
  every `q > 0`;
* rows `1, 4` are `q²(q⁶+q²−1)/(q²+1)²` and `(q⁴+1)(q⁶+q²−1)/(q(q²+1)²)`, positive for `q ≥ 9/10`;
* row `5` (`coneRow5_allProton_cleared`) has numerator `p(q) = q¹⁰+q⁶−q⁴+q²−1`, strictly increasing
  on `q > 0`;
* `G t ≥ 0` componentwise iff `p(q) ≥ 0`: when `p(q) ≥ 0` the factor `q⁶+q²−1` is positive, since
  `p = q⁴(q⁶+q²−1) + q² − 1`;
* over `ℝ`, `p` has exactly one positive root `q_c`, in `(1/2, 9/10)` (intermediate value theorem
  plus monotonicity), and for `q > 0` the cone condition holds iff `q ≥ q_c`;
* on `(0, 1)` the amplitudes `P₇₇ W_std` and `P₇₆` are strictly positive while row `5` vanishes at
  `q_c`, so row `5` is not a constant multiple of a monomial in them on `[1/2, 9/10]`.

* the cleared tables of `ToffoliAllOrderingsConeAndRadical` are the objects of the statement:
  `gramConvDCleared q = (q² + 1)² G` (`gramConvDCleared_eq_gramMatrixZH`) and
  `toffoli8NFCleared k q = q³ · 8t` (`toffoli8NFCleared_eq_toffoli8NF`), so the radical identity and
  the eight-orderings positivity hold for `G` and `t` themselves
  (`gramMatrixZH_mul_antisymVec_eq_zero`, `gramMatrixZH_toffoli8NF_pos_of_one_lt`).

The numerical value of `q_c` is not used.

The resolving declaration of the block is `toffoli_lp_stability_statement`, which collects
`toffoli_lp_stability_at` for every `q > 0` with the threshold, monotonicity, non-monomial,
`(z, ħ)`-form and item-2 facts, so that it covers every item of the statement.

-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/toffoli-lp-stability.ts
-/

set_option autoImplicit false

namespace QOU.InformationTheory

section Rows

variable {R : Type*} [CommRing R]

/-- Row `i` of the scaled all-proton cone vector `8 · G t`, at `z = q³·di`, `h = q − qi`. -/
def allProtonCone (q qi di : R) (i : Fin 6) : R :=
  ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * toffoli8NF true true true (q - qi) j

/-- **Rows `0`–`4` in closed form** (cleared). -/
theorem allProtonCone_rows_cleared {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    allProtonCone q qi di 0 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
    allProtonCone q qi di 1 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 2 * (q ^ 6 + q ^ 2 - 1)) ∧
    allProtonCone q qi di 2 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 4 + 1) ^ 2 ∧
    allProtonCone q qi di 3 * (q ^ 2 + 1) ^ 2 = 8 * (q * (q ^ 8 + q ^ 4 - q ^ 2 + 1)) ∧
    allProtonCone q qi di 4 * (q * (q ^ 2 + 1) ^ 2) =
      8 * ((q ^ 4 + 1) * (q ^ 6 + q ^ 2 - 1)) ∧
    allProtonCone q qi di 5 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, coneRow5_allProton_cleared hqi hdi⟩ <;>
    simp only [allProtonCone, Fin.sum_univ_six, gramMatrixZH, toffoli8NF, chain0Scaled,
      chain1Scaled, crossing2]
  · linear_combination (-8*di^2*q^5*(q^2 + 1)^2) * hqi + (8*q^3*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (-8*di*q^2*(q^2 + 1)^2*(2*di*q^4 - di*q^3*qi - di*q^2 + 1)) * hqi + (8*q^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (-8*di*q^2*(q^2 + 1)^2*(2*di*q^4 - di*q^3*qi - di*q^2 + 2)) * hqi + (8*q^2*(q - 1)*(q + 1)*(di*q^6 - di*q^2 + q^4 + q^2 + 2)) * hdi
  · linear_combination (-8*di*q*(q^2 + 1)^2*(3*di*q^6 - 3*di*q^5*qi + di*q^4*qi^2 - di*q^4 + di*q^3*qi + di*q^2 + 2*q^2 - q*qi - 1)) * hqi + (8*q*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (-8*(q^2 + 1)^2*(3*di^2*q^8 - 3*di^2*q^7*qi + di^2*q^6*qi^2 - 2*di^2*q^6 + di^2*q^5*qi + di^2*q^4 + 4*di*q^4 - 2*di*q^3*qi - 2*di*q^2 + 1)) * hqi + (8*q^2*(di*q^10 - di*q^8 + di*q^4 - di*q^2 + q^8 + q^4 - 2*q^2 + 2)) * hdi

/-! ### The cleared tables are `(q² + 1)² G` and `8 q³ t`

`gramConvDCleared` and `toffoli8NFCleared` (in `ToffoliAllOrderingsConeAndRadical`) are written out
as polynomial tables in `q`. The two theorems below identify them with the objects the statement
is about: the Markov–Gram matrix `G = gramMatrixZH z ħ` at `z = q³/(q² + 1)`, `ħ = q − q⁻¹`, and
the reduced chain product `8 t = toffoli8NF k₀ k₁ k₂ ħ`, with `q⁻¹` and `(q² + 1)⁻¹` entered as the
witnesses `qi`, `di`. So every statement proved about the cleared tables is a statement about `G`
and `t`. -/

/-- **The cleared Gram table is `(q² + 1)² G`.** Entrywise,
`gramConvDCleared q = (q² + 1)² · gramMatrixZH (q³ di) (q − qi)` whenever `q qi = 1` and
`(q² + 1) di = 1`. -/
theorem gramConvDCleared_eq_gramMatrixZH {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) (i j : Fin 6) :
    gramConvDCleared q i j = (q ^ 2 + 1) ^ 2 * gramMatrixZH (q ^ 3 * di) (q - qi) i j := by
  fin_cases i <;> fin_cases j <;> simp only [gramConvDCleared, gramMatrixZH]
  · ring
  · linear_combination (-q^3*(q^2 + 1)) * hdi
  · linear_combination (-q^3*(q^2 + 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (-q^3*(q^2 + 1)) * hdi
  · linear_combination (q^2*(q^2 + 1)*(di*q^4 + di*q^2 - q^2 + 1)) * hqi + (-q^3*qi*(q - 1)*(q + 1)*(q^2 + 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (-q^3*(q^2 + 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (q^2*(q^2 + 1)*(di*q^4 + di*q^2 - q^2 + 1)) * hqi + (-q^3*qi*(q - 1)*(q + 1)*(q^2 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + 2*di^2*q^8 - 3*di^2*q^7*qi + di^2*q^6 - 2*di^2*q^5*qi + 2*di*q^7*qi + 2*di*q^6 + 2*di*q^5*qi + 4*di*q^4 - 2*di*q^3*qi + 2*di*q^2 - 2*di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + 2*q*qi + 2)) * hqi + (-q^4*qi^2*(q - 1)*(q + 1)*(di*q^6 - di*q^2 + q^4 + q^2 + 2)) * hdi
  · linear_combination (q*(di^2*q^14*qi^2 + di^2*q^13*qi + di^2*q^12*qi^2 + di^2*q^12 + di^2*q^11*qi + 4*di^2*q^10 - 3*di^2*q^9*qi + di^2*q^8*qi^2 + 5*di^2*q^8 - 5*di^2*q^7*qi + di^2*q^6*qi^2 + 2*di^2*q^6 - 2*di^2*q^5*qi + di*q^10*qi^2 + di*q^9*qi + di*q^8*qi^2 + di*q^8 + di*q^7*qi + 3*di*q^6 - di*q^5*qi + di*q^4*qi^2 + 3*di*q^4 - di*q^3*qi + di*q^2*qi^2 + di*q^2 - q^10*qi^2 - q^9*qi - q^8 - q^6*qi^2 - q^5*qi + q^4*qi^2 - q^4 + q^3*qi - q^2*qi^2 + q^2 - q*qi - 1)) * hqi + (-q^4*qi^3*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (-q^6*(di*q^2 + di + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + 2*di^2*q^8 - 3*di^2*q^7*qi + di^2*q^6 - 2*di^2*q^5*qi + 2*di*q^7*qi + 2*di*q^6 + 2*di*q^5*qi + 4*di*q^4 - 2*di*q^3*qi + 2*di*q^2 - 2*di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + 2*q*qi + 2)) * hqi + (-q^4*qi^2*(q - 1)*(q + 1)*(di*q^6 - di*q^2 + q^4 + q^2 + 2)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (q*(di^2*q^14*qi^2 + di^2*q^13*qi + di^2*q^12*qi^2 + di^2*q^12 + di^2*q^11*qi + 4*di^2*q^10 - 3*di^2*q^9*qi + di^2*q^8*qi^2 + 5*di^2*q^8 - 5*di^2*q^7*qi + di^2*q^6*qi^2 + 2*di^2*q^6 - 2*di^2*q^5*qi + di*q^10*qi^2 + di*q^9*qi + di*q^8*qi^2 + di*q^8 + di*q^7*qi + 3*di*q^6 - di*q^5*qi + di*q^4*qi^2 + 3*di*q^4 - di*q^3*qi + di*q^2*qi^2 + di*q^2 - q^10*qi^2 - q^9*qi - q^8 - q^6*qi^2 - q^5*qi + q^4*qi^2 - q^4 + q^3*qi - q^2*qi^2 + q^2 - q*qi - 1)) * hqi + (-q^4*qi^3*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (q^3*(di^2*q^8 + 2*di^2*q^6 + di^2*q^4 + di*q^4 + 2*di*q^2 + di - q^4 - 1)) * hqi + (-q^4*qi*(di*q^6 - di*q^2 + q^4 + 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (q^2*(di^2*q^11*qi + di^2*q^10 + di^2*q^9*qi + 3*di^2*q^8 - di^2*q^7*qi + 3*di^2*q^6 - di^2*q^5*qi + di^2*q^4 + di*q^7*qi + di*q^6 + di*q^5*qi + 2*di*q^4 - di*q^3*qi + di*q^2 - di*q*qi - q^7*qi - q^6 - q^3*qi - q^2 + q*qi + 1)) * hqi + (-q^4*qi^2*(di*q^8 + di*q^2 + q^6 + q^2 - 1)) * hdi
  · linear_combination (q*(di^2*q^14*qi^2 + di^2*q^13*qi + di^2*q^12*qi^2 + di^2*q^12 + di^2*q^11*qi + 4*di^2*q^10 - 3*di^2*q^9*qi + di^2*q^8*qi^2 + 5*di^2*q^8 - 5*di^2*q^7*qi + di^2*q^6*qi^2 + 2*di^2*q^6 - 2*di^2*q^5*qi + di*q^10*qi^2 + di*q^9*qi + di*q^8*qi^2 + di*q^8 + di*q^7*qi + 3*di*q^6 - di*q^5*qi + di*q^4*qi^2 + 3*di*q^4 - di*q^3*qi + di*q^2*qi^2 + di*q^2 - q^10*qi^2 - q^9*qi - q^8 - q^6*qi^2 - q^5*qi + q^4*qi^2 - q^4 + q^3*qi - q^2*qi^2 + q^2 - q*qi - 1)) * hqi + (-q^4*qi^3*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (q*(di^2*q^14*qi^2 + di^2*q^13*qi + di^2*q^12*qi^2 + di^2*q^12 + di^2*q^11*qi + 4*di^2*q^10 - 3*di^2*q^9*qi + di^2*q^8*qi^2 + 5*di^2*q^8 - 5*di^2*q^7*qi + di^2*q^6*qi^2 + 2*di^2*q^6 - 2*di^2*q^5*qi + di*q^10*qi^2 + di*q^9*qi + di*q^8*qi^2 + di*q^8 + di*q^7*qi + 3*di*q^6 - di*q^5*qi + di*q^4*qi^2 + 3*di*q^4 - di*q^3*qi + di*q^2*qi^2 + di*q^2 - q^10*qi^2 - q^9*qi - q^8 - q^6*qi^2 - q^5*qi + q^4*qi^2 - q^4 + q^3*qi - q^2*qi^2 + q^2 - q*qi - 1)) * hqi + (-q^4*qi^3*(di*q^10 - di*q^2 + q^8 + q^4 - q^2 + 1)) * hdi
  · linear_combination (di^2*q^17*qi^3 + di^2*q^16*qi^2 + di^2*q^15*qi^3 + di^2*q^15*qi + di^2*q^14*qi^2 + di^2*q^14 - di^2*q^13*qi^3 + di^2*q^13*qi - di^2*q^12*qi^2 + 5*di^2*q^12 - 2*di^2*q^11*qi^3 - 7*di^2*q^11*qi + 2*di^2*q^10*qi^2 + 7*di^2*q^10 - 2*di^2*q^9*qi^3 - 13*di^2*q^9*qi + 6*di^2*q^8*qi^2 + 3*di^2*q^8 - di^2*q^7*qi^3 - 6*di^2*q^7*qi + 3*di^2*q^6*qi^2 + di*q^13*qi^3 + di*q^12*qi^2 + 2*di*q^11*qi^3 + di*q^11*qi + 2*di*q^10*qi^2 + di*q^10 + di*q^9*qi^3 + 2*di*q^9*qi + di*q^8*qi^2 + 5*di*q^8 - di*q^7*qi^3 - 2*di*q^7*qi + 7*di*q^6 - 2*di*q^5*qi^3 - 6*di*q^5*qi + 3*di*q^4 - di*q^3*qi^3 - 3*di*q^3*qi - q^13*qi^3 - q^12*qi^2 - q^11*qi - q^10 - q^9*qi^3 - q^8*qi^2 + q^7*qi^3 - q^7*qi + q^6*qi^2 - q^6 + q^5*qi + q^4 + q^3*qi^3 + q^2*qi^2 + q*qi + 1) * hqi + (-q^4*qi^4*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1)*(di*q^6 - di*q^2 + q^4 + 1)) * hdi

/-- **The cleared Toffoli vector is `q³ · 8 t`.** For every ordering `(k₀, k₁, k₂)`,
`toffoli8NFCleared k₀ k₁ k₂ q = q³ · toffoli8NF k₀ k₁ k₂ (q − qi)` whenever `q qi = 1`. -/
theorem toffoli8NFCleared_eq_toffoli8NF {q qi : R} (hqi : q * qi = 1) (k0 k1 k2 : Bool)
    (j : Fin 6) :
    toffoli8NFCleared k0 k1 k2 q j = q ^ 3 * toffoli8NF k0 k1 k2 (q - qi) j := by
  cases k0 <;> cases k1 <;> cases k2 <;> fin_cases j <;>
    simp only [toffoli8NFCleared, toffoli8NF, chain0Scaled, chain1Scaled, crossing2]
  · linear_combination (-8*(3*q^4 - 3*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1)) * hqi
  · linear_combination (8*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (8*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (-8*q^2) * hqi
  · ring
  · ring
  · linear_combination (-2*(3*q^4 - 3*q^3*qi + q^2*qi^2 - q^2 + q*qi + 1)) * hqi
  · linear_combination (2*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (4*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (-4*q^2) * hqi
  · ring
  · ring
  · linear_combination (-2*(3*q^4 - 3*q^3*qi + q^2*qi^2 - q^2 + q*qi + 1)) * hqi
  · linear_combination (2*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (4*q*(2*q^2 - q*qi - 1)) * hqi
  · linear_combination (-4*q^2) * hqi
  · ring
  · ring
  · ring
  · ring
  · linear_combination (2*q*(2*q^2 - q*qi - 1)) * hqi
  · ring
  · ring
  · ring
  · linear_combination (-2*(3*q^4 - 3*q^3*qi + q^2*qi^2 + q^2 + q*qi + 1)) * hqi
  · ring
  · linear_combination (2*q*(2*q^2 - q*qi - 1)) * hqi
  · ring
  · ring
  · ring
  · linear_combination (-4*q^2) * hqi
  · linear_combination (-2*q*(2*q^2 - q*qi - 1)) * hqi
  · ring
  · linear_combination (4*q^2) * hqi
  · ring
  · ring
  · linear_combination (-4*q^2) * hqi
  · linear_combination (-2*q*(2*q^2 - q*qi - 1)) * hqi
  · ring
  · linear_combination (4*q^2) * hqi
  · ring
  · ring
  · ring
  · ring
  · ring
  · linear_combination (8*q^2) * hqi
  · ring
  · ring

/-- **Item 3 for `G` itself.** `v_rad = antisymVec q = (q³, −q², −q², q, q, −1)` lies in the kernel
of `G = gramMatrixZH (q³ di) (q − qi)` whenever `q` and `q² + 1` are units. -/
theorem gramMatrixZH_mul_antisymVec_eq_zero {q qi di : R} (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) (i : Fin 6) :
    (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * antisymVec q j) = 0 := by
  have h0 := gramConvDCleared_mul_antisymVec_eq_zero q i
  simp_rw [gramConvDCleared_eq_gramMatrixZH hqi hdi i, mul_assoc, ← Finset.mul_sum] at h0
  calc (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * antisymVec q j)
      = ((q ^ 2 + 1) * di) ^ 2 *
          (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * antisymVec q j) := by
        rw [hdi]; ring
    _ = di ^ 2 * ((q ^ 2 + 1) ^ 2 *
          ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * antisymVec q j) := by ring
    _ = 0 := by rw [h0, mul_zero]

end Rows

section RowsOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_iff_of_mul_eq {x d n : R} (hd : 0 < d) (h : x * d = n) : 0 < x ↔ 0 < n := by
  constructor
  · intro hx; rw [← h]; exact mul_pos hx hd
  · intro hn
    by_contra hx
    push_neg at hx
    have := mul_nonpos_of_nonpos_of_nonneg hx hd.le
    rw [h] at this
    linarith

private lemma nonneg_iff_of_mul_eq {x d n : R} (hd : 0 < d) (h : x * d = n) : 0 ≤ x ↔ 0 ≤ n := by
  constructor
  · intro hx; rw [← h]; exact mul_nonneg hx hd.le
  · intro hn
    by_contra hx
    push_neg at hx
    have := mul_neg_of_neg_of_pos hx hd
    rw [h] at this
    linarith

/-- The numerator `p(q) = q¹⁰ + q⁶ − q⁴ + q² − 1` of row `5` is strictly increasing on `q ≥ 0`. -/
theorem coneRow5_numerator_strictMono {a b : R} (ha : 0 ≤ a) (hab : a < b) :
    a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1 < b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1 := by
  set A := a ^ 2 with hA
  set B := b ^ 2 with hB
  have hA0 : 0 ≤ A := by positivity
  have hAB : A < B := by rw [hA, hB]; nlinarith
  have hquad : 0 < A ^ 2 + A * B + B ^ 2 - A - B + 1 := by
    nlinarith [sq_nonneg (A - 1), sq_nonneg (B - 1), sq_nonneg (A + B)]
  have hB0 : 0 ≤ B := le_of_lt (lt_of_le_of_lt hA0 hAB)
  have hquart : 0 ≤ B ^ 4 + B ^ 3 * A + B ^ 2 * A ^ 2 + B * A ^ 3 + A ^ 4 := by positivity
  have key : (b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1) - (a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1) =
      (B - A) * ((B ^ 4 + B ^ 3 * A + B ^ 2 * A ^ 2 + B * A ^ 3 + A ^ 4) +
        (A ^ 2 + A * B + B ^ 2 - A - B + 1)) := by
    rw [hA, hB]; ring
  have : 0 < (b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1) - (a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1) := by
    rw [key]; exact mul_pos (by linarith) (by linarith)
  linarith

/-- If `p(q) ≥ 0` then `q⁶ + q² − 1 > 0`: `p = q⁴(q⁶ + q² − 1) + q² − 1`, and
`q⁶ + q² − 1 ≤ 0` forces `q² < 1`. -/
theorem cubic_factor_pos_of_row5_nonneg {q : R}
    (h5 : 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) : 0 < q ^ 6 + q ^ 2 - 1 := by
  by_contra hc
  push_neg at hc
  have hq2 : q ^ 2 < 1 := by
    by_contra h1
    push_neg at h1
    have : (1 : R) ≤ q ^ 6 := by
      have : q ^ 6 = (q ^ 2) ^ 3 := by ring
      rw [this]; exact one_le_pow₀ h1
    linarith
  have e : q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1 = q ^ 4 * (q ^ 6 + q ^ 2 - 1) + (q ^ 2 - 1) := by ring
  have : q ^ 4 * (q ^ 6 + q ^ 2 - 1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (by positivity) hc
  linarith

/-- **Row signs and the cone condition, all-proton ordering.** For `q > 0`: rows `0, 2, 3` are
positive; rows `1, 4` are positive for `q ≥ 9/10`; and `G t ≥ 0` componentwise iff the row-`5`
numerator `p(q)` is non-negative, so row `5` alone sets the threshold. -/
theorem allProtonCone_signs {q qi di : R} (hq : 0 < q) (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) :
    0 < allProtonCone q qi di 0 ∧ 0 < allProtonCone q qi di 2 ∧ 0 < allProtonCone q qi di 3 ∧
    (9 ≤ 10 * q → 0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4) ∧
    ((∀ i : Fin 6, 0 ≤ allProtonCone q qi di i) ↔ 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) := by
  obtain ⟨e0, e1, e2, e3, e4, e5⟩ := allProtonCone_rows_cleared hqi hdi
  have hD : 0 < (q ^ 2 + 1) ^ 2 := by positivity
  have hD4 : 0 < q * (q ^ 2 + 1) ^ 2 := by positivity
  have hquart : 0 < q ^ 8 + q ^ 4 - q ^ 2 + 1 := by
    nlinarith [sq_nonneg (q ^ 2 - 1), sq_nonneg (q ^ 4 - q ^ 2), pow_pos hq 2, pow_pos hq 4]
  have r14 : 0 < q ^ 6 + q ^ 2 - 1 →
      0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4 := fun hc =>
    ⟨(pos_iff_of_mul_eq hD e1).2 (by positivity),
      (pos_iff_of_mul_eq hD4 e4).2 (by positivity)⟩
  refine ⟨(pos_iff_of_mul_eq hD e0).2 (by positivity), (pos_iff_of_mul_eq hD e2).2 (by positivity),
    (pos_iff_of_mul_eq hD e3).2 (by positivity), fun h9 => r14 ?_, ?_⟩
  · have hq2 : (81 : R) ≤ 100 * q ^ 2 := by nlinarith
    have hq6 : (531441 : R) ≤ 1000000 * q ^ 6 := by
      have : q ^ 6 = (q ^ 2) ^ 3 := by ring
      rw [this]; nlinarith [sq_nonneg (q ^ 2), mul_nonneg (sq_nonneg q) (sq_nonneg (q ^ 2))]
    nlinarith
  · constructor
    · intro hall
      have := (nonneg_iff_of_mul_eq hD e5).1 (hall 5)
      linarith
    · intro h5
      obtain ⟨p1, p4⟩ := r14 (cubic_factor_pos_of_row5_nonneg h5)
      have p5 : 0 ≤ allProtonCone q qi di 5 := (nonneg_iff_of_mul_eq hD e5).2 (by linarith)
      have p0 := (pos_iff_of_mul_eq hD e0).2 (by positivity)
      have p2 := (pos_iff_of_mul_eq hD e2).2 (by positivity)
      have p3 := (pos_iff_of_mul_eq hD e3).2 (by positivity)
      intro i
      fin_cases i
      · exact p0.le
      · exact p1.le
      · exact p2.le
      · exact p3.le
      · exact p4.le
      · exact p5

/-- **Item 4, all eight orderings, for `G` and `t` themselves.** For `q > 1` every component of
`G t` is strictly positive, in every strand-type ordering: the cleared cone vector of
`coneConvDCleared_pos_of_one_lt` is `(q² + 1)² q³ · (G · 8t)`, and `(q² + 1)² q³ > 0`. -/
theorem gramMatrixZH_toffoli8NF_pos_of_one_lt {q qi di : R} (hq : 1 < q) (hqi : q * qi = 1)
    (hdi : (q ^ 2 + 1) * di = 1) (k0 k1 k2 : Bool) (i : Fin 6) :
    0 < ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * toffoli8NF k0 k1 k2 (q - qi) j := by
  have hc := coneConvDCleared_pos_of_one_lt hq k0 k1 k2 i
  simp_rw [gramConvDCleared_eq_gramMatrixZH hqi hdi i,
    toffoli8NFCleared_eq_toffoli8NF hqi k0 k1 k2] at hc
  have e : (∑ j : Fin 6, (q ^ 2 + 1) ^ 2 * gramMatrixZH (q ^ 3 * di) (q - qi) i j *
      (q ^ 3 * toffoli8NF k0 k1 k2 (q - qi) j)) =
      ((q ^ 2 + 1) ^ 2 * q ^ 3) *
        ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) i j * toffoli8NF k0 k1 k2 (q - qi) j := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun j _ => ?_)
    ring
  rw [e] at hc
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hd : 0 < (q ^ 2 + 1) ^ 2 * q ^ 3 := by positivity
  exact pos_of_mul_pos_right hc hd.le

end RowsOrdered

section RowsReal

/-- The row-`5` numerator over `ℝ`. -/
noncomputable def coneRow5Num (q : ℝ) : ℝ := q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1

/-- The all-proton cone vector over `ℝ`, with the witnesses `q⁻¹` and `(q² + 1)⁻¹`. -/
noncomputable def allProtonConeReal (q : ℝ) (i : Fin 6) : ℝ :=
  allProtonCone q q⁻¹ (q ^ 2 + 1)⁻¹ i

/-- **The threshold `q_c`.** Over `ℝ` there is a unique positive root `q_c` of the row-`5`
numerator; it lies in `(1/2, 9/10)`, and for `q > 0` the all-proton cone condition `G t ≥ 0`
holds exactly when `q ≥ q_c`. -/
theorem allProtonCone_threshold :
    ∃ qc : ℝ, 1 / 2 < qc ∧ qc < 9 / 10 ∧ coneRow5Num qc = 0 ∧
      (∀ q : ℝ, 0 < q → coneRow5Num q = 0 → q = qc) ∧
      (∀ q : ℝ, 0 < q → ((∀ i : Fin 6, 0 ≤ allProtonConeReal q i) ↔ qc ≤ q)) := by
  have hcont : ContinuousOn coneRow5Num (Set.Icc (1 / 2 : ℝ) (9 / 10)) := by
    unfold coneRow5Num; fun_prop
  have hmem : (0 : ℝ) ∈ Set.Ioo (coneRow5Num (1 / 2)) (coneRow5Num (9 / 10)) := by
    unfold coneRow5Num; constructor <;> norm_num
  obtain ⟨qc, ⟨hlo, hhi⟩, hz⟩ := intermediate_value_Ioo (by norm_num) hcont hmem
  have mono : ∀ a b : ℝ, 0 ≤ a → a < b → coneRow5Num a < coneRow5Num b := fun a b ha hab => by
    unfold coneRow5Num; exact coneRow5_numerator_strictMono ha hab
  have hqc0 : (0 : ℝ) ≤ qc := by linarith
  refine ⟨qc, hlo, hhi, hz, ?_, ?_⟩
  · intro q hq hq0
    rcases lt_trichotomy q qc with h | h | h
    · have := mono q qc hq.le h; linarith
    · exact h
    · have := mono qc q hqc0 h; linarith
  · intro q hq
    have hs := (allProtonCone_signs hq (mul_inv_cancel₀ hq.ne')
      (mul_inv_cancel₀ (by positivity : (q ^ 2 + 1 : ℝ) ≠ 0))).2.2.2.2
    unfold allProtonConeReal
    rw [hs]
    change (0 ≤ coneRow5Num q) ↔ qc ≤ q
    constructor
    · intro h
      by_contra hlt
      push_neg at hlt
      have := mono q qc hq.le hlt; linarith
    · intro h
      rcases h.lt_or_eq with h | h
      · have := mono qc q hqc0 h; linarith
      · rw [← h, hz]

/-- **Row `5` is not a monomial in the amplitudes on `[1/2, 9/10]`.** On `(0, 1)` the products
`8P₇₇ · W_std`, with `W_std = (q²+1)²/(q⁴+4q²+1)`, and `8P₇₆` are strictly positive, while row `5`
vanishes at `q_c ∈ (1/2, 9/10)`. Hence no `c · (8P₇₇ W_std)^a · (8P₇₆)^b` with `c ≠ 0` agrees with
row `5` on `[1/2, 9/10]`. -/
theorem allProtonCone_row5_not_monomial :
    (∀ q : ℝ, 0 < q → q < 1 →
      0 < diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1)) ∧
        0 < offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹)) ∧
    ∀ (c : ℝ) (a b : ℕ), c ≠ 0 → ¬ ∀ q ∈ Set.Icc (1 / 2 : ℝ) (9 / 10),
      allProtonConeReal q 5 =
        c * (diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1))) ^ a *
        offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) ^ b := by
  have amp : ∀ q : ℝ, 0 < q → q < 1 →
      0 < diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1)) ∧
        0 < offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) := by
    intro q hq hq1
    have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
    have hdi : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
    have a77 := (toffoli_transfer_amplitudes_signs hq hqi hdi).1
    have e76 := offDiag_76_cleared hqi hdi
    refine ⟨mul_pos a77 (by positivity), ?_⟩
    have hden : 0 < 2 * q * (q ^ 2 + 1) ^ 2 := by positivity
    have hn : 0 < 8 * -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
      have : 0 < (1 - q) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) := by
        have : 0 < 1 - q := by linarith
        positivity
      nlinarith
    by_contra hx
    push_neg at hx
    have := mul_nonpos_of_nonpos_of_nonneg hx hden.le
    rw [e76] at this
    linarith
  refine ⟨amp, ?_⟩
  intro c a b hc hall
  obtain ⟨qc, hlo, hhi, hz, -, -⟩ := allProtonCone_threshold
  have hqc : 0 < qc := by linarith
  have h5 : allProtonConeReal qc 5 = 0 := by
    have e5 := (allProtonCone_rows_cleared (mul_inv_cancel₀ hqc.ne')
      (mul_inv_cancel₀ (by positivity : (qc ^ 2 + 1 : ℝ) ≠ 0))).2.2.2.2.2
    unfold coneRow5Num at hz
    rw [hz, mul_zero] at e5
    unfold allProtonConeReal
    rcases mul_eq_zero.1 e5 with h | h
    · exact h
    · exfalso; have : (0 : ℝ) < (qc ^ 2 + 1) ^ 2 := by positivity
      linarith
  have hv := hall qc ⟨hlo.le, hhi.le⟩
  rw [h5] at hv
  obtain ⟨p1, p2⟩ := amp qc hqc (by linarith)
  have : c * (diagTransfer8 true true true (qc ^ 3 * (qc ^ 2 + 1)⁻¹) (qc - qc⁻¹) *
      ((qc ^ 2 + 1) ^ 2 / (qc ^ 4 + 4 * qc ^ 2 + 1))) ^ a *
      offDiagTransfer8 true true false true true true (qc ^ 3 * (qc ^ 2 + 1)⁻¹) (qc - qc⁻¹) ^ b
      ≠ 0 := mul_ne_zero (mul_ne_zero hc (pow_ne_zero _ p1.ne')) (pow_ne_zero _ p2.ne')
  exact this hv.symm

end RowsReal

/-- **`prop:toffoli-lp-stability` at one `q > 0`** (over `ℝ`, `qi = q⁻¹`, `di = (q² + 1)⁻¹`,
`z = q³ di`, `h = q − qi`). Conjuncts, by item of the statement:

* (a) items 1, 3 and the all-orderings part of item 4: `toffoli_lp_stability` (amplitude signs,
  `v_rad ∈ ker G`, cone positivity for `q > 1` in all eight orderings, row `5` in closed form and
  positive for `q ≥ 9/10`);
* (b) item 4, all-proton rows: rows `0, 2, 3` positive, rows `1, 4` positive for `q ≥ 9/10`,
  `G t ≥ 0` iff the row-`5` numerator is `≥ 0` (`allProtonCone_signs`);
* (c) item 1: `P₇₆ < 0 < P₆₇` for `q > 1` and the antisymmetry defect positive for `q ≠ 1`
  (`toffoli_transfer_amplitudes_signs`);
* (d) item 1: the closed forms of `P₇₇, P₆₆, P₇₆, P₆₇` and of `P₆₇ + P₇₆` (`diag_77_cleared`,
  `diag_66_cleared`, `offDiag_76_cleared`, `offDiag_67_cleared`,
  `offDiag_antisymmetry_defect_cleared`);
* (e) item 4: the six rows in closed form (`allProtonCone_rows_cleared`);
* (f) item 4: `P₇₆ = −ħ (q⁶+q⁴+2q²+1)/(2(q²+1)²)` and `P₇₆ ħ ≤ 0`;
* (g) item 4: the curve relation (`toffoli_zh_curve_relation`);
* (h) item 4: the degree-2 relation (`coneRow5_degree_two_relation`).

All amplitudes are the scaled `8 P` of `ToffoliAllOrderingsConeAndRadical`. -/
theorem toffoli_lp_stability_at {q : ℝ} (hq : 0 < q) :
    let qi := q⁻¹
    let di := (q ^ 2 + 1)⁻¹
    let z := q ^ 3 * di
    let h := q - qi
    -- (a) items 1, 3, 4: `toffoli_lp_stability`
    ((0 < diagTransfer8 true true true (q ^ 3 * di) (q - qi) ∧
        0 < diagTransfer8 true true false (q ^ 3 * di) (q - qi) ∧
        (offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi) = 0 ↔ q = 1) ∧
        (offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) = 0 ↔ q = 1)) ∧
      (∀ i : Fin 6, (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0) ∧
      (1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
        0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) ∧
      (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) *
          (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) ∧
      (9 ≤ 10 * q → 0 <
        ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j)) ∧
    -- (b) item 4, all-proton row signs and the cone condition: `allProtonCone_signs`
    (0 < allProtonCone q qi di 0 ∧ 0 < allProtonCone q qi di 2 ∧ 0 < allProtonCone q qi di 3 ∧
      (9 ≤ 10 * q → 0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4) ∧
      ((∀ i : Fin 6, 0 ≤ allProtonCone q qi di i) ↔ 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) ∧
    -- (c) item 1, signs and zeros: `toffoli_transfer_amplitudes_signs`
    (0 < diagTransfer8 true true true z h ∧ 0 < diagTransfer8 true true false z h ∧
      (offDiagTransfer8 true true false true true true z h = 0 ↔ q = 1) ∧
      (offDiagTransfer8 true true true true true false z h = 0 ↔ q = 1) ∧
      (1 < q → offDiagTransfer8 true true false true true true z h < 0 ∧
        0 < offDiagTransfer8 true true true true true false z h) ∧
      (q ≠ 1 → 0 < offDiagTransfer8 true true true true true false z h +
        offDiagTransfer8 true true false true true true z h)) ∧
    -- (d) item 1, closed forms of the four amplitudes and of the antisymmetry defect
    (diagTransfer8 true true true z h * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
      diagTransfer8 true true false z h * (4 * q * (q ^ 2 + 1) ^ 2) =
        8 * ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2)) ∧
      offDiagTransfer8 true true false true true true z h * (2 * q * (q ^ 2 + 1) ^ 2) =
        8 * -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) ∧
      offDiagTransfer8 true true true true true false z h * (2 * q * (q ^ 2 + 1) ^ 2) =
        8 * ((q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1)) ∧
      (offDiagTransfer8 true true true true true false z h + offDiagTransfer8 true true false true true true z h) *
          (2 * (q ^ 2 + 1)) = 8 * (q * (q - 1) ^ 2 * (q + 1) ^ 2)) ∧
    -- (e) item 4, the six all-proton rows in closed form: `allProtonCone_rows_cleared`
    (allProtonCone q qi di 0 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
      allProtonCone q qi di 1 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 2 * (q ^ 6 + q ^ 2 - 1)) ∧
      allProtonCone q qi di 2 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 4 + 1) ^ 2 ∧
      allProtonCone q qi di 3 * (q ^ 2 + 1) ^ 2 = 8 * (q * (q ^ 8 + q ^ 4 - q ^ 2 + 1)) ∧
      allProtonCone q qi di 4 * (q * (q ^ 2 + 1) ^ 2) = 8 * ((q ^ 4 + 1) * (q ^ 6 + q ^ 2 - 1)) ∧
      allProtonCone q qi di 5 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) ∧
    -- (f) item 4, `P₇₆ = −ħ (q⁶+q⁴+2q²+1)/(2(q²+1)²)` and `P₇₆ ħ ≤ 0`
    (offDiagTransfer8 true true false true true true z h * (2 * (q ^ 2 + 1) ^ 2) =
        8 * -(h * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) ∧
      offDiagTransfer8 true true false true true true z h * h ≤ 0) ∧
    -- (g) item 4, the curve relation: `toffoli_zh_curve_relation`
    (h ^ 3 * z - h ^ 2 * z ^ 2 + 4 * h * z - 4 * z ^ 2 + 1 = 0 ∧ (q + qi) ^ 2 * z * (z - h) = 1) ∧
    -- (h) item 4, the degree-2 relation: `coneRow5_degree_two_relation` with `f4 = 4⁻¹`
    (let f4 : ℝ := 4⁻¹
      let M00 := (q ^ 4 + 1) * qi ^ 3 * di ^ 2
      let M33 := q * (q ^ 2 + 1) * f4
      let M44 := (q ^ 2 + 1) * f4 * qi ^ 3
      let P77 := q ^ 3 * (q ^ 4 + 1) * di ^ 2
      9 * (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) =
        2 * (-16 + 5 * M00 ^ 2 - 240 * M00 * M33 - 40 * M00 * M44 + 10 * M00 * P77
          - 112 * M33 ^ 2 + 240 * M33 * M44 + 152 * M33 * P77 + 80 * M44 ^ 2 + 5 * P77 ^ 2)) := by
  intro qi di z h
  have hqi : q * qi = 1 := mul_inv_cancel₀ hq.ne'
  have hdi : (q ^ 2 + 1) * di = 1 := mul_inv_cancel₀ (by positivity)
  have hf4 : (4 : ℝ) * 4⁻¹ = 1 := by norm_num
  have e76 := offDiag_76_cleared hqi hdi
  have hS : 0 < q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1 := by positivity
  have hD : 0 < 2 * (q ^ 2 + 1) ^ 2 := by positivity
  have f76 : offDiagTransfer8 true true false true true true z h * (2 * (q ^ 2 + 1) ^ 2) =
      8 * -(h * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) := by
    simp only [z, h]
    linear_combination qi * e76 - (offDiagTransfer8 true true false true true true (q ^ 3 * di)
      (q - qi) * (2 * (q ^ 2 + 1) ^ 2) + 8 * q * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) * hqi
  have s76 : offDiagTransfer8 true true false true true true z h * h ≤ 0 := by
    have e : offDiagTransfer8 true true false true true true z h * h * (2 * (q ^ 2 + 1) ^ 2) =
        -(8 * (h ^ 2 * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1))) := by
      linear_combination h * f76
    by_contra hx
    push_neg at hx
    have := mul_pos hx hD
    rw [e] at this
    have : 0 ≤ h ^ 2 * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1) := by positivity
    linarith
  exact ⟨toffoli_lp_stability hq hqi hdi, allProtonCone_signs hq hqi hdi,
    toffoli_transfer_amplitudes_signs hq hqi hdi,
    ⟨diag_77_cleared hqi hdi, diag_66_cleared hqi hdi, e76, offDiag_67_cleared hqi hdi,
      offDiag_antisymmetry_defect_cleared hqi hdi⟩,
    allProtonCone_rows_cleared hqi hdi, ⟨f76, s76⟩, toffoli_zh_curve_relation hqi hdi,
    coneRow5_degree_two_relation hqi hdi hf4⟩

/-- Item 2: `8 P₇₇(1) = 8 · (1/2)`. -/
theorem toffoli_P77_at_one :
    diagTransfer8 true true true ((1 : ℝ) ^ 3 * ((1 : ℝ) ^ 2 + 1)⁻¹) (1 - (1 : ℝ)⁻¹) = 8 * (1 / 2) := by
  have e := diag_77_cleared (R := ℝ) (q := 1) (qi := (1 : ℝ)⁻¹) (di := ((1 : ℝ) ^ 2 + 1)⁻¹)
    (by norm_num) (by norm_num)
  generalize diagTransfer8 true true true ((1 : ℝ) ^ 3 * ((1 : ℝ) ^ 2 + 1)⁻¹) (1 - (1 : ℝ)⁻¹)
    = X at e ⊢
  norm_num at e ⊢
  linarith

/-- Item 4: the all-proton normal-form vector is `8 t = 8 (0, 0, 1, ħ, 0, 0)`. -/
theorem toffoli8NF_allProton (h : ℝ) : toffoli8NF true true true h = ![0, 0, 8, 8 * h, 0, 0] := by
  funext j
  fin_cases j <;>
    simp [toffoli8NF, chain0Scaled, chain1Scaled, crossing2] <;> ring

/-- **The cleared tables are `(q² + 1)² G` and `8 q³ t`, over `ℝ`.** For every `q ≠ 0` (where
`ħ = q − q⁻¹` is defined): the bridge for the Gram matrix, the bridge for the Toffoli vector, item 3
(`G · antisymVec q = 0`) for `G` itself, and, for `q > 1`, item 4's positivity of every component of
`G · 8t` in all eight orderings for `G` and `t` themselves. -/
theorem toffoli_lp_stability_bridges :
    (∀ q : ℝ, q ≠ 0 → ∀ i j : Fin 6,
      gramConvDCleared q i j = (q ^ 2 + 1) ^ 2 * gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j) ∧
    (∀ q : ℝ, q ≠ 0 → ∀ (k0 k1 k2 : Bool) (j : Fin 6),
      toffoli8NFCleared k0 k1 k2 q j = q ^ 3 * toffoli8NF k0 k1 k2 (q - q⁻¹) j) ∧
    (∀ q : ℝ, q ≠ 0 → ∀ i : Fin 6,
      (∑ j : Fin 6, gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j * antisymVec q j) = 0) ∧
    (∀ q : ℝ, 1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
      0 < ∑ j : Fin 6, gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j *
        toffoli8NF k0 k1 k2 (q - q⁻¹) j) := by
  have hqi : ∀ q : ℝ, q ≠ 0 → q * q⁻¹ = 1 := fun q hq => mul_inv_cancel₀ hq
  have hdi : ∀ q : ℝ, (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := fun q => mul_inv_cancel₀ (by positivity)
  refine ⟨fun q hq i j => gramConvDCleared_eq_gramMatrixZH (hqi q hq) (hdi q) i j,
    fun q hq k0 k1 k2 j => toffoli8NFCleared_eq_toffoli8NF (hqi q hq) k0 k1 k2 j,
    fun q hq i => gramMatrixZH_mul_antisymVec_eq_zero (hqi q hq) (hdi q) i, ?_⟩
  intro q hq k0 k1 k2 i
  exact gramMatrixZH_toffoli8NF_pos_of_one_lt hq (hqi q (lt_trans zero_lt_one hq).ne') (hdi q)
    k0 k1 k2 i

-- The statement alone (eleven conjuncts, the first with `let`s) needs more than the default
-- heartbeat budget to elaborate; the proof is term assembly.
set_option maxHeartbeats 400000 in
/-- **`prop:toffoli-lp-stability`, complete statement** (resolving declaration). Conjuncts:

1. `toffoli_lp_stability_at` for every `q > 0`, whole (items 1, 3, 4 at each `q`);
2. item 2: `8 P₇₇(1) = 8 · (1/2)`;
3. item 4: the all-proton normal-form vector is `8 t = 8 (0, 0, 1, ħ, 0, 0)`;
4. item 4: row `5` in the intrinsic coordinates, `8 (G t)₅ = 8 (z² + 2ħz + 3ħ²z² + ħ³z + ħ⁴z²)`
   for all `z, ħ` (`coneRow5_allProton_zh`);
5. item 4: the row-`5` numerator is strictly increasing on `q ≥ 0`
   (`coneRow5_numerator_strictMono`);
6. item 4: the threshold `q_c ∈ (1/2, 9/10)`, unique positive root, with feasibility iff `q ≥ q_c`
   (`allProtonCone_threshold`);
7. item 4: both parts of `allProtonCone_row5_not_monomial` (the amplitudes `P₇₇ W_std` and `P₇₆` are
   positive on `(0, 1)`, and no `c (P₇₇ W_std)^a P₇₆^b`, `c ≠ 0`, equals row `5` on `[1/2, 9/10]`).
8. the bridge for the Gram matrix: for every `q ≠ 0`, `gramConvDCleared q = (q² + 1)² G`
   (`gramConvDCleared_eq_gramMatrixZH`), so the kernel and positivity statements of conjunct 1(a),
   made about the cleared table, are statements about `G`;
9. the bridge for the Toffoli vector: for every `q ≠ 0` and every ordering,
   `toffoli8NFCleared = q³ · 8 t` (`toffoli8NFCleared_eq_toffoli8NF`);
10. item 3 for `G` itself and for every `q ≠ 0` (where `ħ` is defined): `G · antisymVec q = 0`
    (`gramMatrixZH_mul_antisymVec_eq_zero`);
11. item 4 for `G` and `t` themselves: for `q > 1`, every component of `G · 8t` is positive in all
    eight orderings (`gramMatrixZH_toffoli8NF_pos_of_one_lt`).

The numerical value of `q_c`, the spectrum of `G` and the codimension count are not claimed here
(they are in `rem:toffoli-lp-stability-spectrum`). -/
theorem toffoli_lp_stability_statement :
    (∀ q : ℝ, 0 < q →
      let qi := q⁻¹
      let di := (q ^ 2 + 1)⁻¹
      let z := q ^ 3 * di
      let h := q - qi
      -- (a) items 1, 3, 4: `toffoli_lp_stability`
      ((0 < diagTransfer8 true true true (q ^ 3 * di) (q - qi) ∧
          0 < diagTransfer8 true true false (q ^ 3 * di) (q - qi) ∧
          (offDiagTransfer8 true true false true true true (q ^ 3 * di) (q - qi) = 0 ↔ q = 1) ∧
          (offDiagTransfer8 true true true true true false (q ^ 3 * di) (q - qi) = 0 ↔ q = 1)) ∧
        (∀ i : Fin 6, (∑ j : Fin 6, gramConvDCleared q i j * antisymVec q j) = 0) ∧
        (1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
          0 < ∑ j : Fin 6, gramConvDCleared q i j * toffoli8NFCleared k0 k1 k2 q j) ∧
        (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) *
            (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1) ∧
        (9 ≤ 10 * q → 0 <
          ∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j)) ∧
      -- (b) item 4, all-proton row signs and the cone condition: `allProtonCone_signs`
      (0 < allProtonCone q qi di 0 ∧ 0 < allProtonCone q qi di 2 ∧ 0 < allProtonCone q qi di 3 ∧
        (9 ≤ 10 * q → 0 < allProtonCone q qi di 1 ∧ 0 < allProtonCone q qi di 4) ∧
        ((∀ i : Fin 6, 0 ≤ allProtonCone q qi di i) ↔ 0 ≤ q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) ∧
      -- (c) item 1, signs and zeros: `toffoli_transfer_amplitudes_signs`
      (0 < diagTransfer8 true true true z h ∧ 0 < diagTransfer8 true true false z h ∧
        (offDiagTransfer8 true true false true true true z h = 0 ↔ q = 1) ∧
        (offDiagTransfer8 true true true true true false z h = 0 ↔ q = 1) ∧
        (1 < q → offDiagTransfer8 true true false true true true z h < 0 ∧
          0 < offDiagTransfer8 true true true true true false z h) ∧
        (q ≠ 1 → 0 < offDiagTransfer8 true true true true true false z h +
          offDiagTransfer8 true true false true true true z h)) ∧
      -- (d) item 1, closed forms of the four amplitudes and of the antisymmetry defect
      (diagTransfer8 true true true z h * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
        diagTransfer8 true true false z h * (4 * q * (q ^ 2 + 1) ^ 2) =
          8 * ((q ^ 4 + 1) * (q ^ 4 + q ^ 2 + 2)) ∧
        offDiagTransfer8 true true false true true true z h * (2 * q * (q ^ 2 + 1) ^ 2) =
          8 * -((q - 1) * (q + 1) * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) ∧
        offDiagTransfer8 true true true true true false z h * (2 * q * (q ^ 2 + 1) ^ 2) =
          8 * ((q - 1) * (q + 1) * (2 * q ^ 6 + q ^ 4 + q ^ 2 + 1)) ∧
        (offDiagTransfer8 true true true true true false z h + offDiagTransfer8 true true false true true true z h) *
            (2 * (q ^ 2 + 1)) = 8 * (q * (q - 1) ^ 2 * (q + 1) ^ 2)) ∧
      -- (e) item 4, the six all-proton rows in closed form: `allProtonCone_rows_cleared`
      (allProtonCone q qi di 0 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 3 * (q ^ 4 + 1)) ∧
        allProtonCone q qi di 1 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 2 * (q ^ 6 + q ^ 2 - 1)) ∧
        allProtonCone q qi di 2 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 4 + 1) ^ 2 ∧
        allProtonCone q qi di 3 * (q ^ 2 + 1) ^ 2 = 8 * (q * (q ^ 8 + q ^ 4 - q ^ 2 + 1)) ∧
        allProtonCone q qi di 4 * (q * (q ^ 2 + 1) ^ 2) = 8 * ((q ^ 4 + 1) * (q ^ 6 + q ^ 2 - 1)) ∧
        allProtonCone q qi di 5 * (q ^ 2 + 1) ^ 2 = 8 * (q ^ 10 + q ^ 6 - q ^ 4 + q ^ 2 - 1)) ∧
      -- (f) item 4, `P₇₆ = −ħ (q⁶+q⁴+2q²+1)/(2(q²+1)²)` and `P₇₆ ħ ≤ 0`
      (offDiagTransfer8 true true false true true true z h * (2 * (q ^ 2 + 1) ^ 2) =
          8 * -(h * (q ^ 6 + q ^ 4 + 2 * q ^ 2 + 1)) ∧
        offDiagTransfer8 true true false true true true z h * h ≤ 0) ∧
      -- (g) item 4, the curve relation: `toffoli_zh_curve_relation`
      (h ^ 3 * z - h ^ 2 * z ^ 2 + 4 * h * z - 4 * z ^ 2 + 1 = 0 ∧ (q + qi) ^ 2 * z * (z - h) = 1) ∧
      -- (h) item 4, the degree-2 relation: `coneRow5_degree_two_relation` with `f4 = 4⁻¹`
      (let f4 : ℝ := 4⁻¹
        let M00 := (q ^ 4 + 1) * qi ^ 3 * di ^ 2
        let M33 := q * (q ^ 2 + 1) * f4
        let M44 := (q ^ 2 + 1) * f4 * qi ^ 3
        let P77 := q ^ 3 * (q ^ 4 + 1) * di ^ 2
        9 * (∑ j : Fin 6, gramMatrixZH (q ^ 3 * di) (q - qi) 5 j * toffoli8NF true true true (q - qi) j) =
          2 * (-16 + 5 * M00 ^ 2 - 240 * M00 * M33 - 40 * M00 * M44 + 10 * M00 * P77
            - 112 * M33 ^ 2 + 240 * M33 * M44 + 152 * M33 * P77 + 80 * M44 ^ 2 + 5 * P77 ^ 2))) ∧
    diagTransfer8 true true true ((1 : ℝ) ^ 3 * ((1 : ℝ) ^ 2 + 1)⁻¹) (1 - (1 : ℝ)⁻¹) = 8 * (1 / 2) ∧
    (∀ h : ℝ, toffoli8NF true true true h = ![0, 0, 8, 8 * h, 0, 0]) ∧
    (∀ z h : ℝ, (∑ j : Fin 6, gramMatrixZH z h 5 j * toffoli8NF true true true h j) =
      8 * (z ^ 2 + 2 * h * z + 3 * h ^ 2 * z ^ 2 + h ^ 3 * z + h ^ 4 * z ^ 2)) ∧
    (∀ a b : ℝ, 0 ≤ a → a < b →
      a ^ 10 + a ^ 6 - a ^ 4 + a ^ 2 - 1 < b ^ 10 + b ^ 6 - b ^ 4 + b ^ 2 - 1) ∧
    (∃ qc : ℝ, 1 / 2 < qc ∧ qc < 9 / 10 ∧ coneRow5Num qc = 0 ∧
      (∀ q : ℝ, 0 < q → coneRow5Num q = 0 → q = qc) ∧
      (∀ q : ℝ, 0 < q → ((∀ i : Fin 6, 0 ≤ allProtonConeReal q i) ↔ qc ≤ q))) ∧
    ((∀ q : ℝ, 0 < q → q < 1 →
      0 < diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1)) ∧
        0 < offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹)) ∧
    ∀ (c : ℝ) (a b : ℕ), c ≠ 0 → ¬ ∀ q ∈ Set.Icc (1 / 2 : ℝ) (9 / 10),
      allProtonConeReal q 5 =
        c * (diagTransfer8 true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) *
          ((q ^ 2 + 1) ^ 2 / (q ^ 4 + 4 * q ^ 2 + 1))) ^ a *
        offDiagTransfer8 true true false true true true (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) ^ b) ∧
    (∀ q : ℝ, q ≠ 0 → ∀ i j : Fin 6,
      gramConvDCleared q i j = (q ^ 2 + 1) ^ 2 * gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j) ∧
    (∀ q : ℝ, q ≠ 0 → ∀ (k0 k1 k2 : Bool) (j : Fin 6),
      toffoli8NFCleared k0 k1 k2 q j = q ^ 3 * toffoli8NF k0 k1 k2 (q - q⁻¹) j) ∧
    (∀ q : ℝ, q ≠ 0 → ∀ i : Fin 6,
      (∑ j : Fin 6, gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j * antisymVec q j) = 0) ∧
    (∀ q : ℝ, 1 < q → ∀ (k0 k1 k2 : Bool) (i : Fin 6),
      0 < ∑ j : Fin 6, gramMatrixZH (q ^ 3 * (q ^ 2 + 1)⁻¹) (q - q⁻¹) i j *
        toffoli8NF k0 k1 k2 (q - q⁻¹) j) := by
  exact ⟨fun q hq => toffoli_lp_stability_at hq, toffoli_P77_at_one, toffoli8NF_allProton,
    fun z h => coneRow5_allProton_zh z h,
    fun a b ha hab => coneRow5_numerator_strictMono ha hab, allProtonCone_threshold,
    allProtonCone_row5_not_monomial, toffoli_lp_stability_bridges⟩

end QOU.InformationTheory
