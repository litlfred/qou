import QOU.Transcendental.MassTheory.OrthoschemeWedgePair.WedgeSubsetDisk

/-!
# `OrthoschemeWedgePair`, step 12 of 13: `lintegral_wedge`

Split from `QOU.Transcendental.MassTheory.OrthoschemeWedgePair` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeWedgePair.lean`.

Archimedean step: T3 lintegral_wedge
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- **H4-5b — the base integral over one wedge is `Λ(ψ)`.**

Two orthoschemes, mirror images of each other, plus a null spine. -/
theorem lintegral_wedge {R ψ : ℝ} (hR : 0 < R) (hψ0 : 0 < ψ) (hψ : ψ < π / 2) :
    ∫⁻ w in wedge R ψ, ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2)))
      = ENNReal.ofReal (Lob ψ) := by
  set g : ℝ × ℝ → ENNReal :=
    fun w => ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) with hg
  have hup : MeasurableSet (orthoBase R ψ) := measurableSet_orthoBase R ψ
  have hlow : MeasurableSet (reflY ⁻¹' orthoBase R ψ) := reflY.measurable hup
  have hspine : MeasurableSet (wedgeSpine R ψ) := measurableSet_wedgeSpine R ψ
  -- the two halves are disjoint (opposite signs of `y`), and both miss the spine
  have hdisj₁ : Disjoint (orthoBase R ψ) (reflY ⁻¹' orthoBase R ψ) := by
    rw [Set.disjoint_left]
    rintro w ⟨-, -, hy, -⟩ hw'
    rw [Set.mem_preimage, reflY_apply] at hw'
    have : (0:ℝ) < -w.2 := hw'.2.2.1
    linarith
  have hdisj₂ : Disjoint (orthoBase R ψ ∪ reflY ⁻¹' orthoBase R ψ) (wedgeSpine R ψ) := by
    rw [Set.disjoint_left]
    rintro w (⟨-, -, hy, -⟩ | hw') ⟨-, hy0⟩
    · have hz : w.2 = 0 := Set.mem_singleton_iff.mp hy0
      linarith
    · rw [Set.mem_preimage, reflY_apply] at hw'
      have hneg : (0:ℝ) < -w.2 := hw'.2.2.1
      have hz : w.2 = 0 := Set.mem_singleton_iff.mp hy0
      linarith
  rw [wedge_eq_union hψ0 hψ,
    lintegral_union hspine hdisj₂,
    lintegral_union hlow hdisj₁,
    lintegral_reflY_orthoBase,
    setLIntegral_measure_zero _ _ (wedgeSpine_null R ψ),
    add_zero]
  -- two copies of `½Λ(ψ)`
  have hLnn : (0:ℝ) ≤ Lob ψ / 2 := by
    have := Lob_nonneg_of_lt_pi_div_two hψ0 hψ
    linarith
  rw [← hypVolume_chimney_of_subset_disk hup (orthoBase_subset_disk hR hψ0 hψ),
    hypVolume_chimney_orthoBase hR hψ0 hψ,
    ← ENNReal.ofReal_add hLnn hLnn]
  congr 1
  ring

end QOU.Archimedean.HyperbolicVolume
