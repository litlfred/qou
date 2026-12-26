import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 49 of 111: `tendsto_of_parity`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 tendsto_of_parity
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- A sequence converges when its even and odd parts converge to the same limit. -/
theorem tendsto_of_parity {f : ℕ → ℂ} {L : ℂ} (h0 : Tendsto (fun a => f (2 * a)) atTop (𝓝 L))
    (h1 : Tendsto (fun a => f (2 * a + 1)) atTop (𝓝 L)) : Tendsto f atTop (𝓝 L) := by
  intro s hs
  obtain ⟨a, ha⟩ := eventually_atTop.1 (h0.eventually hs)
  obtain ⟨b, hb⟩ := eventually_atTop.1 (h1.eventually hs)
  refine eventually_atTop.2 ⟨2 * (a + b) + 1, fun n hn => ?_⟩
  rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
  · exact ha m (by omega)
  · exact hb m (by omega)

end QOU.QCalculus.GaroufalidisWheelerConnection
