import QOU.Transcendental.BraidKnotOctonion.HaarMeanSU2
import Mathlib.MeasureTheory.Measure.Haar.Unique

/-!
# The Frobenius pairing on the coordinate algebra of `SU(2)`: every item

`SU(2)` is the group `S3` of unit quaternions, and `quat` is its isomorphism with the matrices `(α, β; −conj β, conj α)`. The integral is
against the normalised Haar measure `μ`. The algebra is in `BraidKnotOctonion/SU2SchurOrthogonality.lean` and `SU2FrobeniusPairing.lean`,
for every invariant mean.

Archimedean step: T3 `frobenius_pairing_every_item`
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.BraidKnot.SU2PeterWeyl

/-- **The Frobenius pairing on `O(SU(2))`, every item.** -/
theorem frobenius_pairing_every_item [MeasurableSpace S3] [BorelSpace S3] :
    -- `S3` is `SU(2)`, with `α conj α + β conj β = 1`
    (∀ p, quat p ∈ SL2.unitary ℂ) ∧ (∀ u ∈ SL2.unitary ℂ, ∃! p, quat p = u) ∧
    al quat * star (al quat) + be quat * star (be quat) = 1 ∧
    -- there is one normalised Haar measure
    (∃! μ : Measure S3, μ.IsHaarMeasure ∧ IsProbabilityMeasure μ) ∧
    ∀ (μ : Measure S3) [μ.IsHaarMeasure] [IsProbabilityMeasure μ],
      -- the coordinate algebra consists of continuous functions and is closed under conjugation
      (∀ f ∈ coord quat, Continuous f ∧ star f ∈ coord quat) ∧
      -- the pairing of `conj f` with `f` is the square norm, and the pairing is non-degenerate
      (∀ f ∈ coord quat, ∫ p, star f p * f p ∂μ = ((∫ p, ‖f p‖ ^ 2 ∂μ : ℝ) : ℂ)) ∧
      (∀ f ∈ coord quat, (∀ φ ∈ coord quat, ∫ p, φ p * f p ∂μ = 0) → f = 0) ∧
      -- unitary matrices for all the representations `V(n)` exist
      (∃ P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ), ∀ n, IsUnitaryForm quat n (P n)) ∧
      -- Peter–Weyl, for every choice of them
      (∀ P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ), (∀ n, IsUnitaryForm quat n (P n)) →
        (∀ x y : Idx, ∫ p, star (cf quat P x) p * cf quat P y p ∂μ = if x = y then ((x.1 : ℂ) + 1)⁻¹ else 0) ∧
        ∃ b c : Module.Basis Idx ℂ (coord quat), ∃ B : coord quat →ₗ[ℂ] Module.Dual ℂ (coord quat),
          (∀ f g, B f g = ∫ p, f.1 p * g.1 p ∂μ) ∧
          (∀ x, (b x : S3 → ℂ) = cf quat P x) ∧ (∀ x, (c x : S3 → ℂ) = star (cf quat P x)) ∧
          -- `conj D_x` goes to the coordinate functional of `D_x` divided by `n + 1`
          (∀ x, B (c x) = ((x.1 : ℂ) + 1)⁻¹ • b.coord x) ∧
          Function.Injective B ∧ LinearMap.range B = Submodule.span ℂ (Set.range b.coord) ∧
          -- the snake identity, with finitely many terms for each `f`
          ∀ f : coord quat, {x | B f (b x) ≠ 0}.Finite ∧ ∑ᶠ x, (((x.1 : ℂ) + 1) * B f (b x)) • c x = f) ∧
      -- spin one half
      IsUnitaryForm quat 1 (LinearEquiv.refl ℂ _) ∧
      mc quat (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 0 = al quat ∧ mc quat (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 0 1 = be quat ∧
      mc quat (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 0 = -star (be quat) ∧
      mc quat (LinearEquiv.refl ℂ (Fin 2 → ℂ)) 1 1 = star (al quat) ∧
      ∫ p, star (al quat) p * al quat p ∂μ = 1 / 2 ∧ ∫ p, al quat p * al quat p ∂μ = 0 ∧
      ∫ p, star (al quat) p * be quat p ∂μ = 0 := by
  haveI : ProperSpace (Quaternion ℝ) := FiniteDimensional.proper ℝ _
  refine ⟨quat_mem, fun u hu => ?_, unit_eq quat quat_mem, ?_, fun μ _ _ => ?_⟩
  · obtain ⟨p, hp⟩ := quat_surj u hu
    exact ⟨p, hp, fun r hr => quat_injective (hr.trans hp.symm)⟩
  · haveI : Nonempty S3 := ⟨⟨(1 : Quaternion ℝ), by simp⟩⟩
    haveI : CompactSpace S3 := inferInstance
    refine ⟨Measure.haarMeasure ⊤, ⟨inferInstance, ⟨Measure.haarMeasure_self⟩⟩, fun ν ⟨h1, h2⟩ => ?_⟩
    haveI : IsProbabilityMeasure (Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts S3)) := ⟨Measure.haarMeasure_self⟩
    exact Measure.isHaarMeasure_eq_of_isProbabilityMeasure ν _
  · obtain ⟨h, h1, h2, h3, h4⟩ := haar_mean μ
    refine ⟨fun f hf => ⟨h1 f hf, star_mem quat hf⟩, h2, h3, h4, fun P hP => ⟨orth P quat_mem quat_surj hP h, ?_⟩,
      spin_half quat_mem quat_surj h⟩
    obtain ⟨b, c, k1, k2, k3, k4, k5, k6⟩ := pairing_items P quat_mem quat_surj hP h
    exact ⟨b, c, pair h, fun f g => rfl, k1, k2, k3, k4, k5, k6⟩

end QOU.BraidKnot.SU2PeterWeyl
