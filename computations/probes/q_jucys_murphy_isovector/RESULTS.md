# Results: q-deformed Jucys–Murphy exchange on FCC cells (2026-12-19)

Probe `q_jucys_murphy_cells_probe.py`, witness `q-jucys-murphy-cells.witness.json`, q0 proton pin,
b_pair = 2.27828 MeV (K = b_pair/(1 - h/2) = 2.5442 MeV).

## Checks
- P1 held: the connected part vanishes at q = 1 for every cell (max |κ| = 0). The classical Jucys–Murphy
  exchange is exactly pairwise, so at q = 1 it is the edge term and nothing more.
- P2 held: k = 2 reproduces the Lean values, 2⟨Z⟩ = q - q⁻¹ (unlike) and 4⟨Z⟩ = 3q - q⁻¹ (like).

## Connected part at q0 (primary eigenvalue q^c [c]_q)

| cell | p = 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 3 nucleons | 0.0765 | 0.0088 | 0.0088 | 0.0765 | |
| 4 nucleons | 0.3157 | 0.1039 | 0.0359 | 0.1039 | 0.3157 |

The connected part is largest for pure-isospin cells and smallest for mixed ones, so it is isovector.

| quantity | value |
|---|---|
| many-body symmetry coefficient a_sym_mb | **+1.050 MeV** per (N-Z)²/A |
| many-body volume change a_vol_mb | -0.529 MeV per nucleon (costs binding) |

## Verdict
Primary (additive): **PARTLY CLOSES**, and only just. 1.05 MeV clears the preregistered 1 MeV floor; it is
about 20 % of the missing 5.21 MeV. Replacement arm (not scored): 1.05 against 13.88, far off.

Convention diagnostic (not scored): with the bar-symmetric eigenvalue [c]_q the connected part is
O(h²) and a_sym_mb = +0.058 MeV, effectively zero. So the PARTLY CLOSES rests on the Murphy normalisation
q^c [c]_q, which is not bar-symmetric. Which normalisation the corpus vertex operator carries is not
settled here, and the result should not be quoted without it.

## Reading
The owner's chain (Wedderburn -> Young diagrams -> Jucys–Murphy vertex operators) gives, at q = 1, the
Wigner SU(4) symmetry energy (a_vol/3)·D(D+8)/A and nothing beyond pair terms. The q-deformation adds a
genuine many-body isovector cell, of the right sign, but at q0 it is small: about 1 MeV in the Murphy
normalisation and about 0.06 MeV in the bar-symmetric one. It does not supply the missing 5 MeV. Scope (a):
one central element, one normalisation pair, uniform spins, random isospin mixing. Nothing is wired.

Not run: scripts/precision-gates.sh (the probe is mpmath and exact rationals throughout).
