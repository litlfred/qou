import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.KpointClaspFactor
import BraidKnotOctonion.WhiteheadLemma1RootOfUnity
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLinkScaffold

/-!
# vdV Lemma 1 for the Whitehead link: evaluation at the Kashaev point

Transcendental companion of `BraidKnotOctonion/WhiteheadLemma1RootOfUnity.lean`, which
states van der Veen's generic-`t` formula `vdvWhiteheadLinkJones` algebraically. This
file evaluates it at `s = e^{πi/N}` and proves the value is exactly
`whiteheadLinkKashaev N` (`vdvWhiteheadLinkJones_at_kashaev_point`), sorry-free.
Split out under the strangler pattern (bean `qou-dk7p`): the exponential lives here,
the algebra stays outside `QOU/Transcendental/`.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1

This file is split into a chain under `WhiteheadLemma1RootOfUnityKashaev/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.Knot.FigureEightVolume
open Real Complex

theorem sum_range_succ_cast (n : ℕ) :
    ∑ j ∈ Finset.range n, (((j : ℤ) + 1 : ℤ) : ℝ) = (n : ℝ) * (n + 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; push_cast; ring
end QOU.Knot.FigureEightVolume
