# What the like weight w < 1 carries (bean qou-h1e0)

Date 2026-12-18. Owner tap 16:10Z ("Derive what w<1 carries"). Lean `QOU/Nuclear/LikeWeightSymmetryContent.lean`.

## Literature
- Bethe and Bacher, Rev. Mod. Phys. 8 (1936) 82; Wigner, Phys. Rev. 51 (1937) 106 (Wigner energy, linear in |N − Z|).
- Corpus: docs/audits/2026-12-05-beta-isospin-step-anatomy.md and PR 11744 (IsospinBondClassAsymmetry): the
  quadratic asymmetry is mostly kinetic (Pauli ladder); production's asymmetry slope is constant, Wigner-like.

## Result
- `bulk_bond_energy`: at full coordination with uniform mixing, 2E = 3A·b·((1 + w) − (1 − w)δ²), δ = D/A. The like
  weight carries (3/2)(1 − w)·b·D²/A = 0.724·D²/A MeV (6.7 MeV at ²⁰⁸Pb).
- `quartet_count_bound`, `quartet_count_eq_even`: 4n_q + |N − Z| ≤ A, equality for even Z and N. The quartet cell carries
  a Wigner term linear in D: w₄/4 = 1.588 MeV per unit |N − Z| (69.9 MeV at ²⁰⁸Pb).
- The Pauli kinetic cost a_kin·D²/A (108.7 MeV at ²⁰⁸Pb) is in neither. This corrects the reading in
  RESULTS-drip-symmetry.md that the like weight carries the bulk symmetry cost: it carries about 6 % of the kinetic term.
  The heavy-band balance of the rows therefore includes a compensation that is not identified yet.
