import QOU.Transcendental.MathlibExt.RationalPlus.HmapToCoverPoint

/-!
# RationalPlus: `hurewicz_cover`

* `hurewicz_cover`: **The rational Hurewicz theorem for the covering of `BGL(R)⁺`.**

Archimedean step: T3 `hurewicz_cover`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

include hk in
/-- **The rational Hurewicz theorem for the covering of `BGL(R)⁺`.** -/
theorem hurewicz_cover (e : bglCover R) (n : ℕ) :
    Function.Injective (hurewiczTensor k (singVertex e) n) ∧
      LinearMap.range (hurewiczTensor k (singVertex e) n) = primH k (singVertex e) (n + 2) := by
  let φ := (HTcoalgEquiv (toCover R) (Hmap_toCover_bijective R k)).symm
  have hφ : ∀ n z, φ (ι k _ n z) ∈ ((elementaryBlocks R).product k).grading n := fun n z => by
    obtain ⟨w, rfl⟩ := (Hmap_toCover_bijective R k n).2 z
    exact ⟨w, (HTcoalgEquiv_symm_ι _ _ n w).symm⟩
  exact ⟨RationalHurewicz.hurewiczTensor_injective ((elementaryBlocks R).product k)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hk φ hφ n,
    RationalHurewicz.range_hurewiczTensor ((elementaryBlocks R).product k)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hk φ hφ n⟩

end KTheory
