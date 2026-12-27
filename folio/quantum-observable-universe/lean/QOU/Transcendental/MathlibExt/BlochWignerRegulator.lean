import QOU.Transcendental.MathlibExt.BlochWignerRegulator.EqZeroOfSumEqZero

/-!
# The values of the Bloch–Wigner function at the complex places

For a number field `K` the Bloch–Wigner function at the complex places gives a map from the indecomposable
`K₃` to a real vector space with one coordinate for each complex place. Its values span this space. The proof
uses the theorem of Borel that the standard classes are independent on the groups `GL_N(𝓞_K)`.

Archimedean step: T3 `IsNumberOrder.blochWignerRegulator_surjective`
-/

set_option autoImplicit false

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (K : Type) [Field K] [NumberField K]

/-- **The Bloch–Wigner regulator** `K_3^ind(K)_ℚ → ℝ^{r₂}`: the values of the function `D` at the complex places. -/
noncomputable def blochWignerRegulator [ManyUnits K] [DecidableEq K] :
    RationalKInd K 3 →ₗ[ℚ] ({w : InfinitePlace K // w.IsComplex} → ℝ) :=
  LinearMap.pi fun w => dilogRat (complexEmbedding K w) ∘ₗ SuslinTheorem.indBloch K

/-- **The values of the Bloch–Wigner function span** the real vector space with one coordinate for each complex place. -/
theorem blochWignerRegulator_surjective [ManyUnits K] [DecidableEq K] :
    Function.Surjective ((blochWignerRegulator K).liftBaseChange ℝ) := by
  let _ := Fintype.ofFinite {w : InfinitePlace K // w.IsComplex}
  refine LinearMap.range_eq_top.1 (by_contra fun h => ?_)
  obtain ⟨f, hf, hle⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 h)
  obtain ⟨_, -⟩ := MathlibExt.AmalgamFirstLetter.exists_decidableEq {w : InfinitePlace K // w.IsComplex}
  have e (v : {w : InfinitePlace K // w.IsComplex} → ℝ) : f v = ∑ w, f (Pi.single w 1) * v w := by
    conv_lhs => rw [pi_eq_sum_univ' v, map_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [map_smul, smul_eq_mul, mul_comm]
  have h₀ := eq_zero_of_sum_eq_zero K (r := fun w => f (Pi.single w 1)) fun y => by
    refine (e (blochWignerRegulator K y)).symm.trans (LinearMap.mem_ker.1 (hle ⟨(1 : ℝ) ⊗ₜ[ℚ] y, ?_⟩))
    rw [LinearMap.liftBaseChange_tmul, one_smul]
  refine hf (LinearMap.ext fun v => (e v).trans (Finset.sum_eq_zero fun w _ => ?_))
  rw [congrFun h₀ w, Pi.zero_apply, zero_mul]

end IsNumberOrder
