import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialIntegral
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# A map from `ℍ³` to the rotation group has a regular value

This is the theorem of Sard in equal dimensions, in the coordinates `xᵢ / x₀`.

Archimedean step: T3 exists_regularValue
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.SphereForm QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm

/-- **A regular value**, which is not in a given finite set. -/
theorem exists_regularValue {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β)
    (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p)) {E : Set SL2C} (hE : E.Finite) : ∃ e₀, IsUnitary e₀ ∧
      (∀ p ∈ upperHalfSpace, SameFrame (u p) e₀ → ∀ β, IsLift u p β → density β p ≠ 0) ∧ ∀ e ∈ E, ¬ SameFrame e e₀ := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  let G : (Fin 3 → ℝ) → Fin 3 → ℝ := fun p => gnomon (u p)
  let S : Set (Fin 3 → ℝ) := {p | p ∈ upperHalfSpace ∧ quat (u p) 0 ≠ 0 ∧ (fderiv ℝ G p).det = 0}
  have key : ∀ p ∈ upperHalfSpace, quat (u p) 0 ≠ 0 → ∀ β, IsLift u p β → DifferentiableAt ℝ G p ∧ ∃ c : ℂ, c ≠ 0 ∧
      density β p = c * (fderiv ℝ G p).det := fun p hp h0 β hβ => by
    have h1 : quat (β p) 0 ≠ 0 := fun h1 => h0 (by
      rcases hβ.same.self_of_nhds.quat with e | e <;> simp [e, h1])
    have h2 := hβ.density_eq_det (by filter_upwards [hopen.mem_nhds hp] with q hq using hu q hq) h1
    refine ⟨h2.1.differentiableAt (by norm_num), ((-2 * quat (β p) 0 ^ 4 : ℝ) : ℂ), ?_, h2.2.trans (by push_cast; rfl)⟩
    exact_mod_cast mul_ne_zero (by norm_num) (pow_ne_zero 4 h1)
  have hS : volume (G '' S) = 0 := addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume (f' := fun p => fderiv ℝ G p)
    (fun p hp => by
      obtain ⟨β, hβ⟩ := hlift p hp.1
      exact (key p hp.1 hp.2.1 β hβ).1.hasFDerivAt.hasFDerivWithinAt) fun p hp => hp.2.2
  obtain ⟨y, hy⟩ : ∃ y, y ∉ G '' S ∪ gnomon '' E := by
    by_contra hc
    push_neg at hc
    have h1 : volume (univ : Set (Fin 3 → ℝ)) = 0 := measure_mono_null (fun y _ => hc y) (measure_union_null hS ((hE.image _).measure_zero _))
    exact (isOpen_univ.measure_pos volume univ_nonempty).ne' h1
  have ht : 0 < height y := inv_pos.2 (Real.sqrt_pos.2 (by positivity))
  have ht2 : height y ^ 2 * (1 + (y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2)) = 1 := by
    rw [height, inv_pow, Real.sq_sqrt (by positivity)]
    exact inv_mul_cancel₀ (by positivity)
  obtain ⟨e₀, he, hq⟩ := exists_quat (x := ![height y, height y * y 0, height y * y 1, height y * y 2]) (by
    simp only [dot, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination ht2)
  have hq0 : quat e₀ 0 = height y := by rw [hq]; rfl
  have hqy : gnomon e₀ = y := by
    funext i
    simp only [gnomon, hq0]
    rw [div_eq_iff ht.ne', hq]
    fin_cases i <;> exact mul_comm _ _
  refine ⟨e₀, he, fun p hp hs β hβ hd => hy (Or.inl ⟨p, ⟨hp, ?_, ?_⟩, hs.gnomon.trans hqy⟩), fun e h1 h2 =>
    hy (Or.inr ⟨e, h1, h2.gnomon.trans hqy⟩)⟩
  · rcases hs.quat with e | e <;> simp [e, hq0, ht.ne']
  · have h0 : quat (u p) 0 ≠ 0 := by rcases hs.quat with e | e <;> simp [e, hq0, ht.ne']
    obtain ⟨-, c, hc, h1⟩ := key p hp h0 β hβ
    rw [hd] at h1
    exact_mod_cast (mul_eq_zero.1 h1.symm).resolve_left hc

end QOU.HyperbolicVolume.Neumann
