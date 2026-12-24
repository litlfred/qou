# Light over-binding on the ground-state base is the missing Pauli energy

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired, production unchanged · Owner card 14:18:56Z, "Do all of these, light first" · **Preregistration:** `computations/probes/strong_light_pauli/PREREGISTRATION.md` (commit 8670adc15, before any number) · **Probe:** `probe.py`, witness `strong-light-pauli.witness.json`.

## Result
The strong ground-state base (PR 12901) over-binds A ≤ 16 by +26.4 %, and almost all of it is on nuclides far from N = Z. The base is a bond network with no kinetic energy. Subtracting the corpus's derived Pauli ladder (Conditional on `FermiSpacing`; ε_F = 35.02 MeV at the FCC core density, times the Yukawa fold g(A), as in the one-density row V5) removes it. **All five preregistered predictions held; the light bar passes.**

| arm | mean | weighted | A ≤ 16 | 17–56 | 57–150 | ≥ 151 | far light* | asym residual (diag.) | vol residual (diag.) |
|---|---|---|---|---|---|---|---|---|---|
| G: ground state | 4.48 % | 3.25 % | +26.4 | +5.1 | −2.6 | −3.0 | 48.1 % | −12.7 | +1.79 |
| **G + ladder** | 6.54 % | 6.45 % | **+3.7** | +1.2 | −5.4 | −7.0 | **23.1 %** | **−3.4** | **+1.88** |
| P: `p_pref` row | 4.68 % | 4.03 % | +14.8 | +1.7 | −3.5 | −4.2 | 35.0 % | −10.7 | +1.40 |
| P + ladder | 7.21 % | 7.47 % | −7.9 | −2.3 | −6.3 | −8.2 | 12.1 % | −1.4 | +1.50 |

*far light: A ≤ 20, |N − Z| ≥ 4. Residual columns are a least-squares projection of AME − B on (A, A^{2/3}, (N−Z)²/A, Z(Z−1)/A^{1/3}) in MeV, a diagnostic and never a candidate rule.

| prediction | outcome |
|---|---|
| P1 light band below +10 % | held: +26.4 → +3.7 % |
| P2 far-light error halves | held: 48.1 → 23.1 % |
| P3 heavy drops 3 to 8 points | held: −3.0 → −7.0 % |
| P4 asymmetry residual within ±4 MeV, volume stays positive | held: −12.7 → −3.4; volume +1.88 |
| P5 16O unchanged (L = 0) | held: +20.2 % both |

## What this says
1. **The light over-binding is the Pauli energy the bond network leaves out.** The ladder is already derived (up to its Conditional Fermi spacing) and adds no parameter.
2. **Once the asymmetry is accounted for, the remaining strong shortfall is a symmetric volume deficit** of about 1.9 MeV per nucleon (diagnostic), largest in the heavy band (−7 %). That is the target of the third probe on the card. The surface coefficient (−5.3) and the volume one partly offset in the fit, so the size per nucleon is a diagnostic, not a number to aim at.
3. **The A = 16 step (16O +20 %) is not Pauli.** It is where the shell term starts (A ≥ 16), and it is unchanged by the ladder.
4. P + ladder has the smaller asymmetry residual (−1.4) and the better far-light score. The ground state's extra binding grows with |N − Z| (PR 12901, P2), so part of what the ground state gains is asymmetry that the ladder then removes again. The two choices are not independent; the β thread's isospin projection of the ground state (PR 12898 line of work) is the place to settle it.

## Literature
The bond-network-plus-Fermi-kinetic split is the liquid-drop / Fermi-gas decomposition (Weizsäcker 1935; Bethe and Bacher 1936): the kinetic part of the symmetry energy is ε_F/3 per (N−Z)²/A, here a_kin = 11.67 MeV, about half of the empirical a_sym. Held in the corpus via `docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md`. No new paper ingested.
