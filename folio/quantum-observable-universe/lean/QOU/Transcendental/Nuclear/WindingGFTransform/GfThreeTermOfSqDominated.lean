import QOU.Transcendental.Nuclear.WindingGFTransform.SummableWindingOfSqDominated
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
# `WindingGFTransform`, step 7 of 8: `gf_three_term_of_sq_dominated`

Split from `QOU.Transcendental.Nuclear.WindingGFTransform` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gf_three_term_of_sq_dominated
-/

namespace QOU.QBeta.WindingGFTransform
open Complex

open QOU.QBeta.PhiBSArgumentIdentification in
/-- **Capstone: the three-term functional equation holds at EVERY `w ≠ 0`**
for square-dominated winding rows — the `gf_three_term` `HasSum`
hypotheses are discharged by entirety, so the relation among the `tsum`s
holds on all of `ℂ*` with no continuation. -/
theorem gf_three_term_of_sq_dominated {s : ℝ} (hs : 0 < s)
    {I : ℤ → ℤ → ℝ} [A : FourOneIndexAnnihilated s I]
    (hdom : ∀ m' : ℤ, ∃ C ρ, 0 ≤ C ∧ 0 < ρ ∧ ρ < 1 ∧
      ∀ e : ℤ, |I m' e| ≤ C * ρ ^ e.natAbs ^ 2)
    {m : ℤ} {w : ℂ} (hw : w ≠ 0) :
    (-(s : ℂ) ^ (m + 1) * w + (s : ℂ) ^ (-m - 1) * w⁻¹)
        * (∑' e : ℤ, (I (m - 1) e : ℂ) * (w / (s : ℂ)) ^ e)
      + (-(s : ℂ) ^ (3 * m) * w ^ (3 : ℤ) + (s : ℂ) ^ (2 * m) * w ^ (2 : ℤ)
          + (s : ℂ) ^ (m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w
          - (s : ℂ) ^ (-m - 2) * ((s : ℂ) ^ (4 : ℤ) + (s : ℂ) ^ (2 : ℤ) + 1) * w⁻¹
          - (s : ℂ) ^ (-(2 * m)) * w ^ (-2 : ℤ)
          + (s : ℂ) ^ (-(3 * m)) * w ^ (-3 : ℤ))
        * (∑' e : ℤ, (I m e : ℂ) * w ^ e)
      + (-(s : ℂ) ^ (m - 1) * w + (s : ℂ) ^ (-m + 1) * w⁻¹)
        * (∑' e : ℤ, (I (m + 1) e : ℂ) * ((s : ℂ) * w) ^ e) = 0 := by
  have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hs)
  obtain ⟨C1, ρ1, hC1, hρ10, hρ11, hb1⟩ := hdom (m - 1)
  obtain ⟨C2, ρ2, hC2, hρ20, hρ21, hb2⟩ := hdom m
  obtain ⟨C3, ρ3, hC3, hρ30, hρ31, hb3⟩ := hdom (m + 1)
  have hdn := (summable_winding_of_sq_dominated hC1 hρ10 hρ11 hb1
    (w := w / (s : ℂ)) (div_ne_zero hw hs0)).hasSum
  have hm := (summable_winding_of_sq_dominated hC2 hρ20 hρ21 hb2
    (w := w) hw).hasSum
  have hup := (summable_winding_of_sq_dominated hC3 hρ30 hρ31 hb3
    (w := (s : ℂ) * w) (mul_ne_zero hs0 hw)).hasSum
  exact gf_three_term hs hw hm hdn hup

end QOU.QBeta.WindingGFTransform
