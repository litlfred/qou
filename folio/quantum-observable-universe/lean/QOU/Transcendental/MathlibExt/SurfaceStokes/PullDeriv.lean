import MathlibExt.LieValuedForms
import QOU.Transcendental.MathlibExt.SurfaceStokes.Transport
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-!
# Derivatives of a pulled back connection

`pull α σ u` is the component of `σ^* α` in the direction `u`, and `pull' α σ u v` its derivative in
the direction `v`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 hasDerivAt_pull
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open LieValuedForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- `α(σ(p))(∂ᵤσ(p))`: the component of the pulled back form in the direction `u`. -/
noncomputable def pull (α : OneForm E A) (σ : ℝ × ℝ → E) (u : ℝ × ℝ) (s t : ℝ) : A :=
  α (σ (s, t)) fun _ => fderiv ℝ σ (s, t) u

/-- The derivative of a component of the pulled back form. -/
noncomputable def pull' (α : OneForm E A) (σ : ℝ × ℝ → E) (u v : ℝ × ℝ) (s t : ℝ) : A :=
  fderiv ℝ α (σ (s, t)) (fderiv ℝ σ (s, t) v) (fun _ => fderiv ℝ σ (s, t) u)
    + α (σ (s, t)) fun _ => fderiv ℝ (fderiv ℝ σ) (s, t) v u

variable {α : OneForm E A} {σ : ℝ × ℝ → E} {D : Set E} {O : Set (ℝ × ℝ)}

theorem hasDerivAt_pull (hD : IsOpen D) (hO : IsOpen O) (hα : ContDiffOn ℝ 1 α D)
    (hσ : ContDiffOn ℝ 2 σ O) {p : ℝ × ℝ} (hp : p ∈ O) (hpD : σ p ∈ D) (u v : ℝ × ℝ) :
    HasDerivAt (fun r : ℝ => pull α σ u (p + r • v).1 (p + r • v).2) (pull' α σ u v p.1 p.2) 0 := by
  let T : (E [⋀^Fin 1]→L[ℝ] A) →L[ℝ] E →L[ℝ] A :=
    (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ) (E := E) (F := A)
      (0 : Fin 1)).symm.toContinuousLinearEquiv.toContinuousLinearMap
  have hT : ∀ f w, T f w = f fun _ => w := fun f w => rfl
  have h1 : HasFDerivAt α (fderiv ℝ α (σ p)) (σ p) :=
    ((hα.contDiffAt (hD.mem_nhds hpD)).differentiableAt (by simp)).hasFDerivAt
  have hσp := hσ.contDiffAt (hO.mem_nhds hp)
  have h2 : HasFDerivAt σ (fderiv ℝ σ p) p := (hσp.differentiableAt (by simp)).hasFDerivAt
  have h3 : HasFDerivAt (fderiv ℝ σ) (fderiv ℝ (fderiv ℝ σ) p) p :=
    ((hσp.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt
  have hl : HasDerivAt (fun r : ℝ => p + r • v) v 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add p
  have e : p + (0 : ℝ) • v = p := by simp
  have h4 := (T.hasFDerivAt.comp p (h1.comp p h2)).clm_apply (h3.clm_apply (hasFDerivAt_const u p))
  have h5 := (show HasFDerivAt _ _ (p + (0 : ℝ) • v) from e ▸ h4).comp_hasDerivAt (0 : ℝ) hl
  refine h5.congr_deriv ?_
  simp [pull', hT, add_comm]

end SurfaceStokes
