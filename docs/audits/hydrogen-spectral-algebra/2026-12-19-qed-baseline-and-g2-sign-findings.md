# D and C findings: the full CODATA QED baseline and the sign of the one-loop anomaly (2026-12-19)

Preregistration: `2026-12-19-all-four-attacks-preregistration.md` (commit 8635fec919, made before any run).
Probe: `computations/probes/hydrogen_spectral_algebra/hydrogen_qed_baseline_probe.py`, output beside it.
Every formula and table value comes from CODATA 2022 (Rev. Mod. Phys. 97, 025002, eqs. 28-64, Tables V-X). The reference lines are the NIST ASD H I levels (Kramida 2010). This is a comparison, not a derivation. No measured value enters any Lean statement.

## Test set as run
The rule was "levels for which Table VII gives G_SE". The enumeration under it listed nD3/2 for n = 4, which has no G_SE entry. The rule governs, so the probe ran 13 levels: nS for n = 2, 3, 4, 6, 8; 4P1/2 and 4P3/2; 8D3/2 and 12D3/2; nD5/2 for n = 4, 6, 8, 12. The reference is R = [E(level) − E(1S)]/[E(2P1/2) − E(1S)].

One bug was fixed before the first complete run. The l = 0 branch of the relativistic-recoil coefficient divided by l(l+1)(2l+1). Only the selection was changed (an `if l == 0` in place of multiplying by δ_l0). No formula was changed.

## D: verdicts
| criterion | prediction | result | verdict |
|---|---|---|---|
| D1 | max\|dev\| < 3e-11 for one radius, at least 10× better than F2 | 2.34e-10 (r = 0.84075), 2.42e-10 (r = 0.8768); F2 has 1.69e-10 on the same set | **not held** |
| D2 | 2006 radius has the smaller max\|dev\| | 2.42e-10 > 2.34e-10 | **not held** |

Per level, at r = 0.84075 fm (relative dev; σ is the NIST printed uncertainty):

| level | dev | σ |
|---|---|---|
| 2s1/2 | 6.0e-12 | 1.65 |
| 3s1/2 | −2.34e-10 | −3.26 |
| 4s1/2 | 1.17e-11 | 2.51 |
| 4p1/2 | 1.50e-11 | 2.47 |
| 4p3/2 | 5.6e-12 | 1.19 |
| 4d5/2 | 1.45e-11 | 1.68 |
| 6s1/2 | −4.35e-11 | −5.79 |
| 6d5/2 | −4.65e-11 | −8.89 |
| 8s1/2 | 9.6e-12 | 2.08 |
| 8d3/2 | 1.11e-11 | 2.42 |
| 8d5/2 | 1.22e-11 | 2.97 |
| 12d3/2 | 8.3e-12 | 1.82 |
| 12d5/2 | 9.1e-12 | 2.17 |

What it shows:
- **Ten of 13 levels sit at about 1e-11 (within 3σ).** With the 2006 radius those ten fall to 0.1-1.2σ. That is the D2 effect the preregistration expected, but on these ten levels, not on the maximum.
- **Three levels break the maximum and do not move with the radius.** 3s1/2 is off by −1.9e-5 cm⁻¹. 6s1/2 and 6d5/2 are both off by about −4.5e-6 cm⁻¹, the same amount. A shift common to two n = 6 levels with different l points to the NIST input for n = 6, not to any l-dependent QED term. Kramida's n = 3 and n = 6 values carry experimental input (1S-3S, 2S-6S/6D), so these three are plausibly a data-provenance effect. That reading is **not tested here**, and the failure is recorded as it stands.
- **The D2 comparison is partly circular.** NIST built these levels with CODATA-2006-era theory and radius, so "2006 fits the other ten better" is theory against theory. It is not evidence about the proton radius.
- **Term sizes on 1S relative to the reference gap:** two-photon 3.0e-10, nuclear size 4.5e-10, relativistic recoil 9.8e-10, higher-order self-energy −1.3e-9. Each is well above 1e-11, so the F2 bracket was missing them. They largely cancel on the reference ratio, which is why F2 already reached 4e-10.

## C: verdicts
s multiplies the one-loop electron anomaly term of A40 on l ≥ 1. All other terms are the D model at r = 0.84075 fm. Max\|dev\| over the six P and D levels:

| s | reading | max\|dev\| | ratio to s = +1 |
|---|---|---|---|
| +1 | per-cup readout, q = 1 | 4.65e-11 | 1 |
| [2]²/4 ≈ 1.011 | per-cup readout, proton q₀ | 1.22e-10 | 2.6 |
| 0 | no anomaly | 7.22e-9 | 155 |
| −1/2 | Markov trace read against the tree | 1.08e-8 | 233 |
| −1 | spin-½ block read against the tree | 1.44e-8 | 310 |

- **C1 held.** s = +1 is smallest, and 0, −1/2 and −1 are each worse by more than 100×. The lines select a **positive** one-loop anomaly of size α/(2π). Of the corpus readings on main, only the per-cup readout gives that sign. The Markov-trace and spin-½ readings (the ones a positive trace cannot change, by the no-go on main) are excluded.
- **C2 undecided, by the preregistered rule.** On the P and D levels alone, q = 1 beats q₀ by 2.6×. But the gap 7.6e-11 is below the D baseline residual 2.3e-10, so by the rule this is recorded as undecided.
- This is a test of readings against lines. It does not derive a_e, and adopting the per-cup readout remains an owner call.
