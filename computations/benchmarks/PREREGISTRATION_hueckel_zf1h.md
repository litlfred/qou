# Preregistration: Hueckel spectra of conjugated chains (bean qou-zf1h)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0.

## Route (one route, fixed now)

The pi spectrum of a conjugated hydrocarbon is the adjacency spectrum of its carbon graph (Hueckel reading):
path P_N eigenvalues 2 cos(k pi/(N+1)), k = 1..N. **Status: Selected** (the Hueckel reading of the graph Laplacian /
MathlibExt/Electrical spectra is not derived from the braid model in the corpus; uniform coupling beta, no bond
alternation). beta cancels in every ratio, so the observables are zero-fit.

HOMO-LUMO gap of P_N (N even): Delta_N = 4 sin(pi / (2(N+1))) |beta|. lambda_max proportional to 1/Delta_N.

## Observables

- O1: lambda_max(hexatriene, N=6) / lambda_max(butadiene, N=4) = sin(pi/10)/sin(pi/14) = 1.38873...
- O2: lambda_max(octatetraene, N=8) / lambda_max(butadiene) = sin(pi/10)/sin(pi/18).
- O3: lambda_max(beta-carotene, N=22, 11 conjugated C=C) / lambda_max(butadiene) = sin(pi/10)/sin(pi/46).

## Expected miss (stated now, as the bean asks)

Uniform chains have no bond alternation, so the gap closes too fast with N: every predicted ratio is expected to be
too LARGE. Sign test: pred > obs for O1, O2, O3.

## Comparison targets

Longest-wavelength strong (allowed) pi -> pi* absorption maximum: NIST Chemistry WebBook UV/Vis spectra where present;
otherwise a cited literature value (named in the result). Solvent/phase recorded; one value per molecule, the first
source found in this order, never chosen by its fit.

## Pass tests (fixed now)

- Sign test: pred > obs for all three (this is a test of the stated failure mode).
- Magnitude: |relative residual| <= 10 % scores a magnitude pass; not expected.
