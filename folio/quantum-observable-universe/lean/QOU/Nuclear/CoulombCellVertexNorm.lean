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

variable {R : Type*} [CommRing R]

local notation "inv" => Ring.inverse

/-- `σ₁` on the two-dimensional block, for a unit `q`. -/
def s1 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R := !![(q : R), 0; 0, -(↑q⁻¹ : R)]

/-- `σ₂`; the denominators `q³ + q = q (q² + 1)` and `q² + 1` are units (`inv = Ring.inverse`). -/
noncomputable def s2 (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![-((↑q⁻¹ : R) * inv ((q : R) ^ 2 + 1)), b; b, (q : R) ^ 3 * inv ((q : R) ^ 2 + 1)]

/-- `σ₂⁻¹ = σ₂ − (q − q⁻¹)`. -/
noncomputable def s2inv (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R :=
  s2 q b - ((q : R) - ↑q⁻¹) • (1 : Matrix (Fin 2) (Fin 2) R)

/-- The vertex `σ₁ σ₂⁻¹`. -/
noncomputable def vertex (q : Rˣ) (b : R) : Matrix (Fin 2) (Fin 2) R := s1 q * s2inv q b

theorem s2_symm (q : Rˣ) (b : R) : (s2 q b)ᵀ = s2 q b := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

theorem s2_mul_inv {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    s2 q b * s2inv q b = 1 := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ hq1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s2, s2inv, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2) * hb
      + (-b^2*(q : R)*(↑q⁻¹ : R) - b^2 + (q : R)^4*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)*(↑q⁻¹ : R) - (↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1) + 1) * hqi
      + (-(q : R)^2*(↑q⁻¹ : R)^2*(b^2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*Ring.inverse ((q : R) ^ 2 + 1) + b^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1) - (↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1) - Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hd
  · linear_combination (-b*((q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^2*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R) - (↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) + (↑q⁻¹ : R))) * hqi
      + (b*(q : R)*(↑q⁻¹ : R)*((q : R) - (↑q⁻¹ : R))) * hd
  · linear_combination (-b*((q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^2*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R) - (↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) + (↑q⁻¹ : R))) * hqi
      + (b*(q : R)*(↑q⁻¹ : R)*((q : R) - (↑q⁻¹ : R))) * hd
  · linear_combination ((q : R)*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)^2) * hb
      + (-b^2 - (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^5*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1) + (q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) + 1) * hqi
      + (-(q : R)*(↑q⁻¹ : R)*(b^2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*Ring.inverse ((q : R) ^ 2 + 1) + b^2 - (q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) - (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hd

theorem braid {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    s1 q * s2 q b * s1 q = s2 q b * s1 q * s2 q b := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ hq1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, s2, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((q : R)*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2) * hb
      + (b^2*(q : R)^5*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*b^2*(q : R)^3*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + b^2*(q : R)*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2 - b^2*(q : R)*(↑q⁻¹ : R)^2 - b^2*(↑q⁻¹ : R)
      + (q : R)^2*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) + (q : R)*Ring.inverse ((q : R) ^ 2
      + 1)) * hqi + (-(q : R)^2*(↑q⁻¹ : R)^2*(b^2*(q : R)^2*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1) + b^2*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*(↑q⁻¹ : R) - (q : R)*Ring.inverse ((q : R) ^ 2 + 1))) * hd
  · linear_combination (-b*(q : R)*(↑q⁻¹ : R)*((q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hqi + (b*(q : R)^2*(↑q⁻¹ : R)^2) * hd
  · linear_combination (-b*(q : R)*(↑q⁻¹ : R)*((q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hqi + (b*(q : R)^2*(↑q⁻¹ : R)^2) * hd
  · linear_combination (-(q : R)^3*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2) * hb
      + ((q : R)*(b^2*(q : R)*(↑q⁻¹ : R) + b^2 + (q : R)^5*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^5*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^4*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1))) * hqi
      + ((q : R)^3*(↑q⁻¹ : R)^2*(b^2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2 - (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1))) * hd

theorem vertex_trace {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    (vertex q b).trace = -(1 + ((q : R) - ↑q⁻¹) ^ 2) := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ hq1
  simp [vertex, s1, s2inv, s2, Matrix.trace_fin_two, Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  · linear_combination (-1) * hqi + (-(q : R)*(↑q⁻¹ : R)) * hd

theorem vertex_det {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    (vertex q b).det = 1 := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ hq1
  simp [vertex, s1, s2inv, s2, Matrix.det_fin_two, Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  · linear_combination ((q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2) * hb
      + (b^2*(q : R)^7*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*b^2*(q : R)^5*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + b^2*(q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - b^2*(q : R)^3*(↑q⁻¹ : R)^3 - b^2*(q : R)^2*(↑q⁻¹ : R)^2 - b^2*(q : R)*(↑q⁻¹ : R)
      + (q : R)^8*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^7*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^2 - (q : R)^7*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^6*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^6*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^6*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^5*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^5*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^5*(↑q⁻¹ : R)^3 - (q : R)^5*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^4*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)^4*(↑q⁻¹ : R)^4 - (q : R)^4*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^4*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^4*(↑q⁻¹ : R)^2 - (q : R)^3*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^3*(↑q⁻¹ : R)^5 + (q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)^3*(↑q⁻¹ : R)^3
      + (q : R)^3*(↑q⁻¹ : R) - (q : R)^2*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^2*(↑q⁻¹ : R)^4 + (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^2*(↑q⁻¹ : R)^2 - (q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)*(↑q⁻¹ : R)^3 + (q : R)*(↑q⁻¹ : R) + 1) * hqi
      + (-(q : R)^3*(↑q⁻¹ : R)^3*(b^2*(q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*(q : R)*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) + b^2*(q : R)*(↑q⁻¹ : R)
      + (q : R)^4*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) - (q : R)^3*(↑q⁻¹ : R)
      + (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + 2*(q : R)^2*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)*(↑q⁻¹ : R)^3 - Ring.inverse ((q : R) ^ 2 + 1) - 1)) * hd

theorem vertex_gram_trace {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1) :
    ((vertex q b)ᵀ * vertex q b).trace =
      (q : R) ^ 4 + (↑q⁻¹ : R) ^ 4 - ((q : R) - ↑q⁻¹) ^ 2 := by
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  have hd := Ring.mul_inverse_cancel _ hq1
  simp [vertex, s1, s2inv, s2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.transpose_apply, Matrix.vecMul, dotProduct]
  · linear_combination ((q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2*((q : R)^4
      + 1)) * hb + (b^2*(q : R)^6*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + b^2*(q : R)^5*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*b^2*(q : R)^4*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2 - b^2*(q : R)^4*(↑q⁻¹ : R)^2
      + 2*b^2*(q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2 - b^2*(q : R)^3*(↑q⁻¹ : R)
      + b^2*(q : R)^2*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)^2 - b^2*(q : R)^2*(↑q⁻¹ : R)^4 - b^2*(q : R)^2
      + b^2*(q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - b^2*(q : R)*(↑q⁻¹ : R)^3 - b^2*(↑q⁻¹ : R)^2
      - 2*(q : R)^9*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - 4*(q : R)^7*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^6*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*(q : R)^6*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^6*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1)^2 - 2*(q : R)^5*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2
      + 1)^2 - 2*(q : R)^5*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2
      + 1) - 3*(q : R)^5*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*(q : R)^5*(↑q⁻¹ : R)^3 - 2*(q : R)^4*(↑q⁻¹ : R)^4
      + (q : R)^4*(↑q⁻¹ : R)^2 - 2*(q : R)^3*(↑q⁻¹ : R)^5*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*(q : R)^3*(↑q⁻¹ : R)^5 - 2*(q : R)^3*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)^2 - 2*(q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^3*(↑q⁻¹ : R) - (q : R)^2*(↑q⁻¹ : R)^4*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)^2*(↑q⁻¹ : R)^4 - (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)^2
      + 2*(q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - (q : R)^2 - (q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2 + 1)^2
      + (q : R)*(↑q⁻¹ : R)^3 + 2*(q : R)*(↑q⁻¹ : R) - (↑q⁻¹ : R)^2) * hqi
      + (-(q : R)^3*(↑q⁻¹ : R)^3*(b^2*(q : R)^4*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*(q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*(q : R)^2*Ring.inverse ((q : R) ^ 2 + 1) + b^2*(q : R)^2
      + b^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + b^2*(↑q⁻¹ : R)^2 - 2*(q : R)^5*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)^3*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2 + 1) - 2*(q : R)^3*(↑q⁻¹ : R)
      + (q : R)^2*(↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1) + 2*(q : R)^2*(↑q⁻¹ : R)^2
      + (q : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^2 - 2*(q : R)*(↑q⁻¹ : R)^3*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)*(↑q⁻¹ : R)^3 - 2*(q : R)*(↑q⁻¹ : R)*Ring.inverse ((q : R) ^ 2
      + 1) - 2*(q : R)*(↑q⁻¹ : R) + (↑q⁻¹ : R)^2*Ring.inverse ((q : R) ^ 2 + 1)
      + (↑q⁻¹ : R)^2)) * hd

/-- The Gram trace differs from `q⁴ + q⁻⁴` unless `q² = 1` (over a domain). -/
theorem vertex_gram_trace_ne [IsDomain R] {q : Rˣ} {b : R} (hq1 : IsUnit ((q : R) ^ 2 + 1))
    (hb : b ^ 2 * ((q : R) ^ 2 + 1) ^ 2 = (q : R) ^ 4 + (q : R) ^ 2 + 1)
    (hq2 : (q : R) ^ 2 ≠ 1) :
    ((vertex q b)ᵀ * vertex q b).trace ≠ (q : R) ^ 4 + (↑q⁻¹ : R) ^ 4 := by
  rw [vertex_gram_trace hq1 hb]
  intro h
  have hh : ((q : R) - ↑q⁻¹) ^ 2 = 0 := by linear_combination -h
  have : (q : R) - ↑q⁻¹ = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hh
  apply hq2
  have hqi : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination (q : R) * this + hqi

end QOU.Nuclear.CoulombCellVertexNorm
