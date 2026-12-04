# Light-band (A ≤ 16) overbinding: preregistration (bean qou-h1e0, light band)

Written 2026-12-04 before running `light_band_overbinding_probe.py`. Diagnostic only;
nothing here enters production. AME2020 is the comparison target, never an input.

**Known going in** (`docs/audits/2026-12-04-binding-error-anatomy.md`): with the corpus Coulomb,
production P = 3 overbinds A ≤ 16 by +17 % mean signed; the band's own best uniform
strong factor is 0.955. I have not yet looked at per-nuclide components.

## Literature (comparison only)

- Hafstad & Teller, Phys. Rev. 54 (1938) 681: α-particle bond counting for A = 4n.
- Wigner, Phys. Rev. 51 (1937) 106: supermultiplet symmetry; the Wigner energy W|N−Z|/A
  (Myers–Swiatecki) is largest at small A and binds N = Z extra.
- Bethe–Weizsäcker: at small A the surface and asymmetry terms are large fractions of B.
- Ab initio light nuclei (e.g. Carlson et al., RMP 87 (2015) 1067): B is a small difference of
  a large kinetic (Pauli + localisation) term and a large potential term.

## Candidates and predictions (each a test, none a fit)

| id | candidate | test | prediction |
|---|---|---|---|
| C1 | missing asymmetry (≈ half a_A, anatomy D3) | signed error by \|N−Z\| class; restrict to \|N−Z\| ≤ 1 | **main driver**: the AME light band is mostly far-from-stability rows; overbinding falls to < 5 % for \|N−Z\| ≤ 1 and grows with (N−Z)²/A |
| C2 | cell terms F+T+H on top of a ²H-normalised bond | share of F, T, H in B_strong for N = Z rows | F+T+H are ≥ 25 % of B_strong at A = 8–16; if N = Z rows are still overbound, the cell terms carry it |
| C3 | uncapped surface ports (deg ≤ 3 ⇒ cap 1) | fraction of vertices with deg ≤ 3; edge weight per nucleon vs A | only A ≤ 5 has most vertices uncapped; C3 is not the band driver |
| C4 | Coulomb shapes (q-Hankel A ≤ 4, p-shell A ≤ 16) | swap to `uniform_ball` and to zero | band mean moves < 2 points; Coulomb is not the driver |
| C5 | missing pairing | mean signed error by (Z, N) parity | odd-odd ≥ odd-A ≥ even-even in overbinding, spread ≈ a_P/√A ÷ (B/A·A), a few % |

**Kill conditions.** If \|N−Z\| ≤ 1 rows remain overbound by > 10 %, C1 is not the main driver
and the C2/C3 decomposition decides. If C4 moves the band by > 5 points, the Coulomb shapes are
implicated.
