import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# Zero derivative and zero limit at `0⁺` force zero

Bean `qou-l4t2`. The uniqueness step of the all-weight Bernoulli jet
(`Polylog.BernoulliJet.realPolylog_exp_neg_eq_jet`, induction on the weight): a function on
`(0, b)` with zero derivative and limit `0` at `0⁺` vanishes there (mean value theorem).

The Li₃-only jet side and `DefectCalculus` assembly that used to live here are the weight-3 case
of that theorem; they are in the Recycle Bin (`fsh-guts/retired-lean/mass-theory/`).

Archimedean step: T3 eq_zero_of_deriv_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BlochDefectJetAssembly

open Filter Topology Set in
/-- A function on `(0, b)` with zero derivative and limit `0` at `0⁺` vanishes. -/
theorem eq_zero_of_deriv_zero {f f' : ℝ → ℝ} {b : ℝ}
    (hd : ∀ x ∈ Ioo 0 b, HasDerivAt f (f' x) x) (h0 : ∀ x ∈ Ioo 0 b, f' x = 0)
    (hlim : Tendsto f (𝓝[>] 0) (𝓝 0)) : ∀ x ∈ Ioo 0 b, f x = 0 := by
  intro x hx
  have hconst : ∀ y ∈ Ioo 0 x, f y = f x := by
    intro y hy
    obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope f f' hy.2
      (fun z hz => (hd z ⟨lt_of_lt_of_le hy.1 hz.1, lt_of_le_of_lt hz.2 hx.2⟩).continuousAt.continuousWithinAt)
      (fun z hz => hd z ⟨lt_trans hy.1 hz.1, lt_trans hz.2 hx.2⟩)
    rw [h0 c ⟨lt_trans hy.1 hc.1, lt_trans hc.2 hx.2⟩] at hcd
    have hne : x - y ≠ 0 := by linarith [hy.2]
    field_simp at hcd
    linarith
  have hev : f =ᶠ[𝓝[>] 0] fun _ => f x := by
    filter_upwards [Ioo_mem_nhdsGT hx.1] with y hy using hconst y hy
  have ht : Tendsto f (𝓝[>] 0) (𝓝 (f x)) := (tendsto_congr' hev).mpr tendsto_const_nhds
  exact tendsto_nhds_unique ht hlim

end BlochDefectJetAssembly
end QOU.Archimedean
