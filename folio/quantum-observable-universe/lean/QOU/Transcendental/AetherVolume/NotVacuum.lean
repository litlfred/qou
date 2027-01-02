import QOU.Transcendental.AetherVolume.RealShape

/-!
# The volume is not a function on the vacuum ring

* `volume_not_vacuum`: no function of the loop value `d = x + x⁻¹` gives the volume. It needs the choice of a root, that is, the aether ring.

Archimedean step: T3 `volume_not_vacuum`
-/

set_option autoImplicit false

namespace QOU.AetherVolume

open BlochWignerLobachevsky

/-- **The volume is not a function of the loop value.** -/
theorem volume_not_vacuum : ¬∃ f : ℂ → ℝ, ∀ x : ℂ, x ≠ 0 → BlochWigner_lob x = f (x + x⁻¹) := by
  rintro ⟨f, hf⟩
  have h1 := hf Complex.I Complex.I_ne_zero
  have h2 := hf Complex.I⁻¹ (inv_ne_zero Complex.I_ne_zero)
  rw [inv_inv, add_comm, ← h1, volume_inv] at h2
  have h3 := volume_eq_zero_iff_real.1 (show BlochWigner_lob Complex.I = 0 by linarith)
  simp at h3

end QOU.AetherVolume
