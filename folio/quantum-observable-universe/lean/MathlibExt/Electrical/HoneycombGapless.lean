import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Matrix.Mul

/-!
# The honeycomb tight-binding band function has a zero (graphite has no gap)

The honeycomb lattice has two sites per cell (sublattices A, B). With Bloch phases `z₁ z₂` for the
two lattice translations, the nearest-neighbour hopping Hamiltonian is the Hermitian `2 × 2` matrix
`[[0, f], [conj f, 0]]` with the band function `f z₁ z₂ = 1 + z₁ + z₂`.

This is a statement about the graph only; no measured value enters.

## Results

* `H_sq`: `H² = ‖f‖² · 1`, so the two bands are `± ‖f‖`.
* `f_zero_at_K`: at the K point `(ω, ω²)`, with `ω` a primitive cube root of unity, `f = 0`
  (the two bands touch: no gap).
* `H_K_sq_zero`: `H² = 0` at K.
-/

namespace MathlibExt.Electrical.Honeycomb

open Complex Matrix

/-- Honeycomb structure factor (nearest-neighbour hopping, unit amplitude). -/
def f (z₁ z₂ : ℂ) : ℂ := 1 + z₁ + z₂

/-- Bloch Hamiltonian of the honeycomb lattice on the sublattice basis (A, B). -/
def H (z₁ z₂ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, f z₁ z₂; star (f z₁ z₂), 0]

/-- `H² = ‖f‖² · 1`: the bands are `± ‖f‖`. -/
theorem H_sq (z₁ z₂ : ℂ) :
    H z₁ z₂ * H z₁ z₂ = ((Complex.normSq (f z₁ z₂) : ℝ) : ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [H, Matrix.mul_apply, Fin.sum_univ_two]
  · exact Complex.mul_conj _
  · rw [mul_comm]; exact Complex.mul_conj _

/-- A primitive cube root of unity. -/
noncomputable def ω : ℂ := ⟨-1/2, Real.sqrt 3 / 2⟩

lemma ω_sq_add_ω_add_one : ω ^ 2 + ω + 1 = 0 := by
  apply Complex.ext <;> simp [ω, pow_two]
  · nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)]
  · ring

/-- At the K point `(ω, ω²)` the band function vanishes: the bands touch and there is no gap. -/
theorem f_zero_at_K : f ω (ω ^ 2) = 0 := by
  unfold f; linear_combination ω_sq_add_ω_add_one

/-- Both bands vanish at K, so the spectrum of `H` there is `{0}`. -/
theorem H_K_sq_zero : H ω (ω ^ 2) * H ω (ω ^ 2) = 0 := by
  rw [H_sq, f_zero_at_K]; simp

end MathlibExt.Electrical.Honeycomb
