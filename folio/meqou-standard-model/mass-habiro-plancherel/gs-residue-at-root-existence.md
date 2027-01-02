For an element $x$ of the [Habiro ring](#meqou-geometry-and-mass:def:habiro-ring) $\widehat{\mathbb{Z}[q]} = \varprojlim_n \mathbb{Z}[q]/((q;q)_n)$ and a root of unity $\zeta$, the **Habiro evaluation** $\mathrm{ev}_\zeta(x) \in \mathbb{Z}[\zeta]$ is the image of $x$ under the cyclotomic projection $\widehat{\mathbb{Z}[q]} \to \mathbb{Z}[q]/(\Phi^{\mathrm{cyc}}_\ell(q)) \cong \mathbb{Z}[\zeta]$, with $\Phi^{\mathrm{cyc}}_\ell$ the $\ell$-th cyclotomic polynomial and $\ell$ the order of $\zeta$. In this block $\mathrm{Res}_{q \to \zeta}[x]$ means $\mathrm{ev}_\zeta(x)$; it is defined only for $x$ in the Habiro ring.

*Conjecture. There is a specialisation of the argument $u$ of the quantum dilogarithm $\Phi_q$ for which the infinite product $\Phi_q(u)$ converges in the Habiro ring to a non-zero element and for which, for each level $\ell \ge 1$, with $\mathrm{tr}_{M, \ell}$ the [graded Markov trace on the energy blocks](#meqou-foundations:prop:block-energy-graded-markov-trace), and each primitive $\ell$-th root of unity $\zeta_\ell$:*

1. *(membership) $\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)$ lies in the Habiro ring, so that*

$$
  \mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr] \;=\; \mathrm{ev}_{\zeta_\ell}\bigl(\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr) \;\in\; \mathbb{Z}[\zeta_\ell]
$$

   *is defined;*
2. *(well-definedness) the value depends only on $\ell$ and the class of $T_w$ modulo $J^{\ell+1}(q)$.*

*It is real when the element is invariant under the bar involution $q \mapsto q^{-1}$, because evaluation at $\zeta_\ell$ turns the bar involution into complex conjugation, $\bar\zeta_\ell = \zeta_\ell^{-1}$. Bar-invariance is not part of the conjecture, so reality is not claimed.*

As a $q$-series the quantum dilogarithm has the unit circle as a natural boundary, so there is no residue at $\zeta_\ell$ in the sense of complex analysis; Habiro evaluation is the algebraic object that replaces it.

**Categorical statement.** The cyclotomic projection of $\Phi_q \cdot \mathrm{tr}_{M,\ell}$ in the Habiro completion forms the residue contribution attached to stratum $\ell$ by the filtered Hochschild spectral sequence.

**Proved and open parts.** The cyclotomic projection of the Habiro ring \cite{habiro2004cyclotomic} onto each cyclotomic target ring is constructed algebraically, so $\mathrm{ev}_\zeta$ is defined on all of $\widehat{\mathbb{Z}[q]}$. Membership (1) and well-definedness (2) are open, and so is the specialisation of $u$. The requirement that $\Phi_q(u)$ be non-zero is needed: for $u = q$ the product is $(q;q)_\infty$, which is $0$ in the Habiro ring, because modulo $(q;q)_n$ every partial product $(q;q)_m$ with $m \ge n$ vanishes; for that choice (1) and (2) hold with value $0$ and say nothing. Downstream results take the per-level values as given data.

**Empirical witness.** The canonical residues for the :refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, and deuteron at $q_0$ match the Habiro side at machine precision.
