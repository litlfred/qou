import Mathlib.Algebra.Group.Pi.Units
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.Normed.Operator.Banach
import QOU.Transcendental.MathlibExt.HermitianSquares

/-!
# The cone of positive definite operators, step 1 of 3: `exists_unit_of_pos`

The overview is in `QOU.Transcendental.MathlibExt.PositiveDefiniteCone`.

Archimedean step: T3 `HermitianSquares.exists_unit_of_pos`
-/

namespace MathlibExt.HermitianSquares

open Set
open scoped InnerProductSpace

section End

variable {𝕜 : Type*} {V : Type} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [FiniteDimensional 𝕜 V] [CompleteSpace V]

/-- A positive definite self-adjoint operator is of the form `g g*` with `g` invertible. -/
theorem exists_unit_of_pos {T : V →L[𝕜] V} (hT : IsSelfAdjoint T)
    (hpos : ∀ v, v ≠ 0 → 0 < RCLike.re ⟪T v, v⟫_𝕜) :
    ∃ g : (V →L[𝕜] V)ˣ, T = g * star (g : V →L[𝕜] V) := by
  have hs : (T : V →ₗ[𝕜] V).IsSymmetric := ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.1 hT
  let b := hs.eigenvectorBasis rfl
  let c := hs.eigenvalues rfl
  have hb (i) : T (b i) = (c i : 𝕜) • b i := hs.apply_eigenvectorBasis rfl i
  have hc (i) : 0 ≤ c i := by
    have h := hpos (b i) (b.orthonormal.ne_zero i)
    rw [hb, inner_smul_left, RCLike.conj_ofReal, RCLike.re_ofReal_mul, inner_self_eq_norm_sq,
      b.orthonormal.1 i, one_pow, mul_one] at h
    exact h.le
  let g : V →L[𝕜] V := ∑ i, ((√(c i) : ℝ) : 𝕜) • (innerSL 𝕜 (b i)).smulRight (b i)
  have hg (v : V) : g v = ∑ i, ((√(c i) : ℝ) : 𝕜) • ⟪b i, v⟫_𝕜 • b i := by
    simp [g, ContinuousLinearMap.sum_apply]
  have hgs : star g = g := by
    refine ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.2 fun v w => ?_
    change ⟪g v, w⟫_𝕜 = ⟪v, g w⟫_𝕜
    rw [hg, hg, sum_inner, inner_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [inner_smul_left, inner_smul_left, inner_smul_right, inner_smul_right, RCLike.conj_ofReal,
      inner_conj_symm]
    ring
  have hgb (j) : g (b j) = ((√(c j) : ℝ) : 𝕜) • b j := by
    rw [hg, Finset.sum_eq_single j]
    · rw [b.inner_eq_one, one_smul]
    · intro i _ hij
      rw [b.inner_eq_zero hij, zero_smul, smul_zero]
    · exact fun h => (h (Finset.mem_univ j)).elim
  have hgg : g * g = T := by
    refine ContinuousLinearMap.coe_injective (b.toBasis.ext fun j => ?_)
    change g (g (b.toBasis j)) = T (b.toBasis j)
    rw [b.coe_toBasis, hgb, map_smul, hgb, hb, smul_smul, ← RCLike.ofReal_mul,
      Real.mul_self_sqrt (hc j)]
  have hinj : Function.Injective g := by
    refine (injective_iff_map_eq_zero g).2 fun v hv => ?_
    by_contra h
    have h₁ := hpos v h
    rw [← hgg, ContinuousLinearMap.mul_apply, hv, map_zero, inner_zero_left, map_zero] at h₁
    exact lt_irrefl _ h₁
  have hu : IsUnit g := ContinuousLinearMap.isUnit_iff_bijective.2
    ⟨hinj, (LinearMap.injective_iff_surjective (f := (g : V →ₗ[𝕜] V))).1 hinj⟩
  obtain ⟨u, hu⟩ := hu
  exact ⟨u, by rw [hu, hgs, hgg]⟩

end End

end MathlibExt.HermitianSquares
