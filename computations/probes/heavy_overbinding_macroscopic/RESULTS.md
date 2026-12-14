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
