import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.ExistsLocal
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.IsLkOfLink
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.KnotPairSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology.PathConnectedOff

/-!
# Additive functions of loops in the complement of a two-component link: `exists_meridians`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology`.

Archimedean step: T2 `exists_meridians`

-- Ref: J. W. Alexander, *A proof and extension of the Jordan–Brouwer separation theorem*, Trans. AMS 23 (1922); [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

/-- Loops with the linking numbers `(0, 1)` and `(1, 0)`. -/
theorem exists_meridians {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {P Q : PathHom (Off X Y) ℤ} (H : IsLk X Y r P Q) (b : Off X Y) :
    (∃ c : Path b b, P.val c = 0 ∧ Q.val c = 1) ∧ ∃ c : Path b b, P.val c = 1 ∧ Q.val c = 0 := by
  haveI := pathConnected_off h
  have mv : ∀ {a : Off X Y} (m : Path a a), ∃ c : Path b b, P.val c = P.val m ∧ Q.val c = Q.val m := fun {a} m => by
    let β : Path b a := PathConnectedSpace.somePath b a
    exact ⟨(β.trans m).trans β.symm, by rw [P.trans, P.trans, P.symm]; ring, by rw [Q.trans, Q.trans, Q.symm]; ring⟩
  have sw : Off X Y = Off Y X := by ext z; exact and_comm
  obtain ⟨_, _, h1⟩ := exists_local h rfl 0
  obtain ⟨_, _, h2⟩ := exists_local h.symm sw 0
  obtain ⟨a, m, -, ⟨c, c1, c2, c3, c4⟩, -⟩ := h1 univ univ_mem
  obtain ⟨a', m', -, ⟨c', c1', c2', c3', c4'⟩, -⟩ := h2 univ univ_mem
  obtain ⟨e1, e2⟩ := H.of_link h hr m c1.closedCurve c2 c4 c3
  obtain ⟨e1', e2'⟩ := H.of_link h hr m' c1'.closedCurve c2' c3' c4'
  obtain ⟨d, d1, d2⟩ := mv m
  obtain ⟨d', d1', d2'⟩ := mv m'
  exact ⟨⟨d, d1.trans e1, d2.trans e2⟩, d', d1'.trans e1', d2'.trans e2'⟩

end QOU.TripleLinking
