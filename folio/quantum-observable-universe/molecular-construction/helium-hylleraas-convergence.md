The [two-electron balance](#prop:helium-scale-balance) keeps both electrons in one orbital with one scale. Letting the wavefunction depend on the distance between the electrons lowers the bound for the same Hamiltonian.

**The method.** Write $s = r_1 + r_2$, $t = r_1 - r_2$, $u = r_{12}$ and take trial functions $s^a t^{2b} u^c e^{-\zeta s}$ with $a + 2b + c \le \omega$ and $\zeta$ rational (Hylleraas, 1929). Every overlap, kinetic and potential integral then reduces to $\int_0^\infty s^n e^{-2\zeta s}\,ds = n!/(2\zeta)^{n+1}$, so all matrices are rational and are computed exactly. The lowest root $E_\omega$ of $\det(H - E\,S) = 0$ is an upper bound on the ground energy (Rayleigh–Ritz), and each value below is certified to lie in a rational interval of width $10^{-12}$ by counting negative pivots of $H - E\,S$ (Sylvester's law of inertia). The kinetic term here is the quantum pressure of the wavefunction on the six-dimensional configuration space. This is more than the one-orbital pressure of the balance, and it is a named input of the computation.

**The values.** With $\zeta$ chosen on the grid $k/16$ by the lowest bound, in Hartree units $E_h$:

| $\omega$ | terms | $E_\omega / E_h$ |
|---|---|---|
| 0 | 1 | $-729/256 = -2.84765625$ |
| 2 | 7 | $-2.903425790$ |
| 4 | 22 | $-2.903713747$ |
| 6 | 50 | $-2.903723697$ |
| 8 | 95 | $-2.903724305$ |

The row $\omega = 0$ is the balance itself. The bounds fall at every step. At 95 terms the bound agrees to seven digits with the computed nonrelativistic value $-2.903724377\,E_h$ (Pekeris, 1959; Schwartz, 2006).

**Comparison.** The energy is a pure number in units of $E_h$, so neither the calibration of $m_e$ nor $\alpha$ enters. Comparing with the measured ionisation energy of helium needs finite nuclear mass, relativistic and radiative terms, which are not derived here. Probe: `computations/probes/helium_hylleraas/` (preregistered; findings and witness alongside).
