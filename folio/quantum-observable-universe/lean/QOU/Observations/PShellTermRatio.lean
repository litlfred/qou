import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# QOU.Observations.PShellTermRatio — the `p²`/`p⁴` term ratio and the Fock pole kernel

Content block `prop:p-shell-term-ratio` (bean `qou-zf1c`, milestone `qou-zfm0`).
Everything is stated over a commutative ring, with no fractions and no measured value.

1. *One configuration.*  If the three `p²` terms have energies
   `E(³P) = F₀ - 5F₂`, `E(¹D) = F₀ + F₂`, `E(¹S) = F₀ + 10F₂`
   (Condon–Shortley `F₂ = F²/25`), then
   `2 (E(¹S) - E(¹D)) = 3 (E(¹D) - E(³P))` for every `F₀, F₂`:
   the ratio is `3/2` whatever the radial functions are (`one_config_ratio`).
2. *The n = 2 complex of carbon.*  In the first order of the `1/Z` expansion the
   `³P` and `¹D` blocks on `{2s²2p², 2p⁴}` are integer matrices (scale
   `2⁹·3⁸·5 = 16796160`, unit `Z` hartree).  The `¹D` block is the `³P` block,
   conjugated by `diag(1, -1)`, plus `2·3¹¹ = 354294` times the identity
   (`carbon_D_eq_shift`).  So both eigenvalues move together and
   `E(¹D) - E(³P) = 2·3¹¹` exactly (`carbon_trace_shift`, `carbon_det_shift`):
   configuration mixing moves the ratio only through `¹S`.
3. *Fock's chordal identity at the pole.*  For the stereographic image `u` of a
   momentum `k` on the sphere of scale `P`, with `s = P² + k²` and
   `u₄ · s = P² - k²`, the chordal distance to the pole satisfies
   `s · |u - e₄|² = 4 k²` (`fock_pole_chordal`, `chordal_to_pole`).
   Hence the electron–electron kernel `1/k²` is `4 / (s |u - e₄|²)`: Fock's kernel
   `1/|u - u'|²` with one point at the pole, whose eigenvalue on degree `n - 1`
   harmonics is `2π²/n` (Fock 1935, cited, not re-proved here).
-/

namespace QOU.Observations.PShellTermRatio

variable {R : Type*} [CommRing R]

/-- One `p²` configuration: `R = 3/2` with denominators cleared, for every `F₀, F₂`. -/
theorem one_config_ratio (F₀ F₂ : R) :
    2 * ((F₀ + 10 * F₂) - (F₀ + F₂)) = 3 * ((F₀ + F₂) - (F₀ - 5 * F₂)) := by
  ring

/-- Same statement for the hole shell `p⁴`: a scalar shift `c` of every term
(the closed-shell part of the particle–hole conjugate) leaves the ratio unchanged. -/
theorem one_config_ratio_shift (F₀ F₂ c : R) :
    2 * ((F₀ + 10 * F₂ + c) - (F₀ + F₂ + c)) = 3 * ((F₀ + F₂ + c) - (F₀ - 5 * F₂ + c)) := by
  ring

/-- Carbon `³P` block on `{2s²2p², 2p⁴}`, scaled by `16796160`, unit `Z` hartree. -/
def carbonP : Matrix (Fin 2) (Fin 2) ℤ := !![54788395, -492075; -492075, 59394815]

/-- Carbon `¹D` block on `{2s²2p², 2p⁴}`, same scale. -/
def carbonD : Matrix (Fin 2) (Fin 2) ℤ := !![55142689, 492075; 492075, 59749109]

/-- The sign change of the second basis vector. -/
def flip : Matrix (Fin 2) (Fin 2) ℤ := !![1, 0; 0, -1]

/-- `¹D = flip · ³P · flip + 2·3¹¹ · 1`. -/
theorem carbon_D_eq_shift :
    carbonD = flip * carbonP * flip + (2 * 3 ^ 11 : ℤ) • (1 : Matrix (Fin 2) (Fin 2) ℤ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp only [carbonD, carbonP, flip, Matrix.smul_apply, Matrix.one_apply, Matrix.add_apply,
      Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one] <;> decide

/-- Trace moves by twice the shift. -/
theorem carbon_trace_shift : carbonD.trace = carbonP.trace + 2 * (2 * 3 ^ 11) := by
  simp [carbonD, carbonP, Matrix.trace_fin_two]

/-- Determinant moves as for eigenvalues `λᵢ + c`: `det' = det + c·tr + c²`. -/
theorem carbon_det_shift :
    carbonD.det = carbonP.det + (2 * 3 ^ 11) * carbonP.trace + (2 * 3 ^ 11) ^ 2 := by
  simp [carbonD, carbonP, Matrix.det_fin_two, Matrix.trace_fin_two]

/-- Fock's chordal identity at the pole: `s · 2(1 - u₄) = 4k²`. -/
theorem fock_pole_chordal (P k u₄ s : R) (hs : s = P ^ 2 + k ^ 2)
    (hu : u₄ * s = P ^ 2 - k ^ 2) : s * (2 * (1 - u₄)) = 4 * k ^ 2 := by
  linear_combination (2 : R) * hs - 2 * hu

/-- On the unit sphere `S³`, the squared chordal distance to the pole `e₄` is `2(1 - u₄)`. -/
theorem chordal_to_pole (u₁ u₂ u₃ u₄ : R) (h : u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2 + u₄ ^ 2 = 1) :
    u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2 + (u₄ - 1) ^ 2 = 2 * (1 - u₄) := by
  linear_combination h

/-- The statement of `prop:p-shell-term-ratio`, all three parts together. -/
theorem p_shell_term_ratio_statement :
    (∀ F₀ F₂ c : R,
      2 * ((F₀ + 10 * F₂ + c) - (F₀ + F₂ + c)) = 3 * ((F₀ + F₂ + c) - (F₀ - 5 * F₂ + c))) ∧
    carbonD = flip * carbonP * flip + (2 * 3 ^ 11 : ℤ) • (1 : Matrix (Fin 2) (Fin 2) ℤ) ∧
    (∀ P k u₄ s : R, s = P ^ 2 + k ^ 2 → u₄ * s = P ^ 2 - k ^ 2 →
      s * (2 * (1 - u₄)) = 4 * k ^ 2) :=
  ⟨one_config_ratio_shift, carbon_D_eq_shift, fun P k u₄ s hs hu => fock_pole_chordal P k u₄ s hs hu⟩

end QOU.Observations.PShellTermRatio
