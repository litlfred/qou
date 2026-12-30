import QOU.Core.QuantumTorusWeights
import QOU.QuantumGroup.PodlesChartRotation

/-!
# The weights of the rows of `O_q(SL₂)` in a grading

For every `ℤ`-grading of `O_q(SL₂)`, or of an algebra `B` to which it maps, in which the scalar `q` has
weight `0` and the rows `(α, β)` and `(γ, δ)` are homogeneous of weights `m` and `n`, `n = −m`; and
where `α` becomes a unit, the chart coordinate `γ α⁻¹` has weight `−2 m`. Everything holds over a
commutative ring.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.ChartRowWeights

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.Core.QuantumTorusWeights

/-- **The rows have opposite weights, and `γ α⁻¹` has weight `−2 m`.** -/
theorem row_weights {R : Type*} [CommRing R] (q : Rˣ) {B σ : Type*} [Ring B] [Nontrivial B]
    [Algebra R B] [SetLike σ B] [AddSubgroupClass σ B] (𝒜 : ℤ → σ) [GradedRing 𝒜]
    (hρ : algebraMap R B q ∈ 𝒜 0) (ι : OqSU2 R q →ₐ[R] B) {m n : ℤ}
    (ha : ι (α q) ∈ 𝒜 m) (hb : ι (β q) ∈ 𝒜 m) (hc : ι (γ q) ∈ 𝒜 n) (hd : ι (δ q) ∈ 𝒜 n) :
    n = -m ∧ ∀ a : Bˣ, ι (α q) = a → ι (γ q) * ((a⁻¹ : Bˣ) : B) ∈ 𝒜 (-2 * m) := by
  have hdet : ι (α q) * ι (δ q) - algebraMap R B q * (ι (β q) * ι (γ q)) = 1 := by
    rw [← map_mul, det_left', map_add, map_one, map_smul, map_mul, Algebra.smul_def,
      add_sub_cancel_right]
  refine ⟨by have := qdet_weights 𝒜 _ hρ ha hb hc hd hdet; omega, fun a h => ?_⟩
  exact chart_coordinate_weight 𝒜 _ hρ ha hb hc hd hdet (by rw [h, a.mul_inv]) (by rw [h, a.inv_mul])

end QOU.QuantumGroup.ChartRowWeights
