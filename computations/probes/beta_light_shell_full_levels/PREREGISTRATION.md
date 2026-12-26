# Light shell bands on the full deformed levels: β too small, or first order? (2026-12-26)

Written and pushed before any run. Probe only; nothing is wired. Issue #19860, PR #19861.
Requested by the coordinator after the owner's "Try a derived band shape" tap (relay 13:14Z):
"Go ahead with the bigger run to separate the two causes using the full deformed-level library."

## The question

Reading D (`../beta_light_shell_deformed`) took the Strutinsky correction of the producer's own levels
at each nucleus's own deformation, first order in β (e = e0_unit + β·q_split_unit). It failed and was
worse than the spherical reading L: the sd shell lost a further 1–2 MeV. Two causes were left open:

- **C-β:** the producer's β (`b2_eff`, from the FCC-cluster inertia) is smaller than the β at which
  the deformed gaps at 10 and 12 open.
- **C-FO:** first-order, diagonal Y₂₀ splittings misplace the gaps; the full spectrum with ΔN = 0, ±2
  mixing would open them at the producer's β.

Both, either or neither may hold. This probe separates them.

## Levels

The full deformed oscillator of the dn2m arc, `computations/nuclear/deformed_oscillator_dn2.py`:
H = s(β)·H_osc(f) − 2C_K l·s − D(l² − N(N+3)/2), f = 1 − 2κβY₂₀, κ = 1, γ = 0, β₄ = 0, with C_K and D
the producer's own `c_kenyon_unit` and `d_nilsson_unit` (D_Thomas), read inside a copy of the producer.
All ΔN = 0, ±2 couplings of ρ²Y₂₀ are kept. N_max = 14, checked against 16. Strutinsky order 6,
width 1.2, as L and D (the library's `shell_corrections`; its δe has the opposite sign of the binding,
so the binding entry is −δe·ħω(A)). The library computes spectra in binary64 with an a-posteriori
eigenvalue bound (its declared deviation, as in dn2m stages 1′–8); the bound is reported.
β grid: −0.40 to 0.60 in steps of 0.01 (oblate included), linear interpolation between grid points.

## Validity checks (the run is void if either fails)

- V1. At β = 0 the full levels reproduce S_L1(M) for M ≤ 28 to 10⁻⁶ ħω.
- V2. N_max 14 against 16: max |Δδe| over the grid and M ≤ 28 below 10⁻⁴ ħω.

## Model-only separation (no AME quantity)

Over light nuclides with Z or N in 9–27 and producer β > 0.05:

- **C-FO is supported** if the full shell binding at the producer's β exceeds the first-order one
  (reading D's) by at least 1 MeV on average over the sd nuclides Z = 9–13.
- **C-β is supported** if, for M = 10 and M = 12, the best grid β* (largest −δe_full) gains at least
  0.1 ħω over −δe_full at the producer's median β for that M, and |β*| exceeds that median by at least
  0.1.

Reported: −δe_full(M; β) and −δe_first(M; β) for M = 8–28 on the grid; β* and the gain per M; the
producer's β per light nuclide.

## Scored reading F

As D, with the deformed entry −δe_full(M; b2_eff)·ħω(A) for M ≤ 28; spherical entry as L. Same scores
and pass test as L and D (Q_β 1009 median, proton-magic mean |r|, binding median; main excludes Z or N
in {28, 29}).

Not scored: a reading at β*. That would need a deformation energy cost beside the producer's own
`db_def`, which the producer adds as a gain; choosing that cost is a new choice, so it waits.

## Predictions

- P1. C-FO not supported (diagonal Y₂₀ dominates at β ≲ 0.3).
- P2. C-β supported.
- P3. Reading F fails the pass test.

A failed prediction is reported. Scope (a).
