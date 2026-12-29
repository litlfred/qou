import QOU.Transcendental.MathlibExt.StarDecomposition.ExistsMulLe

/-!
# Equivariant forms for the units of an algebra with involution

Let `A` be a finite-dimensional real algebra with involution and a positive trace, for example a
product of endomorphism algebras of finite-dimensional real and complex inner product spaces.  Let
`π` be a strongly continuous orthogonal representation of `Aˣ` in a real Hilbert space, and consider
the alternating forms of degree `n + 1` on the self-adjoint elements with values in the space,
equivariant under the unitary group.  Suppose that the vanishing theorem holds in this degree: the
values of a form with smooth values that is annihilated by the Casimir operator are annihilated by
`A`.  Then each form that is orthogonal to the codifferentials of the smooth forms is the sum of a
limit of differentials of smooth forms and a form whose values are fixed by the connected component
of `Aˣ`.

* `StarDecomposition.unitaryUnits`, `StarDecomposition.act`: the unitary group and its action.
* `StarDecomposition.exists_curve`: a skew-adjoint element is the derivative of a unitary curve.
* `StarDecomposition.exists_mul_le`: the trace of `x x*` bounds the square of the norm.
* `StarDecomposition.exists_add_eq`: the decomposition.

Archimedean step: T3 `StarDecomposition.exists_add_eq`
-/

namespace MathlibExt.StarDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set Function MeasureTheory Filter SmoothVectors EquivariantDecomposition CasimirDecomposition
  LieCohomology PositiveTrace
open scoped Topology InnerProductSpace ContDiff

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A]

variable {τ : A →ₗ[ℝ] ℝ}

instance [MeasurableSpace A] [BorelSpace A] {μ : Measure A} [μ.IsAddHaarMeasure] :
    IsFiniteMeasureOnCompacts (HaarUnits.haar μ) := HaarUnits.isFiniteMeasureOnCompacts_haar

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  {π : Aˣ →* (H →L[ℝ] H)} {n : ℕ} {β α : Type*} [Fintype β] [Fintype α]
  {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)} {y : α → A} {K : LieSubalgebra ℝ A}
  [MeasurableSpace A] [BorelSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

/-- **Forms that are orthogonal to the codifferentials** are, up to limits of differentials of
smoothed forms, forms whose values are fixed by the connected component of the group. -/
theorem exists_add_eq (h : IsPositiveTrace τ) (hK : ∀ x, x ∈ K ↔ star x = -x)
    (hπ : ∀ g v w, ⟪π g v, π g w⟫_ℝ = ⟪v, w⟫_ℝ) (hπc : ∀ v, Continuous fun g => π g v)
    (hC : IsCasimirFamily (traceForm τ) K (selfAdjoint.submodule ℝ A) y fun i => (b i : A))
    (hvan : ∀ θ : selfAdjoint.submodule ℝ A [⋀^Fin (n + 1)]→ₗ[ℝ] smoothVectors π,
      IsEquivariant K θ →
        (∀ v, casimir (smoothVectors π) (R := ℝ) y (fun i => (b i : A)) (θ v) = 0) →
          ∀ (x : A) v, ⁅x, θ v⁆ = 0)
    {ξ : Forms π b (n + 1) fun k => (act k : _ →ₗ[ℝ] selfAdjoint.submodule ℝ A)}
    (hξ : ∀ F ∈ coexact π b (n + 1) act, ⟪ξ, F⟫_ℝ = 0) :
    ∃ F ∈ closure (smoothedExact b n act (HaarUnits.haar μ) hπc),
      ∃ θ : Forms π b (n + 1) fun k => (act k : _ →ₗ[ℝ] selfAdjoint.submodule ℝ A),
        (∀ g ∈ connectedComponent (1 : Aˣ), ∀ x, π g (θ.1 x) = θ.1 x) ∧ F + θ = ξ := by
  have : ContinuousStar A := continuousStar
  let l : Measure Aˣ := HaarUnits.haar μ
  have hd (g : Aˣ) : |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
      |LinearMap.det (LinearMap.mulLeft ℝ (g : A))| :=
    congrArg abs (TraceDeterminant.det_mulRight (bijective h) _)
  have : l.IsMulRightInvariant := HaarUnits.isMulRightInvariant_haar hd
  have : l.IsInvInvariant := HaarUnits.haar_inv hd
  have : IsFiniteMeasureOnCompacts l := inferInstanceAs
      (IsFiniteMeasureOnCompacts (HaarUnits.haar μ))
  have : l.IsOpenPosMeasure := HaarUnits.isOpenPosMeasure_haar
  have : l.IsMulLeftInvariant := inferInstanceAs (HaarUnits.haar _).IsMulLeftInvariant
  have hP : ∀ x, x ∈ selfAdjoint.submodule ℝ A ↔ star x = x := fun x => Iff.rfl
  obtain ⟨c, hc, hc'⟩ := exists_mul_le h
  have hQ : ContDiff ℝ ∞ fun x : A => τ (x * star x) :=
    (LinearMap.toContinuousLinearMap τ).contDiff.comp (contDiff_id.mul
      (LinearMap.toContinuousLinearMap (starMap A)).contDiff)
  have hconj (k : Aˣ) (x : A) : τ (k * x * ↑k⁻¹) = τ x := by
    rw [h.mul_comm, ← mul_assoc, k.inv_mul, one_mul]
  obtain ⟨w, hw⟩ := exists_approximate_identity (l := l) (U := unitaryUnits A) hQ
    (by rw [zero_mul, map_zero]) (fun k hk x => by
      have hk' : star (k : A) = ↑k⁻¹ := hk
      rw [star_mul, star_mul, ← hk', star_star, hk', mul_assoc (k * x : A),
        ← mul_assoc (↑k⁻¹ : A), k.inv_mul, one_mul, ← mul_assoc, mul_assoc (k : A)]
      exact hconj k _) hc hc'
  exact CasimirDecomposition.exists_add_eq (l := l) hπ hπc hC (isCompl hK hP)
    (traceForm_eq_zero h hK hP) (fun k x z => by
      change τ (k * x * ↑k⁻¹ * (k * z * ↑k⁻¹)) = τ (x * z)
      rw [mul_assoc (k : A) z, mul_assoc (k * x : A), ← mul_assoc (↑k⁻¹ : A), k.inv_mul, one_mul,
        ← mul_assoc, mul_assoc (k : A)]
      exact hconj k _) coe_act (fun x hx => exists_curve ((hK x).1 hx)) hvan w hw hξ

end MathlibExt.StarDecomposition
