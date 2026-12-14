# Results: heavy overbinding and the extrapolation step

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md), committed alone first (`49ba987d163`). The probe is [probe.py](probe.py) and the output is [heavy-overbinding-macroscopic.json](heavy-overbinding-macroscopic.json). It runs production `arm_4`'s own source with read-only hooks, at main `8e94c409b`. The diagnosis is scope (a): nothing is wired.

## T1. Model-internal residual, A·[y(A) − (a_vol − a_surf·A^(−1/3))], in MeV

| A | 68 | 104 | 140 | 180 | 216 | 240 | 276 | 312 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| two-term | +10.0 | −22.2 | −6.4 | +14.0 | −13.4 | +21.9 | −32.2 | +37.9 |

The residuals are large, 10 to 38 MeV at every shell, but they **alternate in sign** from shell to shell. They do not form a trend in u. The model's FCC clusters carry their own shell structure, and two terms cannot follow it.

**P1 fails as stated:** the residuals are large but not systematic.

## T2. Curvature

The three-term fit gives c·A^(1/3) = 437 MeV at A = 208 and 457 MeV at A = 238. That is ≥ 10 MeV, so **P2 holds literally**. But the term is almost degenerate with the volume and surface terms. T3 shows its net effect.

## T3. Comparison only

Swapping in the three-term macroscopic part shifts the bulk binding by these medians:
- A 57–150: −7.1 MeV
- A 151–208: −11.1 MeV
- A > 208: −2.5 MeV

The A > 208 overbinding (+30 MeV) is **not removed**.

## Post-hoc (not preregistered)

The scatter of the eight shells around the two-term line, 0.139 MeV per nucleon rms, gives a 1σ band on the extrapolated macroscopic binding:
- ±7 MeV at A = 40–100
- ±11 MeV at A = 208
- ±14 MeV at A = 238

This band is model-internal and uses no data. The heavy overbinding of +27 to +30 MeV is about 2σ of it.

## Verdict

The extrapolation step is a real source of uncertainty: about ±11–14 MeV at heavy A, coming from the shell sampling of the finite FCC clusters. But it does not explain the systematic heavy overbinding. The next suspects, as preregistered, are the Coulomb term (single-Yukawa sphere at r₀ = λ̄_π) and the 4T(T+2) symmetry half.

## T4. Within-isobar attribution (Addendum 1, with its sign erratum, both committed before the run)

Script: [t4_isobar.py](t4_isobar.py). Output: [t4-isobar.json](t4-isobar.json). The fit uses 1,671 nuclides in 153 isobar chains (A ≥ 100, at least 5 isobars each), with one intercept per A.

| | value | standard error |
|---|---:|---:|
| κ_C (fraction by which the model Coulomb is too weak) | **0.135** | 0.003 |
| κ_S (fraction by which the model symmetry term is too weak) | **0.112** | 0.003 |
| rms after the fit | 1.11 MeV | |

**P4a holds:** κ_C > 0.02. The κ_C·E_C term is 3.6 times the A > 208 median overbinding.

**P4b holds:** κ_S > 0.05.

**Reading.** Across the isobars of one A, the model's mass parabola is too flat. Both Z-dependent terms are about 11–14 % too soft. Across A, the per-A intercepts, which are the volume and surface part, absorb most of the Coulomb shortfall, and what is left is the +16 to +30 MeV heavy overbinding.

A Coulomb term about 13.5 % too weak matches a Coulomb radius about 12 % too large. Production uses r₀ = λ̄_π = 1.414 fm, while the FCC cell radius is 1.172 fm. This is the A13 one-density question, seen on the production arm.

**Caveat.** At fixed A, both terms are quadratics in Z, so κ_C and κ_S are correlated. The robust statement is that the parabola's curvature is about 12 % too small. How that shortfall splits between Coulomb and symmetry is less certain than the standard errors suggest.

Both κ values are diagnostics. They are not candidate coefficients.
