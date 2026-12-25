import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDeriv
import QOU.Transcendental.MathlibExt.SurfaceStokes.RowCurvature
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The curvature of a pulled back connection

The second derivatives of `σ` cancel by symmetry.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 curv_pull
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

open LieValuedForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {α : OneForm E A} {σ : ℝ × ℝ → E} {D : Set E} {O : Set (ℝ × ℝ)}

/-- The curvature of the pulled back connection is the pulled back curvature `dα + ½[α ∧ α]`. -/
theorem curv_pull (hO : IsOpen O) (hσ : ContDiffOn ℝ 2 σ O) {s t : ℝ} (hp : (s, t) ∈ O) :
    curv (pull α σ (1, 0)) (pull α σ (0, 1)) (pull' α σ (1, 0) (0, 1)) (pull' α σ (0, 1) (1, 0)) s t
      = curvature (commutatorBracket A) α (σ (s, t))
          ![fderiv ℝ σ (s, t) (1, 0), fderiv ℝ σ (s, t) (0, 1)] := by
  have hsymm : fderiv ℝ (fderiv ℝ σ) (s, t) (1, 0) (0, 1)
      = fderiv ℝ (fderiv ℝ σ) (s, t) (0, 1) (1, 0) :=
    ((hσ.contDiffAt (hO.mem_nhds hp)).isSymmSndFDerivAt (by simp)).eq _ _
  rw [curvature_apply, extDeriv, ContinuousAlternatingMap.alternatizeUncurryFin_apply,
    Fin.sum_univ_two]
  have r0 : ∀ x y : E, Fin.removeNth 0 ![x, y] = fun _ : Fin 1 => y := fun x y =>
    funext fun i => by rw [Subsingleton.elim i 0]; rfl
  have r1 : ∀ x y : E, Fin.removeNth 1 ![x, y] = fun _ : Fin 1 => x := fun x y =>
    funext fun i => by rw [Subsingleton.elim i 0]; rfl
  rw [r0, r1]
  simp [curv, pull, pull', hsymm, commutatorBracket]
  abel

end SurfaceStokes
