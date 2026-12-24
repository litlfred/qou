/-
# γγ production forces at least two crossing strands per bond, so the range is at most λ/2

`qou-jn4w`, the nuclear surface thickness. Probe D12
(`docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md`) takes the surface range
`λ̄_π/2` from production's strand-pair rule (`p = 2`) and the owner-ruled
`CrossingStrandBondRangeHypothesis` (`strands_compose`). This file shows the pair is not only a
production choice: the owner's γγ word-selection ruling already forces it.

* `gammaGamma_length_even` (sorry-free, imported): every γγ-produced word has even length, so a
  nonempty γγ bond crosses at least two strands, and a single-strand bond is never γγ.
* Under the named hypothesis, a bond with `k` crossing strands at separation `r` carries
  `(amp r)^k = amp (k • r)`. Combined: every nonempty γγ bond is at most the two-strand
  amplitude `amp (2 • r)`, i.e. its leading range is at most `lam / 2`.

Conditional on `CrossingStrandBondRangeHypothesis` (no new class). Generic ordered field; no `ℝ`.
-/
import Mathlib.Tactic
import QOU.Nuclear.GammaGammaSelectedDeltaVanishes
import QOU.Nuclear.CrossingStrandBondRange

namespace QOU.Nuclear.BondStrandDecay

open QOU.Mass.GammaGammaWordSelection QOU.Nuclear.CrossingStrandBondRange

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
  {lam : F} [h : CrossingStrandBondRangeHypothesis F lam]

/-- A one-crossing bond is never γγ-produced (odd length). -/
theorem single_strand_not_gammaGamma (c : Crossing) : ¬ GammaGammaWord [c] :=
  QOU.QBeta.GammaGammaDelta.not_gammaGamma_of_odd_length (by simp)

/-- A nonempty γγ bond crosses at least two strands. -/
theorem two_le_length_of_gammaGamma {w : Word} (hw : GammaGammaWord w) (hne : w ≠ []) :
    2 ≤ w.length := by
  obtain ⟨k, hk⟩ := QOU.QBeta.GammaGammaDelta.gammaGamma_length_even hw
  have : w.length ≠ 0 := fun h0 => hne (List.eq_nil_of_length_eq_zero h0)
  omega

/-- **A nonempty γγ bond is at most the two-strand amplitude.** With one strand's amplitude
`amp r ≤ 1` per crossing, the bond carries `amp (w.length • r) ≤ amp (2 • r)`. (`amp r ≤ 1` holds
for every continuous solution; over a general ordered field it is kept as a hypothesis.) -/
theorem gammaGamma_bond_le_two_strand {w : Word} (hw : GammaGammaWord w) (hne : w ≠ [])
    (r : F) (hr : 0 ≤ r) (hle : h.amp r ≤ 1) : h.amp (w.length • r) ≤ h.amp (2 • r) := by
  rw [amp_nsmul r hr, amp_nsmul r hr]
  exact pow_le_pow_of_le_one (h.amp_pos r hr).le hle (two_le_length_of_gammaGamma hw hne)

/-- At the range itself no extra hypothesis is needed: a nonempty γγ bond at separation `lam`
is strictly below one and at most the two-strand amplitude `amp (2 • lam)`. -/
theorem gammaGamma_bond_at_range {w : Word} (hw : GammaGammaWord w) (hne : w ≠ []) :
    h.amp (w.length • lam) ≤ h.amp (2 • lam) ∧ h.amp (w.length • lam) < 1 :=
  ⟨gammaGamma_bond_le_two_strand hw hne lam h.lam_pos.le h.amp_lam_lt_one.le,
   amp_range_pow_lt_one _ (by have := two_le_length_of_gammaGamma hw hne; omega)⟩

end QOU.Nuclear.BondStrandDecay
