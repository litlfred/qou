import QOU.Transcendental.Confinement.SU3Coupling
import QOU.Transcendental.Confinement.TimeLayerAreaLaw

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` in four dimensions for `0 ≤ β ≤ 3/10`

Wilson weight `exp ((β / 3) Re tr U)` on every finite set `Λ` of plaquettes of the four-dimensional
cubic lattice. The Wilson loop of the `Rt × Rx` rectangle, `Rx ≥ 1`, is at most

  `3 (2 (3β) ^ (Rx - 1) / (1 - 3β)) ^ Rt`   (`su3_time_layer_area_law`).

Each plaquette has an influence of at most `β / 2` (`tiltRange`, `wilsonCouplingOf`), and a time link
has at most six neighbours in its layer, so `α = 3β ≤ 9/10`. The constants do not depend on `Λ`. For
`β ≤ 1/5` the same proof with `wilsonCoupling` gives `5β/3` in place of `3β`. The earlier bound
`su3_wilson_area_law` needs `β ≤ 1/12`.

Nothing is claimed for weak coupling or for the continuum limit.

Archimedean step: T3 `su3_time_layer_area_law`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Area law for `SU(3)` in four dimensions**, for `0 ≤ β ≤ 3/10`. -/
theorem su3_time_layer_area_law (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] {ε : Fin 2 → T} (hε : ∀ k, ε k ≠ 0) {β : ℝ} (hβ : 0 ≤ β)
    (hβ' : β ≤ 3 / 10) (Λ : Finset (Cell T (Fin 2))) (Rt : ℕ) {Rx : ℕ} (hR : 1 ≤ Rx) :
    |linkIntegral (Edge T (Fin 2)) (SU V) ((∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1)) *
        ofHol (reTr V) (rword T (Fin 2) Rt Rx))| ≤
      3 * (2 * ((3 * β) ^ (Rx - 1) / (1 - 3 * β))) ^ Rt *
        linkIntegral (Edge T (Fin 2)) (SU V) (∏ q ∈ Λ, ofHol (wilson V β) (pword ε q.1)) := by
  have e : β / 2 * ((2 * Fintype.card (Fin 2) + 2 : ℕ) : ℝ) = 3 * β := by
    rw [Fintype.card_fin]; push_cast; ring
  have h := time_layer_area_law (centre h3).1 (wilsonCouplingOf h3 hε ((tiltRange hβ).2 hβ')) (by rw [e]; linarith)
    (fun g => (SU3TraceBound.re_trace_bounds h3 (op g) g.1.2 g.2).2) (centre h3).2 Λ Rt hR
  rwa [e] at h

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
