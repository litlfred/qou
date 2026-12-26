# Preregistration: corrected neutron formula, and the full Cayley rotation (2026-12-23)

Beans: qou-wk5c (gap), qou-j0m5 (comparison). Nothing is wired and no row is changed. No value below is
used to pick a formula.

**Not blind.** Before this file was written I had estimated by hand: the ratio near -1.16 at
G = 3 - 4/[3], the needed G near 1.03, and |V_us| near 0.206 for the full rotation. The runs below only
make those exact. They are not independent tests.

## A. The magnetic ratio in the form the conjecture now states
`conj:shared-spin-isospin-element` reads mu_n = 1/6 - q^2 G/2 (owner, 2026-12-15). The scored row and the
remark `rem:magnetic-axial-g-tension` still use q^2 = 1. Compute at the proton q0:
1. r = (1 + 3G)/(1 - 3 q^2 G) for G = 5/3 and G = 3 - 4/[3];
2. the G that the measured ratio needs, and the G that g_A needs (lattice and physical);
3. the isoscalar spin sum S that would close both, S = 3G(1 + q^2 r)/(r - 1);
4. the same with q^-2 (the opposite coproduct).
Prediction: the corrected form makes the two rows disagree by more than the q^2 = 1 form (5.2 %).

## B. The Cabibbo clause as a truncated Cayley rotation
The clause has tan(theta) = 2a with a = h/[2]. The Cayley transform of a skew generator with the same
parameter a has tan(theta/2) = a. Compute |V_ud| and |V_us| for both.
Prediction: the two differ by order h^4 in |V_ud|^2, and the full rotation does not close |V_us|.
Neither form is proposed for a row on the strength of its number.
