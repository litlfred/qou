import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss

/-!
# The kernel `1/r²` against a spread measure: `volume_image_le`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 volume_image_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma volume_image_le {f : R3 → KhesinCorrected.E3} {s : Set R3} {C : ℝ≥0}
    (hf : LipschitzOnWith C f s) : volume (f '' s) ≤ (C : ℝ≥0∞) ^ 3 * volume s := by
  have h1 : LipschitzOnWith C (fun x => (WithLp.ofLp (f x) : R3)) s := by
    have := (PiLp.lipschitzWith_ofLp 2 (fun _ : Fin 3 => ℝ)).comp_lipschitzOnWith hf
    rw [one_mul] at this
    exact this
  have h2 := h1.hausdorffMeasure_image_le (d := 3) (by norm_num)
  have h3 : (μH[(3 : ℝ)] : Measure R3) = volume := by
    have := hausdorffMeasure_pi_real (ι := Fin 3)
    simpa using this
  rw [h3] at h2
  have h4 : volume (f '' s) = volume ((fun x => (WithLp.ofLp (f x) : R3)) '' s) := by
    have h5 := (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage_emb
      (MeasurableEquiv.toLp 2 (Fin 3 → ℝ)).measurableEmbedding (f '' s)
    rw [← h5]
    congr 1
    ext y
    exact ⟨fun ⟨x, hx, e⟩ => ⟨x, hx, congrArg WithLp.ofLp e⟩, fun ⟨x, hx, e⟩ => ⟨x, hx, congrArg (WithLp.toLp 2) e⟩⟩
  rw [h4]
  exact_mod_cast h2

end

end MathlibExt.KhesinClosed
