**Conditional on [Seven-term atomic mass formula with $q$-integer coefficients](#conj:q-integer-mass-formula).**
*The LP dual of the $CH_4$ :refterm[molecular braid]{#benzene-molecular-braid} in $H_{26}(q)$ selects the $S_4$-symmetric strand ordering as the ground state. The four C--H bond energies are equal by symmetry.*

*The LP dual for $CH_4$ has the structure:*

$$
  \min_{\pi \in S_{26}} \; \Phi_1(\mathcal{M}(C, H_1, H_2, H_3, H_4; \pi))
$$

*The $S_4$ symmetry of the optimum means:*
1. *Each C--H bond has the same traced volume $\hat{V}_b$.*
2. *Each H--H repulsion has the same $\Phi_1$ penalty.*
3. *The total binding energy is exactly $4 \times \mathfrak{E}_{\mathrm{bind}}^{CH}$.*

*The LP dual shadow prices:*
- *$y_{CH}$: marginal value of one C--H bond, the model's counterpart of the single-bond dissociation energy*
- *$y_{HH}$: repulsion penalty per H--H pair (6 pairs total)*
- *$y_{\mathrm{sym}}$: symmetry premium — the $S_4$-symmetric arrangement is lower in $\Phi_1$ than any asymmetric alternative*

*The symmetry premium $y_{\mathrm{sym}} > 0$ is the braid-theoretic origin of the **regular tetrahedron**. Breaking $S_4$ symmetry (e.g., compressing one H--C--H angle) costs $\Phi_1$ through increased H--H repulsion.*

**What is proved and what is conjectured.** Once every C--H bond has the same energy, the total binding energy is four times that energy; this step is unconditional. The conjecture is that the $S_4$-symmetric ordering is the minimiser and that the symmetry premium is positive. In the Lean formalisation both are the hypothesis class `Ch4BondSymmetry`, which has no instance.
