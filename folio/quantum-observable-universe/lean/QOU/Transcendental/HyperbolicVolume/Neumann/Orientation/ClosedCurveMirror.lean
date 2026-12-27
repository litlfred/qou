import QOU.BraidsAndKnots.NeumannFrames.Mirror

/-!
# The mirror image of a closed curve

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 ClosedCurve.torsion_mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem deriv_star_comp (f : ℝ → ℂ) (x : ℝ) : deriv (fun x => star (f x)) x = star (deriv f x) :=
  congrArg (fun T : ℝ →L[ℝ] ℂ => T 1) (Complex.conjCLE.comp_fderiv (f := f) (x := x))

theorem pathDeriv_bar (c : ℝ → SL2C) (x : ℝ) (i j : Fin 2) : pathDeriv (fun x => bar (c x)) x i j = star (pathDeriv c x i j) := by
  show deriv (fun x => bar (c x) i j) x = _
  simp only [bar_entry]
  exact deriv_star_comp (fun x => c x i j) x

theorem bar_form (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : formH (bar g) (fun i j => star (g' i j)) = star (formH g g') ∧
    formE (bar g) (fun i j => star (g' i j)) = star (formE g g') ∧ formF (bar g) (fun i j => star (g' i j)) = star (formF g g') := by
  simp only [formH, formE, formF, bar_entry, star_sub, star_mul', and_self]

/-- **The mirror image of a closed curve**, with the conjugate frame. -/
noncomputable def ClosedCurve.mirror (K : ClosedCurve Γ) : ClosedCurve (Γ.map bar.toMonoidHom) where
  frame x := bar (K.frame x)
  deck := bar K.deck
  deck_mem := ⟨K.deck, K.deck_mem, rfl⟩
  smooth i j := by simp only [bar_entry]; exact Complex.conjCLE.contDiff.comp (K.smooth i j)
  closed x := by rw [← map_mul]; exact (K.closed x).bar
  tangent x := by
    have h : pathDeriv (fun x => bar (K.frame x)) x = fun i j => star (pathDeriv K.frame x i j) := by
      funext i j; exact pathDeriv_bar _ _ _ _
    obtain ⟨h1, h2, h3⟩ := bar_form (K.frame x) (pathDeriv K.frame x)
    rw [h, h1, h2, h3, ← star_add, (K.tangent x).2, star_zero]
    exact ⟨(K.tangent x).1, rfl⟩

theorem ClosedCurve.point_mirror (K : ClosedCurve Γ) (x : ℝ) : K.mirror.point x = Neumann.mirror (K.point x) := bar_smul_origin _

/-- **The length plus `i` times the torsion of the mirror image** is the complex conjugate. -/
theorem ClosedCurve.torsion_mirror (K : ClosedCurve Γ) : K.mirror.torsion = star K.torsion := by
  have h : ∀ x, formH (K.mirror.frame x) (pathDeriv K.mirror.frame x) = star (formH (K.frame x) (pathDeriv K.frame x)) := fun x => by
    rw [← (bar_form _ _).1]
    exact congrArg _ (funext fun i => funext fun j => pathDeriv_bar _ _ _ _)
  simp only [torsion, h, star_mul']
  rw [show star (2 : ℂ) = 2 from Complex.conj_ofNat 2]
  congr 1
  simp only [intervalIntegral, star_sub]
  exact congrArg₂ _ integral_conj integral_conj

end QOU.HyperbolicVolume.Neumann
