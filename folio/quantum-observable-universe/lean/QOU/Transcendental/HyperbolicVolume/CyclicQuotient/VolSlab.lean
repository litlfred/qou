import QOU.Transcendental.MathlibExt.FundamentalSet.VolumeStrip
import QOU.Transcendental.HyperbolicVolume.Generators.VolImageSmulH

/-!
# Quotients of H³ by one Möbius map: `vol_slab`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `vol_slab`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A product of a set of infinite area and an interval of heights has infinite volume. -/
theorem vol_slab {A : Set ℂ} (hA : MeasurableSet A) (hA' : volume A = ⊤) {a b : ℝ} (ha : 0 < a) (hab : a < b) :
    H3.vol {p : H3 | p.z ∈ A ∧ p.t ∈ Ico a b} = ⊤ := by
  have hb : 0 < b := ha.trans hab
  have h1 : H3.coords '' {p : H3 | p.z ∈ A ∧ p.t ∈ Ico a b} = A ×ˢ Ico a b := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩; exact hp
    · rintro ⟨h2, h3⟩; exact ⟨⟨x.1, x.2, ha.trans_le h3.1⟩, ⟨h2, h3⟩, rfl⟩
  have hm : MeasurableSet (A ×ˢ Ico a b) := hA.prod measurableSet_Ico
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    h1, H3.coordVol, withDensity_apply _ hm, ← top_le_iff]
  calc (⊤ : ENNReal) = ENNReal.ofReal ((b ^ 3)⁻¹) * (volume.prod volume) (A ×ˢ Ico a b) := by
        rw [Measure.prod_prod, hA', Real.volume_Ico, ENNReal.top_mul, ENNReal.mul_top]
        · exact (ENNReal.ofReal_pos.2 (by positivity)).ne'
        · exact (ENNReal.ofReal_pos.2 (sub_pos.2 hab)).ne'
    _ = ∫⁻ _ in A ×ˢ Ico a b, ENNReal.ofReal ((b ^ 3)⁻¹) ∂(volume.prod volume) := (setLIntegral_const _ _).symm
    _ ≤ _ := setLIntegral_mono' hm fun x hx => ENNReal.ofReal_le_ofReal (by
        have h3 : 0 < x.2 := ha.trans_le hx.2.1
        exact inv_anti₀ (by positivity) (pow_le_pow_left₀ h3.le hx.2.2.le 3))

end QOU.HyperbolicVolume
