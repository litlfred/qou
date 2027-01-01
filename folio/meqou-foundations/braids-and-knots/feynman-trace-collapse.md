*Suppose $V_{\mathrm{phys}} = \varinjlim V^{\otimes n}$ admits the two-row Schur--Weyl decomposition of the [eigenbasis decomposition](#lem:feynman-eigenbasis-decomposition), so that $V^{\otimes n} = \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \leq 2} V_\lambda \otimes S_\lambda$. For a braid $\beta \in B_n$ acting by $\rho(\beta)$, the **path-integral amplitude on the eigenbasis** is the finite weighted sum of partial traces over the two-row irreducible Hecke sectors,*

$$
  \mathcal{A}(\psi_i \to \psi_f)
  =
  \int \mathcal{D}\phi\,e^{iS[\phi]/\hbar}
  \;:=\;
  \sum_{\lambda \vdash n,\ \ell(\lambda) \leq 2}
  w_\lambda \cdot \mathrm{tr}_{S_\lambda}\bigl(\rho(\beta)\bigr),
$$

*with the weights $w_\lambda$ fixed by the Markov identification of this section. No measure $\mathcal{D}\phi$ on paths is constructed: the integral sign is notation for the sum on the right. Each sector $\lambda = (n-k, k)$ contributes a finite endomorphism trace on a module of rank $d_\lambda$ ($d_{(n-k,k)} = \binom{n}{k} - \binom{n}{k-1}$) independent of the crossing length of $\beta$, and the sum requires no regularisation because $H_n(R, q)$ is semisimple at $q$ not a root of unity and $V_\lambda \neq 0$ only for the $\lfloor n/2 \rfloor + 1$ partitions $\lambda \vdash n$ with at most two rows.*
