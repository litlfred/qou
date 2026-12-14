# Results: averaged and ground-state strong readouts (2026-12-14)

Preregistration: [PREREGISTRATION.md](PREREGISTRATION.md) (items 1-5 in 6d041c54a; addenda 1-2 before
their runs). Scored column: production `strong_contact_budget_mev` minus corpus Coulomb, then the
production shell term recomputed on the new pre-shell binding.

## Averaged readout (trace over all charge-Z arrangements)

- Exactness: the closed-form average equals brute-force enumeration over all subsets (A <= 11) to
  3.6e-94 MeV.
- H0, mirror symmetry: exact (0.0) on all 226 mirror pairs in the table and on direct checks. No
  `min(Z, N)` rule is needed.
- Strong part: lower than production for 99.9 % of nuclides; median shift -18.1 % (range -21.4 % to
  +0.7 %). The preregistered guess (item 4) held.
- Accuracy, mean |B - AME| / AME, with shell term:

| set | n | production | averaged |
|---|---|---|---|
| preregistered set (`AME_BINDING`) | 61 | 12.85 % | 30.02 % |
| all AME 2020 (addendum) | 3547 | 9.35 % | 30.35 % |
| A 17-56 | 438 | 9.23 % | 25.57 % |
| A 57-150 | 1459 | 6.00 % | 27.59 % |
| A 151-300 | 1583 | 2.64 % | 26.84 % |

  Mean signed error moves from -0.15 % to -23.2 % on the full set. The sibling probe on branch
  claude/project-thread-klezt3 (capped `evaluate()` cells) found the same direction (median strong
  shift -19.9 %).

- Note on the preregistered set: item 2 called `AME_BINDING` "the set production scores". It holds
  only 61 named nuclides; the full comparison uses `computations/data/ame2020.json`. Both are reported.

## Ground-state check (addendum 2)

- G1: for 51 of 67 scored nuclides with A <= 16, some arrangement has a larger strong part than
  production's placement (largest gap 8.26 MeV, at Z = 2, N = 6). The other 16 are already optimal.
- G2: for 3342 of 3547 nuclides, a single proton-neutron swap from production's placement raises the
  strong part. Median gain 0.33 % of S, largest 15.09 MeV.

So production's `p_pref` placement is neither the average over arrangements nor the best arrangement.
It is one ordered arrangement, close to but below a local maximum.

## Lean

`QOU/Nuclear/ArrangementComplementSymmetry.lean` (sorry-free; axioms propext, Classical.choice,
Quot.sound): for any readout `f` with `f Sᶜ = f S`, the sum over z-subsets equals the sum over
(A - z)-subsets (`sum_powersetCard_compl_symm`), the counts agree (`card_powersetCard_compl_symm`),
and the maximum agrees (`sup'_powersetCard_compl_symm`). This proves mirror symmetry outright for
both the trace readout and the ground-state readout, with no conjecture class.

## What it means

- Switching production to the averaged readout makes mirror symmetry a theorem but costs about 21
  points of mean accuracy. The trace treats every arrangement as equally likely, which is an
  infinite-temperature isospin average, not a ground state.
- A binding energy is a ground-state energy, so the maximum over arrangements is the readout with the
  stronger derivational claim. It is also mirror symmetric by the same lemma. Its value is not yet
  computed beyond A = 16 (exact) and one-swap bounds (G2); the full maximum is a binary optimisation.
