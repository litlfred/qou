import QOU.Transcendental.AetherVolume.Inv
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive

/-!
# A cell is flat exactly when its shape is real

* `volume_eq_zero_iff_real`: the volume vanishes exactly at the real shapes.

Archimedean step: T3 `volume_eq_zero_iff_real`
-/

set_option autoImplicit false

namespace QOU.AetherVolume

open QOU.Knot.FlatTet BlochWignerLobachevsky QOU.Archimedean.BlochWignerPositive

/-- **The volume vanishes exactly at the real shapes.** -/
theorem volume_eq_zero_iff_real {x : ℂ} : BlochWigner_lob x = 0 ↔ x.im = 0 := by
  constructor
  · refine fun h0 => by_contra fun h => (?_ : BlochWigner_lob x ≠ 0) h0
    rcases lt_or_gt_of_ne h with h | h
    · have h' : 0 < (x⁻¹).im := by
        rw [Complex.inv_im]
        exact div_pos (by linarith) (Complex.normSq_pos.2 (by rintro rfl; simp at h))
      have := blochWigner_lob_pos h'
      rw [volume_inv] at this
      linarith
    · exact (blochWigner_lob_pos h).ne'
  · intro h
    obtain ⟨r, rfl⟩ : ∃ r : ℝ, x = r := ⟨x.re, Complex.ext rfl (by simpa using h)⟩
    exact BlochWigner_lob_ofReal r

end QOU.AetherVolume
