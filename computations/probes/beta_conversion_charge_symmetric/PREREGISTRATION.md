# Preregistration: charge-symmetric per-conversion strong step (written before any number)

Issue #12862 (route C), refs #11775, #12526. Scope (a): a comparison probe. Nothing is wired and nothing is fitted; AME2020 is the comparison target only.

## Question

On today's main the composite β⁻ per-conversion budget (`computations/probes/beta_isospin_step`, rerun at e38f29984) reads, mean over 1,009 transitions:
need 13.79 MeV, production strong step 7.65 MeV, Pauli-ladder step 9.31 MeV, so production + ladder overshoots by 3.16 MeV.

The production strong part counts only mixed simplices (one p–n edge, faces with 1 or 2 protons, tetrahedra with 2, hinges with 2 + 2), with protons placed first on the `p_pref` sublattice. That placement makes the strong part go as |N − Z| near N = Z (PR #11776). The Pauli ladder already carries the isospin dependence (the 2026-12-07 sector-share ruling notes the classical step double counts it). Does a placement that does not prefer either species remove the overshoot?

## The charge-symmetric step (no parameter)

Replace the sublattice placement by its average over all placements of Z protons on the A sites of the same complex (the S_A-invariant state, the same permutation invariance as premise P3 of the port-cap class). For a cell on k distinct sites, a labelling with j protons has probability Z^(j) N^(k−j) / A^(k) (falling factorials, exact rationals). Each term's expectation is the sum of its cell caps times the probability of its counted labellings. The result is symmetric under Z ↔ N and is a polynomial in Z and N, so it has no cusp at N = Z.

## Arms, scored on the same 1,009 transitions

- **P0** production step + ladder step (current Conditional row's step)
- **P1** ladder step alone (production step dropped)
- **P2** charge-symmetric step + ladder step
- **P3** charge-symmetric step alone

For each arm: predicted Q = Q_n(measured) + step − ΔE_C(corpus), against AME Q. Report median |ΔQ|/Q per mass band and overall, the mean step against the need, and rms of (need − step).

## Pass criteria (fixed now)

- **E1 (exactness):** P2/P3 strong part is exactly symmetric under Z ↔ N on every A ≤ 40 (difference 0 as rationals in the caps).
- **T1:** P2 has a lower overall median |ΔQ|/Q than P0 AND a lower rms(need − step).
- **T2:** P2's mean step is within 1 MeV of the mean need (13.79 MeV).
- A pass is a lead for a derivation, not a result: the S_A average is a modelling choice (Reading) until derived.

The ladder step and the Coulomb are used exactly as on main. The measured Q_n is used to isolate the binding part, as in ACCURACY §1b.

## Addendum 1 (written before the run): T = 1 pairing arm

Arm **P5** = P2 + the like-pair bonus of `conj:t1-interface-pairing` exactly as on main: P = −U₁ ln μ₊ (`t1_pair_bonus()`, ≈ 1.2785 MeV) per completed like pair, pair count ⌊N/2⌋ + ⌊Z/2⌋. Its step is P·(pairs(Z+1, N−1) − pairs(Z, N)): +P for an odd-odd parent, −P for an even-even parent, 0 for odd A. **T3:** P5 lowers the overall median |ΔQ|/Q below P2 AND lowers the even-even/odd-odd split of the mean (need − step). Not blind: the parity staggering is known. P is a Reading, not chosen here.

## Addendum 2 (written before the run): ground-state placement arm, like for like

Source: `computations/probes/strong_ground_state_placement/strong-by-placement.json` from PR #12901 (thread "Close the strong binding shortfall"), strong parts per nuclide "A,Z" for three placements on the one-density + octahedra + TF base. There, the S_A average loses about a quarter of absolute binding (25.45 % mean), while the ground-state placement gives 4.48 %. Arms, all from that file so the edge shares match: **G0** p_pref step + ladder, **G1** S_A step + ladder, **G2** ground-state step + ladder, **G3** G2 + T = 1 pair bonus. Ladder, Coulomb, need and Q_n as in arms P0–P5. **T4:** G2 has a lower overall median |ΔQ|/Q than G1. **T5:** G3 has median below 26.5 % (route C's P2). Transitions missing from the file are dropped and counted.

## Addendum 3 (written before the run): Coulomb-aware placement, same protocol as addendum 2

Arm **G4**: PR #12901's Coulomb-aware placement (commit 10a696b06, `strong_ground_state_coulomb/binding-by-arm.json`). Its strong part is recovered as strong_C = strong_GS + (B_C − B_U) + (EC_C − EC_U), as the owning thread states. Step + ladder, same need, Coulomb and Q_n. **T6:** G4's median below G2's 63.3 %. The owning thread expects little change (the local search barely moves the protons).

## Addendum 4 (written before the run): outward placements, same protocol

Arms from PR #12901 `strong_outward_placement/strong-by-arm.json`: **G5** IN-own, **G6** OUT-own (spread-out end), **G7** OUT+C, each step + ladder. **T7:** G6's median below G2's 63.3 %. Comparison only.
