# q-spiral step offset as the shell-depth length: preregistration (issue 13793, PR 13794)

Owner 13:55Z: "link to causal time, q-spiral: causal quantum-pressure distance/offset between steps? use QOU structure to make the step". Written and committed before scoring. Scope (a); Conditional only; nothing wired.

## Formal base (done first)
`BondLengthFromPressure.lean`: the second difference of the Reeb amplitude q^x, normalised by q^(x+1), is |Q| = q ħ_q^2 at every step x (proved). So per step the pressure is constant and the step OFFSET (first difference) grows as (q-1) q^k. The earlier map g3 = q^(p̄-1) is exactly this geometric growth and failed (I2). This note tests the other step structures the corpus supplies.

## Facet steps (read: 2026-12-04-facet-q-spiral-brocard-and-flip-window.md)
Side conductances 1, q, 1/q; r^2 = q+1+1/q = 3.0109, r = 1.7352; Brocard spiral = one common pitch, shape-preserving. A step is one similarity of the spiral.

## Map (fixed now)
r_e / a0 = (|Q| / alpha) * f(p̄), alpha used only as the unit conversion lambda_C -> a0 (comparison boundary, no proof). p̄ = mean period of the two atoms (shell depth, as before; H 1, C N O F 2, Cl 3, Br 4, I 5). f(1) = 1 so H2 is the unit.
- Geometric step ratio s: f = s^(p̄-1), s in {q, r, q^2, r^2}.
- Arithmetic step offset c: f = 1 + c (p̄-1), c in {q-1, 1/r, 1/q, 1, q}.
- Cumulative spiral path: f = (q^p̄ - 1)/(q^1 - 1)/1 normalised to f(1)=1, i.e. f = (q^p̄-1)/(q-1).
Total 4 + 5 + 1 = 10 maps, all declared; no tuning. Bond order n is NOT used here.
Targets: 10 molecules (H2, HCl, N2, CO, O2, NO, F2, Cl2, Br2, I2), r_e from NIST (computations/data/nist-webbook-*). Pass = within 15% of r_e.

## Contamination
All 10 molecules are seen, the needed per-shell ratios (Cl2 2.68, Br2 3.08, I2 3.60 times H2) were computed before choosing c and s ranges; the c and s lists come from QOU constants (q-1, 1/r, 1/q, 1, q; q, r, q^2, r^2), not from those numbers, but the overlap of 1/q with the needed c about 0.65-0.84 is noticed.

## Predictions fixed now
P1: no geometric s passes I2 and Br2 together (needed effective s per step drifts 1.10 to 1.58 across the halogens).
P2: arithmetic c = 1/q or 1/r brackets the needed c (0.48-0.84) but no single c passes all 10; N2/CO/O2 (needed c 0.48-0.63) fail for c = 1/q.
P3: no map passes more than 6 of 10.
P4: H2 itself lands within 7% for every map (f=1, rho = |Q|/alpha = 1.494 vs 1.401, about +6.6%).


## Units erratum (2026-12-12, PR 13879)
The unit written "lambda_C" here, with r_e/lambda_C = rho alpha = 0.0102, is l_E = hbar c/E_h = lambda_C/alpha^2 (r_e/lambda_C = rho/alpha = 192). Numbers and rankings are unchanged; see `UNITS.md`.
