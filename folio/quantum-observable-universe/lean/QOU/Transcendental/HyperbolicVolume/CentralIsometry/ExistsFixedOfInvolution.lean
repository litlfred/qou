import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomApply
import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsToAxis

/-!
# Groups with a common commuting isometry: `exists_fixed_of_involution`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `exists_fixed_of_involution`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **An isometric involution of `H³` has a fixed point:** the midpoint of a point and its image. -/
theorem exists_fixed_of_involution (T : IsometryEquiv H3 H3) (hT : ∀ p, T (T p) = p) : ∃ p, T p = p := by
  obtain ⟨h, h1, h2⟩ := exists_to_axis (T pO)
  set A := isom h with hA
  have hA1 : A pO = pO := h1
  have hA2 : (A (T pO)).z = 0 := h2
  set b := (A (T pO)).t with hb
  have hb0 : 0 < b := (A (T pO)).pos
  by_cases hb1 : b = 1
  · refine ⟨pO, A.injective ?_⟩
    rw [hA1]; exact H3.ext hA2 (by rw [← hb, hb1]; rfl)
  set r := Real.sqrt b with hr
  have hr0 : 0 < r := Real.sqrt_pos.2 hb0
  have hrb : b = r ^ 2 := (Real.sq_sqrt hb0.le).symm
  let m : H3 := ⟨0, r, hr0⟩
  refine ⟨A.symm m, A.injective ?_⟩
  rw [A.apply_symm_apply]
  set w := A (T (A.symm m)) with hw
  have d : ∀ x y, dist (A (T (A.symm x))) (A (T (A.symm y))) = dist x y := fun x y => by
    rw [A.dist_eq, T.dist_eq, A.symm.dist_eq]
  have e1 := eq_of_dist (d m pO)
  have e2 := eq_of_dist (d m (A (T pO)))
  rw [← hw] at e1 e2
  have h3 : A.symm pO = pO := by rw [← hA1, A.symm_apply_apply, hA1]
  rw [h3] at e1
  rw [A.symm_apply_apply, hT, hA1] at e2
  rw [hA2, ← hb] at e1 e2
  simp only [m, pO, sub_zero, norm_zero, mul_one] at e1 e2
  have hw0 := w.pos
  have hr1 : r ^ 2 - 1 ≠ 0 := fun h => hb1 (by rw [hrb]; linarith)
  rw [hrb] at e1 e2
  have h4 : (r ^ 2 - 1) * (w.t - r) = 0 := by
    have h5 : (r ^ 2 * (r ^ 2 + 1)) * ((r ^ 2 - 1) * (w.t - r)) = 0 := by linear_combination e2 - r ^ 2 * e1
    exact (mul_eq_zero.1 h5).resolve_left (by positivity)
  have h5 : w.t = r := sub_eq_zero.1 ((mul_eq_zero.1 h4).resolve_left hr1)
  refine H3.ext ?_ h5
  rw [h5] at e1 e2
  have h6 : ‖w.z‖ ^ 2 = 0 := by
    have h7 : r * ‖w.z‖ ^ 2 = 0 := by linear_combination e1
    exact (mul_eq_zero.1 h7).resolve_left hr0.ne'
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h6)

end QOU.HyperbolicVolume
