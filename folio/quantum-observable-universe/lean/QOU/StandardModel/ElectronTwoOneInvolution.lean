/-
  The electron word `e = σ₀σ₁σ₀` acts on the 2-dimensional irreducible block `(2,1)` of `H₃(q)` as
  an involution with trace `0` (eigenvalues `+1` and `−1`). It is the only particle word of the
  S-polynomial table (`computations/probes/spoly_particle_table/`, 2026-12-04) with `χ_(2,1) = 0`.

  Model: `σ₀ = diag(q, −q⁻¹)` and `σ₁` the unique solution of the Hecke relation and the braid
  relation with `(2,1)`-entry `1`, over any field with `q ≠ 0`, `q² + 1 ≠ 0`. The structural
  reason is that `Δ² = e²` is central and acts on `V_λ` by `q^{2c(λ)}`, `c(λ)` the content sum, and
  `c(2,1) = 0`; here it is checked directly.

  Consequence (Reading, not used in any proof): under convention D (`y_(1³) = 0`) the Markov trace
  of `e` is single-channel, `tr_D(e) = y_(3)·q³`.

  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace QOU.ElectronTwoOneInvolution

open Matrix

variable {K : Type*} [Field K]

/-- `σ₀` on the `(2,1)` block. -/
def s0 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, -q⁻¹]

/-- `σ₁` on the `(2,1)` block. -/
def s1 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-1 / (q * (q ^ 2 + 1)), (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2; 1, q ^ 3 / (q ^ 2 + 1)]

/-- The electron word `σ₀σ₁σ₀` on the `(2,1)` block. -/
def electron (q : K) : Matrix (Fin 2) (Fin 2) K := s0 q * s1 q * s0 q

variable {q : K} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
include hq hq2

omit hq2 in
theorem s0_hecke : s0 q * s0 q = (q - q⁻¹) • s0 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s0, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem s1_hecke : s1 q * s1 q = (q - q⁻¹) • s1 q + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem braid : s0 q * s1 q * s0 q = s1 q * s0 q * s1 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s0, s1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- **The electron is an involution on the `(2,1)` block.** -/
theorem electron_sq : electron q * electron q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [electron, s0, s1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

omit hq hq2 in
/-- **`χ_(2,1)(e) = 0`.** -/
theorem electron_trace : (electron q).trace = 0 := by
  simp [electron, s0, s1, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_two]
  field_simp; ring

end QOU.ElectronTwoOneInvolution
