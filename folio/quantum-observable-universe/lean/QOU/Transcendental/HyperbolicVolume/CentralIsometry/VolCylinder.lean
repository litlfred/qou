import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab

/-!
# Groups with a common commuting isometry: `vol_cylinder`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `vol_cylinder`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- A vertical cylinder over a set of positive area has infinite volume. -/
theorem vol_cylinder {A : Set ℂ} (hA : MeasurableSet A) (hA' : MeasureTheory.volume A ≠ 0) :
    H3.vol {p : H3 | p.z ∈ A} = ⊤ := by
  refine ENNReal.eq_top_of_forall_nnreal_le fun r => ?_
  obtain ⟨n, hn⟩ : ∃ n : ℕ, (r : ENNReal) ≤ n * volume A := by
    rcases eq_or_ne (volume A) ⊤ with h | h
    · exact ⟨1, by rw [h, Nat.cast_one, one_mul]; exact le_top⟩
    · obtain ⟨n, hn⟩ := ENNReal.exists_nat_mul_gt hA' ENNReal.coe_ne_top (b := r)
      exact ⟨n, hn.le⟩
  refine hn.trans ?_
  set x : ℝ := ((n : ℝ) + 1)⁻¹ with hx
  have hx0 : 0 < x := by positivity
  have hx1 : x ≤ 1 := inv_le_one_of_one_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n])
  have h1 : H3.coords '' {p : H3 | p.z ∈ A} = A ×ˢ Ioi 0 := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩; exact ⟨hp, p.pos⟩
    · rintro ⟨h2, h3⟩; exact ⟨⟨y.1, y.2, h3⟩, h2, rfl⟩
  have hm : MeasurableSet (A ×ˢ Ioc 0 x) := hA.prod measurableSet_Ioc
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply, h1, H3.coordVol,
    withDensity_apply _ (hA.prod measurableSet_Ioi)]
  calc (n : ENNReal) * volume A ≤ ENNReal.ofReal ((x ^ 3)⁻¹) * (volume.prod volume) (A ×ˢ Ioc 0 x) := by
        rw [Measure.prod_prod, Real.volume_Ioc, sub_zero, mul_left_comm, mul_comm (volume A),
          ← ENNReal.ofReal_mul (by positivity)]
        refine mul_le_mul_right' ?_ _
        rw [← ENNReal.ofReal_natCast]
        refine ENNReal.ofReal_le_ofReal ?_
        have h4 : (x ^ 3)⁻¹ * x = ((n : ℝ) + 1) ^ 2 := by rw [hx]; field_simp
        rw [h4]; nlinarith [Nat.cast_nonneg (α := ℝ) n]
    _ = ∫⁻ _ in A ×ˢ Ioc 0 x, ENNReal.ofReal ((x ^ 3)⁻¹) ∂(volume.prod volume) := (setLIntegral_const _ _).symm
    _ ≤ ∫⁻ y in A ×ˢ Ioc 0 x, ENNReal.ofReal ((y.2 ^ 3)⁻¹) ∂(volume.prod volume) :=
        setLIntegral_mono' hm fun y hy => ENNReal.ofReal_le_ofReal (by
          have h3 : 0 < y.2 := hy.2.1
          exact inv_anti₀ (by positivity) (pow_le_pow_left₀ h3.le hy.2.2 3))
    _ ≤ _ := lintegral_mono_set (prod_mono_right Ioc_subset_Ioi_self)

end QOU.HyperbolicVolume
