import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.MassTheory.TorusKnotInflections
import QOU.Transcendental.MassTheory.TorusInflectionReal
import QOU.Transcendental.MassTheory.TorusInflectionCount

/-!
# The inflections of the standard torus knots: the whole statement

`torus_knot_inflections` puts together the calculus of `QOU.MassTheory.TorusKnotInflections`, over
a commutative ring with a derivation, and the count of the solutions of `cos (q t) = -1` in one
period. For integers `p, q ≥ 1` and `0 < r < 1`: velocity and acceleration of the real curve, their
cross product, the velocity is never zero, the points of zero curvature, and their number, which is
`q` when `(p² + q²) r = p²` and `0` otherwise.

Archimedean step: T3 torus_knot_inflections
-/

namespace QOU.Mass.TorusKnotInflections

open Real

/-- The real curve with its first two derivatives, as tables in `cos` and `sin`. -/
noncomputable def along (f : ℝ → ℝ → ℝ → ℝ → Fin 3 → ℝ) (p q : ℕ) (t : ℝ) : Fin 3 → ℝ :=
  f (cos (p * t)) (sin (p * t)) (cos (q * t)) (sin (q * t))

/-- **The proposition on the inflections of the standard torus knots.** -/
theorem torus_knot_inflections {p q : ℕ} (hp : 0 < p) (hq : 0 < q) {r : ℝ} (h0 : 0 < r)
    (h1 : r < 1) :
    (∀ t i, HasDerivAt (fun t => along (curve r) p q t i) (along (velocity p q r) p q t i) t) ∧
    (∀ t i, HasDerivAt (fun t => along (velocity p q r) p q t i)
      (along (acceleration p q r) p q t i) t) ∧
    (∀ t, crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) =
      ![radial (p : ℝ) q r (cos (q * t)) (sin (q * t)) * cos (p * t)
          - angular (p : ℝ) q r (cos (q * t)) * sin (p * t),
        radial (p : ℝ) q r (cos (q * t)) (sin (q * t)) * sin (p * t)
          + angular (p : ℝ) q r (cos (q * t)) * cos (p * t),
        axial (p : ℝ) q r (cos (q * t)) (sin (q * t))]) ∧
    (∀ t, along (velocity p q r) p q t ≠ 0) ∧
    (∀ t, crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) = 0 ↔
      cos (q * t) = -1 ∧ r = (p : ℝ) ^ 2 / ((p : ℝ) ^ 2 + (q : ℝ) ^ 2)) ∧
    (r = (p : ℝ) ^ 2 / ((p : ℝ) ^ 2 + (q : ℝ) ^ 2) →
      {t : ℝ | 0 ≤ t ∧ t < 2 * π ∧
          crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) = 0} =
        Set.range (fun k : Fin q => (2 * (k : ℝ) + 1) * π / q) ∧
      Set.ncard {t : ℝ | 0 ≤ t ∧ t < 2 * π ∧
          crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) = 0} = q) := by
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have hpq : (0 : ℝ) < (p : ℝ) ^ 2 + (q : ℝ) ^ 2 := by positivity
  have hc : ∀ (m : ℕ) (t : ℝ), HasDerivAt (fun t => cos (m * t)) (-(m * sin (m * t))) t := by
    intro m t
    have h := (Real.hasDerivAt_cos (m * t)).comp t ((hasDerivAt_id t).const_mul (m : ℝ))
    exact h.congr_deriv (by ring)
  have hs : ∀ (m : ℕ) (t : ℝ), HasDerivAt (fun t => sin (m * t)) (m * cos (m * t)) t := by
    intro m t
    have h := (Real.hasDerivAt_sin (m * t)).comp t ((hasDerivAt_id t).const_mul (m : ℝ))
    exact h.congr_deriv (by ring)
  have H : ∀ (m : ℕ) (t : ℝ), cos (m * t) ^ 2 + sin (m * t) ^ 2 = 1 := fun m t =>
    cos_sq_add_sin_sq _
  have hρ : ∀ t, HasDerivAt (fun t => 1 + r * cos (q * t)) (r * -(q * sin (q * t))) t := fun t =>
    ((hc q t).const_mul r).const_add 1
  have key : ∀ t, crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) = 0 ↔
      cos (q * t) = -1 ∧ r = (p : ℝ) ^ 2 / ((p : ℝ) ^ 2 + (q : ℝ) ^ 2) := by
    intro t
    rw [eq_div_iff hpq.ne', mul_comm r]
    exact inflection_point_iff hp' hq' h0 h1 (H p t) (H q t)
  have hset : r = (p : ℝ) ^ 2 / ((p : ℝ) ^ 2 + (q : ℝ) ^ 2) →
      {t : ℝ | 0 ≤ t ∧ t < 2 * π ∧
          crossProduct (along (velocity p q r) p q t) (along (acceleration p q r) p q t) = 0} =
        Set.range (fun k : Fin q => (2 * (k : ℝ) + 1) * π / q) := by
    intro hr
    have hqp : (0 : ℝ) < q := by exact_mod_cast hq
    ext t
    constructor
    · rintro ⟨a, b, h⟩
      obtain ⟨k, hk, e⟩ := (TorusInflection.cos_mul_eq_neg_one_iff hq a b).1 ((key t).1 h).1
      exact ⟨⟨k, hk⟩, e.symm⟩
    · rintro ⟨k, rfl⟩
      have hk : (k : ℝ) + 1 ≤ q := by exact_mod_cast k.isLt
      have a : 0 ≤ (2 * (k : ℝ) + 1) * π / q := by positivity
      have b : (2 * (k : ℝ) + 1) * π / q < 2 * π := by
        rw [div_lt_iff₀ hqp]; nlinarith [pi_pos]
      exact ⟨a, b, (key _).2 ⟨(TorusInflection.cos_mul_eq_neg_one_iff hq a b).2
        ⟨k, k.isLt, rfl⟩, hr⟩⟩
  refine ⟨fun t i => ?_, fun t i => ?_, fun t => cross_eq (H p t) (H q t),
    fun t => velocity_ne_zero hp' h0 h1 (H p t) (H q t), key, fun hr => ⟨hset hr, ?_⟩⟩
  · fin_cases i
    · exact ((hρ t).mul (hc p t)).congr_deriv (by simp [along, velocity]; ring)
    · exact ((hρ t).mul (hs p t)).congr_deriv (by simp [along, velocity]; ring)
    · exact ((hs q t).const_mul r).congr_deriv (by simp [along, velocity]; ring)
  · fin_cases i
    · exact ((((hs q t).const_mul (r * q)).mul (hc p t)).neg.sub
        (((hρ t).const_mul (p : ℝ)).mul (hs p t))).congr_deriv
          (by simp [along, acceleration]; ring)
    · exact ((((hs q t).const_mul (r * q)).mul (hs p t)).neg.add
        (((hρ t).const_mul (p : ℝ)).mul (hc p t))).congr_deriv
          (by simp [along, acceleration]; ring)
    · exact ((hc q t).const_mul (r * q)).congr_deriv (by simp [along, acceleration]; ring)
  · rw [hset hr, ← Set.image_univ, Set.ncard_image_of_injective _
      (TorusInflection.inflection_params_injective q), Set.ncard_univ, Nat.card_eq_fintype_card,
      Fintype.card_fin]

end QOU.Mass.TorusKnotInflections
