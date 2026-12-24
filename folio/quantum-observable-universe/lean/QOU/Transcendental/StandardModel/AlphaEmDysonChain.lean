import Mathlib.Analysis.SpecificLimits.Basic
import QOU.StandardModel.AlphaEmConditionalReduction
import HeckeTemperleyLieb.OcneanuTwoThreeSubstrate
import QOU.Core.AlphaEmDysonChain

/-!
# Form B as one functional: the Dyson chain of the photon propagator: the archimedean step

The algebraic part of this module lives in `QOU.Core.AlphaEmDysonChain` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `hasSum_dysonCoupling` (kept with it, because their statements or proofs are analytic or use it: `dysonCoupling`, `dyson_iff_inv_add`, `ladder_truncation_remainder`, `hasSum_formB_ladder`, `PhotonDysonChain`, `photonDysonChain_iff_additive`, `formBMinimalKernel_of_photonDysonChain`, `photonDysonChain_of_formBMinimalKernel`, `photonDysonChain_nonvacuous`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 hasSum_dysonCoupling
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmDysonChain

open QOU.QInteger (qIntBal)
open QOU.MassTheory.EmFormBLoopMeasure (formBCoeff)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (hHecke)
open QOU.Archimedean.EmPerLoopMeasureConditionalReal (HeatKernelLeadingCoeff)
open QOU.MassTheory.EmPerLoopMeasureConditional (GermPeriodShare)
open QOU.StandardModel.ElectroweakConditionalDischarge (bringMapBettiOne)
open QOU.StandardModel.AlphaEmConditionalReduction (FormBMinimalKernelClass trivialModelFormB)

section Field

variable {K : Type*} [Field K]

/-- The Dyson-resummed coupling: tree coupling `a₀`, one insertion `P`. -/
def dysonCoupling (a₀ P : K) : K := a₀ / (1 + a₀ * P)

/-- **Additive in the inverse coupling iff Dyson shape.** -/
theorem dyson_iff_inv_add {a₀ P α : K} (ha₀ : a₀ ≠ 0) (hα : α ≠ 0) :
    α = dysonCoupling a₀ P ↔ 1 / α = 1 / a₀ + P := by
  unfold dysonCoupling
  constructor
  · intro h
    have hd : 1 + a₀ * P ≠ 0 := by
      intro hd; rw [hd, div_zero] at h; exact hα h
    rw [h]
    field_simp
  · intro h
    have hmul : a₀ = α * (1 + a₀ * P) := by
      field_simp at h
      linear_combination h
    have hd : 1 + a₀ * P ≠ 0 := by
      intro hd; rw [hd, mul_zero] at hmul; exact ha₀ hmul
    rw [eq_div_iff hd]
    exact hmul.symm

/-- **The dropped tail of the Form B ladder.** The all-orders ladder minus its first two
terms is `s μ₁ h⁴ α³ / (1 + h²α)`. -/
theorem ladder_truncation_remainder (s h μ₁ α : K) (hd : 1 + h ^ 2 * α ≠ 0) :
    s * μ₁ * α / (1 + h ^ 2 * α) -
        (formBCoeff s h μ₁ 0 * α + formBCoeff s h μ₁ 1 * α ^ 2) =
      s * μ₁ * h ^ 4 * α ^ 3 / (1 + h ^ 2 * α) := by
  rw [eq_div_iff hd, sub_mul, div_mul_cancel₀ _ hd]
  unfold formBCoeff
  ring

end Field

/-- **The series of insertions converges to the Dyson coupling** when `|a₀P| < 1`. -/
theorem hasSum_dysonCoupling {a₀ P : ℝ} (h : |a₀ * P| < 1) :
    HasSum (fun n : ℕ => a₀ * (-(a₀ * P)) ^ n) (dysonCoupling a₀ P) := by
  have hg : HasSum (fun n : ℕ => (-(a₀ * P)) ^ n) (1 - -(a₀ * P))⁻¹ :=
    hasSum_geometric_of_abs_lt_one (by rwa [abs_neg])
  have := hg.mul_left a₀
  unfold dysonCoupling
  convert this using 1
  rw [sub_neg_eq_add, div_eq_mul_inv]

/-- **The all-orders Form B ladder.** With `c_L = s μ₁ (−h²)^L`, the series
`Σ_L c_L α^(L+1)` converges to `s μ₁ α / (1 + h²α)` when `|h²α| < 1`. -/
theorem hasSum_formB_ladder (s h μ₁ α : ℝ) (hα : |h ^ 2 * α| < 1) :
    HasSum (fun L : ℕ => formBCoeff s h μ₁ L * α ^ (L + 1))
      (s * μ₁ * α / (1 + h ^ 2 * α)) := by
  have hg : HasSum (fun L : ℕ => (-(h ^ 2 * α)) ^ L) (1 - -(h ^ 2 * α))⁻¹ :=
    hasSum_geometric_of_abs_lt_one (by rwa [abs_neg])
  have := hg.mul_left (s * μ₁ * α)
  convert this using 1
  · funext L
    unfold formBCoeff
    rw [pow_succ, neg_mul_eq_neg_mul, mul_pow]
    ring
  · rw [sub_neg_eq_add, div_eq_mul_inv]

/-- **The Form B premise, stated on one functional.** Not proved; no instance exists.

* `dressed_is_dyson`: the dressed coupling is the Dyson chain of the tree coupling
  `1/(q[9]_q[10]_q)` with one insertion `P`. (In QED this shape is what the Ward
  identity gives: only the photon self-energy renormalises the charge.)
* `insertion_sectors`: that insertion is the zero mode `b₁/Area` plus the Form B ladder
  truncated after its first two terms. -/
class PhotonDysonChain (q μ₁ P α : ℝ) : Prop where
  one_lt_q : 1 < q
  alpha_pos : 0 < α
  dressed_is_dyson : α = dysonCoupling (1 / emTree q) P
  insertion_sectors : P = formBInsertion q μ₁ α

/-- **Restatement, not weakening.** For `1 < q` and `0 < α`, the class with insertion
`P` holds iff `P` is the Form B insertion and the additive assembly of
`FormBMinimalKernelClass` holds. -/
theorem photonDysonChain_iff_additive {q μ₁ P α : ℝ} (hq : 1 < q) (hα : 0 < α) :
    PhotonDysonChain q μ₁ P α ↔
      P = formBInsertion q μ₁ α ∧
        1 / α =
          q * qIntBal q 9 * qIntBal q 10 +
          (bringMapBettiOne : ℝ) / bringSurfaceArea +
          formBCoeff (q + q⁻¹) (hHecke q) μ₁ 0 * α +
          formBCoeff (q + q⁻¹) (hHecke q) μ₁ 1 * α ^ 2 := by
  have ha₀ : (1 / emTree q) ≠ 0 := one_div_ne_zero (emTree_pos hq).ne'
  have key : ∀ P' : ℝ, α = dysonCoupling (1 / emTree q) P' ↔ 1 / α = emTree q + P' := by
    intro P'
    rw [dyson_iff_inv_add ha₀ hα.ne', one_div_one_div]
  constructor
  · intro h
    refine ⟨h.insertion_sectors, ?_⟩
    have e := (key P).1 h.dressed_is_dyson
    rw [e, h.insertion_sectors]
    unfold emTree formBInsertion
    ring
  · rintro ⟨hP, hadd⟩
    refine ⟨hq, hα, (key P).2 ?_, hP⟩
    rw [hadd, hP]
    unfold emTree formBInsertion
    ring

/-- **Into the existing Form B reduction.** With the phase-4 measure classes, the Dyson
chain gives `FormBMinimalKernelClass`, hence the Form B cubic
(`formBMinimalKernel_imp_twoLoopZeroFixedPoint`). -/
theorem formBMinimalKernel_of_photonDysonChain (q μ₁ a₀ P α : ℝ)
    [h : PhotonDysonChain q μ₁ P α] [hp : GermPeriodShare μ₁ a₀]
    [hk : HeatKernelLeadingCoeff a₀] : FormBMinimalKernelClass q μ₁ a₀ α :=
  { one_lt_q := h.one_lt_q
    alpha_pos := h.alpha_pos
    period_share := hp
    heat_kernel := hk
    additive_assembly :=
      ((photonDysonChain_iff_additive h.one_lt_q h.alpha_pos).1 h).2 }

/-- **Conversely**, `FormBMinimalKernelClass` gives the Dyson chain with the Form B
insertion. -/
theorem photonDysonChain_of_formBMinimalKernel (q μ₁ a₀ α : ℝ)
    [h : FormBMinimalKernelClass q μ₁ a₀ α] :
    PhotonDysonChain q μ₁ (formBInsertion q μ₁ α) α :=
  (photonDysonChain_iff_additive h.one_lt_q h.alpha_pos).2 ⟨rfl, h.additive_assembly⟩

/-- **Non-vacuity**: some `(q, μ₁, P, α)` satisfies the class (a `theorem`, never an
`instance`). -/
theorem photonDysonChain_nonvacuous : ∃ q μ₁ P α : ℝ, PhotonDysonChain q μ₁ P α := by
  obtain ⟨q, μ₁, a₀, α, h⟩ := trivialModelFormB
  exact ⟨q, μ₁, _, α, photonDysonChain_of_formBMinimalKernel q μ₁ a₀ α⟩

end AlphaEmDysonChain
end QOU.Archimedean
