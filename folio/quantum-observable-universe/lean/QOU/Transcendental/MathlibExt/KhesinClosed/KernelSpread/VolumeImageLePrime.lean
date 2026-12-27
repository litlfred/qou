import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.VolumeImageLe

/-!
# The kernel `1/r²` against a spread measure: `volume_image_le'`

One step towards `absGauss_cseg_le`; see `KernelSpread.lean`.

Archimedean step: T2 volume_image_le'
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma volume_image_le' : ∃ D : ℝ≥0∞, D ≠ ⊤ ∧ ∀ (f : KhesinCorrected.E3 → R3)
    (s : Set KhesinCorrected.E3) (C : ℝ≥0), LipschitzOnWith C f s →
      volume (f '' s) ≤ D * (C : ℝ≥0∞) ^ 3 * volume s := by
  obtain ⟨K, hK⟩ : ∃ K : ℝ≥0, LipschitzWith K (@WithLp.toLp 2 (Fin 3 → ℝ)) :=
    ⟨_, PiLp.lipschitzWith_toLp 2 (fun _ : Fin 3 => ℝ)⟩
  refine ⟨(K : ℝ≥0∞) ^ 3, by simp, fun f s C hf => ?_⟩
  let s' : Set R3 := (@WithLp.toLp 2 (Fin 3 → ℝ)) ⁻¹' s
  have h1 : LipschitzOnWith (C * K) (fun x : R3 => f (WithLp.toLp 2 x)) s' :=
    hf.comp hK.lipschitzOnWith fun x hx => hx
  have h2 := h1.hausdorffMeasure_image_le (d := 3) (by norm_num)
  have h3 : (μH[(3 : ℝ)] : Measure R3) = volume := by
    have := hausdorffMeasure_pi_real (ι := Fin 3)
    simpa using this
  rw [h3] at h2
  have h5 : volume s' = volume s := (PiLp.volume_preserving_toLp (Fin 3)).measure_preimage_emb
    (EuclideanSpace.measurableEquiv (Fin 3)).symm.measurableEmbedding s
  have h6 : (fun x : R3 => f (WithLp.toLp 2 x)) '' s' = f '' s := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨_, hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨WithLp.ofLp x, hx, rfl⟩
  rw [h6, h5] at h2
  refine h2.trans (le_of_eq ?_)
  have h7 : ((C * K : ℝ≥0) : ℝ≥0∞) ^ (3 : ℝ) = (K : ℝ≥0∞) ^ 3 * (C : ℝ≥0∞) ^ 3 := by
    rw [ENNReal.coe_mul, mul_comm, ← mul_pow]
    exact_mod_cast rfl
  rw [h7]

end

end MathlibExt.KhesinClosed
