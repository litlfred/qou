# Preregistration: Wigner's spatial-symmetry ordering from the model's pair force

**Date:** 2026-12-04 · **Issue:** #11221 · committed before the probe is run.

## Question

G5 (#11188, #11212) uses Wigner's ordering: in a nucleus, the spatial Young diagram `f` with the most
symmetry (largest in dominance order) gives the lowest energy. Is that a consequence of the pair force the
p-shell reading of the model uses, or an extra assumption?

## Literature (read first)

- Wigner 1937 (Phys. Rev. 51, 106): SU(4) supermultiplets. With spin-isospin independent forces and equal
  exchange integrals, the energy is `-a * sum_{i<j} P^r_ij`, and the most symmetric `f` lies lowest if `a > 0`
  (attractive space-exchange, Majorana). The ordering is assumed via the sign and the equal-integral approximation.
- Class-sum fact (Frobenius; Jucys 1974, Murphy 1981): `sum_{i<j} (i j)` acts on the Specht module `S^f` as the
  scalar `sum_{b in f} c(b)` (content = column - row). Hecke analogue: the sum of multiplicative Jucys–Murphy
  elements acts as `sum_b q^{2 c(b)}` (library: `arxiv-2507.19896v1`).
- Lieb & Mattis 1962 (Phys. Rev. 125, 164): for a symmetric local Hamiltonian the bosonic (fully symmetric) state is
  the absolute ground state (positivity / Perron–Frobenius); the full dominance ordering of `E(f)` is proved only in
  one dimension. In three dimensions there is no general theorem for the full ordering.
- Elliott 1958 (Proc. R. Soc. A 245, 128): in the 0p shell a central force mixes U(3) only through `L^2` and the
  quadrupole; Majorana exchange is diagonal in the U(3) label `f`.

## Derivation to be checked (Derived if the checks pass)

0p shell, pair operator `S_ij` diagonal in pair orbital angular momentum, weights `(c0, c1, c2)` on `L = 0, 1, 2`.
With `1`, `P^r_ij` (eigenvalues 1, -1, 1) and `l_i.l_j` (eigenvalues -2, -1, 1) as a basis:
`S_ij = alpha + beta P^r_ij + gamma l_i.l_j`, `gamma = (c2 - c0)/3`, `beta = (c0 + c2 - 2 c1 - gamma)/4`.
So, in the SU(4) limit `w10 = w01 = w`, for valence number `n`:

`E(f, L) = -w [ alpha n(n-1)/2 + beta sum_{b in f} c(b) + (gamma/2)(L(L+1) - 2n) ]` exactly.

Contact force (1, 0, 2/5): `beta = 2/5`, `gamma = -1/5`. Spatial exchange (1, 0, 1): `beta = 1/2`, `gamma = 0`.

## Predictions

- **W1.** The formula above reproduces every eigenvalue of the SU(4)-limit Hamiltonian, contact and exchange forces,
  n = 1..12 valence (A = 5..16), to 30 digits.
- **W2.** Contact force, SU(4) limit: for every n, the lowest-energy `f` is the most symmetric Pauli-allowed one
  (at most 3 rows, at most 4 columns). The `L` term does not overturn it.
- **W3.** Full dominance ordering in the SU(4) limit: for the exchange force (gamma = 0) `E_min(f) < E_min(g)` for
  every allowed pair `f > g` in dominance. For the contact force I expect it to hold too, but I do not commit; the
  `L` term may reverse some non-ground pairs. Reported either way.
- **W4.** Model weights (arm S of #11188, `w10 = 0.0079585`, `w01 = 0.0034676`, SU(4) broken by about 40%):
  `f` is no longer exact. I predict the ground state of every (A, T_z) sector still has `f_max` weight >= 0.9,
  bounded from `<sum P^r>`.
- **W5.** Lean: for any strictly increasing weight `w : Z -> R`, moving one box of a Young diagram to a higher row
  (an elementary dominance step) strictly increases `sum_b w(c(b))`. Instances: `w = id` (Wigner), and
  `w(c) = q^{2c}` for `q > 1` (Hecke Jucys–Murphy).

## Labels fixed in advance

- The content-sum ordering (W5) and the exact `E(f, L)` formula (W1) are **Derived** (algebra, no inputs).
- That the model's pair force has a spatial contact form in a 0p shell is the reading of #11188, so W2–W4 are
  **Derived within that reading**; the reading itself stays a Reading.
- Nothing is fitted. No measured value enters the derivation or the Lean.
