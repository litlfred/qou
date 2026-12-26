import QOU.Transcendental.MathlibExt.DiscreteLinearGroup.SumCoord

/-!
# Bounded sets in an arithmetic group are finite, step 4 of 6: `extend_vec`

The overview is in `QOU.Transcendental.MathlibExt.DiscreteLinearGroup`.

Archimedean step: T3 `DiscreteLinearGroup.extend_vec`
-/

namespace MathlibExt.DiscreteLinearGroup

section GeneralLinear

variable {R ι κ : Type*} [CommRing R] [Fintype κ] [DecidableEq κ] {𝕜 : ι → Type*}
  [∀ i, RCLike (𝕜 i)] (φ : ∀ i, R →+* 𝕜 i)

theorem extend_vec (i : ι) (g : (κ → R) →ₗ[R] κ → R) (v : κ → R) :
    extend φ i g (vec φ i v) = vec φ i (g v) := by
  have h₀ (v : κ → R) : vec φ i v =
      ∑ k, φ i (v k) • (EuclideanSpace.basisFun κ (𝕜 i)).toBasis k := by
    ext l
    rw [sum_coord]
    simp [vec]
  have h₁ : extend φ i g (vec φ i v) = ∑ k, φ i (v k) • vec φ i (g (Pi.single k 1)) := by
    rw [h₀, map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul]
    exact congrArg _ (Module.Basis.constr_basis _ _ _ _)
  have h₂ : g v = ∑ k, v k • g (Pi.single k 1) := by
    conv_lhs => rw [← (Pi.basisFun R κ).sum_repr v, map_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul, Pi.basisFun_apply, Pi.basisFun_repr]
  rw [h₁, h₂]
  ext l
  rw [sum_coord]
  simp only [vec, PiLp.smul_apply, Finset.sum_apply, map_sum, Pi.smul_apply, smul_eq_mul, map_mul]
  rfl

end GeneralLinear

end MathlibExt.DiscreteLinearGroup
