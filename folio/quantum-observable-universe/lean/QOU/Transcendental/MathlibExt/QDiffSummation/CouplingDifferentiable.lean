import QOU.Transcendental.MathlibExt.QDiffSummation.Defs

/-!
# The coupling terms are holomorphic

Archimedean step: T1 differentiableOn_coupling
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]

theorem differentiableOn_coupling {c : ℂ} {Θ : ℂ → ℂ} (hΘ : DifferentiableOn ℂ Θ {0}ᶜ)
    {μ : Fin k → ℤ} (hμ : StrictMono μ) (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    {U : ∀ i l, ℂ → V l →L[ℂ] V i} (j : Fin k) {i l : Fin k} (hil : i < l)
    (hU : DifferentiableOn ℂ (U i l) {0}ᶜ) {g : ℂ → V j →L[ℂ] V l}
    (hg : DifferentiableOn ℂ g {0}ᶜ) :
    DifferentiableOn ℂ (fun z => coupling c Θ μ A U j i l z (g z)) {0}ᶜ := by
  intro z hz
  have h1 : DifferentiableWithinAt ℂ (fun z : ℂ => z ^ (-μ i) * c ^ (μ i - μ j)) {0}ᶜ z :=
    ((differentiableAt_zpow.2 (Or.inl hz)).mul_const _).differentiableWithinAt
  have h2 : DifferentiableWithinAt ℂ (fun z => Θ z ^ (μ l - μ i)) {0}ᶜ z :=
    (hΘ z hz).zpow (Or.inr (sub_nonneg.2 (hμ hil).le))
  exact (h1.mul h2).smul (((hU z hz).clm_comp (hg z hz)).clm_comp
    (differentiableWithinAt_const _))

end MathlibExt.QDiffSummation
