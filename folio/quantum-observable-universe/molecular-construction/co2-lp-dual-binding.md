**Conditional on [Seven-term atomic mass formula with $q$-integer coefficients](#conj:q-integer-mass-formula).**
*The LP dual of the $CO_2$ :refterm[molecular braid]{#benzene-molecular-braid} selects the symmetric linear arrangement O=C=O with two double bonds as the ground state. It minimises $\Phi_1$ over all possible:*

1. *Bond order assignments: $(k_1, k_2)$ with $k_1 + k_2 \leq 4$ (carbon's valence).*
2. *Electron-bond assignments: which electrons are shared with which oxygen.*
3. *Strand orderings: permutations of 66 strands.*

**What is proved and what is conjectured.** The bond orders alone are fixed without the minimisation. In the orthogonal-channel program of [CO](#prop:co-lp-dual-binding) each oxygen has covalent capacity $2$ and carbon has capacity $4$, so $k_1, k_2 \le 2$ and $k_1 + k_2 \le 4$. With every channel binding, an optimum fills each budget, and the only such point is $(k_1, k_2) = (2, 2)$. The conjecture is the rest: that the symmetric linear arrangement minimises $\Phi_1$ over the electron assignments and the 66-strand orderings. In the Lean formalisation that selection is the hypothesis class `Co2SymmetricSelection`, which has no instance.
