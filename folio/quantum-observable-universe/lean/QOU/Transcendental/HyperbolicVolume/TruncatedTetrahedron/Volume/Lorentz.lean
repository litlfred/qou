import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz.BfLiftHPos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz.ExistsIsometryOfLorentz
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz.ExistsLiftHEq

/-!
# Linear maps that preserve the Lorentz form act on `H³` and preserve volume

The other steps are in the modules of `Lorentz/`, one theorem in each.

Archimedean step: T3 vol_preimage_lorentz
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The volume of a set defined through the lift is invariant** under such maps. -/
theorem vol_preimage_lorentz {A B : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ}
    (hA : ∀ X Y, Bf (A X) (A Y) = Bf X Y) (hAB : ∀ X, A (B X) = X) {p₀ : H3}
    (h₀ : 0 < (A (liftH p₀)).2.2) {s : Set (ℝ × ℂ × ℝ)}
    (hs : ∀ X ∈ s, ∀ r : ℝ, 0 < r → r • X ∈ s) :
    H3.vol {p | A (liftH p) ∈ s} = H3.vol {p | liftH p ∈ s} := by
  obtain ⟨φ, hφ, hsurj, h⟩ := exists_isometry_of_lorentz hA hAB h₀
  rw [← vol_image_isometry hφ]
  congr 1
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    obtain ⟨r, hr, e⟩ := h p
    have := hs _ hp r⁻¹ (inv_pos.2 hr)
    rwa [e, smul_smul, inv_mul_cancel₀ hr.ne', one_smul] at this
  · intro hq
    obtain ⟨p, rfl⟩ := hsurj q
    obtain ⟨r, hr, e⟩ := h p
    exact ⟨p, by rw [Set.mem_setOf_eq, e]; exact hs _ hq r hr, rfl⟩

end QOU.HyperbolicVolume
