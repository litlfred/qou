# The Pauli ladder as a vacuum-ring scalar (bean qou-h1e0)

Date 2026-12-18. Carl 16:29Z ("we need Pauli ladder,,, operator on vaccumne ring?") and 16:47Z ("try").
Lean `QOU/Nuclear/PauliLadderVacuumScalar.lean` (no sorry, no axiom).

## Literature
- Gaussian binomial as the generating function of n-subsets weighted by their sum: ∑_{|S|=n} t^{∑S} = t^{n(n−1)/2}[m choose n]_t
  (G. E. Andrews, The Theory of Partitions, 1976, ch. 3).
- Equidistant-spectrum Fermi gas and a q-analog of Fermi–Dirac: arXiv:1110.6264; canonical fermion generating functions:
  arXiv:1106.0734.
- Quartets at the nuclear surface and the symmetry energy: arXiv:2503.07051; arXiv:1004.2315; pairing view of the
  symmetry energy: arXiv:0905.4095; SU(4)-based mass formulas: nucl-th/0503006.
- Corpus: rem:exclusion-forces-convention-d (HeckeASEP), PauliLadderSymmetry, PauliLadderFermiSpacing.

## Result
Exclusion forces 2∑S ≥ n(n−1) for n distinct levels, with equality at the ground filling (`two_mul_sum_ge`,
`two_mul_sum_range`). So the closed antisymmetric state's lowest power is t^{n(n−1)/2}, and with two spin labels per level
the exponent is m(m−1) = `ladderEven 1 m` (`ladder_from_two_labels`). The corpus Pauli ladder is therefore the lowest
exponent of a vacuum-ring element fixed by exclusion. Only the spacing d (`FermiSpacing`) remains a premise.
