# Is the light-band regression of "ladder on edge share" a shell effect? Undecided by the preregistered rule; the regression is the deuteron and the triton

**Date:** 2026-12-07 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/light_band_shell/PREREGISTRATION.md) (own commit, before any statistic) · **Probe:** `light_band_shell_probe.py` → `out.txt`, `light-band-shell.witness.json` (mpmath 30 dps) · Scope (a); nothing wired; no Lean; AME2020 is the comparison side only. Follows PR 12275 / 12283.

## Literature
Oscillator closures at 2 and 8 (Mayer 1949; Haxel, Jensen, Suess 1949; Bohr and Mottelson vol. I ch. 2). The three ways a Fermi-gas or liquid-drop formula misses light nuclei: shell corrections (Strutinsky 1967; Myers and Swiatecki 1966), the Wigner energy at N = Z (Wigner 1937; Myers and Swiatecki 1997; Satula et al. 1997), smooth finite-size terms. The corpus ladder (`pauli_ladder_conditional.ladder`) has equally spaced spin-paired levels, spacing d = 8 eps_F/(3A): no 2/8/20 degeneracy, so no shell structure of its own.

## Preregistered tests (95 nuclides, A <= 20; ³He and ⁴He are not in this population)
| test | result | prediction |
|---|---|---|
| T0 data power: AME mean second difference D2 at closure / off-closure | 9.14 / 8.19 MeV, ratio **1.12** (needed >= 2) | P0 **failed** |
| T1 gap miss G = closure miss / off miss | E 0.97, **LE 1.42** | P1 held (G(LE) < 2) |
| T2 Spearman rho(increment per nucleon, A) | **0.34** (needed >= 0.6) | P2 **failed** |
| T3 Wigner W(A), mean | E −0.05, LE **+0.28** MeV/nucleon | P3 **failed** |

Only closure 8 is testable: no N = 0 or Z = 0 nuclides exist, so no D2 point sits at 2. With T0 failed the rule gives **undecided**: in this window the second-difference statistic does not see the N, Z = 8 closure strongly enough to test a shell reading.

What T1 does show: the ladder adds about +2d to every D2, at closure and off-closure points alike (for even n0, 2E(n0) − E(n0−2) − E(n0+2) = −2d exactly). G(LE) > G(E) because E already overshoots the gaps around ¹⁶O (D2 at ¹⁶O: AME 16.7/17.8, E 23.7/37.5, LE 29.6/43.5 MeV) and the uniform +2d widens that overshoot. That is not closure-localised damage.

## Unregistered diagnostic (run after the tests; arithmetic, not a scored test)
`decomposition_unregistered.py` splits the PR 12275 light metric by nuclide:

| | E | LE |
|---|---|---|
| light mean \|error\|, all 95 | 14.31 % | 27.32 % |
| without ²H | 14.44 % | 16.47 % |
| without ²H and ³H | 14.55 % | **15.13 %** |

**²H alone contributes 11.0 of the 13.0-point rise, ³H another 1.45.** The ladder shift of the deuteron is +23.35 MeV, 10.5 times its binding (LE error 1047 %). The reason is the ladder's reference: E(1) + E(1) = 0, while 2 E_even(A/4) at m = 1/2 is 2d(1/2)(−1/2) = −d/2. So every odd-odd N = Z nuclide gets the step +d/2 = 4 eps_F/(3A), the "mean-field odd-even step" in the module docstring; at A = 2 that is 23.3 MeV. Next largest: ⁷B, ⁸C, ⁹C (0.78, 0.52, 0.38 points), proton-rich nuclides with shifts of 14 to 23 MeV.

## Verdict
By the preregistered rule: **undecided** (the data side has no power at this step size). The diagnostic answers the underlying question differently: the light-band doubling is not a band. It is the ladder's odd-odd step d/2 with d ∝ 1/A evaluated at A = 2 and 3, where a Fermi-gas level spacing has no meaning (two or three nucleons). Without ²H and ³H the ladder costs light nuclei 0.6 points, not 13. This ties to the deuteron backward-g audit (PR 12097): the deuteron needs a shared offset K ≈ 1.7 MeV, and the ladder supplies +23 MeV in the wrong direction.

Not done (owner call): restricting the Conditional row `binding_pauli_ladder_edge_share` to A >= 4, or changing the ladder reference. A preregistered follow-up should test the d/2 step on the odd-odd N = Z chain (⁶Li, ¹⁰B, ¹⁴N, ¹⁸F) out of the A <= 3 sample.
