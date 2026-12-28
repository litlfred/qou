import QOU.Transcendental.MathlibExt.CauchyHeine.Pieces
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment

/-!
# The piece on the upper imaginary axis

One step of the chain in `FurtherSingularities.lean`.

Split the ray at `r/2`.

Archimedean step: T3 piece_up
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- The piece on `iℝ₊` is a Laplace integral with parameter `iζ`. -/
theorem piece_up {r A a : ℝ} {L U D : ℂ → ℂ} (S : Sectors r A a L U D) {ζ : ℂ} (hζ : ‖ζ‖ < A) :
    ∫ x in dom r 3, wt r L U D 3 x * ((node r 3 x)⁻¹ ^ 2 * exp (ζ * (node r 3 x)⁻¹)) =
      -I * (∫ t in Ioc 0 (r / 2), (L (t * I) - U (t * I)) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) -
        I * ∫ t in Ioc (r / 2) r, (L (t * I) - U (t * I)) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2) := by
  have hr := S.r_pos
  obtain ⟨p1, p2, p3, -⟩ := pieces S 3
  have d3 : dom r 3 = Ioc 0 r := rfl
  have k1 : ∀ t : ℝ, wt r L U D 3 t = (L (t * I) - U (t * I)) * I := fun _ => rfl
  have k2 : ∀ t : ℝ, node r 3 t = (t : ℂ) * I := fun _ => rfl
  have k4 : rate A a 3 = A := rfl
  rw [k4] at p3
  rw [d3] at p1 p2 p3 ⊢
  generalize wt r L U D 3 = W at *
  generalize node r 3 = N at *
  have i : IntegrableOn (fun x : ℝ => W x * ((N x)⁻¹ ^ 2 * exp (ζ * (N x)⁻¹))) (Ioc 0 r) := by
    refine (integrable_moment p1 p2 p3 hζ 2).mono' (p1.mul ((p2.pow 2).mul
      (continuous_exp.comp_aestronglyMeasurable (p2.const_mul ζ)))) (Eventually.of_forall fun x => ?_)
    rw [norm_mul, norm_mul, norm_pow]
    gcongr
    refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
    rw [norm_mul]
  have k3 : ∀ t : ℝ, W t * ((N t)⁻¹ ^ 2 * exp (ζ * (N t)⁻¹)) =
      -I * ((L (t * I) - U (t * I)) * (exp (-(I * ζ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) := fun t => by
    rw [k1, k2, mul_inv, inv_I, show ζ * ((t : ℂ)⁻¹ * -I) = -(I * ζ * (t : ℂ)⁻¹) by ring, mul_pow, neg_sq, I_sq]
    ring
  rw [← Ioc_union_Ioc_eq_Ioc (by linarith : (0 : ℝ) ≤ r / 2) (by linarith : r / 2 ≤ r)] at i ⊢
  rw [setIntegral_union (Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc i.left_of_union i.right_of_union,
    sub_eq_add_neg, ← neg_mul, ← integral_const_mul, ← integral_const_mul]
  simp only [k3]

end Complex.CauchyHeine
