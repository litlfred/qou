# Preregistration: hbar_q m_p as the PHYSICAL f_pi, chiral limit from CAL-3

Date: 2026-12-13. Bean qou-jpyb. Follows chiral_two_dim_fpi_probe (all five q-coordinates
negative as the chiral-limit F). The reverse assignment was seen after that run, so this
file is written to test it cleanly, with its contamination stated.

## Reading (not a premise of any proof)

R-phys: F_pi(physical) = m_p * c(q0), c in {hbar_q, o, ln q, s, h}. The chiral limit F
solves F (1 + y(F) l4bar) = F_pi with y(F) = m_pi^2/(4 pi F)^2 (one-loop Gasser-Leutwyler;
m_pi is CAL-3).

## Rule

1. Solve for F per row at l4bar = 4.4 and at the edges 4.1, 4.7 (lattice, FLAG, Nf = 2+1:
   an external computation, used as an input on the chiral side only).
2. Compare each F and F_pi/F with FLAG (F about 86.2 MeV, F_pi/F about 1.062 to 1.077),
   comparison column only. Verdict per row: "near-match" if F is within 1.5 % of 86.2 and
   F_pi is within 1.5 % of 92.2; otherwise scope-(a) negative.
3. Best-of-five look-elsewhere is stated. Nothing selected, nothing wired, no row Derived
   (the identification and l4bar are both not derived).

## Contamination

The hbar_q row was seen at F about 86.7 before this file. The other four rows are
reported under the same rule.
