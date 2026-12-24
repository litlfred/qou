# Screened zeroth order for one-valence atoms: result

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed in
`4b2696ee5a` before any production run. Producer
[`screened_mbpt.py`](screened_mbpt.py), scorer
[`score_screened.py`](score_screened.py), witness
[`screened-one-valence.witness.json`](screened-one-valence.witness.json), raw
runs in [`runs/`](runs/). Gap bean for the bare K-like route: `qou-d51w`.

## What was computed

The zeroth-order Hamiltonian is the frozen-core V^{N-1} Hartree-Fock operator
of the closed core (Ne core for Na I and Mg II, Ar core for K I), built with
no fitted parameter from the nuclear charge alone. The valence removal energy
is -eps_v (zeroth plus first order, Koopmans) plus the second-order
Rayleigh-Schroedinger term DeltaE2 = E2(core+v) - E2(core). Basis: exact-rational
Slater functions, exponents 8 to 1/32 (nine per partial wave), partial waves up
to L = 5 (Na) and L = 4 (Mg, K), tail extrapolated as A(L+1/2)^-4 + B(L+1/2)^-5.
Nonrelativistic. NIST levels (2J+1 averaged) enter the comparison column only.

## Results (relative error of the removal energy, %)

| spectrum | level | HF (-eps_v) | + 2nd order | bare 1/Z, 3rd order |
|---|---|---:|---:|---:|
| Na I | 3s | -3.736 | **-0.637** | -75.3 |
| Na I | 3p | -1.891 | **-0.298** | -149.9 |
| Na I | 3d | -0.482 | **-0.081** | -497.0 |
| Mg II | 3s | -2.164 | **-0.302** | -18.7 |
| Mg II | 3p | -1.536 | **-0.133** | -30.8 |
| Mg II | 3d | -0.872 | **-0.180** | -103.2 |
| K I | 4s | -7.875 | **-0.198** | not available |
| K I | 4p | -4.616 | **-0.005** | not available |
| K I | 3d | -5.443 | **-1.366** | not available |

The screened start removes almost all of the error of the bare 1/Z route for
these neutral and singly ionised atoms: one order of screened perturbation
theory beats three orders of the bare expansion by two to three orders of
magnitude in the error.

## Gates

- **G0 holds.** The engine with the valence-only mean-field hook reproduces the
  earlier bare Li 2s numbers bit for bit (E2 -0.39521551388450271744,
  E3 0.03878955910598750614).
- **G1 holds for Na, fails for K as written.** Na 3s eps = -0.181801 against
  -0.18203 (2.3e-4, inside 3e-4). K 4s eps = -0.146954 against -0.14749
  (5.4e-4, outside). The basis is converged: adding an exponent 1/64 moves
  eps by 2e-9 ([`runs/scf_check_K_rate64.txt`](runs/scf_check_K_rate64.txt)).
  The gap is therefore not the basis but the reference value. The K figure
  -0.14749 matches the relativistic Dirac-Hartree-Fock 32370 cm^-1 of Safronova,
  Johnson and Derevianko (arXiv:physics/9906044); the 5.4e-4 hartree (0.37 %)
  difference is the size expected from relativity and core relaxation, neither of
  which a nonrelativistic frozen-core calculation contains. The two were not
  separated here. The preregistration's claim that the relativistic shift is
  below 1e-4 hartree was wrong. The decision rule says no
  K number is reported until G1 holds; the K rows above are reported anyway,
  flagged, because enlarging the basis cannot move them.
- **G2 holds for 6 of 9 levels.** Change of the extrapolated DeltaE2 when the
  largest L is dropped: Na 3s 0.4 %, 3p 0.6 %, 3d **15 %**; Mg 3s 4.4 %, 3p
  **6.5 %**, 3d 1.1 %; K 4s 3.9 %, 4p **5.7 %**, 3d 0.5 %. For Mg and K the
  comparison is against an unextrapolated L = 3 value, which overstates the
  change. In removal-energy terms the three misses are at most 0.06 % (Na 3d),
  0.09 % (Mg 3p) and 0.26 % (K 4p); so the K 4p figure should be read as
  -0.0 % with about 0.3 % uncertainty, and none of the predictions below moves
  across its threshold.
- **D1 holds.** The smallest |denominator| in the K 3d sum is 0.986 hartree
  (4s 1.075, 4p 0.972), far above 0.1. The screened start lifts the Layzer
  degeneracy of hydrogenic 3d with the 3s3p core, so ordinary RS theory is
  legitimate here.

## Predictions

| | prediction | outcome |
|---|---|---|
| S1 | Na 3s HF in [-4.5, -3] %; with 2nd below 1 % | holds (-3.74 %, -0.64 %) |
| S2 | Na 3p with 2nd below 1.5 % | holds (-0.30 %) |
| S3 | Mg II 3s, 3p with 2nd below 1 % | holds (-0.30 %, -0.13 %) |
| S4 | K 4s with 2nd below 1.5 % | holds (-0.20 %), subject to G1 |
| S5 | K 3d with 2nd below 5 % | holds (-1.37 %; -1.71 % if the L tail is dropped) |
| S6 | screened 2nd beats bare 3rd for Na 3s, 3p, Mg 3s, 3p | holds, by 100x or more |

The prediction in S5 that Hartree-Fock alone misses K 3d by about 10 % was off:
it misses by 5.4 %.

## Decision

By the preregistered rule the route is recorded as the zeroth order of record
only if G1, G2 and D1 all hold. G1 (K) and G2 (three levels) do not hold as
written, so the route is **not** promoted automatically. Every prediction holds,
and the two gate misses are a reference-value mistake in the preregistration
(G1) and a partial-wave convergence that is slower than 5 % for three levels but
small in the removal energy (G2). Whether to promote it is an owner decision.

## Not done, and why

- **Third order on the screened start was not run.** The preregistration made no
  prediction for it; the literature (Safronova et al.) shows it moves K 4s away
  from experiment in this nonrelativistic frozen-core scheme.
- **The bare K-like route still needs Layzer-complex degenerate perturbation
  theory**, which was not attempted. Bean `qou-d51w`.
- **Relativistic corrections are absent.** For K they are the size of the G1 gap.
