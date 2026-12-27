import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.ComplexVolumeMirror
import QOU.Transcendental.HyperbolicVolume.Neumann.Orientation.ComplexVolumeTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.ChernSimonsWellDefined

/-!
# The Chern–Simons invariant and the orientation

Let `Γ` be a subgroup of `SL(2, ℂ)`. The complex volume of `ℍ³/Γ` is defined by special singular frame fields. This module shows how it
changes under the isometries of `ℍ³`.

1. `Orientation/MeasurePreservingMirror.lean`, `measurePreserving_mirror`: the reflection `(x, y, t) ↦ (x, -y, t)` preserves the volume. It
   carries the action of `g` to the action of the complex conjugate of `g` (`mirror_smul`).
2. `Orientation/DensityMirror.lean`, `density_mirror`: the density of `h ∧ e ∧ f` for the conjugate frames at the mirror image.
3. `Orientation/ClosedCurveMirror.lean`, `ClosedCurve.torsion_mirror`: the length plus `i` times the torsion of the mirror image.
4. `Orientation/FrameFieldMirror.lean`, `FrameField.exists_mirror`: the mirror image of a special singular frame field.
5. `Orientation/ComplexVolumeMirror.lean`, `IsComplexVolume.mirror`: the complex volume of the mirror image is the complex conjugate.
6. `Orientation/ClosedCurveTranslate.lean`, `ClosedCurve.torsion_translate`; `Orientation/FrameFieldTranslate.lean`,
   `FrameField.exists_translate`: the translate of a special singular frame field, for the group `g Γ g⁻¹`.
7. `Orientation/IntegralHyp.lean`, `setIntegral_hypVolume`; `Orientation/ComplexVolumeTranslate.lean`, `IsComplexVolume.translate`: the
   complex volume is the same for `g Γ g⁻¹`.
8. `IsChernSimons.amphichiral` below: orientation reversal changes the sign of the Chern–Simons invariant, conjugation keeps it, and so
   twice the invariant is `0` modulo `π²` if `ℍ³/Γ` has an isometry that reverses the orientation.

Steps 1 to 7 hold for every subgroup. The last claim uses the theorem of Meyerhoff that the invariant is well defined modulo `π²`
(`IsChernSimons.exists_sub_eq`), for a group that acts freely with finite covolume.

Archimedean step: T3 IsChernSimons.amphichiral

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §§3, 4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

variable {Γ : Subgroup SL2C}

/-- **Orientation reversal changes the sign of the Chern–Simons invariant**, for every subgroup of `SL(2, ℂ)`. -/
theorem IsChernSimons.mirror {x : ℝ} (h : IsChernSimons Γ x) : IsChernSimons (Γ.map bar.toMonoidHom) (-x) := by
  obtain ⟨V, hV, rfl⟩ := h
  exact ⟨_, hV.mirror, (Complex.conj_im V).symm⟩

/-- **The Chern–Simons invariant is the same for a conjugate group.** -/
theorem IsChernSimons.translate {x : ℝ} (h : IsChernSimons Γ x) (g : SL2C) : IsChernSimons (conjGroup g Γ) x := by
  obtain ⟨V, hV, rfl⟩ := h
  exact ⟨V, hV.translate g, rfl⟩

/-- **An isometry `ℍ³/Γ → ℍ³/Γ'` that reverses the orientation.** Let `Γ` act freely on `ℍ³` with finite covolume, and let `Γ` be conjugate in
`SL(2, ℂ)` to the complex conjugate of `Γ'`. Then the Chern–Simons invariants of the two manifolds have sum `0` modulo `π²`. -/
theorem IsChernSimons.exists_add_eq [Countable Γ] (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1)
    (hvol : quotientVolume Γ ≠ ⊤) {Γ' : Subgroup SL2C} {g : SL2C} (hg : conjGroup g (Γ'.map bar.toMonoidHom) = Γ) {x y : ℝ}
    (hx : IsChernSimons Γ x) (hy : IsChernSimons Γ' y) : ∃ n : ℤ, x + y = n * Real.pi ^ 2 := by
  have h' : IsChernSimons Γ (-y) := hg ▸ hy.mirror.translate g
  obtain ⟨n, hn⟩ := hx.exists_sub_eq hfree hvol h'
  exact ⟨n, by rw [← hn]; ring⟩

/-- **An amphichiral manifold.** If `ℍ³/Γ` has an isometry to itself that reverses the orientation, then twice the Chern–Simons invariant is an
integer multiple of `π²`. -/
theorem IsChernSimons.amphichiral [Countable Γ] (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1)
    (hvol : quotientVolume Γ ≠ ⊤) {g : SL2C} (hg : conjGroup g (Γ.map bar.toMonoidHom) = Γ) {x : ℝ} (h : IsChernSimons Γ x) :
    ∃ n : ℤ, 2 * x = n * Real.pi ^ 2 := by
  obtain ⟨n, hn⟩ := h.exists_add_eq hfree hvol hg h
  exact ⟨n, by rw [← hn]; ring⟩

end QOU.HyperbolicVolume.Neumann
