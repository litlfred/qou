import QOU.Transcendental.SolovayKitaev.SkewSpan
import QOU.Transcendental.SolovayKitaev.RotationTangent

/-!
# A rotation with cosine -3/4 puts its plane in the tangent space

If a closed subgroup contains the rotation by an angle with cosine `-3/4` in the plane of
orthogonal vectors `a` and `b`, with `a` of norm one and `b` of square norm seven, and this rotation
has infinite order, then `a ∧ b` is a tangent direction. This is the shape of Aharonov's rotation.

Archimedean step: T3 `wedgeOp_mem_tangentSpace`
-/

namespace QOU.InformationTheory

/-- The plane of a rotation of infinite order in a closed subgroup is a tangent direction of the
subgroup. The rotation is given by its action `hform` on every vector. -/
theorem wedgeOp_mem_tangentSpace {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] [Nontrivial E] {K : Subgroup (unitary (E →L[ℝ] E))}
    (hK : IsClosed (K : Set (unitary (E →L[ℝ] E)))) {a b : E} (haa : inner ℝ a a = (1 : ℝ))
    (hbb : inner ℝ b b = (7 : ℝ)) (hab : inner ℝ a b = (0 : ℝ)) {g : unitary (E →L[ℝ] E)}
    (hg : g ∈ K) (hform : ∀ v, (4 : ℝ) • (g : E →L[ℝ] E) v = (4 : ℝ) • v +
      (inner ℝ b v • a - inner ℝ a v • b) + (-(7 * inner ℝ a v) • a - (inner ℝ b v : ℝ) • b))
    (hinf : ∀ n : ℕ, 0 < n → g ^ n ≠ 1) : wedgeOp a b ∈ tangentSpace K := by
  have wedgeOp_apply : ∀ v : E, wedgeOp a b v = inner ℝ b v • a - inner ℝ a v • b := fun _ => rfl
  have hba : inner ℝ b a = (0 : ℝ) := by rw [real_inner_comm]; exact hab
  have hstar : star (wedgeOp a b) = -wedgeOp a b := by
    refine ((ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_).symm
    rw [ContinuousLinearMap.neg_apply, wedgeOp_apply, wedgeOp_apply]
    simp only [inner_neg_left, inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_smul_right]
    rw [real_inner_comm v a, real_inner_comm v b]
    ring
  have hsq : ∀ v, wedgeOp a b (wedgeOp a b v) =
      -(7 * inner ℝ a v) • a - (inner ℝ b v : ℝ) • b := by
    intro v
    simp only [wedgeOp_apply, inner_sub_right, inner_smul_right, haa, hbb, hab, hba]
    module
  have h7 : (√7 : ℝ) ^ 2 = 7 := Real.sq_sqrt (by norm_num)
  have h70 : (√7 : ℝ) ≠ 0 := by positivity
  have h17 : (1 / √7 : ℝ) * (1 / √7) = 1 / 7 := by 
    rw [div_mul_div_comm, Real.mul_self_sqrt (by norm_num)]; norm_num
  have hθ1 : Real.cos (Real.arccos (-3 / 4)) = -3 / 4 :=
    Real.cos_arccos (by norm_num) (by norm_num)
  have hθ2 : Real.sin (Real.arccos (-3 / 4)) = √7 / 4 := by
    rw [Real.sin_arccos, show (1 : ℝ) - (-3 / 4) ^ 2 = (√7 / 4) ^ 2 by
      rw [div_pow (√7), h7]; norm_num]
    exact Real.sqrt_sq (by positivity)
  have hcube : ∀ v, wedgeOp a b (wedgeOp a b (wedgeOp a b v)) = -(7 : ℝ) • wedgeOp a b v := by
    intro v
    rw [hsq]
    simp only [wedgeOp_apply, inner_sub_right, inner_smul_right, haa, hbb, hab, hba]
    module
  have hJ : (1 / √7 : ℝ) • wedgeOp a b ∈ tangentSpace K := by
    refine mem_tangentSpace_of_rotation (θ := Real.arccos (-3 / 4)) hK ?_ ?_ hg ?_ hinf
    · rw [star_smul, hstar, star_trivial, smul_neg]
    · ext1 v
      change (1 / √7 : ℝ) • wedgeOp a b ((1 / √7 : ℝ) • wedgeOp a b ((1 / √7 : ℝ) • wedgeOp a b v)) =
        -((1 / √7 : ℝ) • wedgeOp a b v)
      simp only [map_smul, hcube]
      rw [smul_smul (1 / √7 : ℝ) (1 / √7), h17]
      module
    · ext1 v
      rw [hθ1, hθ2]
      change _ = v + (√7 / 4) • (1 / √7 : ℝ) • wedgeOp a b v +
        (1 - (-3 / 4 : ℝ)) • (1 / √7 : ℝ) • wedgeOp a b ((1 / √7 : ℝ) • wedgeOp a b v)
      rw [map_smul, smul_smul (1 / √7 : ℝ) (1 / √7), h17, smul_smul (√7 / 4),
        show (√7 / 4 * (1 / √7) : ℝ) = 1 / 4 by field_simp]
      calc (g : E →L[ℝ] E) v = (1 / 4 : ℝ) • (4 : ℝ) • (g : E →L[ℝ] E) v := by module
        _ = _ := by rw [hform, hsq, wedgeOp_apply]; module
  have : wedgeOp a b = (√7 : ℝ) • (1 / √7 : ℝ) • wedgeOp a b := by
    rw [smul_smul, mul_one_div_cancel h70, one_smul]
  rw [this]
  exact Submodule.smul_mem _ _ hJ


end QOU.InformationTheory
