*For each filtration level $\ell \in \{0, 1, \ldots, \ell(K, q)\}$ at which the graded Markov trace $\mathrm{tr}_{M, \ell}$ exists ([graded Markov trace existence](#conj:gs-graded-markov-trace-existence)), and each primitive $\ell$-th root of unity $\zeta_\ell$, the cyclotomic projection*

$$
  \mathrm{Res}_{q \to \zeta_\ell}\bigl[\Phi_q(u) \cdot \mathrm{tr}_{M, \ell}(T_w)\bigr] \;\in\; \mathbb{R}
$$

*is a well-defined real number. Here $\Phi_q$ is the quantum dilogarithm. The value depends only on $\ell$ and the equivalence class of $T_w$ modulo $J^{\ell+1}(q)$.*

**Categorical statement.** The cyclotomic projection of $\Phi_q \cdot \mathrm{tr}_{M,\ell}$ in the Habiro completion forms the residue contribution attached to stratum $\ell$ by the filtered Hochschild spectral sequence.

**What is proved and what is open.** The cyclotomic projection $\widehat{\mathbb{Z}[q]} \to \mathbb{Z}[q]/(\Phi_\ell(q))$ of the [Habiro ring](#def:habiro-ring) onto each cyclotomic target ring is constructed algebraically and sends every element of $\widehat{\mathbb{Z}[q]}$ to its cyclotomic residue class. The conjectural content is the remainder: that $\Phi_q \cdot \mathrm{tr}_{M, \ell}(T_w)$ belongs to $\widehat{\mathbb{Z}[q]}$, that its residue at $\zeta_\ell$ is real, and that this residue depends only on the class of $T_w$ modulo $J^{\ell+1}(q)$. Downstream results take the archimedean per-level residue values as given data.

**Conjectural status.** The analytic literature guarantees the existence and reality of the residue. A proof within the present framework awaits that meromorphic-function infrastructure; downstream results take the residue values as given.

**Empirical witness.** The canonical residues for the :refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, and deuteron at $q_0$ match the Habiro side at machine precision.
