# The Lamb constant 5/6 - 1/5: what each piece is, and its corpus status

2026-12-14. Bookkeeping, not a probe. Leading S-state shift (Bethe form, n = 1):
(4 alpha (Z alpha)^4 / 3 pi) m [ ln(1/(Z alpha)^2) - ln k0 + C ],
C = 11/24 + 3/8 - 1/5 = 5/6 - 1/5 = 19/30 (Eides, Grotch and Shelyuto, Phys. Rep. 342 (2001)).

| piece | origin | corpus status |
|---|---|---|
| ln k0 = 2.98412855576549761 | NR loop, photon energies below m | reproduced exactly from the Coulomb problem (`../lamb_bethe_log_exact/`); lattice converges with h ln h tail |
| two vertices, weight 1 | Schur complement, photon parity; trace-invisible vertex | Lean: `LambTwoVertex.lean`, `LambVertexWeight.lean` |
| 11/24 | photon energies above m: matching the NR cutoff to the relativistic loop | missing; needs the high-energy part of the loop (no relativistic electron propagator in the corpus) |
| 3/8 | the electron's anomalous moment a_e = alpha/(2 pi) acting on the Coulomb field | missing: no corpus derivation of Schwinger's alpha/(2 pi) (grep 2026-12-14; magnetic-moment PR 10951 is negative) |
| -1/5 | vacuum polarisation (Uehling, 4/15 times -3/4) | conditional (2026-12-15): ring-first chain from three named premises (spectral form, spin-1/2 pair current, S-state density) in `LambUehling.lean`, `../lamb_uehling/`; the premises are open. h_q/pi vs 1/15 (PR 13809) is numerology, not used |

Reading. The only literature inputs left in the leading Lamb shift are 11/24, 3/8 and -1/5.
The cheapest next target is 3/8, since it follows exactly from a_e = alpha/(2 pi) once that is
derived; a derivation of a_e from the photon vertex (whose weight is 1) is the open step.
