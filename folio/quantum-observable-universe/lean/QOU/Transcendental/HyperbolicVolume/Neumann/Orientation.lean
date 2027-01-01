import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.ExistsAddEq

/-!
# The Chern–Simons invariant and the orientation

Let `Γ` be a subgroup of `SL(2, ℂ)`. The complex volume of `ℍ³/Γ` is defined by special singular frame fields. This module shows how it
changes under the isometries of `ℍ³`.

The modules below `Orientation/` each hold one analytic step. The algebra is in `QOU.BraidsAndKnots.NeumannFrames`.

1. `Mirror`: the reflection `(x, y, t) ↦ (x, -y, t)` carries the action of `g` to the action of the complex conjugate of `g`
   (`mirror_smul`). It preserves the volume (`measurePreserving_mirror`).
2. `ClosedCurveMirror`, `FrameFieldMirror`: the mirror image of a special singular frame field (`FrameField.exists_mirror`). The analytic
   steps are `deriv_star_comp` and `integral_star_comp`.
3. `DensityBar` and `density_mirror`: the density of `h ∧ e ∧ f` for the conjugate frames. `setIntegral_mirror`: its integral.
4. `ComplexVolumeMirror`: the complex volume of the mirror image is the complex conjugate (`IsComplexVolume.mirror`), and the
   Chern–Simons invariant changes its sign (`IsChernSimons.mirror`).
5. `ClosedCurveTranslate`, `FrameFieldTranslate`: the translate of a special singular frame field, for the group `g Γ g⁻¹`
   (`FrameField.exists_translate`), with `deriv_combination`.
6. `ComplexVolumeTranslate`: the complex volume is the same for `g Γ g⁻¹` (`IsComplexVolume.translate`), with `density_translate`,
   `setIntegral_hypVolume` and `setIntegral_translate`.
7. `IsChernSimons.exists_add_eq`: an isometry that reverses the orientation. `IsChernSimons.amphichiral` below: an isometry to itself.

Steps 1 to 6 hold for every subgroup. Step 7 uses the theorem of Meyerhoff that the invariant is well defined modulo `π²`
(`IsChernSimons.exists_sub_eq`), for a group that acts freely with finite covolume.

Archimedean step: T3 IsChernSimons.amphichiral

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §§3, 4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

variable {Γ : Subgroup SL2C}

/-- **An amphichiral manifold.** If `ℍ³/Γ` has an isometry to itself that reverses the orientation, then twice the Chern–Simons invariant is an
integer multiple of `π²`. -/
theorem IsChernSimons.amphichiral [Countable Γ] (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1)
    (hvol : quotientVolume Γ ≠ ⊤) {g : SL2C} (hg : conjGroup g (Γ.map bar.toMonoidHom) = Γ) {x : ℝ} (h : IsChernSimons Γ x) :
    ∃ n : ℤ, 2 * x = n * Real.pi ^ 2 := by
  obtain ⟨n, hn⟩ := h.exists_add_eq hfree hvol hg h
  exact ⟨n, by rw [← hn]; ring⟩

end QOU.HyperbolicVolume.Neumann
