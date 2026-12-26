# Preregistration: does the added helium-4 pairing term count the like bonds twice? (issue #18788)

Written 2026-12-25, committed and pushed before the probe first runs. Exploration only: no production
value changes, and the switch to derived terms is decided in its own pull request (issue #18788, box 3).

## Setting

Production (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) sets
`b_k4_singlet = b_k4_tfcg + kramers_scale/2 − E_C`, with `kramers_scale = (3/2) w_tet` (the labelled
pairing reading, owner card 2026-12-11). So helium-4 gets `(3/4) w_tet = (3/2) w_tet/√4` of pairing on
top of the tetrahedron `b_k4_tfcg`, which already contains its two like (pp, nn) edges with weight
`b_like` times their edge share. `b_k4_singlet` also enters ⁸Be (two-α ring, `2·b_k4_singlet − V_C`).

## Claim to test

On a level with room for one pair (Ω = 1), Racah's seniority energy of the paired state is
`pairingEnergy G 1 0 1 = −G`: exactly the pair's own matrix element, with no correlation energy beyond
it (QOU.Nuclear.QuasiSpinSeniorityStaggering, specialised). The helium-4 s-level holds one pp pair and
one nn pair, each with Ω = 1. IF the like edge of the tetrahedron is that pair's interaction (a premise,
recorded, not proved here), the added pairing term counts it a second time.

## Hypotheses (fixed now)

- P1 (exact, algebra). `pairingEnergy G 1 0 1 = −G`; the one-slot three-point gap is `G/2`; the paired
  state is the only N = 2 state on the level. (Lean, over a commutative ring.)
- P2 (numbers at q₀, read from the producer's own quantities). Report `(3/4) w_tet`, `b_like`, the like-edge
  share, and the like-edge energy contained in `b_k4_tfcg`. Expected: the added term is 2.545 MeV (issue).
  No prediction about whether it equals the like-edge energy; the ratio is reported.
- P3 (effect, exact shift). Removing the added term lowers B(⁴He) by exactly `(3/4) w_tet`, B(⁸Be) by twice
  that, and every predicted Q_α by `(3/4) w_tet` except the ⁸Be → 2α channel (shift 0). Report, for the
  production arm, before and after: B(⁴He) error, binding median (2548), Q_α median (1051), and the
  signed Q_α median for Pb N = 108..122. Expectation, stated now: the Q_α median gets worse, since
  production's heavy Q_α are already low on average. Whatever the outcome, no choice is made here.

## Method

The probe runs the production producer twice in one process (baseline, and with the two `kramers_scale/2`
terms of `b_k4_singlet_*` set to zero by in-memory source substitution), with its witness output sent to a
scratch path. It asserts that the baseline reproduces the committed witness medians, and that the variant
differs only by the exact shifts of P3. Measured values (AME2020) appear only in the scored comparison,
never in P1.
