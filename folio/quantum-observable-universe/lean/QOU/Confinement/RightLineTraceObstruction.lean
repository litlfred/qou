/-
# Which block-weighted traces on `H₃` kill the right line?

Bean `qou-hlx7` (epic `qou-qs0e`), owner decision 2026-11-15 (route 2, after D-H3): turn
the weak-knot negative of `WeakVertexLeftProjector.lean` into a statement about every
trace of the shape convention D has.

Base ring (§7c): generic `[CommRing K]` (`[IsDomain K]` for cancellation of `[3]_q ≠ 0`),
with `Ring.inverse` and explicit `IsUnit` hypotheses on `q` and `[2]_q`. No `ℝ`. No `sorry`, no axiom.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import QOU.Confinement.HelicityCommonSource
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul

namespace QOU.QuarkState.RightLineTraceObstruction

open QOU.QuarkState.Helicity Matrix

variable {K : Type*} [CommRing K] {q : K}

/-- The three Wedderburn blocks of `H₃`, as a product ring. -/
abbrev Blk (K : Type*) [CommRing K] := K × Matrix (Fin 2) (Fin 2) K × K

/-- Image of `σ₁`. -/
noncomputable def S1 (q : K) : Blk K := (q, !![q, 0; 1, -Ring.inverse q], -Ring.inverse q)

/-- Image of `σ₂`. -/
noncomputable def S2 (q : K) : Blk K := (q, !![-Ring.inverse q, 1; 0, q], -Ring.inverse q)

theorem S1_letter (hq : IsUnit q) : IsLetter q (S1 q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold IsLetter S1
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp; linear_combination e
  · ext i j
    fin_cases i <;> fin_cases j <;> simp
    all_goals first | ring1 | linear_combination e
  · simp; linear_combination e

theorem S2_letter (hq : IsUnit q) : IsLetter q (S2 q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold IsLetter S2
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp; linear_combination e
  · ext i j
    fin_cases i <;> fin_cases j <;> simp
    all_goals first | ring1 | linear_combination e
  · simp; linear_combination e

theorem braid_rel (hq : IsUnit q) : S1 q * S2 q * S1 q = S2 q * S1 q * S2 q := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold S1 S2
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp
  · ext i j
    fin_cases i <;> fin_cases j <;> simp
    · linear_combination -(q + Ring.inverse q) * e
    · linear_combination e
    · linear_combination -e
    · linear_combination (q + Ring.inverse q) * e
  · simp

/-- The block-weighted trace. -/
def tau (y3 y21 y111 : K) (x : Blk K) : K := y3 * x.1 + y21 * trace x.2.1 + y111 * x.2.2

/-- The explicit right-line projector of `σ₁`. -/
noncomputable def PR (q : K) : Blk K := (0, !![0, 0; -Ring.inverse (q + Ring.inverse q), 1], 1)

theorem Pm_S1 (hq2 : IsUnit (q + Ring.inverse q)) : Pm q (S1 q) = PR q := by
  have e2 : Ring.inverse (q + Ring.inverse q) * (q + Ring.inverse q) = 1 :=
    Ring.inverse_mul_cancel _ hq2
  unfold Pm S1 PR
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp
  · ext i j
    fin_cases i <;> fin_cases j <;> simp
    all_goals exact e2
  · simp
    exact e2

/-- **Sufficiency.** With `y₂₁ = y₁₁₁ = 0`, every `x·P_R` has trace zero. -/
theorem trace_kills_right_of (y3 : K) (x : Blk K) :
    tau y3 0 0 (x * PR q) = 0 := by
  simp [tau, PR]

theorem tau_PR (y3 y21 y111 : K) : tau y3 y21 y111 (PR q) = y21 + y111 := by
  simp [tau, PR, trace_fin_two]

theorem tau_S2_PR (y3 y21 y111 : K) :
    tau y3 y21 y111 (S2 q * PR q) =
      y21 * (q - Ring.inverse (q + Ring.inverse q)) - y111 * Ring.inverse q := by
  simp [tau, PR, S2, trace_fin_two]
  ring

/-- **Necessity.** Killing `P_R` and `σ₂·P_R` forces `y₂₁ = y₁₁₁ = 0`, when `[3]_q ≠ 0`. -/
theorem weights_zero_of_kills_right [IsDomain K] (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q))
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) {y3 y21 y111 : K}
    (h1 : tau y3 y21 y111 (PR q) = 0) (h2 : tau y3 y21 y111 (S2 q * PR q) = 0) :
    y21 = 0 ∧ y111 = 0 := by
  rw [tau_PR] at h1
  rw [tau_S2_PR] at h2
  have hy : y111 = -y21 := by linear_combination h1
  rw [hy] at h2
  have eq1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  have eq2 : (q + Ring.inverse q) * Ring.inverse (q + Ring.inverse q) = 1 :=
    Ring.mul_inverse_cancel _ hq2
  have key : y21 * (q ^ 4 + q ^ 2 + 1) = 0 := by
    linear_combination (q ^ 3 + q) * h2
      - Ring.inverse (q + Ring.inverse q) * y21 *
          (q ^ 3 + q ^ 2 * Ring.inverse q + 2 * q + Ring.inverse q) * eq1
      + y21 * (q ^ 3 * Ring.inverse q + q * Ring.inverse q - 1) * eq2
  have : y21 = 0 := (mul_eq_zero.mp key).resolve_right h3
  exact ⟨this, by rw [hy, this, neg_zero]⟩

/-- **The characterisation.** For any set of block elements containing the images of `1`
and `σ₂` (for instance the image of `H₃(q)`), the trace kills every `x·P_R` iff
`y₂₁ = y₁₁₁ = 0`. -/
theorem kills_right_iff [IsDomain K] (hq : IsUnit q) (hq2 : IsUnit (q + Ring.inverse q))
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0)
    (S : Set (Blk K)) (h1S : (1 : Blk K) ∈ S) (h2S : S2 q ∈ S) (y3 y21 y111 : K) :
    (∀ x ∈ S, tau y3 y21 y111 (x * PR q) = 0) ↔ y21 = 0 ∧ y111 = 0 := by
  constructor
  · intro h
    have a := h 1 h1S
    rw [one_mul] at a
    exact weights_zero_of_kills_right hq hq2 h3 a (h _ h2S)
  · rintro ⟨rfl, rfl⟩ x _
    exact trace_kills_right_of y3 x

/-- With `τ(1) = 1`, a trace that kills the right line is the trivial character, i.e. the
augmentation `σᵢ ↦ q`. -/
theorem normalised_eq_augmentation {y3 : K} (hn : tau y3 0 0 (1 : Blk K) = 1) (x : Blk K) :
    tau y3 0 0 x = x.1 := by
  simp [tau] at hn ⊢
  rw [hn, one_mul]

/-- **Convention D does not kill the right line**: `y₂₁ = q² · ((q²+1)²)⁻¹ ≠ 0`. -/
theorem conventionD_not_kills_right [Nontrivial K] (hq : IsUnit q) (hq2' : IsUnit (q ^ 2 + 1)) :
    q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) ≠ 0 := by
  have hinv : IsUnit (Ring.inverse ((q ^ 2 + 1) ^ 2)) :=
    isUnit_iff_exists_inv.mpr ⟨(q ^ 2 + 1) ^ 2, Ring.inverse_mul_cancel _ (hq2'.pow 2)⟩
  exact ((hq.pow 2).mul hinv).ne_zero

/-- Convention D, explicitly: `τ_D(P_R) = q² · ((q²+1)²)⁻¹`. -/
theorem conventionD_tau_PR (y3 : K) :
    tau y3 (q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2)) 0 (PR q) =
      q ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  rw [tau_PR, add_zero]

/-! ### The torus words `(σ₁σ₂)^N` at `n = 3` -/

/-- `σ₁σ₂` on the blocks. -/
theorem S1_mul_S2 (hq : IsUnit q) :
    S1 q * S2 q = (q ^ 2, !![-1, q; -Ring.inverse q, 0], Ring.inverse q ^ 2) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  unfold S1 S2
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp; ring
  · ext i j
    fin_cases i <;> fin_cases j <;> simp
    · linear_combination e
    · linear_combination -e
  · simp; ring

/-- **The full twist** `(σ₁σ₂)³` is `q⁶` on the trivial block, the identity on `(2,1)`,
and `q⁻⁶` on the sign block. -/
theorem twist (hq : IsUnit q) :
    (S1 q * S2 q) ^ 3 = (q ^ 6, 1, Ring.inverse q ^ 6) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel q hq
  rw [S1_mul_S2 hq]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp; ring
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [pow_succ]
    · linear_combination 2 * e
    · linear_combination -q * e
    · linear_combination Ring.inverse q * e
    · linear_combination e
  · simp; ring

/-- **Periodicity.** Under any trace with `y₁₁₁ = 0` (convention D among them), the
right-line part of `(σ₁σ₂)^N` depends only on `N mod 3`. -/
theorem tau_torus_PR_periodic (hq : IsUnit q) (y3 y21 : K) (m r : ℕ) :
    tau y3 y21 0 ((S1 q * S2 q) ^ (3 * m + r) * PR q) =
      tau y3 y21 0 ((S1 q * S2 q) ^ r * PR q) := by
  rw [pow_add, pow_mul, twist hq]
  simp [tau, PR]

end QOU.QuarkState.RightLineTraceObstruction
