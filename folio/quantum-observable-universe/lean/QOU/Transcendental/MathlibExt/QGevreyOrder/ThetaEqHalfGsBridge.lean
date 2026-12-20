import QOU.Transcendental.MathlibExt.QGevreyOrder.GsDegreeLeadingCoeffHalf

/-!
# `QGevreyOrder`, step 20 of 41: `theta_eq_half_gs_bridge`

Split from `QOU.Transcendental.MathlibExt.QGevreyOrder` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file,
which holds step 1. Names and namespaces are unchanged.

Archimedean step: T2 theta_eq_half_gs_bridge
-/

namespace QGevreyOrder

open Filter Topology
variable {K : Type*} [NormedField K]

/-- **[MI-3(b), sorry-free] The θ = ½·C(m,2) bridge — leading-coefficient form.**
    The single value `s = ½` is simultaneously (i) the q-Gevrey ORDER of the
    Route-B kernel (its proved `q^{m²/4}` growth, `routeB_gaussian_order_half`)
    and (ii) the leading Gaussian coefficient of the GS cumulative degree
    `C(m,2)` (`gs_degree_leading_coeff_half`).  Hence the θ-coefficient of the
    kernel exponent `q^{m²/4}` is `½·s = ½·½ = ¼`, i.e. `θ = ½·C(m,2)` at leading
    order — the compiled half of the numerical probe.

    **CORRECTED 2026-08-08 (bean `qou-slpd` item 5).** This theorem's `s = ½` is
    the Route-B kernel's q-Gevrey **order**, and the docstring used to call the
    missing piece "the RSZ slope=order theorem". There is no such theorem: the
    Newton slope is the **level** (see §MI-3(d) below — the slope-`k` family
    separates order from level, and the level tracks the slope). So this bridge
    reaches the right *number* `½` by the wrong route. The correct grounding of
    `ThetaSlopeArithmetic.c1Slope = ½` is the C1 `∞`-side **level**, which is
    `c1InfCoeff_order_two` restated via `isQGevreyLevel_of_order`. Nothing
    downstream changes — Door-i needs only that the two slope multisets differ
    (`ThetaSlopeArithmetic.newtonSlopes_c1_ne_ggm`) — but the statement below
    should be read as a numerical coincidence of two `½`s, not as a slope
    identification. -/
theorem theta_eq_half_gs_bridge :
    ∃ s : ℝ,
      (∀ q : ℝ, 1 < q → IsQGevreyOrder q s (fun n : ℕ => q ^ ((n : ℝ) ^ 2 / 4)))
      ∧ Tendsto (fun m : ℕ => ((m : ℝ) * ((m : ℝ) - 1) / 2) / (m : ℝ) ^ 2)
          atTop (𝓝 s) :=
  ⟨1 / 2, fun q hq => routeB_gaussian_order_half q hq, gs_degree_leading_coeff_half⟩

end QGevreyOrder
