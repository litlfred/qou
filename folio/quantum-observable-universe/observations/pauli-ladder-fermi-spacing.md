**Conjecture.** The binding missing from the nuclear bond network includes the Pauli occupation energy of each nucleon species on a ladder of spin-paired levels of spacing $d_A$, measured from the symmetric even-even reference $N = Z = A/2$:
$$\Delta B(A, Z) = -\bigl[E_{d_A}(N) + E_{d_A}(Z) - 2E^{\mathrm{even}}_{d_A}(A/4)\bigr],\qquad E_d(2m) = d\,m(m-1),\quad E_d(2m+1) = d\,m^2,$$
with $E^{\mathrm{even}}_d(m) = d\,m(m-1)$, and the spacing is the Fermi-gas spacing $d_A = 8\varepsilon_F/(3A)$ at the radius-law density $\rho = 3/(4\pi\bar\lambda_\pi^3)$:
$$\varepsilon_F = \Bigl(\tfrac{9\pi}{8}\Bigr)^{2/3} \frac{(\hbar c)^2}{2 m_N \bar\lambda_\pi^2}.$$

The ladder energies are exact: on even-even nuclei the shift is $d(N-Z)^2/8$, the three-point filter is $d/2$ at even centres and $0$ at odd centres, and the reference cancels in every isobaric difference. Under the conjecture the asymmetry coefficient is $\varepsilon_F/3$. What is assumed is the spacing: the radius law $R = \bar\lambda_\pi A^{1/3}$ is the step the corpus Coulomb also takes without derivation, and the Fermi gas is a continuum reading of the single-particle level density. No pairing gap is claimed; the ladder gives none at odd centres.

Lean: class `FermiSpacing` and theorem `asymmetry_coefficient` in [`PauliLadderFermiSpacing.lean`](../lean/QOU/Nuclear/PauliLadderFermiSpacing.lean); the ladder identities are `sym_energy_even`, `delta3_even_centre` and `delta3_odd_centre` in [`PauliLadderSymmetry.lean`](../lean/QOU/Nuclear/PauliLadderSymmetry.lean).
