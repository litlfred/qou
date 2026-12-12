# Diatomic follow-ups: preregistration (2026-12-12, issue 13793)

Written before `computations/probes/diatomic_stiffness_probe.py` was run. One exception, stated openly: the existing producer `h2-molecular-binding.py` was run first (read-only, witness restored) to see its 24-ordering table; it shows three distinct Phi_1 levels (-2.7498, -2.6213, -2.2408), each held by 8 orderings.

## Follow-up 1: r_e from the H4(q) interleaved braid
- F1a. The braid supplies a discrete ordering of four strands and Phi_1 takes three values over the 24 orderings. No continuous distance variable exists in the producer, so the equilibrium condition d(Phi_attract)/dr + d(Phi_repel)/dr = 0 of h2-bond-length-interpretation.md has no object to differentiate. Prediction: r_e is not derivable from H4(q) alone. Note also the ground state [p1,e2,e1,p2] has the protons separated by two electron strands, not the one strand the prose states.
- F1b. A length scale needs an extra derived input (a Coulomb-site sum, or the a0 and E_h scale together with a map from strand separation to length). None is supplied, and none is invented here. Reported as a gap.

## Follow-up 2: force constant from V(c) = (q^c - q^-c)^2
Reading (labelled, not derived): the coordinate x = r - r_e is measured in units of a0 as the content variable c, so V = 4 (ln q)^2 c^2 near c = 0 gives k = 4 (ln q)^2 E_unit / a0^2, with E_unit either E_h or E_mol = E_h/[2]_q^2 (both tried, none selected), and mu = m_p/2 with m_p/m_e the proton pin.
- F2a. Prediction: omega_e from this k misses the measured 4401 cm^-1 by more than a factor 2 under both units (k_meas about 0.369 E_h/a0^2 against 4 (ln q)^2 = 0.0435).
- F2b. Whichever unit is chosen, the missing factor is not a corpus number, and no search for one is run.

## Decision rule
Both follow-ups holding as predicted means two scope-(a) negatives, no ACCURACY row. Measured values appear only in comparison columns. The NIST webbook is not reachable from this session (proxy 403), so measured constants stay unverified, and the host needs allowing before citing.
