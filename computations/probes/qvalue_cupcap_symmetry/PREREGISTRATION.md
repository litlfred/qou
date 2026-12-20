# Preregistration: do the corpus's own isospin terms close the ⁶He → ⁶Li gap?

Written 2026-12-19, before any number below was computed.

## Why

The order-free cup-cap readout (PR 15997, `qvalue_cupcap_a3/`, `qvalue_cupcap_a6/`) gives
Q(⁶He → ⁶Li) between −0.39 and −0.77 MeV on the prism graph, against 3.505 MeV measured. The
A = 3 mirror pair does not show the gap, because |N − Z| = 1 on both sides. The bond network
carries no T = 1 / T = 0 difference. The corpus already wires isospin terms into production
binding (bean qou-8d6i §3o, §3x). The question here is only whether one of them, added to the
cup-cap readout as it stands, closes the A = 6 gap. Nothing is fitted, scanned or selected.

## Arms (each a corpus object, read from the corpus code, no new constant)

- **K-FCC**: continuous kinetic term −a_kin (N − Z)²/A, a_kin = ε_F/3 at the FCC bond-network
  density, r0 = (3/(4π√2))^(1/3) (3/2) λ̄_π (owner tap 2026-12-04; `pauli_ladder_conditional.py`).
- **K-sphere**: the same at r0 = λ̄_π, the production light branch (`a_kin_k2`, bean qou-8d6i §3x).
- **L**: the discrete Pauli ladder of conj:pauli-ladder-fermi-spacing, E(n) = d m(m−1) or d m²,
  d = 8 ε_F / (3A) at FCC density, with the SU(4) odd-odd N = Z label (+d/2) as wired
  (`pauli_ladder_conditional.ladder_shift`).
- **L0**: the same ladder without the odd-odd label.
- **P**: the T = 1 like-pair bonus −U₁ ln μ₊ per completed like pair (`t1_pair_bonus`), added to L.

ε_F uses m_N = (m_p + m_n)/2 from `canonical_mass`. Each arm is added to every cup-cap row
(prism; positive and negative lifts; over and under transport; primary and uniform arms) with
both Coulomb bases.

## Predictions, fixed now

- **S1.** Every arm cancels exactly on ³H → ³He (|N − Z| = 1 on both sides, ladder symmetric).
- **S2.** The continuous arms move ΔB_s(⁶Li − ⁶He) by +2a_kin/3; with a_kin near 8 and 12 MeV
  that is roughly +5 and +8 MeV, so they are expected to OVERSHOOT the measured Q.
- **S3.** The discrete ladder L0 does not move the A = 6 readout (E(4) + E(2) = E(3) + E(3)), and
  L moves it the wrong way by d/2; P moves it the wrong way by one pair bonus.
- **S4 (the test).** The gap counts as closed by an arm only if |Q_model − 3.505| < 0.5 MeV on
  the primary arm, over transport, for both Coulomb bases. Expected: no arm passes.

A T(T+1)/A coefficient that would close the gap is printed as a diagnostic only. It is a number
read off the data, not a prediction, and is never added to a row.

## Amendment 1 (2026-12-19, after the first run, before this arm was computed)

The first run found no arm closes the gap and named the missing object: the T = 0 pn pair that
binds ⁶Li. The corpus has its interface scalar: prop:isospin-singlet-binds-more gives
μ₋ = (q − z)/(q + q⁻¹) beside the triplet μ₊ that conj:t1-interface-pairing turns into the
like-pair bonus P = −U₁ ln μ₊. One new arm, by direct analogy, and labelled a Reading:

- **L0 + P + P0**: ladder without the odd-odd label, like-pair bonus P per completed like pair,
  plus a singlet pair bonus P0 = −U₁ ln μ₋ for each odd-odd N = Z nucleus (its unpaired p and n
  pair in the T = 0 channel). Same U₁ and q₀ as `t1_pair_bonus`; nothing chosen.

While writing this I estimated P0 by hand at about 6 MeV, so the arm is not blind to its rough
size. Predicted, from that estimate: Q(⁶He → ⁶Li) near 4.4 MeV on the over/primary rows, i.e.
the arm overshoots by about 1 MeV and fails S4. S1 still holds (no odd-odd N = Z nucleus at A = 3).

## Amendment 2 (2026-12-19, before this check was run): the odd-odd label on wired Q rows

The first run found that the wired odd-odd SU(4) label charges a T = 0 odd-odd N = Z daughter a
|N − Z| = 2 cost. Check where that reaches scored rows: the composite Q_β⁻ rows of
`pauli_ladder_conditional.py` ("conditional" and "conditional_pair"), for every measured β⁻
transition whose daughter is odd-odd N = Z (in AME2020 with Q > 10 keV: ⁶He, ¹⁰Be, ¹⁴C as
parents). For each, report the wired Q, the same Q without the label (which raises it by
ε_F · 4/(3A)), and with the label replaced by the singlet pair bonus P0. Measurement only:
nothing in production changes. No outcome is predicted beyond the size of the label shift
(7.78, 4.67, 3.34 MeV at A = 6, 10, 14).
