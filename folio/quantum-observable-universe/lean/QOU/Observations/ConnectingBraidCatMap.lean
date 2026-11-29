import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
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

No real numbers, no measured value, no `q₀`.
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
theorem fig8_shape {K : Type*} [Field K] (z : K) (hz : z ^ 2 - z + 1 = 0) :
    z * (1 - z) = 1 ∧ z ^ 3 = -1 ∧ (1 - z)⁻¹ = z ∧ 1 - z⁻¹ = z := by
  have h1 : z * (1 - z) = 1 := by linear_combination -hz
  have hinv : z⁻¹ = 1 - z := inv_eq_of_mul_eq_one_right h1
  refine ⟨h1, by linear_combination (z + 1) * hz, inv_eq_of_mul_eq_one_left h1, ?_⟩
  rw [hinv]; ring

/-- Orbit tetrahedron of an order-3 rotation `z ↦ λ z` (`λ² + λ + 1 = 0`): vertices
`∞, 1, λ, λ²` have shape `(λ² − 1)/(λ − 1) = 1 + λ`, and `1 + λ` is a root of the
regular-tetrahedron polynomial. -/
theorem orbit_shape_regular {K : Type*} [Field K] (l : K) (hl : l ^ 2 + l + 1 = 0)
    (hl1 : l ≠ 1) : (l ^ 2 - 1) / (l - 1) = 1 + l ∧ (1 + l) ^ 2 - (1 + l) + 1 = 0 := by
  have hsub : l - 1 ≠ 0 := sub_ne_zero.mpr hl1
  refine ⟨?_, by linear_combination hl⟩
  rw [div_eq_iff hsub]; ring

section Hecke
variable {F : Type*} [Field F]

/-- Standard 2-dimensional Hecke block (as in `LeptonMassAtI`). -/
def T0 (q : F) : Matrix (Fin 2) (Fin 2) F := !![q, 1; 0, -q⁻¹]
def T1 (q : F) : Matrix (Fin 2) (Fin 2) F := !![-q⁻¹, 0; 1, q]
/-- Explicit inverse of `T1`. -/
def T1inv (q : F) : Matrix (Fin 2) (Fin 2) F := !![-q, 0; 1, q⁻¹]

theorem T1_mul_inv {q : F} (hq : q ≠ 0) : T1 q * T1inv q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1, T1inv, Matrix.mul_apply, Fin.sum_univ_two, hq]

theorem T1inv_mul {q : F} (hq : q ≠ 0) : T1inv q * T1 q = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T1, T1inv, Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- Hexagon 2-cell: the kite on the braid-relation cell has trivial boundary holonomy. -/
theorem hecke_braid {q : F} (hq : q ≠ 0) : T0 q * T1 q * T0 q = T1 q * T0 q * T1 q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0, T1, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

/-- `σ₀σ₁ ↦ !![0,q;-q⁻¹,-1]`. -/
theorem hecke_T0T1 {q : F} (hq : q ≠ 0) : T0 q * T1 q = !![0, q; -q⁻¹, -1] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [T0, T1, Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- The centre generator `Δ² = (σ₀σ₁)³` acts by the identity on this block. -/
theorem hecke_delta_sq {q : F} (hq : q ≠ 0) :
    T0 q * T1 q * (T0 q * T1 q) * (T0 q * T1 q) = 1 := by
  rw [hecke_T0T1 hq]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, hq]

/-- Trace of `σ₀σ₁⁻¹` (hence of `μ e⁻¹`, its conjugate) on the standard block. -/
theorem hecke_trace_L {q : F} (hq : q ≠ 0) :
    Matrix.trace (T0 q * T1inv q) = -(q ^ 4 - q ^ 2 + 1) / q ^ 2 := by
  simp [Matrix.trace, T0, T1inv, Fin.sum_univ_two]
  field_simp
  ring

/-- The same trace in the variable `z = q²`: minus the regular-tetrahedron shape
polynomial over `z`. -/
theorem hecke_trace_L_shape {q : F} (hq : q ≠ 0) :
    Matrix.trace (T0 q * T1inv q) = -((q ^ 2) ^ 2 - q ^ 2 + 1) / q ^ 2 := by
  rw [hecke_trace_L hq]; ring

end Hecke

end QOU.Observations.ConnectingBraidCatMap
