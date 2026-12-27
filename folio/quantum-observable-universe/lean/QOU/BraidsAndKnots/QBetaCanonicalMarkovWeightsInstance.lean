import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms

/-!
# QOU.BraidKnot — Algebraic Instances of `CanonicalMarkovWeightsH3`

Algebraic core of `prop:qbeta-canonical-markov-weights-explicit-instance` (`qou-dk7p`):

1. `CanonicalMarkovWeightsH3.explicitInstanceOfZ (z : ℝ → ℝ)`: any parameter family `z`
   supplies a valid inhabitant `(z, 1/2 - z, z)` of `CanonicalMarkovWeightsH3` by the
   ring identity `z + 2·(1/2 − z) + z = 1` (the `Real.sqrt q / (1 + q)` convention-C
   specialisation `CanonicalMarkovWeightsH3.explicitInstance` lives in
   `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal`).
2. `CanonicalMarkovWeightsH3.canonicalInstance`: the **canonical** convention-D
   Wenzl–Markov weights `y_(3) = (q⁴+1)/(q²+1)²`, `y_(2,1) = q²/(q²+1)²`, `y_(1³) = 0`
   (pure rational functions of `q`, zero `Real.sqrt`!).

LaTeX label: `prop:qbeta-canonical-markov-weights-explicit-instance`
-/

namespace QOU.BraidKnot

/-- Parameterised inhabitant of `CanonicalMarkovWeightsH3` for any `z : ℝ → ℝ`,
since `z + 2·(1/2 − z) + z = 1` identically. -/
noncomputable def CanonicalMarkovWeightsH3.explicitInstanceOfZ (z : ℝ → ℝ) :
    CanonicalMarkovWeightsH3 where
  y3   := fun q => z q
  y21  := fun q => 1 / 2 - z q
  y111 := fun q => z q
  sum_dim_normalised := by
    intro _ _
    ring

/-- The canonical weight on `V_(3)`: `[4]_q/[2]_q³ = (q⁴+1)/(q²+1)²`. -/
noncomputable def canonical_y3 (q : ℝ) : ℝ := (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2

/-- The canonical weight on `V_(2,1)`: `1/[2]_q² = q²/(q²+1)²`. -/
noncomputable def canonical_y21 (q : ℝ) : ℝ := q ^ 2 / (q ^ 2 + 1) ^ 2

/-- **The canonical inhabitant of `CanonicalMarkovWeightsH3`** (convention D). -/
noncomputable instance CanonicalMarkovWeightsH3.canonicalInstance :
    CanonicalMarkovWeightsH3 where
  y3   := canonical_y3
  y21  := canonical_y21
  y111 := fun _ => 0
  sum_dim_normalised := by
    intro q _hq
    have hd : (q ^ 2 + 1) ^ 2 ≠ 0 := by positivity
    unfold canonical_y3 canonical_y21
    rw [add_zero, ← mul_div_assoc, ← add_div, div_eq_iff hd]
    ring

/-- **The `(1³)` block carries zero weight** at the canonical instance. -/
theorem canonical_y111_eq_zero (q : ℝ) :
    CanonicalMarkovWeightsH3.canonicalInstance.y111 q = 0 := rfl

/-- **The canonical weight set is a genuine inhabitant of the class.** -/
theorem canonical_is_inhabitant : Nonempty CanonicalMarkovWeightsH3 :=
  ⟨CanonicalMarkovWeightsH3.canonicalInstance⟩

/-- **Resolution guard: the default instance IS the canonical one.** -/
theorem delta_tau_M_canonical_resolves_to_canonical (q : ℝ) :
    delta_tau_M_canonical q
      = @delta_tau_M_canonical CanonicalMarkovWeightsH3.canonicalInstance q :=
  rfl

/-- **Δτ_M at the canonical instance**, unfolded to the `𝔰𝔩₂`-weighted block sum. -/
theorem delta_tau_M_canonical_at_canonical_eq (q : ℝ) :
    @delta_tau_M_canonical CanonicalMarkovWeightsH3.canonicalInstance q
      = canonical_y3 q * chi_block_3 q
      + canonical_y21 q * chi_block_21 q
      + 0 * chi_block_111 q :=
  rfl

/-- **The two nonzero canonical weights sum with their dimensions to one.** -/
theorem canonical_two_block_normalisation {q : ℝ} (_hq : 0 < q) :
    canonical_y3 q + 2 * canonical_y21 q = 1 := by
  have hd : (q ^ 2 + 1) ^ 2 ≠ 0 := by positivity
  unfold canonical_y3 canonical_y21
  rw [← mul_div_assoc, ← add_div, div_eq_iff hd]
  ring

end QOU.BraidKnot
