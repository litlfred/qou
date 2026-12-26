import QOU.Transcendental.Observations.CoulombSpectrum.AeLevel

/-!
# CoulombSpectrum: `hasSum_level`

One archimedean statement of `QOU.Transcendental.Observations.CoulombSpectrum`.

Archimedean step: T3 hasSum_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

/-- **Completeness.** Every integral over the energies is the sum over the bound states plus the
integral over the continuum. -/
theorem hasSum_level (hκ : κ ≠ 0) (hβ : 0 < β)
    (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) {g : ℝ → ℝ} (hg : Integrable g μ) :
    HasSum (fun n => weight ℓ hβ (toL2 ℓ β κ x) n * g (level ℓ β n))
      (∫ E, g E ∂μ - ∫ E in Ici 0, g E ∂μ) := by
  haveI := h.finite
  have hneg : ∀ n, level ℓ β n < 0 := fun n => neg_neg_of_pos (pow_pos (ladder_pos (ladder ℓ β).down.1 hβ (ladder ℓ β).down.2 n) 2)
  have h1 : ∫ E, g E ∂μ - ∫ E in Ici 0, g E ∂μ = ∫ E in ⋃ n, {level ℓ β n}, g E ∂μ := by
    rw [← integral_add_compl (measurableSet_Ici (a := (0 : ℝ))) hg, add_sub_cancel_left]
    refine setIntegral_congr_set ?_
    filter_upwards [ae_level hκ h] with E hE
    refine propext ?_
    constructor
    · intro h2
      obtain ⟨n, rfl⟩ := hE.resolve_right h2
      exact mem_iUnion.2 ⟨n, rfl⟩
    · intro h2
      obtain ⟨n, hn⟩ := mem_iUnion.1 h2
      rw [mem_singleton_iff.1 hn]
      exact not_le.2 (hneg n)
  rw [h1]
  have h2 := hasSum_integral_iUnion (μ := μ) (f := g) (s := fun n => {level ℓ β n})
    (fun n => measurableSet_singleton _) (fun m n hmn =>
      disjoint_singleton.2 fun h => hmn
        (ladder_injective (ladder ℓ β).down.1 hβ (ladder ℓ β).down.2 h)) hg.integrableOn
  refine h2.congr_fun ?_
  intro n
  rw [integral_singleton, atom_level hκ hβ h, smul_eq_mul]

end QOU.Transcendental.Observations.CoulombSpectrum
