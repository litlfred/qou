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

## Follow-on (2026-12-29): can either missing premise be derived? Same test D1–D5

Coordinator brief after Carl's "continue sibling follow on work" (2026-12-29 08:01Z).

### Route A: sites finer than one per nucleon

- **Quark or strand sites.** Main's nucleon is three strands (the Borromean rings, with N48 now stated through their
  point reflection, `prop:borromean-point-reflection-fcc`). A site that holds part of a nucleon is not a place another
  nucleon can use: putting quarks of two nucleons in one orbital is exactly the contact cost H3 of the hop audit,
  U = (7/6)δ or (3/2)δ, more than a hundred times t. Finer quark sites therefore re-enter as double occupation, not as
  room to move.
- **Finer grid at the same density.** The blocking comes from the density (one nucleon per packing cell, N47 and N48)
  and from U, not from the grid. A finer grid at the same density adds no free volume: any displacement of one nucleon
  overlaps a neighbour, so the contact cost is paid whatever the step length. A ladder needs vacancies, that is, fewer
  nucleons than packing cells, which contradicts close packing.
- **FCC holes.** The octahedral and tetrahedral holes are on main (`FccOctahedralCavities`). But the production binding
  is a contact graph between sites, so it gives no energy to a nucleon in a hole. D1 fails: occupying a hole would
  need a new premise.

Verdict: **not derivable on main.** Route A needs a premise against close packing (vacancies) or an energy for
hole occupation. Neither follows from the axioms. This is argued, not proved in Lean.

### Route B: a level gap that does not come from motion

- **Operator.** Main has one: the canonical Hamiltonian on two nucleons (`TwoNucleonHamiltonianLevels`,
  `TwoStrandReebBond`). Its isospin-0 and isospin-1 levels split with no motion, and summed over the contact graph
  that splitting is a term in total isospin T, which is the coefficient a(A) reads. D1, D2 and D3 hold.
- **D4 fails, at one named statement.** Audit `2026-12-26-two-nucleon-hamiltonian-levels.md` proves that the
  *sign* of the splitting depends on the clock momentum: at clock rate one, isospin 1 lies below isospin 0, and at
  unit clock momentum it lies above on one level. `def:categorical-hamiltonian` does not say which clock momentum a
  nucleus has. With the sign open, the scale is open too. `BondEnergyPerContact` adds that an energy depending only on
  total isospin cannot be one energy per contact, so "which pairs count" is a second open statement.

Verdict: **not derived, but reduced.** Route B has the operator. What is missing is (i) the clock momentum of a nucleus
and (ii) which pairs count. These are the same open items as the two-nucleon audit's §5, so the ladder spacing and
the two-nucleon level order now depend on one shared missing statement.

### Result

Neither premise follows from main. Route A conflicts with close packing. Route B reduces the ladder spacing to the
clock momentum of a nucleus, which main does not state. The spacing stays open, and neither route was chosen by score.
