# The angle of the beta-decay turn, Hund's rule and the port budget (2027-01-02)

Beans: qou-pdix, qou-vs2i, qou-6ldx. Starting point: the verdicts in `2027-01-02-nuclear-open-conjectures.md`
and `2027-01-02-particle-and-molecule-conjectures.md`. No measured value is used.

## Literature

- V. Bach, E. H. Lieb, M. Loss and J. P. Solovej, Phys. Rev. Lett. 72 (1994) 2981, arXiv:cond-mat/9307066: for a
  repulsive two-body interaction (positive as an operator on pairs), unrestricted Hartree-Fock minimisers have no
  unfilled shells. The positivity used here is a different one, of the repulsion between charge densities, and the
  question is simpler (which orbitals are paired), with a model of two numbers J and J'.
- In the paper already: `prop:three-strands-turn-by-every-angle` (the commutator generates turns),
  `prop:q-beta-eigenphase-hecke-obstruction` (no element with rational coefficients has the eigenvalues), and
  2 alpha = counit minus trace of the rung (commit 93d211598f, bean qou-pdix).
- Budget three from neutral bonds: `NeutralBondBudget`. The clash of budgets three and six in the scored row:
  `PortBudgetClash`.
- No source was looked for on reversal-odd generators beyond this repository, so no claim of novelty is made.

## Verdicts

| Question | Result | Smallest missing premise |
|---|---|---|
| Angle of the beta-decay turn (qou-pdix) | A reversal-odd generator with rational coefficients turns only by rational multiples of sqrt [3]; alpha is rational, so it is excluded. Without reversal-oddness every rational angle has a rational generator. | That the decay acts by a generator scaled to square -1, and that its angle is half of counit minus trace. Stays a choice; the bean stays open. |
| `conj:shell-filling-pairing-gap` | Hund's filling rule at every electron count, from a positive repulsion between equivalent orbitals, when every two different orbitals repel by the same amount. Without that, three orbitals are a counterexample (found by the independent review). | A definition of the site cost Phi_1 as such an energy. Stays open. |
| `conj:shell-filling-cost-separation` | Not derived. Positivity does not give it: it compares the inner repulsion with the level distance. | A definition of the site cost, and inner repulsion below the distance to the valence level. Stays open. |
| `conj:three-strand-port-cap` | Seven nucleons joined by single strands are all neutral and have six bonds each. So the budget three is a consequence of neutral bonds and not of neutral nucleons. | That each bond is neutral on its own. |

## Lean

`QOU/Nuclear/EigenphaseReversalOdd.lean`, `QOU/Observations/HundFromPositiveRepulsion.lean`,
`QOU/Nuclear/PortBudgetReading.lean`: no sorry, standard axioms only.
