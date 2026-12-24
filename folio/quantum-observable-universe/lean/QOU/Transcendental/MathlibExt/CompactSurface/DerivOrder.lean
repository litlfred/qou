import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The order of the derivative of a meromorphic function

`order_deriv`: if `f` has order `n ≠ 0` at `z`, then `f'` has order `n − 1` at `z`.

Archimedean step: T3 order_deriv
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

/-- Derivatives of meromorphic functions are meromorphic. -/
theorem meromorphicAt_deriv {f : ℂ → ℂ} {z : ℂ} (hf : MeromorphicAt f z) :
    MeromorphicAt (deriv f) z := by
  by_cases ht : meromorphicOrderAt f z = ⊤
  · obtain ⟨-, h1⟩ := deriv_factor (f := f) (g := fun _ => 0) (z := z) (n := 0) analyticAt_const
      ((meromorphicOrderAt_eq_top_iff.1 ht).mono fun w hw => by rw [hw, smul_zero])
    refine (MeromorphicAt.const 0 z).congr (h1.mono fun w hw => ?_)
    rw [hw]; simp
  · obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 ht
    obtain ⟨g, hg, -, hfg⟩ := (meromorphicOrderAt_eq_int_iff hf).1 hn.symm
    obtain ⟨h6, h1⟩ := deriv_factor hg hfg
    refine MeromorphicAt.congr (f := fun w =>
      (w - z) ^ (n - 1) • ((n : ℂ) * g w + (w - z) * deriv g w)) ?_ (h1.mono fun w hw => hw.symm)
    exact (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _).smul h6.meromorphicAt

/-- **The order of a derivative**: a function of order `n ≠ 0` has a derivative of order `n - 1`. -/
theorem order_deriv {f : ℂ → ℂ} {z : ℂ} (hf : MeromorphicAt f z) {n : ℤ} (hn : n ≠ 0)
    (h : meromorphicOrderAt f z = n) : meromorphicOrderAt (deriv f) z = (n - 1 : ℤ) := by
  obtain ⟨g, hg, hg0, hfg⟩ := (meromorphicOrderAt_eq_int_iff hf).1 h
  obtain ⟨h6, h1⟩ := deriv_factor hg hfg
  refine (meromorphicOrderAt_eq_int_iff (meromorphicAt_deriv hf)).2 ⟨_, h6, ?_, h1⟩
  simp only [sub_self, zero_mul, add_zero]
  exact mul_ne_zero (Int.cast_ne_zero.2 hn) hg0

end CompactSurface
