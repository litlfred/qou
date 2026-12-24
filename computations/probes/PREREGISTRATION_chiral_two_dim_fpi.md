# Preregistration: f_pi on a 2-dimensional formal group (strong x chiral)

Date: 2026-12-13. Bean qou-jpyb. Owner 14:07Z: *"chiral limit -> need two dim formal group"*;
card 14:09Z: *"Chiral direction from m_pi (CAL-3)"*.

Lean: `QOU/StandardModel/ChiralTwoDimFormalGroup.lean` (group-law axioms only; no physics).

## Reading (not a premise of any proof)

- First coordinate (strong): the chiral-limit decay constant F = m_p * c(q0), c one of
  hbar_q, o, ln q, s, h (as in PREREGISTRATION_fgl_fpi_lambda_qcd.md).
- Second coordinate (chiral, from CAL-3): y = m_pi^2 / (4 pi F)^2.
- Link to the physical point, textbook one-loop chiral perturbation theory (Gasser and
  Leutwyler 1984): F_pi = F (1 + y * l4bar + O(y^2)), 1/sqrt2 convention.

## Rule (fixed before the run)

1. For each c: compute F, y, and the l4bar that the physical F_pi ~ 92.2 MeV would need
   (comparison value only, used to infer, not to fit any q-side quantity).
2. Report each implied l4bar beside the lattice range l4bar ~ 4.4 +- 0.3 (FLAG, Nf = 2+1),
   and the F_pi each row predicts if l4bar is set to the lattice 4.4.
3. Verdict per row: consistent if the implied l4bar is within 4.4 +- 0.9 (three lattice
   sigma); otherwise scope-(a) negative for that row. Nothing selected or wired; l4bar is
   not derived in the framework, so no row can become Derived.

## Honesty note

From the 1-dim run I already knew hbar_q m_p = 92.97 MeV is above the physical F_pi. In
this reading the chiral log raises F_pi above F, so that row must imply a negative l4bar.
I state that expectation here; every row is reported.
