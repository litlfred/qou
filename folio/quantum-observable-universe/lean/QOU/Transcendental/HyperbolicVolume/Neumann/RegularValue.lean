import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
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

/-- **A common regular value** of countably many maps, each on an open set. -/
theorem exists_regularValue_family {ι : Type*} [Countable ι] {Ω : ι → Set (Fin 3 → ℝ)} (hΩ : ∀ i, IsOpen (Ω i)) {u : ι → (Fin 3 → ℝ) → SL2C}
    (hlift : ∀ i, ∀ p ∈ Ω i, ∃ β, IsLift (u i) p β) (hu : ∀ i, ∀ p ∈ Ω i, IsUnitary (u i p)) : ∃ e₀, IsUnitary e₀ ∧
      ∀ i, ∀ p ∈ Ω i, SameFrame (u i p) e₀ → ∀ β, IsLift (u i) p β → density β p ≠ 0 := by
  let G : ι → (Fin 3 → ℝ) → Fin 3 → ℝ := fun i p => gnomon (u i p)
  let S : ι → Set (Fin 3 → ℝ) := fun i => {p | p ∈ Ω i ∧ quat (u i p) 0 ≠ 0 ∧ (fderiv ℝ (G i) p).det = 0}
  have key : ∀ i, ∀ p ∈ Ω i, quat (u i p) 0 ≠ 0 → ∀ β, IsLift (u i) p β → DifferentiableAt ℝ (G i) p ∧ ∃ c : ℂ, c ≠ 0 ∧
      density β p = c * (fderiv ℝ (G i) p).det := fun i p hp h0 β hβ => by
    have h1 : quat (β p) 0 ≠ 0 := fun h1 => h0 (by
      rcases hβ.same.self_of_nhds.quat with e | e <;> simp [e, h1])
    have h2 := hβ.density_eq_det (by filter_upwards [(hΩ i).mem_nhds hp] with q hq using hu i q hq) h1
    refine ⟨h2.1.differentiableAt (by norm_num), ((-2 * quat (β p) 0 ^ 4 : ℝ) : ℂ), ?_, h2.2.trans (by push_cast; rfl)⟩
    exact_mod_cast mul_ne_zero (by norm_num) (pow_ne_zero 4 h1)
  have hS : ∀ i, volume (G i '' S i) = 0 := fun i => addHaar_image_eq_zero_of_det_fderivWithin_eq_zero volume (f' := fun p => fderiv ℝ (G i) p)
    (fun p hp => by
      obtain ⟨β, hβ⟩ := hlift i p hp.1
      exact (key i p hp.1 hp.2.1 β hβ).1.hasFDerivAt.hasFDerivWithinAt) fun p hp => hp.2.2
  obtain ⟨y, hy⟩ : ∃ y, y ∉ ⋃ i, G i '' S i := by
    by_contra hc
    push_neg at hc
    have h1 : volume (univ : Set (Fin 3 → ℝ)) = 0 := measure_mono_null (fun y _ => hc y) (measure_iUnion_null hS)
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
  refine ⟨e₀, he, fun i p hp hs β hβ hd => hy (mem_iUnion.2 ⟨i, p, ⟨hp, ?_, ?_⟩, hs.gnomon.trans hqy⟩)⟩
  · rcases hs.quat with e | e <;> simp [e, hq0, ht.ne']
  · have h0 : quat (u i p) 0 ≠ 0 := by rcases hs.quat with e | e <;> simp [e, hq0, ht.ne']
    obtain ⟨-, c, hc, h1⟩ := key i p hp h0 β hβ
    rw [hd] at h1
    exact_mod_cast (mul_eq_zero.1 h1.symm).resolve_left hc

/-- **A regular value**, which is not in a given finite set. -/
theorem exists_regularValue {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β)
    (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p)) {E : Set SL2C} (hE : E.Finite) : ∃ e₀, IsUnitary e₀ ∧
      (∀ p ∈ upperHalfSpace, SameFrame (u p) e₀ → ∀ β, IsLift u p β → density β p ≠ 0) ∧ ∀ e ∈ E, ¬ SameFrame e e₀ := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  haveI := hE.to_subtype
  let E' : Set SL2C := {e | e ∈ E ∧ IsUnitary e}
  haveI : Countable E' := (hE.subset fun e he => he.1).to_subtype.to_countable
  obtain ⟨e₀, he, h⟩ := exists_regularValue_family (ι := Option E') (Ω := fun _ => upperHalfSpace) (u := fun i => i.elim u fun e _ => e)
    (fun _ => hopen) (fun i p hp => by
      cases i with
      | none => exact hlift p hp
      | some e => exact ⟨_, IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)⟩) fun i p hp => by
        cases i with
        | none => exact hu p hp
        | some e => exact e.2.2
  refine ⟨e₀, he, h none, fun e h1 h2 => ?_⟩
  have ho : origin ∈ upperHalfSpace := by simp [origin, upperHalfSpace]
  refine h (some ⟨e, h1, he.of_sameFrame h2⟩) origin ho h2 (fun _ => e) (IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)) ?_
  rw [density_eq_tri, logDeriv_const]
  simp [tri]

end QOU.HyperbolicVolume.Neumann
