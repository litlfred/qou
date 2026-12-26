import QOU.Transcendental.MathlibExt.RealPointsTrace.PlaceTraceStandardFormMem

/-!
# Traces on products of matrix algebras

Let `𝕜 i` be the real or the complex numbers for each `i` in a finite set. The traces of the components
give a linear map from the product of the algebras of operators on `𝕜ᵢⁿ` to `∏ 𝕜 i`.

* `GeneralLinear.matrixAt`: the matrix of a component.
* `GeneralLinear.blockHom`: the block sum.
* `GeneralLinear.placeTrace`: the traces of the components, additive for block sums
  (`GeneralLinear.placeTrace_blockHom`).
* `GeneralLinear.signedPart`: the vectors `z` with `star z = (-1)^m z`.
* `GeneralLinear.placeTrace_standardForm_mem`, `GeneralLinear.exists_placeTrace_eq`: the values of the
  trace of the standard form of degree `2 m + 1` on self-adjoint elements are in this space, and every
  vector of this space is a value up to a factor that is not zero, for matrices of size `2 ^ n`,
  `n ≥ 2 m`.

Archimedean step: T3 `GeneralLinear.exists_placeTrace_eq`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Values

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ : Type} [Fintype κ] [DecidableEq κ]

/-- **Every vector `z` with `star z = (-1)^m z`** is a value of the trace form of degree `2 m + 1`, up
to a factor that is not zero, for matrices of size `2 ^ n`, `n ≥ 2 m`. -/
theorem exists_placeTrace_eq {m n : ℕ} (hn : 2 * m ≤ n) {z : ∀ i, 𝕜 i} (hz : z ∈ signedPart 𝕜 m) :
    ∃ c : ℝ, c ≠ 0 ∧ ∃ v : Fin (2 * m + 1) → Herm (RealPoints 𝕜 (Fin (2 ^ n))),
      placeTrace (standardForm ℝ (RealPoints 𝕜 (Fin (2 ^ n))) (2 * m + 1)
        fun j => (v j : RealPoints 𝕜 (Fin (2 ^ n)))) = c • z := by
  have h (i : ι) : ∃ w : Fin (2 * m + 1) → Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) (𝕜 i),
      (∀ j, star (w j) = w j) ∧ standardForm (𝕜 i) _ (2 * m + 1) w =
        ((2 * m + 1).factorial : ℕ) • (-1 : ℤˣ) ^ m • z i • 1 := by
    obtain ⟨u, hu⟩ := exists_isSpinFamily (𝕜 i) n
    exact (hu.comp (Fin.castLE_injective hn)).standardForm_cons (𝕜 i) (ω := z i) (congrFun hz i)
  choose w hw hw' using h
  refine ⟨(2 * m + 1).factorial * ((-1) ^ m * 2 ^ n), ?_, fun j =>
    ⟨ofMatrices fun i => w i j, realPoints_ext fun i => ?_⟩, funext fun i => ?_⟩
  · exact mul_ne_zero (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))
      (mul_ne_zero (pow_ne_zero _ (by norm_num)) (by positivity))
  · rw [map_star, matrixAt_ofMatrices, hw]
  · rw [placeTrace_standardForm]
    simp only [matrixAt_ofMatrices]
    rw [standardForm_eq ℝ (k' := 𝕜 i), hw', Pi.smul_apply]
    have h₁ (x : 𝕜 i) : (x • (1 : Matrix (Fin (2 ^ n)) (Fin (2 ^ n)) (𝕜 i))).trace = 2 ^ n * x := by
      rw [Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul, mul_comm]
      push_cast
      rfl
    rw [Matrix.trace_smul, Units.smul_def, Matrix.trace_smul, h₁, RCLike.real_smul_eq_coe_mul]
    rw [nsmul_eq_mul, zsmul_eq_mul]
    push_cast
    ring

end Values

end MathlibExt.GeneralLinear
