import QOU.Transcendental.MathlibExt.StableStraightClass.LevelStraightMono

/-!
# Straight classes on the stable general linear group, step 6 of 10: `exists_stableStraight`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.exists_stableStraight`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- The classes of all levels come from one class on the stable group. -/
theorem exists_stableStraight {p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i)) :
    ∃ Φ : groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p →ₗ[ℚ] ℝ,
      ∀ N x, Φ (homologyMap ℚ (inStable R N) p x) = levelStraight φ N p l x := by
  refine exists_colimit (fun N => homologyMap ℚ (inStable R N) p) (fun N => levelStraight φ N p l) (fun y => ?_)
    (fun m x hx => ?_) fun m n h x => ⟨_, ?_, levelStraight_mono φ hp l h x⟩
  · obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq ℚ (levelInStable_directed R) (iSup_levelInStable R) p y
    refine ⟨N, homologyMap ℚ ((stableGL R).subtype.subgroupComap (levelGL R N)) p z, ?_⟩
    rw [← homologyMap_comp]
    rfl
  · let e : levelGL R m →* levelInStable R m := (inStable R m).codRestrict _ fun g => g.2
    obtain ⟨j, h, hj⟩ := exists_homologyMap_inclusion_eq_zero ℚ (levelInStable_directed R) (iSup_levelInStable R) p
      (homologyMap ℚ e p x) (by rw [← homologyMap_comp]; exact hx)
    let b : levelInStable R j →* levelGL R (m + j) :=
      (Subgroup.inclusion (levelGL_mono R (Nat.le_add_left j m))).comp ((stableGL R).subtype.subgroupComap (levelGL R j))
    have hb := congrArg (homologyMap ℚ b p) hj
    rw [map_zero, ← homologyMap_comp, ← homologyMap_comp] at hb
    rw [← levelStraight_mono φ hp l (Nat.le_add_right m j) x]
    exact (congrArg (levelStraight φ (m + j) p l) hb).trans (map_zero _)
  · rw [← homologyMap_comp]
    rfl

end MathlibExt.BorelRegulator
