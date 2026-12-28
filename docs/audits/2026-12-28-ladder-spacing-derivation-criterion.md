# What would count as a derivation of the Pauli-ladder spacing (criterion, written before any comparison)

Date 2026-12-28. Bean qou-cojh. Committed before any number is compared.

The ladder has one free number, ε (equivalently the level spacing d = 8ε/(3A), or the layer spacing ω_n),
`2026-12-23-pauli-ladder-spacing-not-fixed.md`. A derivation of it must satisfy all of:

- **D1 Source.** ε is computed from statements already on main (axioms, definitions, proved results, or named choices
  already in the N/F tables), with no new constant and no measured value.
- **D2 Same object.** The quantity derived is the energy gap between consecutive single-nucleon levels of the same
  ladder that `IsAsymCoeff` reads (levels of one spin–isospin label within the fold layers), not another energy that
  happens to carry the same units (a shell-term quantum, a pair energy, a Coulomb scale).
- **D3 Mechanism.** The derivation names the operator whose spectrum gives the levels (a hop or kinetic term on the
  sites nucleons may use) and proves its level gap; a formula of the right size without an operator does not count.
- **D4 Uniqueness.** The premises fix ε: some other ε must contradict them (the converse of `fermiSpacing_exists`).
- **D5 No score.** The comparison with data comes after and cannot select between candidates.

If no statement on main meets D1–D3, the answer is "main has nothing to derive it from", with the missing premise named.

## Search of main against D1–D5 (after the criterion was committed, 848ac64f8c)

| Candidate on main | D1 | D2 | D3 | D4 | Verdict |
|---|---|---|---|---|---|
| Fold layers (`FoldLevelLadder`, `FccLayerOscillatorCount`, `LayerSpacingExactLadder`) | yes | yes | **no**: they count states per layer, no operator gives the gap | no | not a derivation |
| Shell-term quantum ħω(A) (`LayerSpacingShellQuantum`) | yes | **no**: it is the shell term's energy, not shown to be the ladder's level gap | no | — | reading only |
| FCC tension, qou-fcct (radius laws H, L2, strand-pair fold) | yes | **no**: fixes a length and density, not a level gap | no | — | supplies the density, not ε |
| Hop on FCC sites (`OnSiteCostAndHop`, audit 2026-12-23-hop-size-and-on-site-cost) | yes (premises H1–H3) | yes | yes: t = ħ²/(4md²) | **gives a bound, not a value** | see below |

The only operator on main is the hop. With one site per nucleon (H2) and the contact cost U (H3), U is over a hundred
times t, so nucleons stay one per site. The hopping energy, and so any asymmetry that motion can produce, is at most
288t²/U per nucleon, and `epsF_eq_zero_of_no_correction` then reads ε = 0. On main's own premises the kinetic ladder
is absent rather than undetermined.

**Result: main has nothing to derive the spacing from.** The missing premise is one of these:
1. a site spacing finer than one site per nucleon, so that nucleons can move (the open item 1 of
   `2026-12-23-pauli-ladder-spacing-not-fixed.md`); or
2. a source of the level gap other than nucleon motion, such as an operator on the strands whose spectrum is the ladder.

Neither is on main. The spacing stays open. Neither ħω(A) nor ε_F is chosen, and no score was used.
