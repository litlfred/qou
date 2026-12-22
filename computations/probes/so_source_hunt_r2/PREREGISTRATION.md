# Preregistration, hunt round 2: D fixed by the u_q(3) oscillator at q0, C scanned exactly

Written 2026-12-20, before any run of `so_source_hunt_r2_probe.py`. The spin-orbit-scale work
item was reclaimed with the owner's approval (card 2026-12-20). Owner card "Both, write-up
first" (the hunt half). No measured value enters; q0 enters only through the repo's exact q0
string.

## Literature and corpus

- Raychev, Roussev, Lo Iudice, Terziev, J. Phys. G 24 (1998) 1931 (nucl-th/9709034): the
  u_q(3) > so_q(3) oscillator has E = [n] q^(n+1) - q (q - q^-1)/[2] [l][l+1] (units hbar omega_0),
  with no spin-orbit term. At first order in tau = ln q this is n + tau (n(n+1) - l(l+1)).
- Round 1 (PR #16263): none of 8 frozen derived (C, D) pairs gives 7 of 7.
- 2026-12-04 audit: D = -tau at tau = ln q0 is about 4.35 times the MHO orbit-orbit strength.
  The 2026-12-06 audits: no l-resolved surface term derived in the corpus (Weyl law l-blind,
  Neumann ball 0 hits, finite well 6 of 6 reachable at A = 208 only).

## The question

Let the orbit-orbit part come entirely from the u_q(3) oscillator at q = q0, and add a free
spin-orbit term C (l.s). For which C, if any, do the 7 largest gaps fall at 2, 8, 20, 28, 50,
82, 126? Two forms are tested.

  exact:  e = [N] q0^(N+1) - q0 (q0 - 1/q0)/[2] [l][l+1] + C ls
  linear: e = N + tau (N(N+1) - l(l+1)) + C ls, with tau = ln q0

Levels N <= 8. The level energies are linear in C, so the order and the gaps are piecewise
linear in C, with rational breakpoints once q0 is fixed as a 55-digit rational. The probe
scans C in [-1, 0) exactly, at cut-offs 140, 168 and 184, and reports every C-interval that
passes.

## Predictions (fixed now)

P13. In both forms and at every cut-off, no C in [-1, 0) gives 7 of 7. In words: with the
     orbit-orbit term the q-oscillator gives at q0, no spin-orbit strength produces the
     ladder.
P14. The best hit count over C is at most 5 in the exact form.

If P13 holds, the result says that an orbit-orbit term fixed by the q-oscillator at q0 is
already incompatible with the ladder, whatever the spin-orbit strength. If it fails, the
passing C-interval is a target for a derived spin-orbit source. It is not evidence for any
candidate.
