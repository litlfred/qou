import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBound
import QOU.Transcendental.MathlibExt.QBorelLevel.RamisSauloy
import MathlibExt.QDiffGauge

/-!
# The summation of a q-difference module in the direction `c`

The q-difference module has the slopes `μ 1 < … < μ k` and the block matrix `A_U` with the diagonal
blocks `z^{μ i} Aᵢ`, the blocks `U i l` for `i < l`, and zeros below the diagonal. Its graded module
`A₀` has the same diagonal blocks and zeros elsewhere. A block matrix is given by its blocks
`F i j : V j → V i`.
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset MathlibExt.QBorelLevel

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]

/-- `F` is a summation in the direction `c` of the formal isomorphism from the graded module `A₀` to
`A_U`: it is unipotent and upper triangular, the block `F i j` is meromorphic on `ℂ \ {0}` with
poles only on `[-c; q]`, of order at most `μ j - μ i`, and `F(q z) A₀(z) = A_U(z) F(z)`. -/
structure IsSummation (q c : ℂ) (μ : Fin k → ℤ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (U : ∀ i l, ℂ → V l →L[ℂ] V i) (F : ∀ i j, ℂ → V j →L[ℂ] V i) : Prop where
  diag : ∀ i z, F i i z = ContinuousLinearMap.id ℂ (V i)
  lower : ∀ i j, j < i → ∀ z, F i j z = 0
  pole : ∀ i j, i < j → PoleBound q c (μ j - μ i) (F i j)
  gauge : ∀ z : ℂ, z ≠ 0 → OffSpiral q c z → ∀ i j,
    (F i j (q * z)).comp (z ^ μ j • (A j : V j →L[ℂ] V j)) =
      (z ^ μ i • (A i : V i →L[ℂ] V i)).comp (F i j z) + ∑ l ∈ Ioi i, (U i l z).comp (F l j z)

/-- The operator `c^{μ i} Aᵢ`. -/
noncomputable def scaled {c : ℂ} (hc : c ≠ 0) (μ : Fin k → ℤ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (i : Fin k) : (V i →L[ℂ] V i)ˣ where
  val := c ^ μ i • (A i : V i →L[ℂ] V i)
  inv := c ^ (-μ i) • ((A i)⁻¹ : (V i →L[ℂ] V i)ˣ)
  val_inv := by
    rw [smul_mul_smul_comm, ← zpow_add₀ hc, add_neg_cancel, zpow_zero, one_smul, Units.mul_inv]
  inv_val := by
    rw [smul_mul_smul_comm, ← zpow_add₀ hc, neg_add_cancel, zpow_zero, one_smul, Units.inv_mul]

/-- The bounded operator `Aᵢ⁻¹`. -/
noncomputable def invL (A : ∀ i, (V i →L[ℂ] V i)ˣ) (i : Fin k) : V i →L[ℂ] V i :=
  ((A i)⁻¹ : (V i →L[ℂ] V i)ˣ)

/-- The lower-order terms in the equation for the rescaled blocks. -/
noncomputable def coupling (c : ℂ) (Θ : ℂ → ℂ) (μ : Fin k → ℤ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (U : ∀ i l, ℂ → V l →L[ℂ] V i) (j i l : Fin k) (z : ℂ) (X : V j →L[ℂ] V l) : V j →L[ℂ] V i :=
  (z ^ (-μ i) * c ^ (μ i - μ j) * Θ z ^ (μ l - μ i)) •
    ((U i l z).comp X).comp (invL A j)

/-- The rescaled blocks satisfy a triangular system without `z` in the first term. -/
theorem gauge_iff {c : ℂ} (hc : c ≠ 0) (μ : Fin k → ℤ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (U : ∀ i l, ℂ → V l →L[ℂ] V i) (Θ : ℂ → ℂ) (i j : Fin k) {z : ℂ} (hz : z ≠ 0) (hΘ : Θ z ≠ 0)
    (F' : V j →L[ℂ] V i) (F : ∀ l, V j →L[ℂ] V l) :
    (z / c * Θ z) ^ (μ j - μ i) • F' =
        (conjOp (scaled hc μ A i) (scaled hc μ A j) : _ →L[ℂ] _) (Θ z ^ (μ j - μ i) • F i) +
          ∑ l ∈ Ioi i, coupling c Θ μ A U j i l z (Θ z ^ (μ j - μ l) • F l) ↔
      F'.comp (z ^ μ j • (A j : V j →L[ℂ] V j)) =
        (z ^ μ i • (A i : V i →L[ℂ] V i)).comp (F i) +
          ∑ l ∈ Ioi i, (U i l z).comp (F l) := by
  let ρ : (V j →L[ℂ] V i) ≃ₗ[ℂ] (V j →L[ℂ] V i) :=
    { toFun := fun X => X.comp (A j : V j →L[ℂ] V j)
      invFun := fun X => X.comp (invL A j)
      map_add' := fun X Y => ContinuousLinearMap.add_comp X Y _
      map_smul' := fun a X => ContinuousLinearMap.smul_comp a X _
      left_inv := fun X => (X.comp_assoc _ _).trans
        ((congrArg X.comp (A j).mul_inv).trans X.comp_id)
      right_inv := fun X => (X.comp_assoc _ _).trans
        ((congrArg X.comp (A j).inv_mul).trans X.comp_id) }
  let α : ∀ (l : Fin k), (V l →L[ℂ] V i) → (V j →L[ℂ] V l) →ₗ[ℂ] (V j →L[ℂ] V i) := fun l T =>
    { toFun := fun X => T.comp X
      map_add' := fun X Y => T.comp_add X Y
      map_smul' := fun a X => T.comp_smul a X }
  have h := MathlibExt.QDiffGauge.rescaled_iff ρ (α i (A i)) (fun l => α l (U i l z))
    (Units.mk0 z hz) (Units.mk0 c hc) (Units.mk0 (Θ z) hΘ) (μ j) (μ i) μ (Ioi i) (F i) F' F
  simp only [Units.smul_def, Units.val_mul, Units.val_zpow_eq_zpow_val, Units.val_div_eq_div_val,
    Units.val_mk0] at h
  have h1 : ∀ X : V j →L[ℂ] V i, (conjOp (scaled hc μ A i) (scaled hc μ A j) : _ →L[ℂ] _) X =
      c ^ (μ i - μ j) • ((A i : V i →L[ℂ] V i).comp X).comp (invL A j) := fun X => by
    ext v
    change c ^ μ i • (A i : V i →L[ℂ] V i) (X (c ^ (-μ j) • invL A j v)) =
      c ^ (μ i - μ j) • (A i : V i →L[ℂ] V i) (X (invL A j v))
    rw [map_smul, map_smul, smul_smul, ← zpow_add₀ hc, sub_eq_add_neg]
  have h2 : F'.comp (z ^ μ j • (A j : V j →L[ℂ] V j)) =
      z ^ μ j • F'.comp (A j : V j →L[ℂ] V j) := F'.comp_smul _ _
  have h3 : (z ^ μ i • (A i : V i →L[ℂ] V i)).comp (F i) =
      z ^ μ i • (A i : V i →L[ℂ] V i).comp (F i) := ContinuousLinearMap.smul_comp _ _ _
  rw [h1, h2, h3]
  exact h

end MathlibExt.QDiffSummation
