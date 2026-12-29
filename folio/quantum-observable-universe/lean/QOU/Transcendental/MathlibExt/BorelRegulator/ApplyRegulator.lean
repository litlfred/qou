import MathlibExt.BorelRank
import MathlibExt.PlaceField
import QOU.Transcendental.MathlibExt.StableTraceForm

/-!
# The regulator on the rational K-groups, step 1 of 4: `apply_regulator`

The overview is in `QOU.Transcendental.MathlibExt.BorelRegulator`.

Archimedean step: T3 `BorelRegulator.apply_regulator`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module TensorProduct

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i) (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)
  [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

/-- **The Borel regulator** on the rational homology of `GL(R)`: the vector whose value under a
linear form `l` is the value of the class of the trace form of `l`. -/
noncomputable def regulator (p : ℕ) :
    groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p →ₗ[ℚ] ∀ i, 𝕜 i :=
  (evalEquiv ℝ (∀ i, 𝕜 i)).symm.toLinearMap.restrictScalars ℚ ∘ₗ
    { toFun := fun x =>
        { toFun := fun l => stableForm φ hφ hs hR p l x
          map_add' := fun l l' => LinearMap.congr_fun (map_add (stableForm φ hφ hs hR p) l l') x
          map_smul' := fun c l => LinearMap.congr_fun (map_smul (stableForm φ hφ hs hR p) c l) x }
      map_add' := fun x y => LinearMap.ext fun l => map_add (stableForm φ hφ hs hR p l) x y
      map_smul' := fun c x => LinearMap.ext fun l => map_smul (stableForm φ hφ hs hR p l) c x }

theorem apply_regulator (p : ℕ) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (stableGL R) ℚ) p) :
    l (regulator φ hφ hs hR p x) = stableForm φ hφ hs hR p l x :=
  apply_evalEquiv_symm_apply _ _ _ _

end MathlibExt.BorelRegulator
