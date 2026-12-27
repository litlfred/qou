import QOU.BraidsAndKnots.NeumannFrames.Quat
import QOU.Transcendental.HyperbolicVolume.Neumann.DivMixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.TraceLogDeriv

/-!
# The 2-form of two rotations is real

If `u` and `v` have values in `SU(2)`, then the 2-form `tr(u⁻¹du ∧ v⁻¹dv)` is real. In `mixedField_three` this is the term that is left on
the faces, so it contributes to the Chern–Simons invariant and not to the volume.

Archimedean step: T3 mixedField_unitary
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare (SL2C)
open QOU.Core.SlTwoForm

/-- **The 2-form of two rotations is real.** -/
theorem mixedField_unitary {u v : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (du : ∀ i j, DifferentiableAt ℝ (fun q => u q i j) p)
    (dv : ∀ i j, DifferentiableAt ℝ (fun q => v q i j) p) (hu : ∀ᶠ q in nhds p, IsUnitary (u q)) (hv : ∀ᶠ q in nhds p, IsUnitary (v q))
    (i : Fin 3) : star (mixedField u v p i) = mixedField u v p i := by
  have key : ∀ {w : (Fin 3 → ℝ) → SL2C}, (∀ i j, DifferentiableAt ℝ (fun q => w q i j) p) → (∀ᶠ q in nhds p, IsUnitary (w q)) →
      ∀ k, star (logDeriv w p k 0) = -logDeriv w p k 0 ∧ star (logDeriv w p k 1) = -logDeriv w p k 2 ∧
        star (logDeriv w p k 2) = -logDeriv w p k 1 := fun {w} dw hw k => by
    have hs : ∀ {f : (Fin 3 → ℝ) → ℂ}, DifferentiableAt ℝ f p →
        fderiv ℝ (fun q => star (f q)) p (Pi.single k 1) = star (fderiv ℝ f p (Pi.single k 1)) := fun {f} hf =>
      congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) (Complex.conjCLE.hasFDerivAt.comp p hf.hasFDerivAt).fderiv
    have h1 : partialDeriv w p k 1 0 = -star (partialDeriv w p k 0 1) := by
      have e : (fun q => w q 1 0) =ᶠ[nhds p] fun q => -star (w q 0 1) := hw.mono fun q hq => hq.1
      rw [partialDeriv, e.fderiv_eq, fderiv_fun_neg, ContinuousLinearMap.neg_apply, hs (dw 0 1)]; rfl
    have h2 : partialDeriv w p k 1 1 = star (partialDeriv w p k 0 0) := by
      have e : (fun q => w q 1 1) =ᶠ[nhds p] fun q => star (w q 0 0) := hw.mono fun q hq => hq.2
      rw [partialDeriv, e.fderiv_eq, hs (dw 0 0)]; rfl
    have ht := trace_logDeriv dw k
    obtain ⟨g1, g2⟩ := hw.self_of_nhds
    rw [h1, h2, g1, g2] at ht
    show star (formH _ _) = -formH _ _ ∧ star (formE _ _) = -formF _ _ ∧ star (formF _ _) = -formE _ _
    simp only [formH, formE, formF, h1, h2, g1, g2, star_sub, star_neg, star_mul', star_star]
    exact ⟨by linear_combination ht, by ring, by ring⟩
  have h : ∀ i j, star (mixed u v i j p) = mixed u v i j p := fun i j => by
    simp only [mixed, tr, star_sub, star_add, star_mul', (key du hu _).1, (key du hu _).2.1, (key du hu _).2.2, (key dv hv _).1,
      (key dv hv _).2.1, (key dv hv _).2.2, star_ofNat]
    ring
  fin_cases i
  exacts [h 1 2, h 2 0, h 0 1]

end QOU.HyperbolicVolume.Neumann
