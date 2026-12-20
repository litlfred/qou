import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.Taylor47Hf0Cd

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 19 of 38: `Taylor47.hev`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.hev
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

lemma Taylor47.hev : (fun q => Taylor47.f0 q * Taylor47.Df q) =ᶠ[𝓝 1] Taylor47.Nf := by
  have hcont : Continuous Taylor47.Df := by unfold Taylor47.Df; fun_prop
  have hne : ∀ᶠ q in 𝓝 1, Taylor47.Df q ≠ 0 := hcont.continuousAt.eventually_ne Taylor47.hDf1_ne
  filter_upwards [hne] with q hq
  show Taylor47.f0 q * Taylor47.Df q = Taylor47.Nf q
  rw [show Taylor47.f0 q = Taylor47.Nf q / Taylor47.Df q from rfl, div_mul_cancel₀ _ hq]
end QBetaTaylorOrders47
end QOU.BraidKnot
