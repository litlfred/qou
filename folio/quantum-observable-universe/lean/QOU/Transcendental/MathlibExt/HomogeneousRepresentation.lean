import MathlibExt.HomogeneousRegular
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.LieHomSmoothingAeEq

/-!
# The representation of a group on `Lᵖ` of a homogeneous space

Let a group `G` act on a space `Y` with an invariant measure `ν`. For `1 ≤ p < ∞` the operators
`(π(g) F)(y) = F(g⁻¹ y)` are a strongly continuous representation of `G` on `Lᵖ(Y, ν)` by isometries
(`rep`, `norm_rep`, `continuous_rep`). For `p = 2` it is orthogonal
(`continuous_orthogonal_rep`).

Let now `G = Aˣ` for a real algebra `A` of finite dimension, let `Y = G/Λ` for a subgroup `Λ`, and
let `ν` be finite and not zero. Let `f` be a smooth function on `A` that vanishes outside a compact
set of units. For `F` in `Lᵖ(G/Λ)` the function

  `U(a) = ∫ f(w) F(w⁻¹ a Λ) dw`

is defined for every unit `a`, not only for almost every one. The main theorem
`exists_smooth_representative` says that `U` is smooth on the open set of units of `A` and invariant
under `Λ` on the right, that it represents the vector `∫ f(w) π(w) F dw`, and that `ρ(x)` of this
vector is represented by `a ↦ -DU(a)(x a)`.

The proof substitutes `w = a h`, which gives `U(a) = ∫ f(a h) F(h⁻¹ Λ) dh` (`meanFun`). This uses only
that the measure of `G` is invariant on the left, so `G` need not be unimodular, and `Λ` need not be
closed. The integral converges because the integral of `|F(h⁻¹ Λ)|` over a compact set of `h` is at
most a constant times the integral of `|F|` over `G/Λ` (`exists_lintegral_orbit_le`). The formula for
`ρ(x)` holds for every smooth vector with a differentiable representative (`lieHom_rep_ae_eq`): a
subsequence of the difference quotients converges almost everywhere.

Two more facts serve the passage between `L²(G/Λ)` and functions on `G`. If `F` and `F'` are in
`L²(G/Λ)`, and `F(aΛ) = U(a)` and `F'(aΛ) = -DU(a)(x a)` for a function `U` that is differentiable on
the units, then `⟪F, ρ(x) ψ⟫ = -⟪F', ψ⟫` for every smooth vector `ψ` (`inner_lieHom_of_fderiv`). It
follows from a stronger statement: `F'` is the derivative of `π(exp(t x)) F` in `Lᵖ` (`hasDerivAt_rep`,
for any continuous curve in the group). And for a compact set `C` of `G` the integral of `|F(aΛ)|`
over `C` is at most a constant times the norm of `F` in `Lᵖ` (`exists_integral_orbit_le`).

Archimedean step: T3 `HomogeneousRepresentation.exists_smooth_representative`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

variable {A E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ}
variable [MeasurableSpace (Aˣ ⧸ Λ)] [BorelSpace (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)}
variable [IsFiniteMeasure ν] [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] [NormedAddCommGroup E]
variable [NormedSpace ℝ E] [CompleteSpace E] {p : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (p ≠ ⊤)]
variable [MeasurableSMul Aˣ (Aˣ ⧸ Λ)]
variable {l : Measure Aˣ} [l.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts l]

/-- **Smoothed vectors of the representation on `Lᵖ(Aˣ/Λ)`.** -/
theorem exists_smooth_representative (hν : ν ≠ 0) {f : A → ℝ}
    {K : Set A} (hf : ContDiff ℝ ∞ f) (hK : IsCompact K) (hKu : K ⊆ {x | IsUnit x})
    (hfK : ∀ x, x ∉ K → f x = 0) (F : Lp E p ν) :
    ∃ U : A → E, ContDiffOn ℝ ∞ U {x | IsUnit x} ∧
      (∀ a : Aˣ, U a = ∫ w : Aˣ, f w • F (w⁻¹ • (a : Aˣ ⧸ Λ)) ∂l) ∧
      (∀ (a : Aˣ), ∀ b ∈ Λ, U (a * b) = U a) ∧
      (∀ᵐ y ∂ν, ∀ a : Aˣ, (a : Aˣ ⧸ Λ) = y →
        (smoothing (rep Aˣ E ν p) l f F : Lp E p ν) y = U a) ∧
      ∀ (hs : smoothing (rep Aˣ E ν p) l f F ∈ smoothVectors (rep Aˣ E ν p)) (x : A),
        ∀ᵐ y ∂ν, ∀ a : Aˣ, (a : Aˣ ⧸ Λ) = y →
          (lieHom (rep Aˣ E ν p) x ⟨_, hs⟩ : Lp E p ν) y = -fderiv ℝ U a (x * a) := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hemb := Units.isOpenEmbedding_val (R := A)
  have : LocallyCompactSpace Aˣ := hemb.locallyCompactSpace
  have : SecondCountableTopology Aˣ := hemb.isEmbedding.secondCountableTopology
  have := HomogeneousRegular.regularSpace_quotient Λ
  have h₀ (a : Aˣ) : a • ((1 : Aˣ) : Aˣ ⧸ Λ) = a := by
    rw [MulAction.Quotient.smul_coe, smul_eq_mul, mul_one]
  have : ν.IsOpenPosMeasure := isOpenPosMeasure_of_smulInvariant (G := Aˣ) hν
  have ho := HomogeneousRegular.isOpenMap_smul_quotient Λ ((1 : Aˣ) : Aˣ ⧸ Λ)
  have hy (U : Set Aˣ) (hU : U ∈ 𝓝 1) :=
    (Measure.measure_pos_of_mem_nhds ν (ho.image_mem_nhds hU)).ne'
  refine ⟨meanFun l f F ((1 : Aˣ) : Aˣ ⧸ Λ), contDiffOn_meanFun hy hf hK hKu hfK
    (Lp.stronglyMeasurable F) ((Lp.memLp F).integrable Fact.out), fun a => ?_, fun a b hb => ?_, ?_,
    fun hs x => ?_⟩
  · rw [meanFun_coe, h₀]
  · exact meanFun_mul_of_smul_eq f F a (by rw [h₀]; exact QuotientGroup.eq.mpr (by simpa using hb))
  · simpa only [h₀] using smoothing_ae_eq (y₀ := ((1 : Aˣ) : Aˣ ⧸ Λ)) hf.continuous hK hKu hfK F
  · simpa only [h₀] using lieHom_smoothing_ae_eq hy hf hK hKu hfK F (F' := ⟨_, hs⟩) rfl x

end MathlibExt.HomogeneousRepresentation
