# Addendum preregistration: corpus origin of the per-contact scalar (row 1 step 2)
Written before running. Scope (a), zero fit, nothing wired.

Implied edge share per row: s_i = (Bame - face - tet - hinge + Cc - shell)/edge_unc (production uses s = 1/2). Band median s_b for A bands 16-40, 41-90, 91-150, 151-250.
Candidate corpus origins (all fixed before the run, formulas from corpus constants only, q = q0 proton pin, z_D = q^3/(q^2+1)):
 C1 s = z_D (0.6127, constant).
 C2 s = z_D^(n_t/n_e) per row (row's own triangle/edge counts; PR 12136 family).
 C3 s = 1/2 + (1/2) * 2NZ/A^2 (unlike-bond share lever of PR 13738, unlike pair fraction 2NZ/A^2, per row).
 C4 s = 1/2 * [3]_q/[2]_q^2 * 2 ... i.e. s = [3]/[2]^2 * 1/2 * 2 -> defined as s = [3]_q/[2]_q^2 (pairing-thread weight), constant.
 C5 s = 1/2 + (1/2)*(1 - [3]/[2]^2)... NOT used (invented); omitted.
Match rule: a candidate matches if its band median is within 2 % (relative) of s_b in every band AND declines with A like s_b. Else it is excluded as origin of the whole scalar; report which bands it matches.
One-or-two scalars: if C3 matches the A-decline but the level needs C1/C4 (or vice versa) report "two"; if one candidate matches all four bands report "one".
Also report: the unlike-pair fraction 2NZ/A^2 band medians (the beta lever's own A-dependence) against the R decline 1.093,1.080,1.051,1.026.
