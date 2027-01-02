/-
# On the short nucleon difference, every Q_β functional reads one number

Bean `qou-99qc` (which functional is `ε` in `Q_β = |ε(Δ)|·E₀`). Mass-pipeline gap 5.

Base ring (§7c): generic `[CommRing K]` with explicit `IsUnit` hypotheses on `2`, `q`, `[2]_q`,
and `q² + 1`; `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]` only for `abs_tau_deltaS_le`.
No `ℝ`. No `sorry`, no axiom.
-/
import QOU.Confinement.RightLineTraceObstruction
import Mathlib.Algebra.Order.Ring.Abs
import QOU.Core.QStep

namespace QOU.QuarkState.QBetaChiralityReduction

open QOU.QuarkState.RightLineTraceObstruction Matrix

section Ring

variable {K : Type*} [CommRing K] {q : K}

/-- `h = q − q⁻¹` (with `q⁻¹ = Ring.inverse q`). -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (Ring.inverse q)
/-- `[2]_q = q + q⁻¹`. -/
noncomputable def b2 (q : K) : K := q + Ring.inverse q

/-- The scalar `c·1` in the block ring. -/
def sc (c : K) : Blk K := (c, c • (1 : Matrix (Fin 2) (Fin 2) K), c)

/-- Proton, short model: `σ₁·(σ₂ − h/2)`. -/
noncomputable def Bp (q : K) : Blk K := S1 q * (S2 q - sc (hh q * Ring.inverse (2 : K)))

/-- Neutron, short model: `(σ₁ − h/2)·(σ₂ − h)`. -/
noncomputable def Bn (q : K) : Blk K :=
  (S1 q - sc (hh q * Ring.inverse (2 : K))) * (S2 q - sc (hh q))

/-- `Δ_S = 𝓑_n − 𝓑_p`. -/
noncomputable def deltaS (q : K) : Blk K := Bn q - Bp q

/-- The chirality grading of `σ₁`: `(σ₁ + σ₁⁻¹)/[2] = (2σ₁ − h)/[2]`. -/
noncomputable def J1 (q : K) : Blk K := Ring.inverse (b2 q) • (2 • S1 q - sc (hh q))

/-- The chirality grading of `σ₂`. -/
noncomputable def J2 (q : K) : Blk K := Ring.inverse (b2 q) • (2 • S2 q - sc (hh q))

theorem deltaS_eq (h2 : IsUnit (2 : K)) :
    deltaS q = sc (hh q ^ 2 * Ring.inverse (2 : K)) -
      (hh q * Ring.inverse (2 : K)) • (S1 q + S2 q) := by
  have e2 : (2 : K) * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel 2 h2
  unfold deltaS Bn Bp sc S1 S2
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp; simp only [hh, QStep.stepTwo, b2]
    linear_combination q * (q - Ring.inverse q) * e2
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Matrix.vecMul, dotProduct] <;>
      (try simp only [hh, QStep.stepTwo]) <;>
      first | ring1 |
        linear_combination (q ^ 2 - q * Ring.inverse q) * e2 |
        linear_combination (q - Ring.inverse q) * e2 |
        linear_combination (Ring.inverse q ^ 2 - q * Ring.inverse q) * e2 |
        linear_combination (q * Ring.inverse q - q ^ 2) * e2 |
        linear_combination (Ring.inverse q - q) * e2 |
        linear_combination (q * Ring.inverse q - Ring.inverse q ^ 2) * e2
  · simp; simp only [hh, QStep.stepTwo, b2]
    linear_combination -Ring.inverse q * (q - Ring.inverse q) * e2

/-- The trivial-block value is `−h[2]/2`. -/
theorem deltaS_trivial (h2 : IsUnit (2 : K)) :
    (deltaS q).1 = -(hh q * b2 q * Ring.inverse (2 : K)) := by
  rw [deltaS_eq h2]
  simp [sc, S1, S2, hh, QStep.stepTwo, b2]
  ring1

/-- The sign block sees minus the trivial block. -/
theorem deltaS_sign (h2 : IsUnit (2 : K)) : (deltaS q).2.2 = -(deltaS q).1 := by
  rw [deltaS_eq h2]
  simp [sc, S1, S2, hh, QStep.stepTwo]
  ring1

/-- The standard block does not see `Δ_S`: `χ₍₂,₁₎(Δ_S) = 0`. -/
theorem chi21_deltaS (h2 : IsUnit (2 : K)) : trace (deltaS q).2.1 = 0 := by
  rw [deltaS_eq h2]
  simp [sc, S1, S2, hh, QStep.stepTwo, trace_fin_two]
  ring1

/-- **Every block-weighted trace on `Δ_S`.** -/
theorem tau_deltaS (h2 : IsUnit (2 : K)) (y3 y21 y111 : K) :
    tau y3 y21 y111 (deltaS q) = -(hh q * b2 q * Ring.inverse (2 : K)) * (y3 - y111) := by
  unfold tau
  rw [chi21_deltaS h2, deltaS_sign h2, deltaS_trivial h2]
  ring

theorem tau_J1 (hq2 : IsUnit (b2 q)) (y3 y21 y111 : K) :
    tau y3 y21 y111 (J1 q) = y3 - y111 := by
  have e2 : b2 q * Ring.inverse (b2 q) = 1 := Ring.mul_inverse_cancel _ hq2
  simp [tau, J1, sc, S1, hh, QStep.stepTwo, b2, trace_fin_two] at e2 ⊢
  linear_combination (y3 - y111) * e2

theorem tau_J2 (hq2 : IsUnit (b2 q)) (y3 y21 y111 : K) :
    tau y3 y21 y111 (J2 q) = y3 - y111 := by
  have e2 : b2 q * Ring.inverse (b2 q) = 1 := Ring.mul_inverse_cancel _ hq2
  simp [tau, J2, sc, S2, hh, QStep.stepTwo, b2, trace_fin_two] at e2 ⊢
  linear_combination (y3 - y111) * e2

/-- **The reduction.** On `Δ_S` a trace enters only through its chirality expectation
`τ(J) = τ(P_L) − τ(P_R)`. -/
theorem tau_deltaS_eq_tau_J (h2 : IsUnit (2 : K)) (hq2 : IsUnit (b2 q))
    (y3 y21 y111 : K) :
    tau y3 y21 y111 (deltaS q) =
      -(hh q * b2 q * Ring.inverse (2 : K)) * tau y3 y21 y111 (J1 q) := by
  rw [tau_deltaS h2, tau_J1 hq2]

/-- The augmentation (`y₃ = 1`, other weights `0`). -/
theorem tau_deltaS_augmentation (h2 : IsUnit (2 : K)) :
    tau 1 0 0 (deltaS q) = -(hh q * b2 q * Ring.inverse (2 : K)) := by
  rw [tau_deltaS h2]; ring

/-- Convention D: `y₃ = (q⁴+1)·((q²+1)²)⁻¹`, `y₂₁ = q²·((q²+1)²)⁻¹`, `y₁₁₁ = 0`. -/
theorem tau_deltaS_conventionD (h2 : IsUnit (2 : K)) :
    tau ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))
        (q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)) 0 (deltaS q) =
      -(hh q * b2 q * Ring.inverse (2 : K)) *
        ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) := by
  rw [tau_deltaS h2]; ring

/-- The convention-D weights are normalised: `y₃ + 2y₂₁ = 1`. -/
theorem conventionD_normalised (hq2' : IsUnit (q ^ 2 + 1)) :
    (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) +
      2 * (q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)) = 1 := by
  linear_combination Ring.mul_inverse_cancel _ (hq2'.pow 2)

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

/-- **The augmentation is the ceiling.** For a normalised trace with `y₁₁₁ = 0` and
non-negative weights, `|τ(Δ_S)| ≤ |h[2]/2|`. -/
theorem abs_tau_deltaS_le (h2 : IsUnit (2 : K)) {y3 y21 : K} (h3 : 0 ≤ y3) (h21 : 0 ≤ y21)
    (hn : y3 + 2 * y21 = 1) :
    |tau y3 y21 0 (deltaS q)| ≤ |hh q * b2 q * Ring.inverse (2 : K)| := by
  rw [tau_deltaS h2, sub_zero, abs_mul, abs_neg, abs_of_nonneg h3]
  have : y3 ≤ 1 := by linarith
  calc |hh q * b2 q * Ring.inverse (2 : K)| * y3
      ≤ |hh q * b2 q * Ring.inverse (2 : K)| * 1 := mul_le_mul_of_nonneg_left this (abs_nonneg _)
    _ = |hh q * b2 q * Ring.inverse (2 : K)| := mul_one _

end Ordered

end QOU.QuarkState.QBetaChiralityReduction
