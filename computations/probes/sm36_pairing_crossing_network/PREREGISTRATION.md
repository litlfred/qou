# Preregistration: pairing Schur test on the crossing-count network (written before any run)

Date 2026-12-12. Owner chose network option A on the decision card (strand-level, crossing counts).

Network (fixed here, not tuned): nodes = the 3A strand positions of the ruled word `atom_braid_word_3A(Z, N, include_inter=True)`; edge (i, i+1) has conductance n_i = number of letters with generator index i. Z = ceil(A/2), N = A - Z. No weights from letter coefficients.

Quantity: effective end-to-end conductance G_eff(A) = 1 / sum_i (1/n_i) (series reduction of the path; exact Fractions). Statistic: S(A) = G_eff(A) * A.

Question: is S flat across A = 17, 56, 57, 150, 151, 300 (the band edges of the pairing-scale finding, issue 12121)?
Pass criterion, fixed now: max S / min S < 1.10 (the wide-band flatness the existing finding reports as G*A flat). Fail otherwise.

What a pass would mean: the 1/A shape follows from the crossing counts. What it would NOT mean: the level (29.4 * eps) is not tested, and the bump at A 100-150 and the 18 -> 34 -> 22 bin swing are not tested here. Free choices: 0 beyond network definition and the 1.10 threshold. Empirical input: none. Scope (a) either way.

## SUPERSEDED (2026-12-12, same day, before any run)
Owner pointed to the corpus electrical network ("conductance -- check electrical network"). The corpus already has the nuclear network model (unit-conductance complexes: K_n, FCC ball clusters; bond-weighted c_e = b_e/b_pair; docs/audits/2026-12-05-repulsive-strength-network-conductance.md, 2026-12-05-edge-share-from-network-impedance.md). The crossing-count network above is a new invention and is withdrawn; probe.py was never run successfully (needs mpmath/PYTHONPATH) and produced no result. Nothing here was run against a target.
