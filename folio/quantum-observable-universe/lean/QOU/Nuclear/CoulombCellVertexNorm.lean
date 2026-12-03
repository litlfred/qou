import Mathlib.Tactic

/-!
# The γγ vertex in the (2,1) block of `H₃(q)`: letter norms are `q`, the vertex is not `q²`

Follow-up to `QOU.Nuclear.CoulombCellGammaGammaVertex` (count forced, value a fork) and the owner
ruling of 2026-12-03 that a length uses unsigned holonomy (`q` per crossing, so `c = q²`).
Probe: `computations/probes/coulomb_cell_cstar_norm/` (preregistered).

At real `q > 1` the generators of `H₃(q)` are self-adjoint and each irrep has a symmetric
(Young seminormal orthogonal) form. In the 2-dimensional block, with `b` the positive root of
`b² (q² + 1)² = q⁴ + q² + 1`,

  `σ₁ = diag(q, −q⁻¹)`,  `σ₂ = [[−1/(q³+q), b], [b, q³/(q²+1)]]`.

This file proves, over any field (with `b` given by its square):

* the matrices satisfy the Hecke and braid relations and are symmetric, so this is the block;
* `vertex_trace`, `vertex_det`: `V = σ₁ σ₂⁻¹` has trace `−(1 + h²)` and determinant `1`, with
  `h = q − q⁻¹` (the spectral data of `V`; for `1 + h² < 2` it is elliptic, spectral radius 1);
* `vertex_gram_trace`: `tr(Vᵀ V) = q⁴ + q⁻⁴ − h²`.

The singular values `s, s⁻¹` of `V` satisfy `s² + s⁻² = tr(Vᵀ V)`. The letter norms are `q`
(both `σ` and `σ⁻¹` have an eigenvalue of modulus `q`), so the product of letter norms is `q²`,
which would need `s² + s⁻² = q⁴ + q⁻⁴`. `vertex_gram_trace` shows the deficit is exactly `h²`,
nonzero for `q² ≠ 1` (`vertex_gram_trace_ne`). So the C*-norm of the vertex is strictly below `q²`:
the unsigned rule is the sum of letter log-norms (a path length), not the norm of the composite.

No measured value enters. These are identities of the Hecke algebra; nothing here selects `c`.
-/

namespace QOU.Nuclear.CoulombCellVertexNorm

open Matrix

variable {R : Type*} [Field R]

/-- `σ₁` in the (2,1) seminormal orthogonal form. -/
def s1 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -q⁻¹]

/-- `σ₂` in the (2,1) seminormal orthogonal form; `b² (q²+1)² = q⁴ + q² + 1`. -/
def s2 (q b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-1 / (q ^ 3 + q), b; b, q ^ 3 / (q ^ 2 + 1)]

/-- `σ₂⁻¹ = σ₂ − (q − q⁻¹)` (Hecke relation). -/
def s2inv (q b : R) : Matrix (Fin 2) (Fin 2) R := s2 q b - (q - q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)

/-- The γγ vertex `σ₁ σ₂⁻¹`. -/
def vertex (q b : R) : Matrix (Fin 2) (Fin 2) R := s1 q * s2inv q b

/-- `σ₂` is symmetric. -/
theorem s2_symm (q b : R) : (s2 q b)ᵀ = s2 q b := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

/-- Hecke relation for `σ₂`: `σ₂ σ₂⁻¹ = 1`. -/
theorem s2_mul_inv {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) : s2 q b * s2inv q b = 1 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  have e : b ^ 2 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq1)]; exact hb
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : q + q ^ 3 ≠ 0 := by rwa [add_comm]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s2, s2inv, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> (try simp only [e]) <;>
    field_simp <;> ring

/-- Braid relation `σ₁ σ₂ σ₁ = σ₂ σ₁ σ₂`. -/
theorem braid {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) : s1 q * s2 q b * s1 q = s2 q b * s1 q * s2 q b := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  have e : b ^ 2 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq1)]; exact hb
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : q + q ^ 3 ≠ 0 := by rwa [add_comm]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, s2, Matrix.mul_apply, Fin.sum_univ_two] <;> ring_nf <;> (try simp only [e]) <;>
    field_simp <;> ring

/-- The vertex has trace `−(1 + h²)`, `h = q − q⁻¹`. -/
theorem vertex_trace {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) : (vertex q b).trace = -(1 + (q - q⁻¹) ^ 2) := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  have e : b ^ 2 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq1)]; exact hb
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : q + q ^ 3 ≠ 0 := by rwa [add_comm]
  simp [vertex, s1, s2inv, s2, Matrix.trace_fin_two, Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  field_simp; ring

/-- The vertex has determinant `1`. -/
theorem vertex_det {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) : (vertex q b).det = 1 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  have e : b ^ 2 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq1)]; exact hb
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : q + q ^ 3 ≠ 0 := by rwa [add_comm]
  simp [vertex, s1, s2inv, s2, Matrix.det_fin_two, Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  ring_nf; (try simp only [e]); field_simp; ring

/-- **`tr(Vᵀ V) = q⁴ + q⁻⁴ − h²`.** -/
theorem vertex_gram_trace {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) :
    ((vertex q b)ᵀ * vertex q b).trace = q ^ 4 + (q ^ 4)⁻¹ - (q - q⁻¹) ^ 2 := by
  have h3 : q ^ 3 + q ≠ 0 := by
    have : q ^ 3 + q = q * (q ^ 2 + 1) := by ring
    rw [this]; exact mul_ne_zero hq hq1
  have e : b ^ 2 = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq1)]; exact hb
  have hq1' : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  have h3' : q + q ^ 3 ≠ 0 := by rwa [add_comm]
  simp [vertex, s1, s2inv, s2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.transpose_apply, Matrix.vecMul, dotProduct]
  ring_nf; (try simp only [e]); field_simp; ring

/-- The product of letter norms (`q · q`) would need `tr(VᵀV) = q⁴ + q⁻⁴`; it misses by `h²`,
which is nonzero unless `q² = 1`. -/
theorem vertex_gram_trace_ne {q b : R} (hq : q ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (hb : b ^ 2 * (q ^ 2 + 1) ^ 2 = q ^ 4 + q ^ 2 + 1) (hq2 : q ^ 2 ≠ 1) :
    ((vertex q b)ᵀ * vertex q b).trace ≠ q ^ 4 + (q ^ 4)⁻¹ := by
  rw [vertex_gram_trace hq hq1 hb]
  intro h
  have hh : (q - q⁻¹) ^ 2 = 0 := by linear_combination -h
  have : q - q⁻¹ = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hh
  apply hq2
  field_simp at this
  linear_combination this

end QOU.Nuclear.CoulombCellVertexNorm
