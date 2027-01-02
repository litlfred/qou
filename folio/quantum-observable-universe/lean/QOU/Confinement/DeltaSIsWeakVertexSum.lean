/-
# The Q_β element `Δ_S` is the weak vertex summed over the two crossings

Bean `qou-99qc` (owner card 2026-11-15, "Both, word-level first"). The single-wrap
element of the decay channel is
`Δ_S = (h²/2)·1 − (h/2)(σ₁ + σ₂)`, `h = q − q⁻¹`
(`QOU/QBeta/DeltaSTwoRowCharacterVanishes.lean`). This file proves, for any two
elements `s₁ s₂` of a `K`-algebra:

1. `deltaS_eq_grading_sum`: `Δ_S = −(h·[2]/4)·(J₁ + J₂)`, with `J_i = P₊ − P₋` the
   chirality grading of `s_i` (`OneSidedWeakVertex.grading`). No letter relation is used.
2. `deltaS_eq_weakVertex_sum`: if both `s_i` are Hecke letters, then
   `Δ_S = −(q·h·[2]/4)·(W₁ + W₂)`, with `W_i = oneSidedL q s_i = q⁻¹ J_i`, the
   one-sided flip on the line where `s_i` acts by `q`.

So the corpus's Q_β element is a multiple of the sum of the one-sided flavour flips
over its two crossings.

## Scope

`W_i` is the one-sided-flip ansatz; for `|q| > 1` it is the corpus weak vertex of
`prop:weak-vertex-left-projector` (`LeftLineDefinition.lean`). This file does not say
which functional `ε` should be applied to `Δ_S`, and it does not identify `W_i` with the
physical weak coupling (scope (a)).

Base ring (§7c): generic `[CommRing K] [Ring A] [Algebra K A]` with `Ring.inverse` and explicit
unit hypotheses. No `ℝ`, no `sorry`, no axiom.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import QOU.Confinement.OneSidedWeakVertex
import QOU.Core.RingInverse

namespace QOU.QuarkState.DeltaSIsWeakVertexSum

open QOU.QuarkState.Helicity QOU.QuarkState.OneSidedWeakVertex

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]
variable {q : K}

local notation "ri" => Ring.inverse

/-- The single-wrap element `Δ_S = (h²/2)·1 − (h/2)(s₁ + s₂)`, over any commutative ring
with `⁻¹` read as `Ring.inverse`. -/
noncomputable def deltaS (q : K) (s₁ s₂ : A) : A :=
  ((q - ri q) ^ 2 * ri 2) • (1 : A) - ((q - ri q) * ri 2) • (s₁ + s₂)

/-- **`Δ_S` is a multiple of the sum of the two chirality gradings**, over any commutative ring
in which `2` and `q + q⁻¹` are units. -/
theorem deltaS_eq_grading_sum (h2 : IsUnit (2 : K)) (hq2 : IsUnit (q + ri q)) (s₁ s₂ : A) :
    deltaS q s₁ s₂ =
      (-((q - ri q) * (q + ri q) * ri 4)) • (grading q s₁ + grading q s₂) := by
  have i2 : (2 : K) * ri 2 = 1 := Ring.mul_inverse_cancel 2 h2
  have iB : (q + ri q) * ri (q + ri q) = 1 := Ring.mul_inverse_cancel _ hq2
  have h4 : ri (4 : K) = ri 2 * ri 2 :=
    QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
      (by linear_combination (2 * ri (2 : K) + 1) * i2)
  have hJ : ∀ s : A, (q + ri q) • grading q s = (2 : K) • s - (q - ri q) • (1 : A) := by
    intro s
    rw [two_smul_gradingR hq2]
    unfold Helicity.flip
    rw [two_smul]
    abel
  have hJ2 : ∀ s : A, grading q s = (2 * ri (q + ri q)) • s - ((q - ri q) * ri (q + ri q)) • (1 : A) := by
    intro s
    have h1 := congrArg (ri (q + ri q) • ·) (hJ s)
    rw [smul_smul, Ring.inverse_mul_cancel _ hq2, one_smul, smul_sub, smul_smul, smul_smul,
      mul_comm (ri (q + ri q)) 2, mul_comm (ri (q + ri q)) (q - ri q)] at h1
    exact h1
  have hsum : grading q s₁ + grading q s₂ =
      (2 * ri (q + ri q)) • (s₁ + s₂) - (2 * ((q - ri q) * ri (q + ri q))) • (1 : A) := by
    rw [hJ2 s₁, hJ2 s₂]
    module
  rw [hsum, smul_sub, smul_smul, smul_smul, h4]
  unfold deltaS
  have hc1 : -((q - ri q) * (q + ri q) * (ri 2 * ri 2)) * (2 * ri (q + ri q)) =
      -((q - ri q) * ri 2) := by
    linear_combination -((q - ri q) * (q + ri q) * ri 2 * ri (q + ri q)) * i2
      - ((q - ri q) * ri 2) * iB
  have hc2 : -((q - ri q) * (q + ri q) * (ri 2 * ri 2)) * (2 * ((q - ri q) * ri (q + ri q))) =
      -((q - ri q) ^ 2 * ri 2) := by
    linear_combination -((q - ri q) ^ 2 * (q + ri q) * ri 2 * ri (q + ri q)) * i2
      - ((q - ri q) ^ 2 * ri 2) * iB
  rw [hc1, hc2, neg_smul, neg_smul, sub_neg_eq_add, sub_eq_add_neg, add_comm]

/-- **`Δ_S` is the weak vertex summed over the two crossings** (both `s_i` letters). -/
theorem deltaS_eq_weakVertex_sum (h2 : IsUnit (2 : K)) (hq : IsUnit q) (hq2 : IsUnit (q + ri q))
    {s₁ s₂ : A} (hs₁ : IsLetter q s₁) (hs₂ : IsLetter q s₂) :
    deltaS q s₁ s₂ =
      (-(q * (q - ri q) * (q + ri q) * ri 4)) • (oneSidedL q s₁ + oneSidedL q s₂) := by
  rw [deltaS_eq_grading_sum h2 hq2, oneSidedL_eqR hq hq2 hs₁, oneSidedL_eqR hq hq2 hs₂,
    ← smul_add, smul_smul]
  congr 1
  have hqq : q * ri q = 1 := Ring.mul_inverse_cancel q hq
  linear_combination ((q - ri q) * (q + ri q) * ri 4) * hqq

end QOU.QuarkState.DeltaSIsWeakVertexSum
