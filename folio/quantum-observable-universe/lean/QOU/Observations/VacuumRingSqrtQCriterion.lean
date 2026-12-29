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
* `VacuumRingLoopSquare K δ`: the square condition over any commutative ring `K`: there
  are `ε` with `ε² = 1` and a unit `t` with `t² = δ + 2ε`.
* `sqrt_of_loopSquare`: then `u = t⁻¹ (q + ε)` satisfies `u² = q` in `AetherExt K δ`.
* `loopSquare_of_sqrt`: conversely, any `u` with `u² = q` gives `t = tr u` (a unit) and
  `ε = N u`. So `exists_mul_self_eq_qRoot_iff` holds over every commutative ring.
* `vacuumRingSqrtQ_iff`: the same statement for the class `VacuumRingSqrtQ`.
* `loopSquare_iff_of_isDomain`: over a domain `ε = ±1`, so the condition reads
  `b² (δ + 2) = 1` or `b² (δ − 2) = 1`.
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

/-- **The square condition**, over any commutative ring `K` (`thm:vacuum-ring-sqrt-q` derives it from a braiding):
there are `ε` with `ε² = 1` and a unit `t` (inverse `ti`) with `t² = δ + 2ε`. -/
class VacuumRingLoopSquare (K : Type*) [CommRing K] (δ : K) : Prop where
  exists_sign_unit : ∃ ε t ti : K, ε * ε = 1 ∧ t * ti = 1 ∧ t * t = δ + 2 * ε

/-- Backward: `u = t⁻¹ (q + ε) = ⟨ε t⁻¹, t⁻¹⟩` squares to `q`. -/
theorem sqrt_of_loopSquare {δ : K} (h : VacuumRingLoopSquare K δ) :
    ∃ u : AetherExt K δ, u * u = qRoot δ := by
  obtain ⟨ε, t, ti, hε, ht, htt⟩ := h.exists_sign_unit
  refine ⟨⟨ε * ti, ti⟩, ?_⟩
  ext
  · simp only [AetherExt.mul_fst, qRoot]; linear_combination (ti * ti) * hε
  · simp only [AetherExt.mul_snd, qRoot]
    linear_combination -(ti * ti) * htt + (t * ti + 1) * ht

/-- Forward, over any commutative ring: from `u = ⟨a, b⟩` with `u² = q`, take
`t = tr u = 2a + δb`, `ti = b` and `ε = t a` (the norm of `u`). -/
theorem loopSquare_of_sqrt {δ : K} {u : AetherExt K δ}
    (hu : u * u = qRoot δ) : VacuumRingLoopSquare K δ := by
  have h0 : u.fst * u.fst - u.snd * u.snd = 0 := by
    simpa [qRoot] using congrArg AetherExt.fst hu
  have h1 : u.fst * u.snd + u.snd * u.fst + δ * u.snd * u.snd = 1 := by
    simpa [qRoot] using congrArg AetherExt.snd hu
  set a := u.fst
  set b := u.snd
  refine ⟨⟨(2 * a + δ * b) * a, 2 * a + δ * b, b, ?_, ?_, ?_⟩⟩
  · linear_combination (2 * a + δ * b) ^ 2 * h0 + ((2 * a + δ * b) * b + 1) * h1
  · linear_combination h1
  · linear_combination δ * h1

/-- Over any commutative ring, the aether ring has a square root of `q` exactly when the
square condition holds in the vacuum ring. -/
theorem exists_mul_self_eq_qRoot_iff (δ : K) :
    (∃ u : AetherExt K δ, u * u = qRoot δ) ↔ VacuumRingLoopSquare K δ :=
  ⟨fun ⟨_, hu⟩ => loopSquare_of_sqrt hu, sqrt_of_loopSquare⟩

/-- Over a domain `ε = ±1`, so the condition reads: `b² (δ + 2) = 1` or `b² (δ − 2) = 1`. -/
theorem loopSquare_iff_of_isDomain [IsDomain K] (δ : K) :
    VacuumRingLoopSquare K δ ↔ ∃ b : K, b * b * (δ + 2) = 1 ∨ b * b * (δ - 2) = 1 := by
  constructor
  · rintro ⟨ε, t, ti, hε, ht, htt⟩
    refine ⟨ti, ?_⟩
    have hpm : (ε - 1) * (ε + 1) = 0 := by linear_combination hε
    rcases mul_eq_zero.mp hpm with h | h
    · left; linear_combination -(ti * ti) * htt + (t * ti + 1) * ht - (2 * ti * ti) * h
    · right; linear_combination -(ti * ti) * htt + (t * ti + 1) * ht - (2 * ti * ti) * h
  · rintro ⟨b, hb | hb⟩
    · exact ⟨⟨1, b * (δ + 2), b, by ring, by linear_combination hb,
        by linear_combination (δ + 2) * hb⟩⟩
    · exact ⟨⟨-1, b * (δ - 2), b, by ring, by linear_combination hb,
        by linear_combination (δ - 2) * hb⟩⟩

/-- `q` is a unit of the aether ring, with inverse `qiRoot δ`. -/
theorem qRoot_isUnit (δ : K) : IsUnit (qRoot δ) :=
  IsUnit.of_mul_eq_one (a := _) (qiRoot δ) (by ext <;> simp [qRoot, qiRoot])

/-- The same criterion for the conjecture class `VacuumRingSqrtQ`. -/
theorem vacuumRingSqrtQ_iff (δ : K) :
    VacuumRingSqrtQ (AetherExt K δ) (qRoot δ) ↔ VacuumRingLoopSquare K δ := by
  constructor
  · rintro ⟨u, -, hu⟩; exact loopSquare_of_sqrt hu
  · intro h
    obtain ⟨u, hu⟩ := sqrt_of_loopSquare h
    exact ⟨⟨u, isUnit_of_mul_isUnit_left (hu ▸ qRoot_isUnit δ), hu⟩⟩

end Aether

section Counterexample

/-- At `A = 2` the Kauffman loop value is `δ = −17/4`; then `δ + 2 = −9/4` and
`δ − 2 = −25/4` are negative, so the square condition fails over `ℚ`. -/
theorem not_loopSquare_at_A_two : ¬ VacuumRingLoopSquare ℚ (-17 / 4) := by
  rintro ⟨⟨ε, t, ti, hε, -, htt⟩⟩
  nlinarith [mul_self_nonneg t, mul_self_nonneg (ε - 1)]

/-- So the aether ring over `ℚ` at `A = 2` has no square root of `q`. -/
theorem not_vacuumRingSqrtQ_at_A_two :
    ¬ VacuumRingSqrtQ (AetherExt ℚ (-17 / 4)) (qRoot (-17 / 4 : ℚ)) :=
  fun h => not_loopSquare_at_A_two ((vacuumRingSqrtQ_iff _).mp h)

end Counterexample

section Statement

variable {K : Type*} [CommRing K]

/-- Every square root of `q` has the form `t⁻¹ (q + ε)`, and every such element is one. -/
theorem sq_eq_qRoot_iff (δ : K) (u : AetherExt K δ) :
    u * u = qRoot δ ↔ ∃ ε t ti : K, ε * ε = 1 ∧ t * ti = 1 ∧ t * t = δ + 2 * ε ∧
      u = AetherExt.ofBase K δ ti * (qRoot δ + AetherExt.ofBase K δ ε) := by
  constructor
  · intro hu
    have h0 : u.fst * u.fst - u.snd * u.snd = 0 := by
      simpa [qRoot] using congrArg AetherExt.fst hu
    have h1 : u.fst * u.snd + u.snd * u.fst + δ * u.snd * u.snd = 1 := by
      simpa [qRoot] using congrArg AetherExt.snd hu
    refine ⟨(2 * u.fst + δ * u.snd) * u.fst, 2 * u.fst + δ * u.snd, u.snd, ?_, ?_, ?_, ?_⟩
    · linear_combination
        (2 * u.fst + δ * u.snd) ^ 2 * h0 + ((2 * u.fst + δ * u.snd) * u.snd + 1) * h1
    · linear_combination h1
    · linear_combination δ * h1
    · ext
      · simp only [AetherExt.ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, qRoot,
          AetherExt.mul_fst, AetherExt.add_fst, AetherExt.add_snd]
        linear_combination -u.fst * h1
      · simp only [AetherExt.ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, qRoot,
          AetherExt.mul_snd, AetherExt.add_fst, AetherExt.add_snd]
        ring
  · rintro ⟨ε, t, ti, hε, ht, htt, rfl⟩
    ext
    · simp only [AetherExt.ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, qRoot,
        AetherExt.mul_fst, AetherExt.mul_snd, AetherExt.add_fst, AetherExt.add_snd]
      linear_combination (ti * ti) * hε
    · simp only [AetherExt.ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, qRoot,
        AetherExt.mul_fst, AetherExt.mul_snd, AetherExt.add_fst, AetherExt.add_snd]
      linear_combination -(ti * ti) * htt + (t * ti + 1) * ht

/-- **When the aether ring contains a square root of `q`.** The two square identities, the
criterion in the vacuum ring with the form of every square root, the case of a domain, the
Kauffman loop value, and the value at `A = 2` over `ℚ`. -/
theorem vacuum_ring_root_criterion (δ : K) :
    ((1 + qRoot δ) * (1 + qRoot δ) = AetherExt.ofBase K δ (δ + 2) * qRoot δ ∧
      (qRoot δ - 1) * (qRoot δ - 1) = AetherExt.ofBase K δ (δ - 2) * qRoot δ) ∧
    (((∃ u : AetherExt K δ, u * u = qRoot δ) ↔
        ∃ ε t ti : K, ε * ε = 1 ∧ t * ti = 1 ∧ t * t = δ + 2 * ε) ∧
      ∀ u : AetherExt K δ, (u * u = qRoot δ ↔ ∃ ε t ti : K, ε * ε = 1 ∧ t * ti = 1 ∧
        t * t = δ + 2 * ε ∧ u = AetherExt.ofBase K δ ti * (qRoot δ + AetherExt.ofBase K δ ε)) ∧
        (u * u = qRoot δ → IsUnit u)) ∧
    (IsDomain K →
      (∀ ε : K, ε * ε = 1 → ε = 1 ∨ ε = -1) ∧
      ((∃ u : AetherExt K δ, u * u = qRoot δ) ↔
        ∃ b : K, b * b * (δ + 2) = 1 ∨ b * b * (δ - 2) = 1) ∧
      ∀ b : K,
        (b * b * (δ + 2) = 1 → (AetherExt.ofBase K δ b * (1 + qRoot δ)) *
          (AetherExt.ofBase K δ b * (1 + qRoot δ)) = qRoot δ) ∧
        (b * b * (δ - 2) = 1 → (AetherExt.ofBase K δ b * (qRoot δ - 1)) *
          (AetherExt.ofBase K δ b * (qRoot δ - 1)) = qRoot δ)) ∧
    (∀ A Ai : K, A * Ai = 1 → δ = -(A * A) - Ai * Ai →
      (-(A * A)) * (-(A * A)) - δ * (-(A * A)) + 1 = 0 ∧
        δ + 2 = -((A - Ai) * (A - Ai)) ∧ δ - 2 = -((A + Ai) * (A + Ai))) ∧
    ((-17 / 4 : ℚ) = -(2 * 2) - 1 / 2 * (1 / 2) ∧
      ¬ ∃ u : AetherExt ℚ (-17 / 4), u * u = qRoot (-17 / 4 : ℚ)) := by
  have e1 : (1 + qRoot δ) * (1 + qRoot δ) = AetherExt.ofBase K δ (δ + 2) * qRoot δ := by
    rw [map_add, map_ofNat]; exact one_add_sq (qRoot_relation δ)
  have e2 : (qRoot δ - 1) * (qRoot δ - 1) = AetherExt.ofBase K δ (δ - 2) * qRoot δ := by
    rw [map_sub, map_ofNat]; exact sub_one_sq (qRoot_relation δ)
  refine ⟨⟨e1, e2⟩, ⟨(exists_mul_self_eq_qRoot_iff δ).trans ⟨fun h => h.1, fun h => ⟨h⟩⟩,
    fun u => ⟨sq_eq_qRoot_iff δ u, fun h => ?_⟩⟩, fun _ => ⟨fun ε h => ?_, ?_, fun b =>
      ⟨fun h => ?_, fun h => ?_⟩⟩, fun A Ai h hδ => ?_, by norm_num, ?_⟩
  · exact isUnit_of_mul_isUnit_left (h ▸ qRoot_isUnit δ)
  · exact mul_self_eq_one_iff.1 h
  · exact (exists_mul_self_eq_qRoot_iff δ).trans (loopSquare_iff_of_isDomain δ)
  · have hb := congrArg (AetherExt.ofBase K δ) h
    rw [map_mul, map_mul, map_one] at hb
    linear_combination (AetherExt.ofBase K δ b * AetherExt.ofBase K δ b) * e1 + qRoot δ * hb
  · have hb := congrArg (AetherExt.ofBase K δ) h
    rw [map_mul, map_mul, map_one] at hb
    linear_combination (AetherExt.ofBase K δ b * AetherExt.ofBase K δ b) * e2 + qRoot δ * hb
  · subst hδ
    exact ⟨kauffman_root h, kauffman_add_two h, kauffman_sub_two h⟩
  · rw [exists_mul_self_eq_qRoot_iff]
    exact not_loopSquare_at_A_two

end Statement

end QOU.Observations.VacuumRingSqrtQCriterion
