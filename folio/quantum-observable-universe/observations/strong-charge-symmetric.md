**Conjecture (strong charge symmetry).** At fixed mass number, the strong part of the binding of a nucleus with $Z$ protons and $N$ neutrons equals that of its mirror, with $N$ protons and $Z$ neutrons.

The production placement fills a preferred sublattice with protons first, so its strong part is not symmetric under swapping protons and neutrons, although its edge rule is. The mirror rule evaluates the strong part with $\min(Z, N)$ protons. It agrees with the placement whenever $Z \le N$, satisfies the conjecture, and is the only function with both properties; all three are proved. That the strong part is charge symmetric is not derived, so a row that uses the mirror rule is conditional on this conjecture.

Lean: class `StrongChargeSymmetric` and theorems `mirrorSym_comm`, `eq_mirrorSym_of_symm_of_agree`, `mirrorSym_ne_of_not_symm` in [`MirrorPlacementSymmetry.lean`](../lean/QOU/Nuclear/MirrorPlacementSymmetry.lean).
