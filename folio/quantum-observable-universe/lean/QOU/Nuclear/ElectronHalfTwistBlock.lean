/-
Copyright (c) 2026. All rights reserved.

# The electron word σ₀σ₁σ₀ on the Hecke blocks of H₃

Owner ruling 2026-11-21: the electron is `Δ = σ₀σ₁σ₀ ∈ B₃` (closure: the Hopf link).

Results (generic `[CommRing R]` with units where inverses appear, `h = q − q⁻¹`):

* `trace_halfTwist`  : on the two-dimensional block `V_(2,1)`, tr Δ = 0.
* `det_halfTwist`    : on that block, det Δ = −1.
* `halfTwist_sq`     : on that block, Δ² = 1.
* `halfTwist_trivial`: on `V_(3)`, Δ = q³; `cosh_halfTwist_trivial_ge_one` gives `2 ≤ q³ + q⁻³` for `0 < q`.
* `markov_halfTwist` : `t(Δ) = z (h z + 1)`.
* `markov_halfTwist_zD` / `sector_sum_eq_markov_zD` : at convention D, `z = q³·(q²+1)⁻¹`,
  this equals `q³ (q⁴+1)·(q²+1)⁻²`.
-/
import QOU.Nuclear.PhotonVertexEigenphase

namespace QOU.QBeta.ElectronHalfTwistBlock

open Matrix QOU.QBeta.PhotonVertexEigenphase

variable {R : Type*} [CommRing R]

/-- The `V_(2,1)` block data, with both Hecke relations and both generator traces. -/
structure HeckeBlock2 (h : R) extends HeckeBlock h where
  hecke0 : S0 * S0 = h • S0 + 1
  tr1 : S1.trace = h

/-- The electron word `Δ = σ₀σ₁σ₀` on the block. -/
def halfTwist {h : R} (B : HeckeBlock2 h) : Matrix (Fin 2) (Fin 2) R :=
  B.S0 * B.S1 * B.S0

theorem trace_halfTwist {h : R} (B : HeckeBlock2 h) : (halfTwist B).trace = 0 := by
  have e : (halfTwist B).trace = (B.S0 * B.S0 * B.S1).trace := by
    rw [halfTwist, Matrix.trace_mul_comm, ← Matrix.mul_assoc]
  rw [e, B.hecke0, Matrix.add_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_add,
    Matrix.trace_smul, B.tr01, B.tr1, smul_eq_mul]
  ring

theorem det_halfTwist {h : R} (B : HeckeBlock2 h) : (halfTwist B).det = -1 := by
  rw [halfTwist, Matrix.det_mul, Matrix.det_mul, B.det0, B.det1]
  ring

/-- Cayley–Hamilton for a 2×2 matrix of trace 0 and determinant −1. -/
theorem sq_of_trace_zero_det_neg_one (M : Matrix (Fin 2) (Fin 2) R) (ht : M.trace = 0)
    (hd : M.det = -1) : M * M = 1 := by
  rw [Matrix.det_fin_two] at hd
  rw [Matrix.trace_fin_two] at ht
  have h11 : M 1 1 = -M 0 0 := by linear_combination ht
  rw [h11] at hd
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, h11] <;>
    first | linear_combination (-1 : R) * hd | ring

theorem halfTwist_sq {h : R} (B : HeckeBlock2 h) : halfTwist B * halfTwist B = 1 :=
  sq_of_trace_zero_det_neg_one _ (trace_halfTwist B) (det_halfTwist B)

/-- On the trivial block σ₀ = σ₁ = q, so Δ = q³. -/
theorem halfTwist_trivial (q : R) : q * q * q = q ^ 3 := by ring

/-- Over any strictly ordered commutative ring, for a positive unit `q : Kˣ`,
`2 ≤ q³ + q⁻³` (the cleared form of `1 ≤ (q³ + q⁻³)/2`). -/
theorem cosh_halfTwist_trivial_ge_one {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q : Kˣ) (hq : (0 : K) < (q : K)) :
    2 ≤ (q : K) ^ 3 + (↑q⁻¹ : K) ^ 3 := by
  have hq3 : (0 : K) < (q : K) ^ 3 := by positivity
  have hqi3 : (q : K) ^ 3 * (↑q⁻¹ : K) ^ 3 = 1 := by
    calc (q : K) ^ 3 * (↑q⁻¹ : K) ^ 3 = ((q : K) * (↑q⁻¹ : K)) ^ 3 := by ring
      _ = 1 := by rw [q.mul_inv, one_pow]
  have hdiff : (q : K) ^ 3 * ((q : K) ^ 3 + (↑q⁻¹ : K) ^ 3 - 2) = ((q : K) ^ 3 - 1) ^ 2 := by
    linear_combination hqi3
  have hnn : (0 : K) ≤ (q : K) ^ 3 * ((q : K) ^ 3 + (↑q⁻¹ : K) ^ 3 - 2) := by
    rw [hdiff]; exact sq_nonneg _
  have hge : (0 : K) ≤ (q : K) ^ 3 + (↑q⁻¹ : K) ^ 3 - 2 :=
    nonneg_of_mul_nonneg_right hnn hq3
  linarith

/-- The Markov value of the electron word, from cyclicity, the Markov property and the
Hecke relation alone. -/
theorem markov_halfTwist {A : Type*} [Ring A] [Algebra R A] (t : A →ₗ[R] R)
    (cyc : ∀ a b : A, t (a * b) = t (b * a)) (s0 s1 : A) (h z : R)
    (hecke : s0 * s0 = h • s0 + 1) (mark : t (s0 * s0 * s1) = z * t (s0 * s0))
    (t0 : t s0 = z) (t1 : t 1 = 1) :
    t (s0 * s1 * s0) = z * (h * z + 1) := by
  rw [cyc, ← mul_assoc, mark, hecke, map_add, map_smul, t0, t1, smul_eq_mul]

/-- At convention D, `z = q³·u⁻¹` for `(u : R) = q² + 1`. -/
theorem markov_halfTwist_zD (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    (q : R) ^ 3 * (↑u⁻¹ : R) *
        (((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R)) + 1)
      = (q : R) ^ 3 * ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2 := by
  have hq3 : ((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3 = (q : R) ^ 4 - (q : R) ^ 2 := by
    linear_combination (-(q : R) ^ 2) * q.mul_inv
  calc (q : R) ^ 3 * (↑u⁻¹ : R) *
        (((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R)) + 1)
      = (q : R) ^ 3 * (↑u⁻¹ : R) *
          ((((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3) * (↑u⁻¹ : R) + (u : R) * (↑u⁻¹ : R)) := by
          rw [u.mul_inv]; ring
    _ = (q : R) ^ 3 * ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2 := by
          rw [hq3, hu]; ring

/-- Every electron weight sector carries trace `q³`. -/
theorem sector_trace_halfTwist {h : R} (B : HeckeBlock2 h) (q : R) (copies : ℕ) :
    q ^ 3 + (copies : R) * (halfTwist B).trace = q ^ 3 := by
  rw [trace_halfTwist B]
  ring

/-- Summing the four electron sectors gives the Markov value of Δ at convention D
(`(s : R) = q + q⁻¹`, `(u : R) = q² + 1`). -/
theorem sector_sum_eq_markov_zD (q u s : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1)
    (hs : (s : R) = (q : R) + (↑q⁻¹ : R)) :
    ((q : R) ^ 3 + (q : R) + (↑q⁻¹ : R) + (↑q⁻¹ : R) ^ 3) * (q : R) ^ 3 * (↑s⁻¹ : R) ^ 3
      = (q : R) ^ 3 * ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  have hsinv : (↑s⁻¹ : R) = (q : R) * (↑u⁻¹ : R) := by
    have hsu : (s : R) * (q : R) = (u : R) := by
      rw [hs, hu]; linear_combination hqi
    calc (↑s⁻¹ : R) = (↑s⁻¹ : R) * ((u : R) * (↑u⁻¹ : R)) := by rw [u.mul_inv, mul_one]
      _ = ((↑s⁻¹ : R) * (s : R)) * ((q : R) * (↑u⁻¹ : R)) := by rw [← hsu]; ring
      _ = (q : R) * (↑u⁻¹ : R) := by rw [s.inv_mul, one_mul]
  have h4 : ((q : R) ^ 3 + (q : R) + (↑q⁻¹ : R) + (↑q⁻¹ : R) ^ 3) * (q : R) ^ 3 =
      ((q : R) ^ 4 + 1) * (u : R) := by
    rw [hu]
    linear_combination
      (((q : R) ^ 2 * (↑q⁻¹ : R) ^ 2 + (q : R) * (↑q⁻¹ : R) + 1) + (q : R) ^ 2) * hqi
  rw [hsinv]
  calc ((q : R) ^ 3 + (q : R) + (↑q⁻¹ : R) + (↑q⁻¹ : R) ^ 3) * (q : R) ^ 3 *
        ((q : R) * (↑u⁻¹ : R)) ^ 3
      = (((q : R) ^ 3 + (q : R) + (↑q⁻¹ : R) + (↑q⁻¹ : R) ^ 3) * (q : R) ^ 3) *
          (q : R) ^ 3 * (↑u⁻¹ : R) ^ 3 := by ring
    _ = (q : R) ^ 3 * ((q : R) ^ 4 + 1) * ((u : R) * (↑u⁻¹ : R)) * (↑u⁻¹ : R) ^ 2 := by
          rw [h4]; ring
    _ = (q : R) ^ 3 * ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2 := by rw [u.mul_inv, mul_one]

end QOU.QBeta.ElectronHalfTwistBlock
