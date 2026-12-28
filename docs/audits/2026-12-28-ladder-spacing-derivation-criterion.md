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
