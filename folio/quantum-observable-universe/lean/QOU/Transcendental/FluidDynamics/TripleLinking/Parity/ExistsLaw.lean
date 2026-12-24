import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.CharQSh2
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwShift
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwStep
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwUnlinked
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.ExistsRings

/-!
# The comparison of two links is even: `exists_law`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `exists_law`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- **The comparison degree in general**: a formula with the integers `ζ`, `ζ'` and two even numbers `i`, `j`. -/
theorem exists_law (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    (b : Off X Y) (b' : Off X' Y') : ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ i j : ℤ, 2 ∣ i ∧ 2 ∣ j ∧ ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c →
        BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q → IsConjTwist D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨m, n, hm, hn, -, ⟨k1, l1, o1⟩, -, k2, l2, o2⟩ := exists_rings h hr
  obtain ⟨m', n', hm', hn', -, ⟨k1', l1', o1'⟩, -, k2', l2', o2'⟩ := exists_rings h' hr'
  refine evTw_step hD h h' hr hr' hm hn hm' hn' ?_ ?_ b b'
  · have := ((evTw_unlinked hD k1 k1' l1 l1' o1 o1').shift hD).shift hD
    rwa [charQ_sh2, charQ_sh2] at this
  · have := (evTw_unlinked hD k2 k2' l2 l2' o2 o2').shift hD
    rwa [charQ_sh, charQ_sh] at this

end QOU.TripleLinking
