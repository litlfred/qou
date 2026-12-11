# Preregistration: bond potential curve from the scale-balance functional (Kratzer route), bean qou-zf3c

Committed 2026-12-11 before the comparison script was written. Owner's ask: Carl, 2026-12-11 19:37Z, "Try to derive"
(the bond potential curve). This is a route distinct from the one in thread "Derive an anharmonic vibrational ladder"
(partial traces, effective resistance); that thread was told which route this is.

## Disclosure (not blind)

The target values of omega_e x_e / B_e for H2 (about 2.0) and OH (about 4.5) were stated in the project before this file,
and I recalled several others while deriving. So the test below is **not blind**. It has no adjustable part: the prediction
is one rational number fixed by the derivation, so no choice could be steered by the targets.

## Route

prop:rydberg-scale-balance gives the energy as a function of a scale s: E(s) = K/s^2 - kappa/s, minimum at s0 = 2K/kappa,
depth D = kappa^2/(4K). Reading s as the internuclear distance gives the Kratzer potential. Input (stated, not derived): that
identification of s with the bond length, and the use of the same degree -2 / degree -1 balance for a bond.
With s = s0(1 + x): E = -D + D(x^2 - 2x^3 + 3x^4 - 4x^5 + ...), so the Dunham coefficients are a1 = -2, a2 = 3 (exact, sympy).
Dunham's Y20 = (3 B_e/2)(a2 - 5 a1^2/4) = -3 B_e, so

    omega_e x_e / B_e = 3     for every diatomic (no mass, no length, no depth).

It carries omega_e x_e proportional to 1/mu, as the isotope test requires. Second prediction from the same expansion:
Dunham's Y11 is proportional to (1 + a1) = -1, so alpha_e > 0 (rotational constant decreases with v). That is a sign test.

## Observables and targets

O1: omega_e x_e / B_e for the ground states of H2, HF, HCl, OH, CO, NO, N2, O2, F2, Cl2 (this list fixed now), from the
NIST Chemistry WebBook diatomic constants (Huber and Herzberg compilation), comparison only.
O2 (sign): alpha_e > 0 for the same molecules.

## Pass tests (fixed now)

O1: report every ratio and the median of |ratio/3 - 1|. Pass if that median is <= 50 percent (Kratzer is a one-shape model;
the test asks whether the derived shape is the right size, not whether it is precise). O2: pass if alpha_e > 0 for all ten.
No alternative shape is added after the results.
