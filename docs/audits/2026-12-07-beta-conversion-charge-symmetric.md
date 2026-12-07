# Charge-symmetric per-conversion strong step for composite β⁻ Q (route C)

Issue #12862; refs #11775, #12526, #11265. Owner card 2026-12-07 13:29Z ("Do all of these, C first"). Scope (a), comparison only: nothing is wired and nothing is fitted. Preregistration: `computations/probes/beta_conversion_charge_symmetric/PREREGISTRATION.md`, committed (d20751a58) before any number.

## Why not "compute Q directly" by rearranging the subtraction

Q_β⁻ = Q_n + B(Z+1, N−1) − B(Z, N). In the production model the local site-flip difference equals the difference of absolute bindings exactly (cell identity E1, #12526), so a local rearrangement changes no number. A direct route has to change what the conversion step **is**. Route C asks whether the step the production model assigns to one n → p conversion is the right object.

## The defect

The production strong part counts mixed simplices with protons placed first on the `p_pref` sublattice. Near N = Z this goes as |N − Z| (PR #11776). The Pauli ladder already carries the isospin dependence, so on today's main (e38f29984) production step + ladder step overshoots the need by 3.16 MeV per conversion (mean over 1,009 transitions).

## The charge-symmetric step

Average the mixed-simplex count over all placements of Z protons on the A sites of the same complex (the S_A-invariant state, as in premise P3 of the port-cap class). A labelling with j protons on k given sites has probability Z^(j) N^(k−j) / A^(k), an exact rational. Hinges are two tetrahedra sharing an edge (6 sites), handled the same way. The result is a polynomial in Z, N, symmetric under Z ↔ N (E1 checked exactly for A ≤ 40), with no cusp at N = Z. No parameter is introduced.

## Result (measured Q_n, corpus Coulomb, Pauli ladder as on main)

| Band | N | need (MeV) | P0 production + ladder: step / rms / median | **P2 symmetric + ladder: step / rms / median** |
|---|---:|---:|---|---|
| 2–16 | 27 | 15.58 | 16.13 / 4.84 / 24.5 % | **15.25 / 4.82 / 20.5 %** |
| 17–56 | 175 | 13.16 | 15.16 / 4.18 / 25.3 % | **12.00 / 2.13 / 20.1 %** |
| 57–150 | 514 | 13.45 | 16.51 / 3.88 / 61.4 % | **12.50 / 1.79 / 25.0 %** |
| 151–300 | 293 | 14.62 | 18.89 / 5.60 / 208.9 % | **14.12 / 1.05 / 32.8 %** |
| all | 1009 | 13.79 | 16.96 / 4.52 / 68.0 % | **12.96 / 1.83 / 26.5 %** |

rms is of (need − step) in MeV; median is |ΔQ|/Q. Ladder alone (P1) gives 93.9 %, the symmetric step alone (P3) 217.6 %: both pieces are needed.

Preregistered checks: E1 pass, T1 pass (median 68.0 → 26.5 %, rms 4.52 → 1.83 MeV), T2 pass (mean step 12.96 vs need 13.79 MeV).

## Addendum 1: T = 1 pairing arm (P5, preregistered before the run)

P5 = P2 + the like-pair bonus of `conj:t1-interface-pairing` as on main (P ≈ 1.2785 MeV per completed like pair). T3 passes.

| Band | P2 median / rms | **P5 median / rms** |
|---|---|---|
| 2–16 | 20.5 % / 4.82 | 22.7 % / 4.76 |
| 17–56 | 20.1 % / 2.13 | **14.7 % / 1.66** |
| 57–150 | 25.0 % / 1.79 | **19.8 % / 1.35** |
| 151–300 | 32.8 % / 1.05 | **22.1 % / 0.73** |
| all | 26.5 % / 1.83 | **19.8 % / 1.47** |

The even-even vs odd-odd split of the mean residual falls from 2.77 to 0.21 MeV. Odd-A transitions are unchanged (19.6 %), as they must be. The light band (A ≤ 16) is not helped.

## Status and limits

- The S_A average is a **Reading**, not derived: it is the permutation-invariant state, but nothing yet forces the strong part to see the averaged rather than the ground-state placement. Not blind: the overshoot was known before the arm was written.
- Only the per-conversion step is scored. The effect on absolute binding B (the binding rows of ACCURACY) is not computed here and is the next test before any wiring.
- Nothing in a Lean proof uses these numbers.

## Next

1. Score absolute binding with the S_A-averaged strong part (all 2,542 nuclei), preregistered.
3. Look for a derivation: the averaged placement as the isospin-projected (T, T_z) state of the cluster.
4. Route B: the 15-strand decay word inside a nucleus.

## Route B plan: the decay word inside a nucleus (no number yet)

The ³H 15-strand row is Q(³H) = Q_n − ΔE_C(³He − ³H), with the strong change ≡ 0 on K₃ by `StrongChargeSymmetryK3` (mirror doublet, same isospin T). Generalised to any nucleus, one n → p conversion with a spectator cluster splits into two pieces:

1. **Analog step (same T):** Q_n − ΔE_C. The strong part does not change, by charge symmetry. This piece is direct, with no binding difference. For mirror transitions it is the whole Q.
2. **Isospin step T → T − 1 (non-mirror β⁻):** the energy of lowering the cluster's isospin by one at fixed A. Route C's S_A-averaged step plus the ladder is a model of exactly this piece; its scoring is above.

So route B, done structurally, is: (a) prove in Lean, over a commutative ring, that the strong part of the spectator ⊗ vertex word is invariant under the analog step given a charge-symmetry class (the K₃ argument for general A); (b) express the isospin step as a function of (A, T) alone, and check whether the S_A average is its isospin projection. The overlap with "Derive the mirror Coulomb shape factors" is piece 1's ΔE_C, which that thread owns; this thread uses its result.

Literature to read first: Wigner 1937 (SU(4) supermultiplets); Bohr–Mottelson vol. 1 §1-3 (isobaric analog states, Coulomb displacement energies); Nolen–Schiffer 1969 (the Coulomb anomaly of mirror nuclei); Janecke 1965 (isospin dependence of the symmetry energy).

## Addendum 2: ground-state placement (PR #12901), like for like (preregistered)

Strong parts per nuclide from PR #12901 (one-density + octahedra + TF base), three placements, same ladder, Coulomb and need. 1,009 transitions, none dropped.

| Arm | step mean (need 13.79) | rms(need − step) | median \|ΔQ\|/Q |
|---|---:|---:|---:|
| G0 p_pref + ladder | 17.13 | 4.72 | 72.2 % |
| **G1 S_A average + ladder** | **13.11** | **1.77** | **24.5 %** |
| G2 ground state + ladder | 16.18 | 3.28 | 63.3 % |
| G3 G2 + T = 1 pairing | 16.35 | 3.28 | 66.5 % |

T4 and T5 fail. The ground state is better only in A 17–56 (16.5 %).

**The tension.** On absolute binding (PR #12901) the ground state gives 4.48 % mean and the S_A average 25.45 % (it loses about a quarter of the binding). On the per-conversion step it is the other way round: S_A 24.5 %, ground state 63.3 %. No single classical placement gets both the size of the strong part and its isospin slope. This is what an isospin-invariant operator would give: the size from its ground state, the slope from how that ground state moves with T. The Heisenberg lift (PR #12898) is that operator for the edge term. The next test is its face/tetra/hinge lift on the same base, scored on both absolute binding and the step.

## Addendum 3: Coulomb-aware placement (PR #12901, commit 10a696b06)

G4 (Coulomb-aware placement + ladder): median 63.4 %, mean step 16.22 MeV, against G2 63.3 % and 16.18 MeV. T6 fails. The local swap search barely moves the protons (²⁰⁸Pb E_C 821.96 vs 825.30 MeV), so the step does not move toward the S_A value (13.11 MeV). A global, proton-outward placement was not tried (PR #12901's domain).

## Addendum 4: outward placements (PR #12901)

| Arm | step (need 13.79) | rms | median |
|---|---:|---:|---:|
| G5 IN-own | 17.13 | 4.72 | 72.2 % |
| G6 OUT-own (protons filled outside-in) | 25.49 | 12.48 | 308.1 % |
| G7 OUT+C | 16.60 | 6.56 | 69.7 % |

T7 fails. Spreading the protons outward makes the step much larger, not smaller: an outer proton shell plus an inner neutron core gains more strong count per added proton. **The placement route is closed for the step as well as for binding** (PR #12901). Every correlated classical placement overshoots the per-conversion step by 2.4 to 12 MeV; only the uncorrelated S_A average lands within 0.7 MeV of the need. Open question for a derivation: why the β⁻ step should see the S_A (trace) average of the isospin-invariant lift while the binding sees a correlated state.
