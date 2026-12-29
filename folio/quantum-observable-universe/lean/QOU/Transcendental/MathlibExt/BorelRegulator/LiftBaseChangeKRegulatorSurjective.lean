import QOU.Transcendental.MathlibExt.BorelRegulator.RegulatorMem

/-!
# The regulator on the rational K-groups, step 3 of 4: `liftBaseChange_kRegulator_surjective`

The overview is in `QOU.Transcendental.MathlibExt.BorelRegulator`.

Archimedean step: T3 `BorelRegulator.liftBaseChange_kRegulator_surjective`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module TensorProduct

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i) (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)
  [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

noncomputable instance (m : ℕ) : Module ℚ (signedPart 𝕜 m) := inferInstance

instance (m : ℕ) : IsScalarTower ℚ ℝ (signedPart 𝕜 m) := inferInstance

/-- The regulator on the rational K-group `K_{2 m + 1}(R)`. -/
noncomputable def kRegulator (m : ℕ) : RationalK R (2 * m + 1) →ₗ[ℚ] signedPart 𝕜 m where
  toFun x := ⟨regulator φ hφ hs hR (2 * m + 1) x.1, regulator_mem φ hφ hs hR m x.1⟩
  map_add' x y := Subtype.ext (map_add (regulator φ hφ hs hR (2 * m + 1)) x.1 y.1)
  map_smul' c x := Subtype.ext (map_smul (regulator φ hφ hs hR (2 * m + 1)) c x.1)

variable {φ hφ}

/-- **The image of the regulator spans the real vector space of the vectors with
`star z = (-1)^m z`.** -/
theorem liftBaseChange_kRegulator_surjective {m : ℕ} (hm : m ≠ 0)
    (hb : BasicInjective φ hφ (2 * m)) :
    Function.Surjective ((kRegulator φ hφ hs hR m).liftBaseChange ℝ) := by
  refine LinearMap.range_eq_top.1 (by_contra fun h => ?_)
  obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 h)
  obtain ⟨l, hl⟩ := f.exists_extend
  refine hf (LinearMap.ext fun z => ?_)
  refine (LinearMap.congr_fun hl z).symm.trans
    (eq_zero_of_stableForm hs hR hm hb (l := l) (fun x => ?_) z.2)
  refine (apply_regulator φ hφ hs hR _ l x.1).symm.trans ?_
  have h₁ : f (kRegulator φ hφ hs hR m x) = 0 := by
    refine LinearMap.mem_ker.1 (hle ⟨(1 : ℝ) ⊗ₜ[ℚ] x, ?_⟩)
    rw [LinearMap.liftBaseChange_tmul, one_smul]
  exact (LinearMap.congr_fun hl (kRegulator φ hφ hs hR m x)).trans h₁

end MathlibExt.BorelRegulator
