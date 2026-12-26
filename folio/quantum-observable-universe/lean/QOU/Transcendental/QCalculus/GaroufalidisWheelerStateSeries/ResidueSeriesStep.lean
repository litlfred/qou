import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt

/-!
# `GaroufalidisWheelerStateSeries`, step 4 of 6: `residueSeries_step`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: T2 residueSeries_step
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- The residue series satisfies the difference equations of the state integral. -/
theorem residueSeries_step {b β : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) (hβ : β = b ∨ β = b⁻¹)
    (ζ : ℂ) : residueSeries (ζ + β) b + residueSeries (ζ - β) b =
      (2 - exp (-(2 * Real.pi * I * ζ * β))) * residueSeries ζ b := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨hq, hq'⟩ := norm_q_lt hb hi
  have e1 : e 1 = 1 := QOU.QCalculus.GaroufalidisWheelerSlash.e_one
  have en : e (-1) = 1 := by
    have := e_add 1 (-1); rw [add_neg_cancel, e1, one_mul] at this
    rw [← this]; simp [e]
  have ei : ∀ x, e (-x) = (e x)⁻¹ := fun x => by unfold e; rw [← exp_neg]; congr 1; ring
  simp only [residueSeries, state_pole hb hi]
  rcases hβ with rfl | rfl
  · have x1 : e (-((ζ + β) / β)) = e (-(ζ / β)) := by
      rw [show -((ζ + β) / β) = -(ζ / β) + -1 by field_simp; ring, e_add, en, mul_one]
    have x2 : e (-((ζ - β) / β)) = e (-(ζ / β)) := by
      rw [show -((ζ - β) / β) = -(ζ / β) + 1 by field_simp; ring, e_add, e1, mul_one]
    have x3 : e (-((ζ + β) * β)) = (e (β ^ 2))⁻¹ * e (-(ζ * β)) := by
      rw [← ei, ← e_add]; congr 1; ring
    have x4 : e (-((ζ - β) * β)) = e (β ^ 2) * e (-(ζ * β)) := by
      rw [← e_add]; congr 1; ring
    have x5 : exp (-(2 * Real.pi * I * ζ * β)) = e (-(ζ * β)) := by unfold e; congr 1; ring
    have l1 : lam ((ζ + β) * β) (β ^ 2) = lam (ζ * β) (β ^ 2) - 1 := by
      unfold lam; field_simp; ring
    have l2 : lam ((ζ - β) * β) (β ^ 2) = lam (ζ * β) (β ^ 2) + 1 := by
      unfold lam; field_simp; ring
    have q0 := e_ne_zero (β ^ 2)
    have rA := gA_rec q0 hq ((e (β ^ 2))⁻¹ * e (-(ζ * β)))
    have rB := gB_rec q0 hq ((e (β ^ 2))⁻¹ * e (-(ζ * β)))
    rw [mul_inv_cancel_left₀ q0] at rA rB
    rw [x1, x2, x3, x4, x5, l1, l2]
    linear_combination (kap β * gA (e (-1 / β ^ 2)) (e (-(ζ / β)))) * rB +
      (kap β * (lam (ζ * β) (β ^ 2) * gA (e (-1 / β ^ 2)) (e (-(ζ / β))) -
        (β ^ 2)⁻¹ * gB (e (-1 / β ^ 2)) (e (-(ζ / β))))) * rA
  · have x1 : e (-((ζ + b⁻¹) * b)) = e (-(ζ * b)) := by
      rw [show -((ζ + b⁻¹) * b) = -(ζ * b) + -1 by field_simp; ring, e_add, en, mul_one]
    have x2 : e (-((ζ - b⁻¹) * b)) = e (-(ζ * b)) := by
      rw [show -((ζ - b⁻¹) * b) = -(ζ * b) + 1 by field_simp; ring, e_add, e1, mul_one]
    have x3 : e (-((ζ + b⁻¹) / b)) = e (-1 / b ^ 2) * e (-(ζ / b)) := by
      rw [← e_add]; congr 1; field_simp; ring
    have x4 : e (-((ζ - b⁻¹) / b)) = (e (-1 / b ^ 2))⁻¹ * e (-(ζ / b)) := by
      rw [← ei, ← e_add]; congr 1; field_simp; ring
    have x5 : exp (-(2 * Real.pi * I * ζ * b⁻¹)) = e (-(ζ / b)) := by
      unfold e; congr 1; rw [div_eq_mul_inv]; ring
    have l1 : lam ((ζ + b⁻¹) * b) (b ^ 2) = lam (ζ * b) (b ^ 2) - (b ^ 2)⁻¹ := by
      unfold lam; field_simp; ring
    have l2 : lam ((ζ - b⁻¹) * b) (b ^ 2) = lam (ζ * b) (b ^ 2) + (b ^ 2)⁻¹ := by
      unfold lam; field_simp; ring
    have q0 := e_ne_zero (-1 / b ^ 2)
    have rA := gA_rec q0 hq' ((e (-1 / b ^ 2))⁻¹ * e (-(ζ / b)))
    have rB := gB_rec q0 hq' ((e (-1 / b ^ 2))⁻¹ * e (-(ζ / b)))
    rw [mul_inv_cancel_left₀ q0] at rA rB
    rw [x1, x2, x3, x4, x5, l1, l2]
    linear_combination (-(kap b * (b ^ 2)⁻¹ * gA (e (b ^ 2)) (e (-(ζ * b))))) * rB +
      (kap b * (lam (ζ * b) (b ^ 2) * gA (e (b ^ 2)) (e (-(ζ * b))) +
        gB (e (b ^ 2)) (e (-(ζ * b))))) * rA

end QOU.QCalculus.GaroufalidisWheelerFigureEight
