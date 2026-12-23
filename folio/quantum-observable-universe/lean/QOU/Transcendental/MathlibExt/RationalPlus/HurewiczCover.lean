import MathlibExt.HurewiczBaseChange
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

/-- **The rational Hurewicz theorem for the covering of `BGL(R)⁺`**, over every commutative
`ℚ`-algebra `k`. -/
theorem hurewicz_cover (k : Type u) [CommRing k] [Algebra ℚ k] (e : bglCover R) (n : ℕ) :
    Function.Injective (hurewiczTensor k (singVertex e) n) ∧
      LinearMap.range (hurewiczTensor k (singVertex e) n) = primH k (singVertex e) (n + 2) := by
  refine hurewiczTensor_of_rat k ?_
  let l := ULift.{u} ℚ
  have hl : Function.Surjective (algebraMap ℚ l) := fun q => ⟨q.down, rfl⟩
  haveI : IsSemisimpleRing l := (ULift.ringEquiv (R := ℚ)).symm.isSemisimpleRing
  let φ := (HTcoalgEquiv (toCover R) (Hmap_toCover_bijective R l)).symm
  have hφ : ∀ n z, φ (ι l _ n z) ∈ ((elementaryBlocks R).product l).grading n := fun n z => by
    obtain ⟨w, rfl⟩ := (Hmap_toCover_bijective R l n).2 z
    exact ⟨w, (HTcoalgEquiv_symm_ι _ _ n w).symm⟩
  exact ⟨RationalHurewicz.hurewiczTensor_injective ((elementaryBlocks R).product l)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hl φ hφ n,
    RationalHurewicz.range_hurewiczTensor ((elementaryBlocks R).product l)
      (isConnectedAt_singVertex e) (subsingleton_kanPi_zero e) hl φ hφ n⟩

end KTheory
