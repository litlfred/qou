# β⁻ parent → daughter binding step: where the miss sits (2026-12-05)

Diagnostic only: nothing fitted or wired, and AME2020 is used only as the comparison target. Probe:
`computations/probes/beta_isospin_step/beta_isospin_step_probe.py`, result `beta_isospin_step_result.json`.
Owner card 2026-12-05 (Carl's "go", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMETU2RSFnGbQVaS21QKLmZN): Pauli-ladder row becomes the headline composite β⁻ row; derive pairing next.

"Need" = what AME2020 says the strong step must be if the corpus Coulomb step is right:
need = [B_AME(d) − B_AME(p)] + [C(d) − C(p)].

## Strong step by term (mean MeV over 1009 measured β⁻ transitions)

| A band | need | model total | pn-edge | mixed faces | 2p2n tets | hinges |
|---|---:|---:|---:|---:|---:|---:|
| 2–16 | 16.00 | 4.74 | 0.61 | 3.13 | 0.92 | 0.08 |
| 17–56 | 14.16 | 6.30 | 0.58 | 3.58 | 1.83 | 0.32 |
| 57–150 | 15.48 | 7.87 | 0.69 | 4.66 | 2.06 | 0.46 |
| 151–300 | 17.65 | 8.60 | 0.71 | 5.24 | 2.15 | 0.51 |
| all | 15.89 | 7.72 | 0.67 | 4.60 | 2.01 | 0.44 |

Weights at q₀: b_pair 2.2783 MeV, like/pn edge ratio 0.7881 (derived, w₂ vs w₀ projector weights),
face 2.7803, tet 3.3931, hinge 0.3604. The pn edge distinction gives only 0.67 MeV per swap.

## Adding the Pauli ladder (conj:pauli-ladder-fermi-spacing, already a Conditional row on main)

| A band | need | model | Pauli step | model + Pauli | left |
|---|---:|---:|---:|---:|---:|
| 2–16 | 16.00 | 4.74 | 8.23 | 12.98 | 3.03 |
| 17–56 | 14.16 | 6.30 | 6.09 | 12.39 | 1.77 |
| 57–150 | 15.48 | 7.87 | 6.16 | 14.02 | 1.45 |
| 151–300 | 17.65 | 8.60 | 6.88 | 15.48 | 2.18 |
| all | 15.89 | 7.72 | 6.41 | 14.14 | 1.76 |

The Pauli ladder closes 6.41 of the 8.17 MeV gap (78 %). Slope of the remainder against (N−Z−1)/A drops 50.5 → 20.1 MeV
(r 0.63 → 0.32).

## What is left is mostly pairing

| parent | n | need | model + Pauli | left |
|---|---:|---:|---:|---:|
| even-even | 188 | 14.26 | 13.90 | 0.35 |
| odd A | 501 | 15.78 | 14.25 | 1.53 |
| odd-odd | 320 | 17.04 | 14.09 | 2.95 |

Odd-odd minus even-even remainder: 4.24 MeV (A 17–56), 2.26 (57–150), 2.41 (151+). The ladder's own odd-even piece scales
as 1/A and is too small; the missing piece is a pairing gap, bean qou-r6r0 (see qou-nvoq). No scaling is chosen here.

Caveat: "need" trusts the corpus Coulomb step; the mirror check on main gives 0.934 of the mirror splits (A = 3–39), so the
need may be about 0.7 MeV larger at c = 1.

Companion: bond-class isospin audit in PR #11744 (qou-o16c): the bond-class step is a near-constant Wigner-like term; the quadratic asymmetry is mostly kinetic (Pauli ladder).
