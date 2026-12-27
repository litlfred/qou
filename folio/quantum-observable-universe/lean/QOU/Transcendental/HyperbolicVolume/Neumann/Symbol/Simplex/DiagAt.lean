import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.SymbolSub

/-!
# The diagonal form of a map to `SL(2, ℂ)` and its pullback

`diagAt B r v` is the entry `h` of `B⁻¹dB` at the point `r`, on the vector `v`. It is linear in `v`, and it is natural.

Archimedean step: T3 diagAt_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The entry `h` of `B⁻¹dB` at `r` on the vector `v`. -/
noncomputable def diagAt (B : E → SL2C) (r v : E) : ℂ := formH (B r) fun i j => fderiv ℝ (fun q => B q i j) r v

/-- **The pullback of the diagonal form.** -/
theorem diagAt_comp {B : F → SL2C} {φ : E → F} {L : E →L[ℝ] F} {r : E} (hφ : HasFDerivAt φ L r)
    (hB : ∀ i j, DifferentiableAt ℝ (fun q => B q i j) (φ r)) (v : E) : diagAt (fun q => B (φ q)) r v = diagAt B (φ r) (L v) := by
  have h : ∀ i j, fderiv ℝ (fun q => B (φ q) i j) r v = fderiv ℝ (fun q => B q i j) (φ r) (L v) := fun i j =>
    congrArg (fun T : E →L[ℝ] ℂ => T v) ((hB i j).hasFDerivAt.comp r hφ).fderiv
  simp only [diagAt, h]

end QOU.HyperbolicVolume.Neumann
