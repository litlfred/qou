import QOU.Transcendental.MathlibExt.StokesLie.Sections.ExistsUniqueExtension

/-!
# Sections of the Lie algebra sheaf and of the bundle: `tFlat_iff`

A step of `Sections`.

Archimedean step: T2 tFlat_iff
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **The filtration by flatness.** For `t ≥ 0`, a section is `t`-flat exactly when its blocks
`(i, j)` with `μ_i - μ_j < t` vanish. -/
theorem tFlat_iff {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {Θ : ℂ → ℂ} (hΘ : IsTheta q Θ) (c : ℂˣ)
    {S : ι → ι → Prop} (hS : ∀ i j, S i j → i < j) {U : Set ℂˣ} (hU : Inv q U) (hUo : IsOpen U)
    {f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i} (hf : M.LieSection q S U f) {t : ℝ} (ht : 0 ≤ t) :
    (∀ i j, TFlat q Θ c U t fun z => f z i j) ↔
      ∀ z ∈ U, ∀ i j, ((M.slope i - M.slope j : ℤ) : ℝ) < t → f z i j = 0 := by
  obtain ⟨-, h2, h3⟩ := (M.lieSection_iff hq hS hU f).1 hf
  simp only [← M.homConstL_eq] at h3
  constructor
  · intro h z hz i j hd
    exact (h3 i j).eq_zero_of_tFlat hq hΘ c hU hUo hd (h2 i j).continuousOn (h i j) z hz
  · intro h i j
    rcases le_or_gt t ((M.slope i - M.slope j : ℤ) : ℝ) with hd | hd
    · exact (h3 i j).tFlat hq hΘ c hU ht hd (h2 i j).continuousOn
    · intro K hK _
      refine ⟨0, 0, fun z hz m => ?_⟩
      simp [h _ (hU.back (hK hz) m) i j hd]

end Graded

end MathlibExt.StokesLie
