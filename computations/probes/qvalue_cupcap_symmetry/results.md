# Results: corpus isospin terms on the cup-cap Q readout

Preregistration: `PREREGISTRATION.md` (commit f7092f530), written before any number here.
Run: `qvalue_cupcap_symmetry_probe.py`; full output `qvalue_cupcap_symmetry.out.json` / `.out.txt`.

Constants (corpus formulas, m_N from `canonical_mass`): ε_F(FCC) 35.0231, a_kin(FCC) 11.6744;
ε_F(sphere, r0 = λ̄_π) 24.0695, a_kin(sphere) 8.0232; like-pair bonus P 1.2785 MeV.

## Shift in B(daughter) − B(parent), MeV

| arm | ³H → ³He | ⁶He → ⁶Li |
|---|---|---|
| K-FCC −a_kin(N−Z)²/A | 0 | +7.7829 |
| K-sphere (production light branch) | 0 | +5.3488 |
| L Pauli ladder with the odd-odd SU(4) label | 0 | −7.7829 |
| L0 ladder without the label | 0 | 0 |
| L + P like-pair bonus | 0 | −9.0614 |

## Q(⁶He → ⁶Li), primary arm, over transport (measured 3.5051)

| lift, Coulomb basis | cup-cap alone | K-FCC | K-sphere | L | L0 | L+P |
|---|---|---|---|---|---|---|
| positive, site sum | −0.664 | 7.119 | 4.685 | −8.447 | −0.664 | −9.726 |
| positive, production q₀² | −0.768 | 7.014 | 4.580 | −8.551 | −0.768 | −9.830 |
| negative, site sum | −0.644 | 7.139 | 4.705 | −8.427 | −0.644 | −9.706 |
| negative, production q₀² | −0.748 | 7.034 | 4.600 | −8.531 | −0.748 | −9.810 |

## Predictions

| prediction | outcome |
|---|---|
| S1 every arm cancels on ³H → ³He | holds, exactly |
| S2 the continuous arms overshoot | holds: +5.35 and +7.78 MeV, Q 4.6–4.7 and 7.0–7.1 |
| S3 L0 does not move A = 6; L and P move it the wrong way | holds: L −7.78 (= −d/2, d = 8ε_F/18), P −1.28 more |
| S4 an arm closes the gap to within 0.5 MeV | **no arm passes**. Nearest is K-sphere, 1.1–1.2 MeV high |

## Reading

1. **No corpus isospin term closes the gap.** The continuous Fermi-gas term points the right way
   and overshoots (by 1.1 MeV at sphere density, 3.5 MeV at FCC density). The discrete ladder,
   which is the form the corpus wires as Conditional rows (`pauli_ladder_conditional.py`,
   conj:pauli-ladder-fermi-spacing), points the wrong way.
2. **Why the ladder points the wrong way.** On the ladder E(4) + E(2) = E(3) + E(3), so the
   Fermi filling alone sees no difference between ⁶He and ⁶Li. The wired odd-odd rule then
   charges ⁶Li (N = Z = 3) the asymmetry cost of a |N − Z| = 2 nucleus, d(2P)²/8 with P = 1.
   The measured ⁶Li is 2.73 MeV *more* bound than ⁶He. Its ground state is T = 0, and what
   binds it is the T = 0 pn pair, which neither the ladder nor the bond network contains.
3. **This matters beyond A = 6.** Every β⁻ decay from a T = 1 even-even parent into an odd-odd
   N = Z daughter goes through the same rule, ¹⁴C → ¹⁴N included. Bean qou-8d6i §3x records a
   +1503 % Q miss on ¹⁴C in the production light branch. Whether that miss shares this cause
   is not tested here.
4. **Diagnostic only.** A −c T(T+1)/A term would close the over/primary rows at c = 12.45–12.82
   MeV. That number is read off the measured Q, so it is a fit, is not added to any row, and its
   nearness to a_kin(FCC) = 11.67 is not evidence of anything.

Scope (a): this tests whether existing corpus terms close the gap as they stand. It does not
show that no derivation can.

## Amendment 1 result: singlet pair arm L0 + P + P0

P0 = −U₁ ln μ₋ = 6.2878 MeV (μ₋ from prop:isospin-singlet-binds-more, same U₁ and q₀ as the
like-pair bonus P = 1.2785). Shift in B(⁶Li) − B(⁶He): 0 (ladder) − 1.2785 (one fewer like pair)
+ 6.2878 (one singlet pair) = +5.0093 MeV. Cancels on A = 3.

| lift, Coulomb basis | Q, L0 + P + P0 |
|---|---|
| positive, site sum | 4.345 |
| positive, production q₀² | 4.241 |
| negative, site sum | 4.365 |
| negative, production q₀² | 4.261 |

As predicted, it overshoots, by 0.74–0.86 MeV, and fails S4. It is the nearest of the six arms
and the only one that names the T = 0 pair the first run found missing. One check against it:
P0 = 6.29 MeV is almost three times the deuteron binding (2.22 MeV), so read as a per-pair
binding it is too large on its own. It is a Reading by analogy with conj:t1-interface-pairing,
with no Lean class, and is not wired anywhere.

## Amendment 2 result: the odd-odd label on the wired composite Q_β⁻ rows

`odd_odd_label_rows.py` rebuilds the wired rows of `pauli_ladder_conditional.py` for the three
measured β⁻ transitions into odd-odd N = Z daughters. Q in MeV:

| parent | measured | production | conditional (wired) | no label | conditional + pair (wired) | + pair, no label | + pair, P0 for label |
|---|---|---|---|---|---|---|---|
| ⁶He | 3.505 | 4.995 | −2.788 | 4.995 | −4.066 | 3.717 | 10.004 |
| ¹⁰Be | 0.557 | −1.250 | −5.920 | −1.250 | −7.199 | −2.529 | 3.759 |
| ¹⁴C | 0.156 | −1.934 | −5.269 | −1.934 | −6.548 | −3.212 | 3.076 |

1. The label lowers Q by ε_F·4/(3A) (7.78, 4.67, 3.34 MeV) and turns all three wired rows
   endothermic. Without it, ⁶He's conditional-plus-pair row reads 3.72 against 3.505.
2. ¹⁰Be and ¹⁴C stay endothermic even without the label: the production binding already gets them
   wrong (−1.25, −1.93), so the label is not the whole of the ¹⁴C miss.
3. P0 in place of the label overshoots everywhere by 2.9–6.5 MeV.

The label was ruled by the owner (cards 2026-12-07 06:45Z and 08:34Z,
docs/audits/2026-12-07-odd-odd-nz-sign.md). This is evidence for that ruling's owner; nothing is
changed here.

## Cross-reference (2026-12-19, PR 15928 at e5a6f3c188, unbonded-contact thread)

PR 15928 finds that production's odd-odd N = Z double difference swings from −16 to +24 MeV, all
of it from the mixed-cell cusp. The measured double difference falls smoothly from 6.8 to 2.2 MeV
between A = 10 and 58, and a constant P0 = 6.29 matches 0 of 13. So the singlet arm here is not
only too large at A = 6; as a constant it has the wrong A-dependence. Any T = 0 pair term has to
fall with A.
