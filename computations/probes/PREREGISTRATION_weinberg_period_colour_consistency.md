# Preregistration: colour-coupling check of the Weinberg period candidates

Date: 2026-12-13. Thread: "Derive weak-mixing running period". Beans: qou-mr0u, qou-d69e.

## Question

The sin^2 theta_W running period t = ln(M_U/M_Z)/2pi has four listed candidates
(owner card 2026-12-10, none selected):

| candidate | t |
|---|---|
| S Sweedler 4-hop | 4 ln(1/(q^2-1))/2pi |
| G genus | 4 |
| F [2]^2 | 4 + h^2 |
| Q [4] (q-dim of H^{1,0}(Bring), conditional on P-gen) | s(2 + h^2) |

If the colour coupling meets the unified coupling at the SAME scale M_U, one-loop
running with b3 = -7 (no coloured states added below M_U, as in PR 13905) gives

    t_c = (alpha_U^-1 - alpha_s^-1(M_Z)) / 7.

This is a test of each candidate that uses only couplings the corpus derives.

## Inputs (all from PR 13905, none chosen here)

- alpha_U^-1: Kashaev 42.276 (primary), T_ew 41.765 (backup), from
  docs/audits/2026-12-12-weinberg-threshold-inversion.md on branch
  claude/sm-threshold-inversion-2026-12-12.
- alpha_s(M_Z): all 10 arms in that branch's witness `data.meta.arms`.
- q0: proton pin (qou_substrate default), h = q - 1/q, s = q + 1/q.

## Premise (stated, not derived)

- P-col: alpha_3 meets alpha_U at the same M_U that sets the sin^2 period, with
  b3 = -7 throughout. This is the single-scale unification premise; it is not proved.

## Rule (fixed before the run)

1. Compute t_c for all 2 x 10 arm pairs at mp.dps = 60.
2. For each candidate, report the relative gap (t_cand - t_c)/t_c for every pair, and
   the envelope [min t_c, max t_c].
3. A candidate is "consistent under P-col" if it lies inside the envelope; otherwise it
   is a scope-(a) negative: "this candidate, with P-col and these couplings, does not
   match". No candidate is selected and nothing is wired.
4. Also report the reverse map: alpha_s implied by each candidate, alpha_s = 1/(alpha_U^-1 - 7 t).

## Honesty note

Before writing this file I estimated t_c ~ 4.8 by hand from the same inputs, so the
broad outcome (no candidate near the envelope) was anticipated. The rule above does not
depend on that estimate; every candidate is reported.
