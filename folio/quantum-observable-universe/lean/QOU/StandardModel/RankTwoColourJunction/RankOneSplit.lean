import QOU.StandardModel.RankTwoColourJunction.DeligneFactorInstance
import Mathlib.Algebra.GCDMonoid.Basic

/-!
# Rank-one `2 × 2` matrices split exactly over decomposition monoids

Bean `qou-ijqk`, domain case. `DeligneFactorInstance.rank_one_factor` factors a `2 × 2` matrix
with `c₁ c₄ = c₂ c₃` as a column times a row over a field. This module states the exact ring
condition for that factorisation.

* `RankOneSplits R`: every `c₁ c₂ c₃ c₄` with `c₁ * c₄ = c₂ * c₃` is `cᵢⱼ = xᵢ * yⱼ`.
* `rank_one_factor_of_decomposition`: a cancellative commutative monoid with zero that is a
  `DecompositionMonoid` (every element primal) has `RankOneSplits`. GCD monoids, hence GCD
  domains and UFDs, are decomposition monoids (Mathlib instances), so they are covered.
* `decompositionMonoid_of_rankOneSplits`: the converse, over any commutative monoid; no
  cancellation or domain hypothesis is needed.
* `rankOneSplits_iff_decompositionMonoid`: the two together over a cancellative commutative
  monoid with zero (in particular an integral domain). In domain language: rank-one `2 × 2`
  matrices split exactly over pre-Schreier domains.
* `deligneFactor_intended_of_decomposition`: `deligneFactor_intended` with the field replaced by
  an integral domain whose multiplicative monoid is a decomposition monoid. The glue lemma
  `gauge_crossing_product_form` already holds over a domain; `rank_one_factor` was the only
  field-only step.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.RankTwoColourJunction

open TensorProduct QOU.StandardModel.GaugeCommutantOperatorTensor QOU.StandardModel.GaugeCommutantTensor
  QOU.StandardModel.RankTwoProductFormGlue QOU.StandardModel.RankTwoProductFormModel
open QOU.StandardModel.GaugeCommutantHighestWeight (VV WW mG mH mK mE mL mE₁ mE₂)

section Split

/-- Every `2 × 2` matrix of rank at most one over `R` is a column times a row. -/
def RankOneSplits (R : Type*) [CommMonoid R] : Prop :=
  ∀ c₁ c₂ c₃ c₄ : R, c₁ * c₄ = c₂ * c₃ →
    ∃ x₁ x₂ y₁ y₂ : R, c₁ = x₁ * y₁ ∧ c₂ = x₁ * y₂ ∧ c₃ = x₂ * y₁ ∧ c₄ = x₂ * y₂

/-- **Rank-one split over a decomposition monoid.** If every element of a cancellative
commutative monoid with zero is primal, a `2 × 2` matrix with `c₁ c₄ = c₂ c₃` is `xᵢ yⱼ`. -/
theorem rank_one_factor_of_decomposition {R : Type*} [CancelCommMonoidWithZero R]
    [DecompositionMonoid R] {c₁ c₂ c₃ c₄ : R} (h : c₁ * c₄ = c₂ * c₃) :
    ∃ x₁ x₂ y₁ y₂ : R, c₁ = x₁ * y₁ ∧ c₂ = x₁ * y₂ ∧ c₃ = x₂ * y₁ ∧ c₄ = x₂ * y₂ := by
  by_cases h1 : c₁ = 0
  · have h23 : c₂ * c₃ = 0 := by rw [← h, h1, zero_mul]
    rcases mul_eq_zero.mp h23 with h2 | h3
    · exact ⟨0, 1, c₃, c₄, by rw [h1, zero_mul], by rw [h2, zero_mul], by rw [one_mul],
        by rw [one_mul]⟩
    · exact ⟨c₂, c₄, 0, 1, by rw [h1, mul_zero], by rw [mul_one], by rw [h3, mul_zero],
        by rw [mul_one]⟩
  · obtain ⟨a₁, a₂, ⟨s, hs⟩, ⟨t, ht⟩, ha⟩ :=
      exists_dvd_and_dvd_of_dvd_mul (⟨c₄, h.symm⟩ : c₁ ∣ c₂ * c₃)
    refine ⟨a₁, t, a₂, s, ha, hs, by rw [ht, mul_comm], ?_⟩
    have key : c₁ * c₄ = c₁ * (t * s) := by
      rw [h, hs, ht, ha]
      ac_rfl
    exact mul_left_cancel₀ h1 key

/-- The class form of `rank_one_factor_of_decomposition`. -/
theorem rankOneSplits_of_decomposition (R : Type*) [CancelCommMonoidWithZero R]
    [DecompositionMonoid R] : RankOneSplits R :=
  fun _ _ _ _ h => rank_one_factor_of_decomposition h

/-- **Converse.** If rank-one `2 × 2` matrices split over a commutative monoid, every element is
primal. Given `a ∣ b * c`, write `b * c = a * k` and split the matrix `[[a, b], [c, k]]`. -/
theorem decompositionMonoid_of_rankOneSplits {R : Type*} [CommMonoid R] (H : RankOneSplits R) :
    DecompositionMonoid R where
  primal a b c hdvd := by
    obtain ⟨k, hk⟩ := hdvd
    obtain ⟨x₁, x₂, y₁, y₂, h₁, h₂, h₃, -⟩ := H a b c k hk.symm
    exact ⟨x₁, y₁, ⟨y₂, h₂⟩, ⟨x₂, by rw [h₃, mul_comm]⟩, h₁⟩

/-- **Rank-one split iff decomposition monoid**, over a cancellative commutative monoid with zero
(for instance an integral domain). -/
theorem rankOneSplits_iff_decompositionMonoid (R : Type*) [CancelCommMonoidWithZero R] :
    RankOneSplits R ↔ DecompositionMonoid R :=
  ⟨decompositionMonoid_of_rankOneSplits, fun _ => rankOneSplits_of_decomposition R⟩

/-- Fields are decomposition monoids, read off from `rank_one_factor` through the converse. -/
theorem decompositionMonoid_of_field (K : Type*) [Field K] : DecompositionMonoid K :=
  decompositionMonoid_of_rankOneSplits fun _ _ _ _ h => rank_one_factor h

/-- GCD domains (and UFDs) split rank-one matrices: they are decomposition monoids. -/
theorem rankOneSplits_of_gcdMonoid (R : Type*) [CancelCommMonoidWithZero R] [GCDMonoid R] :
    RankOneSplits R :=
  rankOneSplits_of_decomposition R

end Split

section Intended

/-- **Colour is a Deligne factor over a pre-Schreier domain, for the intended gauge families.**
`deligneFactor_intended` with `[Field K]` replaced by an integral domain whose multiplicative
monoid is a decomposition monoid (GCD domains and UFDs included). Same remaining hypotheses;
the scalar is `1`; invertibility of `S` is not used. -/
theorem deligneFactor_intended_of_decomposition {R : Type*} [CommRing R] [IsDomain R]
    [DecompositionMonoid R] {q qi p pi : R}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (hτ : q - qi ≠ 0) (hπ : p - pi ≠ 0) :
    RankTwoColourIsDeligneFactor R (Colour R) (flavourGauge q qi) (colourGauge p pi) where
  product_form S _ hYB hf hc := by
    have hid : (eW R).conj (LinearMap.id) = 1 := LinearEquiv.conj_id _
    have hid' : (eV R).conj (LinearMap.id) = 1 := LinearEquiv.conj_id _
    have hSf : ∀ X ∈ ({mK q, mE q qi} : Set (Module.End R (VV → R))),
        (e2 R).conj S * otens X 1 = otens X 1 * (e2 R).conj S := by
      have h : ∀ i, (e2 R).conj S * otens ((eV R).conj (flavourGauge q qi i)) 1 =
          otens ((eV R).conj (flavourGauge q qi i)) 1 * (e2 R).conj S := by
        intro i
        have := congrArg (e2 R).conj (hf i)
        rwa [conj_mul (e2 R), conj_mul (e2 R), conj_e2_productCrossing, hid] at this
      rintro X (rfl | rfl)
      · simpa [flavourGauge] using h 0
      · simpa [flavourGauge] using h 1
    have hSc : ∀ Y ∈ ({mL p 0, mL p 1, mE₁ p pi, mE₂ p pi} : Set (Module.End R (WW → R))),
        (e2 R).conj S * otens 1 Y = otens 1 Y * (e2 R).conj S := by
      have h : ∀ j, (e2 R).conj S * otens 1 ((eW R).conj (colourGauge p pi j)) =
          otens 1 ((eW R).conj (colourGauge p pi j)) * (e2 R).conj S := by
        intro j
        have := congrArg (e2 R).conj (hc j)
        rwa [conj_mul (e2 R), conj_mul (e2 R), conj_e2_productCrossing, hid'] at this
      rintro Y (rfl | rfl | rfl | rfl)
      · simpa [colourGauge] using h 0
      · simpa [colourGauge] using h 1
      · simpa [colourGauge] using h 2
      · simpa [colourGauge] using h 3
    have hbr : E12 ((e2 R).conj S) * E23 ((e2 R).conj S) * E12 ((e2 R).conj S) =
        E23 ((e2 R).conj S) * E12 ((e2 R).conj S) * E23 ((e2 R).conj S) := by
      have := congrArg (e3 R).conj hYB
      simp only [conj_mul, conj_e3_rTensor, conj_e3_lTensor] at this
      exact this
    obtain ⟨c₁, c₂, c₃, c₄, hS, hcc⟩ := gauge_crossing_product_form hq hq1 hq2 hq3 hp hp1 hp2
      hp3 hτ hπ ((e2 R).conj S) hSf hSc hbr
    obtain ⟨x₁, x₂, y₁, y₂, h₁, h₂, h₃, h₄⟩ := rank_one_factor_of_decomposition (R := R) hcc
    refine ⟨1, (eV R).conj.symm (x₁ • 1 + x₂ • mG q qi),
      (eW R).conj.symm (y₁ • 1 + y₂ • mH p pi), ?_⟩
    rw [Units.val_one, one_smul]
    apply (e2 R).conj.injective
    rw [conj_e2_productCrossing, LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply,
      otens_expand, hS, h₁, h₂, h₃, h₄]

/-- The field statement is the special case: a field is a decomposition monoid. -/
theorem deligneFactor_intended_of_field {K : Type*} [Field K] {q qi p pi : K}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (hτ : q - qi ≠ 0) (hπ : p - pi ≠ 0) :
    RankTwoColourIsDeligneFactor K (Colour K) (flavourGauge q qi) (colourGauge p pi) :=
  haveI := decompositionMonoid_of_field K
  deligneFactor_intended_of_decomposition hq hq1 hq2 hq3 hp hp1 hp2 hp3 hτ hπ

end Intended

end QOU.StandardModel.RankTwoColourJunction
