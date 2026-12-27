import QOU.Transcendental.MathlibExt.StokesLie.Sections.TFlatIff

/-!
# Sections of the Lie algebra sheaf and of the bundle

The two notions of section agree, and the level of flatness reads off the slopes.

-- Ref: [sauloy2004] https://arxiv.org/abs/math/0409393 (section 4.1)

Archimedean step: T2 level_lieSection
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

theorem level_lieSection {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {U : Set ℂˣ} (hU : Inv q U)
    {f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i} (hf : M.LieSection q (· < ·) U f) (d : ℤ) :
    M.LieSection q (fun i j => i < j ∧ M.slope i - M.slope j = d) U fun z => M.level d (f z) := by
  obtain ⟨h1, h2, h3⟩ := (M.lieSection_iff hq (fun _ _ h => h) hU f).1 hf
  refine (M.lieSection_iff hq (fun _ _ h => h.1) hU _).2 ⟨fun z hz i j h => ?_, fun i j => ?_,
    fun i j => ?_⟩
  · by_cases hd : M.slope i - M.slope j = d
    · simp only [level, if_pos hd]
      exact h1 z hz i j fun hij => h ⟨hij, hd⟩
    · simp only [level, if_neg hd]
  · by_cases hd : M.slope i - M.slope j = d
    · simpa only [level, if_pos hd] using h2 i j
    · simpa only [level, if_neg hd] using holoOn_zero _
  · intro z hz hqz
    by_cases hd : M.slope i - M.slope j = d
    · simpa only [level, if_pos hd] using h3 i j z hz hqz
    · simp only [level, if_neg hd, map_zero, smul_zero]

end Graded

end MathlibExt.StokesLie
