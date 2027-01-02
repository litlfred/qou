import Mathlib.Tactic.LinearCombination
import QOU.Confinement.QBetaChiralityReduction

/-!
# The 9-strand β word as a coupler: the blind expectation gives the Markov value back

Bean `qou-8t9i`. Owner choice on the y₃ route card (2026-12-03): "9-strand blind expectation".
Audit: `docs/audits/2026-12-03-y3-label-b-decay-channel.md` §6.

## Base ring (§7c)

Pure `[CommRing K]` (`[IsDomain K]` for cancellation in `blind_y3`) with `IsUnit q` and
`IsUnit (2 : K)` — zero `[Field K]`, zero `field_simp`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.QuarkState.QBetaNineStrandBlindExpectation

open Matrix QOU.QuarkState.RightLineTraceObstruction QOU.QuarkState.QBetaChiralityReduction

variable {K : Type*} [CommRing K] {q : K}

/-- The chiral vertex `V = σ₁σ₂⁻¹`, with `σ₂⁻¹ = σ₂ − h`. -/
noncomputable def V (q : K) : Blk K := S1 q * (S2 q - sc (hh q))

/-- The `(2,1)` block of `V`. -/
noncomputable def Vm (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-q ^ 2, q; -q, 1 - Ring.inverse q ^ 2]

theorem V_eq (hq : IsUnit q) : V q = (1, Vm q, 1) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold V S1 S2 sc hh Vm
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  on_goal 2 => ext i j; fin_cases i <;> fin_cases j
  all_goals try simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply, Matrix.vecMul, dotProduct]
  all_goals try simp only [QStep.stepTwo]
  · linear_combination (1) * e
  · ring
  · ring
  · ring
  · linear_combination (1) * e

/-- `V³` is `1` on the trivial and sign blocks. -/
theorem V3_eq (hq : IsUnit q) : V q * V q * V q = (1, Vm q * Vm q * Vm q, 1) := by
  rw [V_eq hq]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp

/-- `χ₍₂,₁₎(V³)`. -/
noncomputable def c21 (q : K) : K := trace (Vm q * Vm q * Vm q)

theorem c21_eq (hq : IsUnit q) :
    c21 q = -(q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1) *
      Ring.inverse q ^ 6 := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold c21 Vm
  simp [Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination ((q * Ring.inverse q + 1) * (q ^ 10 * Ring.inverse q ^ 4
      - 3 * q ^ 8 * Ring.inverse q ^ 4 + q ^ 8 * Ring.inverse q ^ 2
      + 3 * q ^ 6 * Ring.inverse q ^ 4 - 3 * q ^ 6 * Ring.inverse q ^ 2 + q ^ 6
      - 4 * q ^ 4 * Ring.inverse q ^ 4 + 3 * q ^ 4 * Ring.inverse q ^ 2 - 3 * q ^ 4
      + 3 * q ^ 2 * Ring.inverse q ^ 4 - 4 * q ^ 2 * Ring.inverse q ^ 2 + 3 * q ^ 2
      - 3 * Ring.inverse q ^ 4 + 3 * Ring.inverse q ^ 2 - 1)) * e

/-- The standard block of `Δ_S·V³` has zero trace. -/
theorem chi21_deltaS_V3 (h2 : IsUnit (2 : K)) :
    trace ((deltaS q).2.1 * (Vm q * Vm q * Vm q)) = 0 := by
  rw [deltaS_eq h2]
  simp [sc, S1, S2, hh, QStep.stepTwo, Vm, Matrix.trace_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two]
  ring

/-- **For every block-weighted trace, `τ(Δ_S·V³) = τ(Δ_S)`.** -/
theorem tau_deltaS_mul_V3 (h2 : IsUnit (2 : K)) (hq : IsUnit q) (y3 y21 y111 : K) :
    tau y3 y21 y111 (deltaS q * (V q * V q * V q)) = tau y3 y21 y111 (deltaS q) := by
  rw [V3_eq hq]
  unfold tau
  simp only [Prod.fst_mul, Prod.snd_mul, mul_one]
  rw [chi21_deltaS_V3 h2, chi21_deltaS h2]

/-- `τ(V³) = y₃ + y₁₁₁ + y₂₁·c₂₁`. -/
theorem tau_V3 (hq : IsUnit q) (y3 y21 y111 : K) :
    tau y3 y21 y111 (V q * V q * V q) = y3 + y21 * c21 q + y111 := by
  rw [V3_eq hq]
  unfold tau c21
  simp

/-- **The blind expectation through the β word.** If `φ(x)·τ(V³) = τ(x·V³)` (the induced
functional), then `φ(Δ_S) = −(h[2]/2)·y_eff` with `y_eff·τ(V³) = y₃ − y₁₁₁`. -/
theorem blind_y3 [IsDomain K] (h2 : IsUnit (2 : K)) (hq : IsUnit q) (y3 y21 y111 yeff : K)
    (hphi : -(hh q * b2 q * Ring.inverse (2 : K)) * yeff * tau y3 y21 y111 (V q * V q * V q) =
      tau y3 y21 y111 (deltaS q * (V q * V q * V q)))
    (hnz : hh q * b2 q ≠ 0) :
    yeff * (y3 + y21 * c21 q + y111) = y3 - y111 := by
  rw [tau_deltaS_mul_V3 h2 hq, tau_deltaS h2, tau_V3 hq] at hphi
  have h' : (hh q * b2 q * Ring.inverse (2 : K)) *
      (yeff * (y3 + y21 * c21 q + y111) - (y3 - y111)) = 0 := by
    linear_combination -hphi
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd (by
      have e2 : (2 : K) * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel 2 h2
      linear_combination (-(hh q * b2 q)) * e2 + 2 * h0) hnz
  · linear_combination h0

end QOU.QuarkState.QBetaNineStrandBlindExpectation
