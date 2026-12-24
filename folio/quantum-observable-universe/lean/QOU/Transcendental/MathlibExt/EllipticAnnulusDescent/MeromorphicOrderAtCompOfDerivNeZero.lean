import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.TendstoNhdsNEOfDerivNeZero
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 3 of 9: `meromorphicOrderAt_comp_of_deriv_ne_zero`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 meromorphicOrderAt_comp_of_deriv_ne_zero
-/

open Filter Topology

namespace EllipticAnnulusDescent

/-- **The meromorphic order is invariant under a local biholomorphism.** If `f`
is meromorphic at `φ x`, `φ` is analytic at `x` and `φ' x ≠ 0`, then
`ord_x (f ∘ φ) = ord_{φ x} f`. -/
theorem meromorphicOrderAt_comp_of_deriv_ne_zero {f φ : ℂ → ℂ} {x : ℂ}
    (hf : MeromorphicAt f (φ x)) (hφ : AnalyticAt ℂ φ x) (hd : deriv φ x ≠ 0) :
    meromorphicOrderAt (f ∘ φ) x = meromorphicOrderAt f (φ x) := by
  have hT := tendsto_nhdsNE_of_deriv_ne_zero hφ hd
  have hfc : MeromorphicAt (f ∘ φ) x := hf.comp_analyticAt hφ
  cases hn : meromorphicOrderAt f (φ x) with
  | top =>
    rw [meromorphicOrderAt_eq_top_iff] at hn ⊢
    exact hT.eventually hn
  | coe n =>
    obtain ⟨u, hu, hu0, hfu⟩ := (meromorphicOrderAt_eq_int_iff hf).mp hn
    obtain ⟨h, han, hne, heq⟩ := exists_sub_eq_mul_of_deriv_ne_zero hφ hd
    rw [meromorphicOrderAt_eq_int_iff hfc]
    refine ⟨fun z => h z ^ n * u (φ z), ?_, ?_, ?_⟩
    · exact (han.zpow hne).mul (hu.comp_of_eq hφ rfl)
    · exact mul_ne_zero (zpow_ne_zero _ hne) hu0
    · filter_upwards [hT.eventually hfu] with z hz
      simp only [Function.comp_apply, hz, heq z, smul_eq_mul, mul_zpow]
      ring

end EllipticAnnulusDescent
