import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import QOU.Observations.VacuumRingSqrtQ
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# When does the aether ring contain a square root of `q`?

Everything is stated over the canonical aether ring `AetherExt K δ = K[x]/(x² − δx + 1)`
(owner ruling 2026-12-17: the coordinate-pair ring is canonical in Lean), with `K` the
vacuum ring, `δ` the loop value and `q = qRoot δ = ⟨0, 1⟩`. Ring-first, no fractions.

* `one_add_sq`, `sub_one_sq`: in any commutative ring with `q² − δq + 1 = 0`,
  `(1 + q)² = (δ + 2) q` and `(q − 1)² = (δ − 2) q`.
* `qRoot_relation`: `q = qRoot δ` satisfies that relation in `AetherExt K δ`.
* `VacuumRingLoopSquare K δ`: the narrowed conjecture, `b² (δ + 2) = 1` or `b² (δ − 2) = 1`
  for some `b : K` (so `δ + 2` or `δ − 2` is the square of a unit of `K`).
* `sqrt_of_loopSquare`: the narrowed conjecture gives `u` with `u² = q` in `AetherExt K δ`:
  `u = ⟨b, b⟩ = b (1 + q)` or `u = ⟨−b, b⟩ = b (q − 1)`.
* `loopSquare_of_sqrt`: conversely, over a domain `K`, any `u` with `u² = q` in
  `AetherExt K δ` comes from such a `b`. So `exists_mul_self_eq_qRoot_iff`.
* `vacuumRingSqrtQ_iff`: the same statement for the class `VacuumRingSqrtQ`.
* `kauffman_add_two`, `kauffman_sub_two`, `kauffman_root`: at the Kauffman loop value
  `δ = −A² − A⁻²`, `δ + 2 = −(A − A⁻¹)²`, `δ − 2 = −(A + A⁻¹)²`, and `−A²` is a root.
* `not_vacuumRingSqrtQ_at_A_two`: at `A = 2` over `ℚ` (`δ = −17/4`) the aether ring has
  no square root of `q`.

Owner card 2026-12-22, "PR and narrow the conjecture"; owner, 2026-12-22: "We are supposed
to work over quadratic extension of vacuum ring with q".
-/

namespace QOU.Observations.VacuumRingSqrtQCriterion

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata.AetherExt (qRoot qiRoot)

section Ring

variable {R : Type*} [CommRing R]

theorem one_add_sq {δ q : R} (h : q * q - δ * q + 1 = 0) :
    (1 + q) * (1 + q) = (δ + 2) * q := by
  linear_combination h

theorem sub_one_sq {δ q : R} (h : q * q - δ * q + 1 = 0) :
    (q - 1) * (q - 1) = (δ - 2) * q := by
  linear_combination h

theorem kauffman_add_two {A Ai : R} (h : A * Ai = 1) :
    (-(A * A) - Ai * Ai) + 2 = -((A - Ai) * (A - Ai)) := by
  linear_combination -2 * h

theorem kauffman_sub_two {A Ai : R} (h : A * Ai = 1) :
    (-(A * A) - Ai * Ai) - 2 = -((A + Ai) * (A + Ai)) := by
  linear_combination 2 * h

/-- The Kauffman value `q = −A²` satisfies the aether relation at `δ = −A² − A⁻²`. -/
theorem kauffman_root {A Ai : R} (h : A * Ai = 1) :
    (-(A * A)) * (-(A * A)) - (-(A * A) - Ai * Ai) * (-(A * A)) + 1 = 0 := by
  linear_combination -(h * (A * Ai + 1))

end Ring

section Aether

variable {K : Type*} [CommRing K]

/-- `q = qRoot δ` satisfies the aether relation `q² − δ q + 1 = 0` in `AetherExt K δ`. -/
theorem qRoot_relation (δ : K) :
    qRoot δ * qRoot δ - AetherExt.ofBase K δ δ * qRoot δ + 1 = 0 := by
  ext <;> simp [qRoot, AetherExt.ofBase]

/-- **Narrowed conjecture** (`conj:vacuum-ring-sqrt-q`): in the vacuum ring `K`, `δ + 2` or
`δ − 2` is the square of a unit, written ring-first as `b² (δ ± 2) = 1`. -/
class VacuumRingLoopSquare (K : Type*) [CommRing K] (δ : K) : Prop where
  exists_inv_sq : ∃ b : K, b * b * (δ + 2) = 1 ∨ b * b * (δ - 2) = 1

theorem sqrt_of_loopSquare {δ : K} (h : VacuumRingLoopSquare K δ) :
    ∃ u : AetherExt K δ, u * u = qRoot δ := by
  obtain ⟨b, hb | hb⟩ := h.exists_inv_sq
  · refine ⟨⟨b, b⟩, ?_⟩
    ext
    · simp [qRoot]
    · simp only [AetherExt.mul_snd, qRoot]; linear_combination hb
  · refine ⟨⟨-b, b⟩, ?_⟩
    ext
    · simp [qRoot]
    · simp only [AetherExt.mul_snd, qRoot]; linear_combination hb

theorem loopSquare_of_sqrt [IsDomain K] {δ : K} {u : AetherExt K δ}
    (hu : u * u = qRoot δ) : VacuumRingLoopSquare K δ := by
  have h0 : u.fst * u.fst - u.snd * u.snd = 0 := by
    simpa [qRoot] using congrArg AetherExt.fst hu
  have h1 : u.fst * u.snd + u.snd * u.fst + δ * u.snd * u.snd = 1 := by
    simpa [qRoot] using congrArg AetherExt.snd hu
  have hab : (u.fst - u.snd) * (u.fst + u.snd) = 0 := by linear_combination h0
  refine ⟨⟨u.snd, ?_⟩⟩
  rcases mul_eq_zero.mp hab with h2 | h2
  · left; linear_combination h1 - (2 * u.snd) * h2
  · right; linear_combination h1 - (2 * u.snd) * h2

/-- Over a domain, the aether ring has a square root of `q` exactly when the narrowed
conjecture holds in the vacuum ring. -/
theorem exists_mul_self_eq_qRoot_iff [IsDomain K] (δ : K) :
    (∃ u : AetherExt K δ, u * u = qRoot δ) ↔ VacuumRingLoopSquare K δ :=
  ⟨fun ⟨_, hu⟩ => loopSquare_of_sqrt hu, sqrt_of_loopSquare⟩

/-- `q` is a unit of the aether ring, with inverse `qiRoot δ`. -/
theorem qRoot_isUnit (δ : K) : IsUnit (qRoot δ) :=
  isUnit_of_mul_eq_one _ (qiRoot δ) (by ext <;> simp [qRoot, qiRoot])

/-- The same criterion for the conjecture class `VacuumRingSqrtQ`. -/
theorem vacuumRingSqrtQ_iff [IsDomain K] (δ : K) :
    VacuumRingSqrtQ (AetherExt K δ) (qRoot δ) ↔ VacuumRingLoopSquare K δ := by
  constructor
  · rintro ⟨u, -, hu⟩; exact loopSquare_of_sqrt hu
  · intro h
    obtain ⟨u, hu⟩ := sqrt_of_loopSquare h
    exact ⟨⟨u, isUnit_of_mul_isUnit_left (hu ▸ qRoot_isUnit δ), hu⟩⟩

end Aether

section Counterexample

/-- At `A = 2` the Kauffman loop value is `δ = −17/4`; then `δ + 2 = −9/4` and
`δ − 2 = −25/4` are negative, so the narrowed conjecture fails over `ℚ`. -/
theorem not_loopSquare_at_A_two : ¬ VacuumRingLoopSquare ℚ (-17 / 4) := by
  rintro ⟨b, hb | hb⟩ <;> nlinarith [mul_self_nonneg b]

/-- So the aether ring over `ℚ` at `A = 2` has no square root of `q`. -/
theorem not_vacuumRingSqrtQ_at_A_two :
    ¬ VacuumRingSqrtQ (AetherExt ℚ (-17 / 4)) (qRoot (-17 / 4 : ℚ)) :=
  fun h => not_loopSquare_at_A_two ((vacuumRingSqrtQ_iff _).mp h)

end Counterexample

end QOU.Observations.VacuumRingSqrtQCriterion
