import QOU.Transcendental.MathlibExt.StableStraightClass.StableStraightMul

/-!
# Straight classes on the stable general linear group, step 8 of 10: `exists_indStraight`

The overview is in `QOU.Transcendental.MathlibExt.StableStraightClass`.

Archimedean step: T3 `MathlibExt.BorelRegulator.exists_indStraight`
-/

set_option autoImplicit false

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module StableBloch CategoryTheory

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

/-- **The regulator form on the indecomposable K-group** of any commutative ring with homomorphisms to `ℝ` and `ℂ`. -/
theorem exists_indStraight {p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i)) :
    ∃ Φ : RationalKInd R p →ₗ[ℚ] ℝ, ∀ N x, Φ (levelToInd R p N x) = levelStraight φ N p l x := by
  obtain ⟨Φ, hΦ⟩ := exists_stableStraight φ hp l
  refine ⟨(decomposable R p).liftQ Φ (sup_le ?_ ?_), fun N x => (Submodule.liftQ_apply _ _ _).trans (hΦ N x)⟩
  · rintro _ ⟨z, rfl⟩
    obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq ℚ
      (S := fun N => (levelInStable R N).prod (levelInStable R N)) (fun i j =>
        let ⟨l, hi, hj⟩ := levelInStable_directed R i j
        ⟨l, Subgroup.prod_mono hi hi, Subgroup.prod_mono hj hj⟩)
      (iSup_prod_self (levelInStable_directed R) (iSup_levelInStable R)) p z
    let j : levelInStable R N →* levelGL R N := (stableGL R).subtype.subgroupComap (levelGL R N)
    refine Eq.trans (congrArg (fun z => Φ ((stableBlocks R).additivityDefect ℚ p z)) ?_) (stableStraight_mul φ hΦ (homologyMap ℚ
      ((j.prodMap j).comp ((levelInStable R N).prodEquiv (levelInStable R N)).toMonoidHom) p z))
    rw [← homologyMap_comp]
    rfl
  · rintro _ ⟨x, rfl⟩
    exact (hΦ 1 x).trans (LinearMap.congr_fun (levelStraight_one φ hp l) x)

end MathlibExt.BorelRegulator
