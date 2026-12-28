import QOU.Transcendental.MathlibExt.StokesLie.Sections.LieSectionUnique

/-!
# Sections of the Lie algebra sheaf and of the bundle: `exists_unique_extension`

A step of `Sections`.

Archimedean step: T2 exists_unique_extension
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **Germs.** A section on a sector `U` extends uniquely to the full preimage of its horizon, so
the sections over the horizon are the direct limit over the sectors. -/
theorem exists_unique_extension {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {S : ι → ι → Prop}
    (hS : ∀ i j, S i j → i < j) {U : Set ℂˣ} (hU : Inv q U) (hUo : IsOpen U)
    {f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i} (hf : M.LieSection q S U f) :
    ∃ g, M.LieSection q S (sat q U) g ∧ Set.EqOn g f U ∧
      ∀ g', M.LieSection q S (sat q U) g' → Set.EqOn g' f U → Set.EqOn g' g (sat q U) := by
  obtain ⟨h1, h2, h3⟩ := (M.lieSection_iff hq hS hU f).1 hf
  simp only [← M.homConstL_eq] at h3
  have h4 := fun i j => (h3 i j).exists_extension hU hUo (h2 i j)
  choose g hg1 hg2 hg3 hg4 using h4
  have hg : M.LieSection q S (sat q U) fun z i j => g i j z := by
    refine (M.lieSection_iff hq hS (inv_sat hU) _).2 ⟨?_, hg2, by
      simpa only [← M.homConstL_eq] using hg1⟩
    rintro z ⟨m, hm⟩ i j hij
    rw [hg4 i j z m hm, transport]
    simp only [h1 _ hm i j hij, map_zero, smul_zero]
  refine ⟨_, hg, fun z hz => funext fun i => funext fun j => hg3 i j hz, fun g' hg' he z hz => ?_⟩
  have h5 := ((M.lieSection_iff hq hS (inv_sat hU) _).1 hg').2.2
  simp only [← M.homConstL_eq] at h5
  funext i j
  exact (h5 i j).eqOn_sat hU (hg1 i j)
    (fun w hw => (congrFun (congrFun (he hw) i) j).trans (hg3 i j hw).symm) hz

end Graded

end MathlibExt.StokesLie
