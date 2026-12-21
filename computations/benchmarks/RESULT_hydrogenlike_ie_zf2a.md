# Result: hydrogen-like ions, IE(Z) / E_h ladder (bean qou-zf2a)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/hydrogenlike_ie_zf2a.py`,
witness `computations/benchmarks/hydrogenlike-ie-zf2a.witness.json`. Exact rational arithmetic throughout.
**All three preregistered tests pass.** The route rests on one stated Selected input, kappa proportional to Z.

| Z | ion | r(Z) = IE/(Z^2 IE_H) - 1 | s(Z) = IE/(Z^2 R_QOU) - 1 | bar O1 | bar O2 |
|---|---|---|---|---|---|
| 1 | H I | 0 | -5.335e-4 | 5.579e-4 | 1.091e-3 |
| 2 | He II | 4.417e-4 | -9.200e-5 | 5.979e-4 | 1.131e-3 |
| 3 | Li III | 5.593e-4 | 2.549e-5 | 6.644e-4 | 1.198e-3 |
| 4 | Be IV | 6.601e-4 | 1.263e-4 | 7.576e-4 | 1.291e-3 |
| 5 | B V | 7.800e-4 | 2.461e-4 | 8.774e-4 | 1.411e-3 |
| 6 | C VI | 9.183e-4 | 3.844e-4 | 1.024e-3 | 1.557e-3 |
| 7 | N VII | 1.085e-3 | 5.508e-4 | 1.197e-3 | 1.730e-3 |
| 8 | O VIII | 1.276e-3 | 7.414e-4 | 1.397e-3 | 1.930e-3 |
| 9 | F IX | 1.493e-3 | 9.586e-4 | 1.623e-3 | 2.156e-3 |
| 10 | Ne X | 1.732e-3 | 1.198e-3 | 1.876e-3 | 2.409e-3 |

- O1 (scale-free): pass, 10/10 inside m_e/m_p + (Z alpha)^2/4.
- O2 (Form C scale, Conditional on conj:alpha-em-two-loop-bloch-schwinger): pass, 10/10.
- O3 (sign): pass. r(Z) > 0 for Z = 2..10 and strictly increasing.

Target: NIST Atomic Spectra Database (SRD 78), ionization energies, hydrogen-like rows,
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Ne&units=1 , accessed 2026-12-19. Comparison values only.

## Reading

- r(Z) grows with Z as the preregistration said: the reduced-mass correction (about m_e/M) falls as the nucleus gets
  heavier, and the Dirac term (about (Z alpha)^2/4) rises. At Z = 10 the residual 1.73e-3 is 92 % of the bar, so the
  pass is not loose. The bar is the size of the two omitted corrections, not a tolerance chosen after the run.
- s(1) = -5.3e-4 is the H I reduced-mass shift against the infinite-mass Form C Rydberg (m_e/m_p = 5.4e-4).
- What this shows: with kappa proportional to Z, the gross ladder holds to the size of the corrections the route omits.
  It does not derive the Z scaling, which is the input.

## Deviations from the preregistration

None.
