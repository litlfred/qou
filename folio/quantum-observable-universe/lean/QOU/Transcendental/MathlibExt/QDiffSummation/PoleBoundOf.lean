import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBound

/-!
# Division by a power of the theta function

Archimedean step: T1 poleBound_of_holomorphic
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem poleBound_of_holomorphic [CompleteSpace E] {q c : ℂ} (hq : q ≠ 0) (hc : c ≠ 0) (d : ℤ)
    {G : ℂ → E} (hG : DifferentiableOn ℂ G {0}ᶜ) {Θ : ℂ → ℂ} (hΘ : DifferentiableOn ℂ Θ {0}ᶜ)
    (hΘ0 : ∀ z, z ≠ 0 → OffSpiral q c z → Θ z ≠ 0)
    (hΘ1 : ∀ n : ℤ, Θ (-c * q ^ n) = 0 ∧ deriv Θ (-c * q ^ n) ≠ 0) :
    PoleBound q c d fun z => Θ z ^ (-d) • G z := by
  have hΘa : ∀ z, z ≠ 0 → AnalyticAt ℂ Θ z := fun z hz =>
    hΘ.analyticAt (isOpen_compl_singleton.mem_nhds hz)
  have hGa : ∀ z, z ≠ 0 → AnalyticAt ℂ G z := fun z hz =>
    hG.analyticAt (isOpen_compl_singleton.mem_nhds hz)
  refine ⟨fun z hz => ((hΘa z hz).meromorphicAt.zpow _).smul (hGa z hz).meromorphicAt,
    fun z hz ho => ((hΘa z hz).zpow (hΘ0 z hz ho)).smul (hGa z hz), fun n => ?_⟩
  have hz : -c * q ^ n ≠ 0 := mul_ne_zero (neg_ne_zero.2 hc) (zpow_ne_zero _ hq)
  have h1 : meromorphicOrderAt (fun z => Θ z ^ (-d)) (-c * q ^ n) = ((-d : ℤ) : WithTop ℤ) := by
    have := meromorphicOrderAt_zpow (hΘa _ hz).meromorphicAt (n := -d)
    rw [order_eq_one_of_deriv_ne_zero isOpen_compl_singleton hz hΘ (hΘ1 n).1 (hΘ1 n).2,
      mul_one] at this
    exact this
  have h2 := meromorphicOrderAt_smul ((hΘa _ hz).meromorphicAt.zpow (-d)) (hGa _ hz).meromorphicAt
  refine le_trans (le_of_eq h1.symm) ((le_add_of_nonneg_right
    (hGa _ hz).meromorphicOrderAt_nonneg).trans (le_of_eq h2.symm))

end MathlibExt.QDiffSummation
