import QOU.Transcendental.Zeta.WeilPositivity.ZeroMultEqZero

/-!
# Where the multiplicity is nonzero

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 zeroMult_ne_zero_iff
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Set

/-- The multiplicity is nonzero exactly at the zeros of `ξ`. -/
theorem zeroMult_ne_zero_iff {ρ : ℂ} : zeroMult ρ ≠ 0 ↔ riemannXi ρ = 0 := by
  have ha : AnalyticOnNhd ℂ riemannXi univ := fun z _ => differentiable_riemannXi.analyticAt z
  refine ⟨fun h => by_contra fun h' => h (zeroMult_eq_zero h'), fun h => ?_⟩
  have h0 : analyticOrderAt riemannXi 0 ≠ ⊤ := by
    rw [(ha 0 trivial).analyticOrderAt_eq_zero.mpr (by rw [riemannXi_zero]; norm_num)]
    exact ENat.zero_ne_top
  have ht := ha.analyticOrderAt_ne_top_of_isPreconnected isPreconnected_univ trivial
    (mem_univ ρ) h0
  rw [zeroMult, analyticOrderNatAt, Ne, ENat.toNat_eq_zero, not_or]
  exact ⟨(ha ρ trivial).analyticOrderAt_ne_zero.mpr h, ht⟩

end QOU.Transcendental.Zeta.Weil
