import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.TendstoPowMulIff

/-!
# `ℓ(nP)` in the function field: `order_of_isBigO`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 order_of_isBigO
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

/-- Bounded growth and orders. -/
theorem order_of_isBigO {g : ℂ → ℂ} {z : ℂ} (hd : ∀ᶠ w in 𝓝[≠] z, DifferentiableAt ℂ g w)
    (h : (fun w => (w - z) ^ n * g w) =O[𝓝[≠] z] fun _ => (1 : ℂ)) :
    MeromorphicAt g z ∧ ((-(n : ℤ) : ℤ) : WithTop ℤ) ≤ meromorphicOrderAt g z := by
  set G : ℂ → ℂ := fun w => (w - z) ^ n * g w with hG
  have hGd : ∀ᶠ w in 𝓝[≠] z, DifferentiableAt ℂ G w := hd.mono fun w hw =>
    ((differentiableAt_id.sub_const z).pow n).mul hw
  have hb : IsBoundedUnder (· ≤ ·) (𝓝[≠] z) fun w => ‖G w - G z‖ := by
    have h1 : (fun w => G w - G z) =O[𝓝[≠] z] fun _ => (1 : ℂ) :=
      h.sub (isBigO_const_const _ one_ne_zero _)
    exact (isBigO_one_iff ℂ).1 h1
  have ht := Complex.tendsto_limUnder_of_differentiable_on_punctured_nhds_of_bounded_under hGd hb
  set c := limUnder (𝓝[≠] z) G
  have hu : ∀ᶠ w in 𝓝[≠] z, Function.update G z c w = G w :=
    eventually_nhdsWithin_of_forall fun w hw => Function.update_of_ne hw _ _
  have hGm : MeromorphicAt G z := by
    refine MeromorphicAt.congr (AnalyticAt.meromorphicAt
      (Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt ?_
        (continuousAt_update_same.2 ht))) hu
    filter_upwards [hGd, self_mem_nhdsWithin] with w h1 h2
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [isOpen_compl_singleton.mem_nhds h2] with v hv
    exact Function.update_of_ne hv _ _
  have hgm : MeromorphicAt g z := by
    have h1 : MeromorphicAt (fun w : ℂ => (w - z) ^ (-(n : ℤ))) z :=
      ((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow _
    refine (h1.mul hGm).congr ?_
    filter_upwards [self_mem_nhdsWithin] with w hw
    have h2 : w - z ≠ 0 := sub_ne_zero.2 hw
    change (w - z) ^ (-(n : ℤ)) * ((w - z) ^ n * g w) = g w
    rw [zpow_neg, zpow_natCast, inv_mul_cancel_left₀ (pow_ne_zero _ h2)]
  exact ⟨hgm, (tendsto_pow_mul_iff hgm).1 ⟨c, ht⟩⟩

end CompactSurface
