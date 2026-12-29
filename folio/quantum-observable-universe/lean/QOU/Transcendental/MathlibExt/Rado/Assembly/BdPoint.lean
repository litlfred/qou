/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushComb
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne

/-!
# From a cell structure to a triangulation: `bd_point`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `bd_point`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- **Claim A.** A boundary point of a cell is a point of a segment, and its pushed fan
coordinates are the segment weights. -/
theorem bd_point (f : C.F) {z : ℂ} (hz : ‖z‖ = 1) :
    ∃ σ t, t ∈ Icc (0 : ℝ) 1 ∧ C.Φ f z = C.π σ t ∧ C.π σ 0 ∈ C.verts ∧ C.π σ 1 ∈ C.verts ∧
      ∀ v : C.V, C.push f (Fan.ψ (C.m f) z) v = C.sk σ t v := by
  have hm := C.three_le f
  have hm0 : 0 < C.m f := by omega
  obtain ⟨i, s, hs0, hs1, harg⟩ := Fan.sector_decomp hm0 (Complex.arg z)
  have hzc := eq_cis_of_arg hz harg
  have hψ : Fan.ψ (C.m f) z = fun o => (1 - s) * vertexVec (some i) o +
      s * vertexVec (some (Fan.succ hm0 i)) o := funext (ψ_circle hm hz hs0 hs1.le harg)
  have hι0 : C.ι f (some i) = orient C.π (C.bd f i) 0 := C.ι_some_eq f i
  have hι1 : C.ι f (some (Fan.succ hm0 i)) = orient C.π (C.bd f i) 1 := by
    rw [← C.Φ_bd f i 1 ⟨zero_le_one, le_rfl⟩]
    show C.Φ f (cis _) = _
    rw [cis_succ hm0 i]
  have hΦ : C.Φ f z = orient C.π (C.bd f i) s := by
    rw [hzc]; exact C.Φ_bd f i s ⟨hs0, hs1.le⟩
  generalize C.bd f i = p at hι0 hι1 hΦ
  obtain ⟨σ, b⟩ := p
  have hmem0 := C.ι_mem f (some i)
  have hmem1 := C.ι_mem f (some (Fan.succ hm0 i))
  have hval : ∀ (o : Option (Fin (C.m f))) (v : C.V),
      vertexVec (C.ιV f o) v = if (v : X) = C.ι f o then 1 else 0 := by
    intro o v
    rw [vertexVec_apply]
    exact if_congr Subtype.ext_iff rfl rfl
  cases b with
  | true =>
    simp only [orient, if_true] at hι0 hι1 hΦ
    refine ⟨σ, s, ⟨hs0, hs1.le⟩, hΦ, hι0 ▸ hmem0, hι1 ▸ hmem1, fun v => ?_⟩
    rw [hψ, push_comb, hval, hval, hι0, hι1, sk, segWeight]
    split_ifs with h1 h2 h3 <;> first
      | ring
      | (exfalso; exact apply_zero_ne_apply_one_of_injOn (C.injOn σ) (by simp_all))
  | false =>
    simp only [orient, Bool.false_eq_true, if_false, sub_zero, sub_self] at hι0 hι1 hΦ
    refine ⟨σ, 1 - s, ⟨by linarith, by linarith⟩, hΦ, hι1 ▸ hmem1, hι0 ▸ hmem0, fun v => ?_⟩
    rw [hψ, push_comb, hval, hval, hι0, hι1, sk, segWeight]
    split_ifs with h1 h2 h3 <;> first
      | ring
      | (exfalso; exact apply_zero_ne_apply_one_of_injOn (C.injOn σ) (by simp_all))

end CellStructure

end MathlibExt.Rado
