import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The order of the derivative of a meromorphic function: `deriv_factor`

One step towards `order_deriv`; see `DerivOrder.lean`.

Archimedean step: T3 deriv_factor
-/

set_option autoImplicit false
open Filter Topology

namespace CompactSurface

/-- The derivative of a function of finite order, near the point. -/
theorem deriv_factor {f g : ℂ → ℂ} {z : ℂ} {n : ℤ} (hg : AnalyticAt ℂ g z)
    (hfg : ∀ᶠ w in 𝓝[≠] z, f w = (w - z) ^ n • g w) :
    AnalyticAt ℂ (fun w => (n : ℂ) * g w + (w - z) * deriv g w) z ∧
      ∀ᶠ w in 𝓝[≠] z, deriv f w = (w - z) ^ (n - 1) • ((n : ℂ) * g w + (w - z) * deriv g w) := by
  refine ⟨(analyticAt_const.mul hg).add ((analyticAt_id.sub analyticAt_const).mul hg.deriv), ?_⟩
  have h2 : ∀ᶠ w in 𝓝[≠] z, ∀ᶠ v in 𝓝 w, f v = (v - z) ^ n • g v := by
    have h3 := eventually_eventually_nhdsWithin.2 hfg
    filter_upwards [h3, self_mem_nhdsWithin] with w hw hwz
    have h4 : ∀ᶠ v in 𝓝[{z}ᶜ] w, f v = (v - z) ^ n • g v := hw
    rwa [nhdsWithin_eq_nhds.2 (isOpen_compl_singleton.mem_nhds hwz)] at h4
  filter_upwards [h2, self_mem_nhdsWithin,
    (hg.eventually_analyticAt.filter_mono nhdsWithin_le_nhds)] with w hw hwz hgw
  have hwz' : w - z ≠ 0 := sub_ne_zero.2 hwz
  rw [Filter.EventuallyEq.deriv_eq hw]
  have h4 : HasDerivAt (fun v : ℂ => (v - z) ^ n) ((n : ℂ) * (w - z) ^ (n - 1)) w := by
    have := (hasDerivAt_zpow n (w - z) (.inl hwz')).comp_sub_const w z
    exact this
  have h5 := h4.smul hgw.differentiableAt.hasDerivAt
  refine h5.deriv.trans ?_
  simp only [smul_eq_mul]
  rw [zpow_sub_one₀ hwz']
  field_simp
  ring

end CompactSurface
