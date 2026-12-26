import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwEven
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwSame
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.EvTwTrans
import QOU.Transcendental.FluidDynamics.TripleLinking.Parity.ExistsPairData

/-!
# The comparison of two links is even: `evTw_step`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Parity`.

Archimedean step: T2 `evTw_step`

-- Ref: [dgkmsv2009] Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

/-- The step: it is enough to compare the loops that link one of the two knots once. -/
lemma evTw_step (hD : IsDegree D) {X Y X' Y' : ℝ → S3} (h : KnotPair X Y) (h' : KnotPair X' Y') {r : ℤ} (hr : IsLink X Y r) (hr' : IsLink X' Y' r)
    {m n m' n' : ℝ → S3} (hm : OffLoop X Y r m 0 1) (hn : OffLoop X Y r n 1 0) (hm' : OffLoop X' Y' r m' 0 1) (hn' : OffLoop X' Y' r n' 1 0)
    (e1 : EvTw D (charQ X Y m) (charQ X' Y' m')) (e2 : EvTw D (charQ X Y n) (charQ X' Y' n')) (b : Off X Y) (b' : Off X' Y') :
    ∃ (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) (P' Q' : PathHom (Off X' Y') ℤ) (ζ' : (ℝ → S3) → ℤ),
      IsLoopInv X Y r D b P Q ζ ∧ IsLoopInv X' Y' r D b' P' Q' ζ' ∧ ∃ i j : ℤ, 2 ∣ i ∧ 2 ∣ j ∧ ∀ {c c' : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c →
        BaseLoop X' Y' b' c' → LoopDegs X Y r c p q → LoopDegs X' Y' r c' p q → IsConjTwist D (charQ X Y c) (charQ X' Y' c') (ζ c - ζ' c' + (q * i + p * j)) := by
  obtain ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', cx, cy, cx', cy', i, j, hx, hy, hx', hy', ti, tj, law⟩ := exists_pair_data hD h h' hr hr' b b'
  have a1 := ((evTw_same hD h hr hx hm).trans hD e1).trans hD (evTw_same hD h' hr' hm' hx')
  have a2 := ((evTw_same hD h hr hy hn).trans hD e2).trans hD (evTw_same hD h' hr' hn' hy')
  exact ⟨P, Q, ζ, P', Q', ζ', hζ, hζ', i, j, a1.even hD hx.degs ti, a2.even hD hy.degs tj, law⟩

end QOU.TripleLinking
