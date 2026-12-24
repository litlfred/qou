import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Group
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The connecting braid `g = μ e⁻¹` is conjugate to the cat map `L = σ₀σ₁⁻¹`

Research front "non-abelian Stokes, kites and tetrahedra" (2026-11-29). Ruled words:
`e = σ₀σ₁σ₀`, `μ = σ₀⁴σ₁⁻¹`, `L = σ₀σ₁⁻¹` (the photon's fourth term).

* `connecting_eq_conj`: in any group whose generators satisfy the braid relation,
  `a⁴ b⁻¹ (a b a)⁻¹ = a² (a b⁻¹) a⁻²`. With `a = σ₀`, `b = σ₁` this is
  `μ e⁻¹ = σ₀² L σ₀⁻²`, an identity in `B₃`.
* `imgZ_conj`: under `B₃ → SL(2, ℤ)` (`σ₀ ↦ R`, `σ₁⁻¹ ↦ L`) the image of `μ e⁻¹` is
  `[[4,−5],[1,−1]]`, and `R⁻² · it · R² = [[2,1],[1,1]]`, the cat map.
* `fig8_shape`: a root of `z² − z + 1` is the shape of a regular ideal tetrahedron:
  all three shape parameters `z, 1/(1−z), 1 − 1/z` coincide, and `z³ = −1`.
  The once-punctured-torus bundle with monodromy `RL` is the figure-eight complement,
  layered from two such tetrahedra; this file proves only the algebraic shape facts.
* `hecke_trace_L`: on the standard 2-dimensional Hecke block the trace of `σ₀σ₁⁻¹` is
  `−(q⁴ − q² + 1)/q²`, i.e. `−(z² − z + 1)/z` at `z = q²`.
* `hecke_braid`, `hecke_delta_sq`: the hexagon 2-cell (braid relation) has trivial
  boundary holonomy, and the centre generator `Δ² = (σ₀σ₁)³` acts by `1`.

No real numbers, no measured value, no `q₀`. Base ring: a commutative ring; `x⁻¹` and `a / b` are
`Ring.inverse x` and `a * Ring.inverse b` (the field inverse and quotient over a field), and `q`
is a unit (over a field: `q ≠ 0`).
-/

namespace QOU.Observations.ConnectingBraidCatMap

open Matrix

/-- `μ e⁻¹ = σ₀² (σ₀σ₁⁻¹) σ₀⁻²` from the braid relation alone. -/
theorem connecting_eq_conj {G : Type*} [Group G] (a b : G) (h : a * b * a = b * a * b) :
    a ^ 4 * b⁻¹ * (a * b * a)⁻¹ = a ^ 2 * (a * b⁻¹) * (a ^ 2)⁻¹ := by
  have h' : b⁻¹ * a⁻¹ * b⁻¹ = a⁻¹ * b⁻¹ * a⁻¹ := by
    have := congrArg (fun x => x⁻¹) h
    simp only [mul_inv_rev] at this
    simpa [mul_assoc] using this.symm
  calc a ^ 4 * b⁻¹ * (a * b * a)⁻¹ = a ^ 4 * (b⁻¹ * a⁻¹ * b⁻¹) * a⁻¹ := by group
    _ = a ^ 4 * (a⁻¹ * b⁻¹ * a⁻¹) * a⁻¹ := by rw [h']
    _ = a ^ 2 * (a * b⁻¹) * (a ^ 2)⁻¹ := by group

/-- Image of `μ e⁻¹` in `SL(2, ℤ)`: `img μ · (img e)⁻¹`. -/
theorem imgZ_g :
    (!![5, 4; 1, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, -1; 1, 0] = !![4, -5; 1, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- `!![0,-1;1,0]` is the inverse of `img e = !![0,1;-1,0]`. -/
theorem imgZ_e_inv :
    (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![0, -1; 1, 0] = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- Conjugating by `R² = !![1,2;0,1]` takes the image of `μ e⁻¹` to the cat map. -/
theorem imgZ_conj :
    (!![1, -2; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) * !![4, -5; 1, -1] * !![1, 2; 0, 1]
      = !![2, 1; 1, 1] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- Shape facts of the regular ideal tetrahedron. -/
theorem fig8_shape {K : Type*} [CommRing K] (z : K) (hz : z ^ 2 - z + 1 = 0) :
    z * (1 - z) = 1 ∧ z ^ 3 = -1 ∧ Ring.inverse (1 - z) = z ∧ 1 - Ring.inverse z = z := by
  have h1 : z * (1 - z) = 1 := by linear_combination -hz
  have h1' : (1 - z) * z = 1 := by rw [mul_comm]; exact h1
  have hinv : Ring.inverse z = 1 - z := Ring.inverse_unit (⟨z, 1 - z, h1, h1'⟩ : Kˣ)
  refine ⟨h1, by linear_combination (z + 1) * hz,
    Ring.inverse_unit (⟨1 - z, z, h1', h1⟩ : Kˣ), ?_⟩
  rw [hinv]; ring

/-- Orbit tetrahedron of an order-3 rotation `z ↦ λ z` (`λ² + λ + 1 = 0`): vertices
`∞, 1, λ, λ²` have shape `(λ² − 1)/(λ − 1) = 1 + λ`, and `1 + λ` is a root of the
regular-tetrahedron polynomial. -/
theorem orbit_shape_regular {K : Type*} [CommRing K] (l : K) (hl : l ^ 2 + l + 1 = 0)
    (hl1 : IsUnit (l - 1)) :
    (l ^ 2 - 1) * Ring.inverse (l - 1) = 1 + l ∧ (1 + l) ^ 2 - (1 + l) + 1 = 0 := by
  have h : (l - 1) * Ring.inverse (l - 1) = 1 := Ring.mul_inverse_cancel _ hl1
  refine ⟨?_, by linear_combination hl⟩
  linear_combination (1 + l) * h

section Hecke
variable {F : Type*} [CommRing F]

/-- Standard 2-dimensional Hecke block (as in `LeptonMassAtI`). -/
noncomputable def T0 (q : F) : Matrix (Fin 2) (Fin 2) F := !![q, 1; 0, -Ring.inverse q]
noncomputable def T1 (q : F) : Matrix (Fin 2) (Fin 2) F := !![-Ring.inverse q, 0; 1, q]
/-- Explicit inverse of `T1`. -/
noncomputable def T1inv (q : F) : Matrix (Fin 2) (Fin 2) F := !![-q, 0; 1, Ring.inverse q]

theorem T1_mul_inv {q : F} (hq : IsUnit q) : T1 q * T1inv q = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1, T1inv, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (1) * h1
    | linear_combination (norm := ring1) (1) * h1

theorem T1inv_mul {q : F} (hq : IsUnit q) : T1inv q * T1 q = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1, T1inv, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (1) * h1
    | linear_combination (norm := ring1) (1) * h1

/-- Hexagon 2-cell: the kite on the braid-relation cell has trivial boundary holonomy. -/
theorem hecke_braid {q : F} (hq : IsUnit q) : T0 q * T1 q * T0 q = T1 q * T0 q * T1 q := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0, T1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (-(Ring.inverse q) - q) * h1
    | linear_combination (norm := ring1) (-1) * h1
    | linear_combination (norm := ring1) (1) * h1
    | linear_combination (norm := ring1) ((Ring.inverse q) + q) * h1

/-- `σ₀σ₁ ↦ !![0,q;-q⁻¹,-1]`. -/
theorem hecke_T0T1 {q : F} (hq : IsUnit q) : T0 q * T1 q = !![0, q; -Ring.inverse q, -1] := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0, T1, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (-1) * h1
    | linear_combination (norm := ring1) (1) * h1

/-- The centre generator `Δ² = (σ₀σ₁)³` acts by the identity on this block. -/
theorem hecke_delta_sq {q : F} (hq : IsUnit q) :
    T0 q * T1 q * (T0 q * T1 q) * (T0 q * T1 q) = 1 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  rw [hecke_T0T1 hq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
    | ring1
    | linear_combination (norm := ring1) (1) * h1
    | linear_combination (norm := ring1) (-q) * h1
    | linear_combination (norm := ring1) (-(Ring.inverse q)) * h1
    | linear_combination (norm := ring1) (2) * h1

/-- Trace of `σ₀σ₁⁻¹` (hence of `μ e⁻¹`, its conjugate) on the standard block. -/
theorem hecke_trace_L {q : F} (hq : IsUnit q) :
    Matrix.trace (T0 q * T1inv q) = -(q ^ 4 - q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  simp [Matrix.trace, T0, T1inv, Fin.sum_univ_two]
  rw [← Ring.inverse_pow]
  linear_combination ((Ring.inverse q)*q^3 - (Ring.inverse q)*q + q^2 - 1) * h1

/-- The same trace in the variable `z = q²`: minus the regular-tetrahedron shape
polynomial over `z`. -/
theorem hecke_trace_L_shape {q : F} (hq : IsUnit q) :
    Matrix.trace (T0 q * T1inv q) = -((q ^ 2) ^ 2 - q ^ 2 + 1) * Ring.inverse (q ^ 2) := by
  rw [hecke_trace_L hq]; ring

end Hecke

end QOU.Observations.ConnectingBraidCatMap
