import QOU.Transcendental.MassTheory.IdealPoincareFaceStep
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedVertexData
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar

/-!
# Ideal tetrahedra as simplices: `face_forms_dual`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `face_forms_dual`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius QOU.Core.UnitSphereInversion
open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealFaceForm
open QOU.Core.IdealTetHermitianFaces QOU.Core.MobiusDivisionRing
open QOU.Archimedean.IdealPoincareFaceStep
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The face forms of a placed tetrahedron are dual to its vertices**: the form of the face `k` is zero at the other
vertices and positive at the vertex `k`. -/
theorem face_forms_dual {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions) (i : Fin n) (k : Fin 4) :
    (∀ m, m ≠ k → qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, m)) = 0) ∧
      0 < qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, k)) := by
  have hn : ∀ x : ℝ, Complex.normSq (Complex.exp (x * Complex.I)) = 1 := fun x => by
    rw [Complex.normSq_apply, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    nlinarith [Real.sin_sq_add_cos_sq x]
  have hsinpos : 0 < Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i) := by
    have h1 := hC.α_pos i
    have h2 := hC.β_pos i
    have h3 := hC.γ_pos i
    have hs := hC.angle_sum i
    refine mul_pos (mul_pos ?_ ?_) ?_ <;> apply Real.sin_pos_of_pos_of_lt_pi <;> linarith
  have hor : orient4 (stdV (Complex.exp (D.t i * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I))) ≠ 0 := by
    rw [orient4_stdV_exp (hC.angle_sum i)]
    refine mul_ne_zero ?_ Complex.I_ne_zero
    exact_mod_cast (by nlinarith : (8 * Real.sin (D.α i) * Real.sin (D.β i) * Real.sin (D.γ i) : ℝ) ≠ 0)
  obtain ⟨-, hform, -⟩ := D.placed_vertex_data hC
  obtain ⟨κ, hκ, hv⟩ := hform i
  obtain ⟨c, hc, hH⟩ := qb_pullSL_tetForms (D.g i) _ _ _ (hn _) (hn _) (hn _) hor κ hκ k
  have hvv : (fun x => κ x • linSL (D.g i) (stdV (Complex.exp (D.t i * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i : ℝ) * Complex.I))
      (Complex.exp ((D.t i + 2 * D.γ i + 2 * D.α i : ℝ) * Complex.I)) x)) = fun x => D.vtx (i, x) := by
    funext x
    rw [hv x]
    have hx : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by fin_cases x <;> simp
    rcases hx with rfl | rfl | rfl | rfl <;> simp [stdV]
  have ho : orient4 (fun x => D.vtx (i, x)) ≠ 0 := by
    rw [← hvv, orient4_smul, orient4_linSL]
    exact mul_ne_zero (Finset.prod_ne_zero_iff.2 fun m _ => mul_ne_zero (hκ m) (star_ne_zero.2 (hκ m))) hor
  rw [hvv] at hH
  constructor
  · intro m hm
    have h := hH (D.vtx (i, m))
    rw [side_vertex (fun x => D.vtx (i, x)) hm, ← Complex.ofReal_mul, ← Complex.ofReal_zero, Complex.ofReal_inj] at h
    exact (mul_eq_zero.1 h).resolve_left hc.ne'
  · have h := hH (D.vtx (i, k))
    rw [side_self (fun x => D.vtx (i, x)) k] at h
    rw [orient4, faceForm_eq_im] at h ho
    set t := (faceT (D.vtx (i, 1)) (D.vtx (i, 2)) (D.vtx (i, 3)) (D.vtx (i, 0))).im
    have ht : t ≠ 0 := by rintro h0; exact ho (by rw [h0]; simp)
    have h2 : c * qb (pullSL (D.stdForms i k) (D.g i)⁻¹) (D.vtx (i, k)) = (2 * t) ^ 2 := by
      apply Complex.ofReal_injective
      push_cast
      refine h.trans ?_
      push_cast
      linear_combination -(2 * (t : ℂ)) ^ 2 * Complex.I_sq
    exact pos_of_mul_pos_right (h2 ▸ (by positivity)) hc.le

end QOU.Archimedean.IdealPoincareGlobalStep
