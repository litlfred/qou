# Preregistration: a global proton-outward placement, scored with its own Coulomb

**Date:** 2026-12-07 · **Scope:** (a) comparison probe; nothing wired. Owner card 14:42:20Z, "Both, cells first" (this is the second part). Committed before any number was computed.

## Question
The swap search of `../strong_ground_state_coulomb` stayed near the strong ground state: no local move pushes protons outward. Here the outward move is made globally, with no parameter: the same L1_0 sublattice `p_pref`, but protons take its sites from the **outside in** (descending distance from the centre, ties as in the ball order), spilling onto the outermost `n_pref` sites only if Z exceeds the `p_pref` count. Arm OUT+C then runs the Coulomb-aware swap search of `../strong_ground_state_coulomb` from that start.

Everything else is the row: TF edge shares, octahedra (OV-any), the strong's own FCC sites, the site-sum pair potential V(r) summed over the actual proton pairs, the shell term, and the Pauli ladder (`../strong_light_pauli`).

## Arms
* ROW: `p_pref` inside-out, uniform site-sum Coulomb (fcc_ball sites), + ladder. This is P + L, 7.21 % mean, heavy −8.2 %.
* IN-own: `p_pref` inside-out, its own Coulomb on the strong's sites, + ladder.
* OUT-own: outside-in, its own Coulomb, + ladder.
* OUT+C: OUT-own followed by the Coulomb-aware swap search, + ladder.

## Predictions
* P1: E_C(208Pb) of OUT-own is 2 % to 8 % below the uniform average on the same sites (780.04 MeV).
* P2: the strong count of OUT-own is below IN-own for every nuclide with A ≥ 40 and N > Z (fewer interior 2p2n cells).
* P3: the heavy band (A ≥ 151) signed mean of OUT-own is above IN-own.
* P4: the best of OUT-own and OUT+C is within ±1 point of ROW on the heavy band.

## Bar
* **Pass** if the best outward arm raises the heavy band signed mean by at least 1 point over ROW (−8.2 %). Otherwise the placement route is closed for the heavy shortfall (scope a) and the remaining deficit is a bulk strong term.
