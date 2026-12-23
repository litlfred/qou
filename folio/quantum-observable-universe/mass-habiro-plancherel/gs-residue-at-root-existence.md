For an element $x$ of the [Habiro ring](#def:habiro-ring) $\widehat{\mathbb{Z}[q]} = \varprojlim_n \mathbb{Z}[q]/((q;q)_n)$ and a root of unity $\zeta$, the **Habiro evaluation** $\mathrm{ev}_\zeta(x) \in \mathbb{Z}[\zeta]$ is the image of $x$ under the cyclotomic projection $\widehat{\mathbb{Z}[q]} \to \mathbb{Z}[q]/(\Phi^{\mathrm{cyc}}_\ell(q)) \cong \mathbb{Z}[\zeta]$, with $\Phi^{\mathrm{cyc}}_\ell$ the $\ell$-th cyclotomic polynomial and $\ell$ the order of $\zeta$. In this block $\mathrm{Res}_{q \to \zeta}[x]$ means $\mathrm{ev}_\zeta(x)$; it is defined only for $x$ in the Habiro ring.

*Conjecture. For each filtration level $\ell \ge 1$ at which the graded Markov trace $\mathrm{tr}_{M, \ell}$ exists ([graded Markov trace existence](#conj:gs-graded-markov-trace-existence)), and each primitive $\ell$-th root of unity $\zeta_\ell$:*

1. *(membership) $\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)$ lies in the Habiro ring, where $\Phi_q$ is the quantum dilogarithm and $u$ is specialised as in the downstream mass formula, so that*

$$
  \mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr] \;=\; \mathrm{ev}_{\zeta_\ell}\bigl(\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr) \;\in\; \mathbb{Z}[\zeta_\ell]
$$

   *is defined;*
2. *(well-definedness) the value depends only on $\ell$ and the class of $T_w$ modulo $J^{\ell+1}(q)$.*

*It is real when the element is invariant under the bar involution $q \mapsto q^{-1}$, because evaluation at $\zeta_\ell$ turns the bar involution into complex conjugation, $\bar\zeta_\ell = \zeta_\ell^{-1}$. Bar-invariance is not part of the conjecture, so reality is not claimed.*

As a $q$-series the quantum dilogarithm has the unit circle as a natural boundary, so there is no residue at $\zeta_\ell$ in the sense of complex analysis; Habiro evaluation is the algebraic object that replaces it.

**Categorical statement.** The cyclotomic projection of $\Phi_q \cdot \mathrm{tr}_{M,\ell}$ in the Habiro completion forms the residue contribution attached to stratum $\ell$ by the filtered Hochschild spectral sequence.

**What is proved and what is open.** The cyclotomic projection of the Habiro ring \cite{habiro2004cyclotomic} onto each cyclotomic target ring is constructed algebraically, so $\mathrm{ev}_\zeta$ is defined on all of $\widehat{\mathbb{Z}[q]}$. Membership (1) and well-definedness (2) are open, and so is the specialisation of $u$: for $u = q$ the infinite product $(q;q)_\infty$ is $0$ in the Habiro ring, so the choice matters. Downstream results take the per-level values as given data.

**Empirical witness.** The canonical residues for the :refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, and deuteron at $q_0$ match the Habiro side at machine precision.
