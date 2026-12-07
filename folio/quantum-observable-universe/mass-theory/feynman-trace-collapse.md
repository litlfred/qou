*Suppose $V_{\mathrm{phys}} = \varinjlim V^{\otimes n}$ admits the complete eigenbasis of the [eigenbasis decomposition](#lem:feynman-eigenbasis-decomposition), so that $V^{\otimes n} = \bigoplus_\lambda V_\lambda \otimes S_\lambda$. For a braid $\beta \in B_n$ acting by $\rho(\beta)$, the **path-integral amplitude on the eigenbasis** is the finite weighted sum of traces over the irreducible summands,*

$$
  \langle\psi_f|\psi_i\rangle
  =
  \int \mathcal{D}\phi\,e^{iS[\phi]/\hbar}
  \;:=\;
  \sum_{\lambda \vdash n,\ \ell(\lambda) \leq 2}
  w_\lambda \cdot \mathrm{tr}_{S_\lambda}\bigl(\rho(\beta)\bigr),
$$

*with the weights $w_\lambda$ fixed by the Markov identification of this section. No measure $\mathcal{D}\phi$ on paths is constructed: the integral sign is notation for the sum on the right. The sum is finite and needs no regularisation, because $H_n(R, q)$ is semisimple at $q$ not a root of unity and $V_\lambda \neq 0$ only for the $\lfloor n/2 \rfloor + 1$ partitions $\lambda \vdash n$ with at most two rows.*
