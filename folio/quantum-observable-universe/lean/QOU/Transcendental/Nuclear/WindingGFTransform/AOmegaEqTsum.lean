import QOU.Transcendental.Nuclear.WindingGFTransform.PairedWindowSumUnitSheetImZero
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Field
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.ExistsCsVanishing

/-!
# `WindingGFTransform`, step 4 of 8: `A_omega_eq_tsum`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 A_omega_eq_tsum
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

open QOU.QBeta.PhiBSArgumentIdentification in
/-- **Winding-refined Stokes channel** (bean qou-awpk Lean item): the Stokes
coefficient carried per winding class `e ∈ ℤ` (the GGM peacock lattice; for
4₁ the extracted family is `I(0,e)` of the qou-awpk probe), amphichirally
symmetric, whose total is the base channel's constant `A_ω` — i.e. the
constant-A_ω channel is the `w = 1` (complete-structure) evaluation of the
winding family. -/
class SDeformedVolumeChannelWinding (S : ℝ → ℝ)
    extends SDeformedVolumeChannel S where
  /-- The per-winding-class Stokes coefficient family. -/
  A_family : ℤ → ℝ
  /-- Amphichiral symmetry of the family (4₁: `I(0,e) = I(0,−e)`). -/
  A_family_symm : ∀ e : ℤ, A_family (-e) = A_family e
  /-- The base channel's constant is the `w = 1` total of the family. -/
  A_total : HasSum A_family A_ω

open QOU.QBeta.PhiBSArgumentIdentification in
/-- The constant Stokes coefficient of a winding-refined channel is the
`tsum` of its winding family (derived from the `HasSum` field). -/
theorem A_omega_eq_tsum (S : ℝ → ℝ)
    [ch : SDeformedVolumeChannelWinding S] :
    ch.A_ω = ∑' e : ℤ, ch.A_family e :=
  (ch.A_total.tsum_eq).symm
end QOU.QBeta.WindingGFTransform
