import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.TendstoBavOfMemLp

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps: `exists_tendsto_bav`

One step towards `exists_tendsto_bav₂`; see `MeanErgodicMap.lean`.

Archimedean step: T3 exists_tendsto_bav
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}
variable [IsFiniteMeasure μ]

/-- **Mean ergodic theorem in `L¹` for a map.** -/
theorem exists_tendsto_bav (hφ : MeasurePreserving φ μ μ) (hf : Integrable f μ) :
    ∃ P : Ω → ℝ, Integrable P μ ∧
      Tendsto (fun n : ℕ => n1 μ fun x => bav φ n f x - P x) atTop (𝓝 0) := by
  have hmem : ∀ n : ℕ, MemLp (bav φ n f) 1 μ := fun n =>
    memLp_one_iff_integrable.2 (integrable_bav hφ hf n)
  let u : ℕ → Lp ℝ 1 μ := fun n => (hmem n).toLp _
  have hcau : CauchySeq u := by
    rw [EMetric.cauchySeq_iff]
    intro ε hε
    have hε4 : ε / 4 ≠ 0 := (ENNReal.div_pos hε.ne' (by norm_num)).ne'
    obtain ⟨h, hh, hhm⟩ := (memLp_one_iff_integrable.2 hf).exists_simpleFunc_eLpNorm_sub_lt
      ENNReal.one_ne_top hε4
    have hhi : Integrable h μ := memLp_one_iff_integrable.1 hhm
    have hfh : n1 μ (fun x => f x - h x) < ε / 4 := by
      rw [eLpNorm_one_eq_lintegral_enorm (hf.1.sub hhi.1)] at hh; exact hh
    obtain ⟨C, hC⟩ := h.exists_forall_norm_le
    obtain ⟨P, hP, hlim⟩ := tendsto_bav_of_memLp hφ
      (MemLp.of_bound h.aestronglyMeasurable C (Eventually.of_forall hC))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim.eventually (gt_mem_nhds (pos_iff_ne_zero.2 hε4)))
    have key : ∀ n ≥ N, n1 μ (fun x => bav φ n f x - P x) < ε / 4 + ε / 4 := fun n hn =>
      (n1_triangle (h := bav φ n h) (integrable_bav hφ hf n).1
        (integrable_bav hφ hhi n).1).trans_lt (ENNReal.add_lt_add
          ((n1_bav_sub_le hφ hf.1 hhi.1 n).trans_lt hfh) (hN n hn))
    refine ⟨N, fun m hm n hn => ?_⟩
    rw [Lp.edist_toLp_toLp, eLpNorm_one_eq_lintegral_enorm
      ((hmem m).aestronglyMeasurable.sub (hmem n).aestronglyMeasurable)]
    change n1 μ (fun x => bav φ m f x - bav φ n f x) < ε
    refine (n1_triangle (h := P) (hmem m).aestronglyMeasurable hP.1).trans_lt ?_
    have h2 := key n hn
    rw [n1_sub_comm] at h2
    refine (ENNReal.add_lt_add (key m hm) h2).trans_le (le_of_eq ?_)
    calc ε / 4 + ε / 4 + (ε / 4 + ε / 4) = 4 * (ε / 4) := by ring
      _ = ε := ENNReal.mul_div_cancel (by norm_num) (by norm_num)
  obtain ⟨P, hP⟩ := cauchySeq_tendsto_of_complete hcau
  refine ⟨P, memLp_one_iff_integrable.1 (Lp.memLp P), ?_⟩
  rw [Lp.tendsto_Lp_iff_tendsto_eLpNorm'] at hP
  refine hP.congr fun n => ?_
  rw [eLpNorm_one_eq_lintegral_enorm
    ((Lp.aestronglyMeasurable _).sub (Lp.aestronglyMeasurable _))]
  refine lintegral_congr_ae ?_
  filter_upwards [(hmem n).coeFn_toLp] with x hx
  rw [Pi.sub_apply, hx]

end MathlibExt.KhesinClosed
