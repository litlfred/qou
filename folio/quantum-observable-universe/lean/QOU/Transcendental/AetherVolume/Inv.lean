import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.BlochWignerLobOfReal
import QOU.Transcendental.MassTheory.BlochWignerSymmetry

/-!
# The exchange of the two roots changes the sign of the volume

The aether ring adds a root `x` of `x² - d x + 1` to the vacuum ring with loop value `d`; the other root is `x⁻¹`. Read `x` as the shape of an ideal
tetrahedron (a reading, not a derivation).

* `volume_inv`: the volume at `x⁻¹` is minus the volume at `x`.

Archimedean step: T3 `volume_inv`
-/

set_option autoImplicit false

namespace QOU.AetherVolume

open QOU.Knot.FlatTet BlochWignerLobachevsky

/-- **The exchange of the two roots changes the sign of the volume.** -/
theorem volume_inv {x : ℂ} : BlochWigner_lob x⁻¹ = -BlochWigner_lob x := by
  by_cases h : x.im = 0
  · obtain ⟨r, rfl⟩ : ∃ r : ℝ, x = r := ⟨x.re, Complex.ext rfl (by simpa using h)⟩
    rw [← Complex.ofReal_inv, BlochWigner_lob_ofReal, BlochWigner_lob_ofReal, neg_zero]
  · rw [← one_div, QOU.Archimedean.BlochWigner_lob_inv h]

end QOU.AetherVolume
