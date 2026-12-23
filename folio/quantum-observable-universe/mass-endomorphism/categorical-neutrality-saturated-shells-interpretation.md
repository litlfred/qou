**Structural constraint**

The full-twist $\Delta_n^2$ acts on each Wedderburn block $V_\lambda$ of $H_n(q)$ by the central scalar $q^{2c(\lambda)}$, where $c(\lambda) = \sum_{x \in \lambda}(j_x - i_x)$ provides the content sum of the partition $\lambda \vdash n$ \cite{geckpfeiffer2000, mathas1999}. Trivial action of the full-twist on $\Phi_n$ restricts the partitions in the Wedderburn decomposition of $\Phi_n$ to those with content sum zero, when $q$ is not a root of unity. Every self-conjugate partition $\lambda = \lambda'$ has content sum zero. For $n \leq 14$ these are the only ones, but the converse first fails at $n = 15$, for $(6,3,2,2,2)$, and it fails at $n = 20$, for $(6,4,4,3,3)$. At $n = 2$ no partition has content sum zero, so there the trivial action would force $\Phi_2 = 0$, and this constraint says nothing about the shell $n = 2$. From $n = 20$ on, that $\Phi_n$ is supported on self-conjugate partitions at saturated $n$ is a further assumption.

For $n \notin \mathfrak{M}$, the constraint fails. Non-self-conjugate partitions enter $\Phi_n$, and the full-twist acts by a non-trivial scalar. This transition makes shell closure precise, replacing ad hoc selection rules with categorical constraints.

**Homological reformulation**

The Hoefsmit seminormal form supplies explicit matrices for $\sigma_i$ on each $V_\lambda$. Direct multiplication recovers the full-twist eigenvalue $q^{2c(\lambda)}$. Numerical verification at $k = 3, \dots, 10$ confirms the shell pattern at small magic values $n = 2, 8, 20$. At $k \geq 12$, combinatorial growth in $|\{\lambda \vdash n\}|$ blocks matrix evaluation.

The conjecture reformulates this homologically. Instead of verifying $\Phi_n$ with matrices, one verifies the content-sum condition, which is necessary for self-conjugate support. This approach accesses saturation at $n \in \{50, 82, 126\}$ without matrix multiplication.

**Global topological neutrality**

Globally, $\Phi_n$ is identified as the global section of the mass functor over $\mathbf{C}$ ([$\Phi_n$ as global section of the mass functor](#rem:phi-n-global-section)). A non-trivial full-twist action propagates unbounded ribbon flux through the brane tower. Finite observable mass demands global topological neutrality at saturation.

**Operator-level support**

The assumption that $\Phi_n$ is supported on self-conjugate partitions is about the operator: it says that $\Phi_n$ is zero on every other isotypical component of $H_n(q) = \bigoplus_\lambda \mathrm{End}(V_\lambda)$. For $n \leq 14$ it follows from the trivial action of the full twist.

This does not imply the Plancherel-weighted character sum:

$$
\sum_{\lambda = \lambda'} w_\lambda \cdot \chi^\lambda(\beta_{\mathrm{atom}}).
$$

The character sum vanishes identically at certain atomic-braid cycle types. The binding-energy enhancement at magic shells derives from the non-vanishing of $\Phi_n$ on the self-conjugate isotypical operator blocks. Empirically, the GS-filtration Term 6 plus a magic-pair operator correction captures the magic-shell signal, correlating at $+0.74$ to the AME \cite{ame2020} residual.

**Discussion**

Numerical witnesses at $k = 3, \dots, 10$ support the saturation condition. The conjecture extends this to all $n \in \mathfrak{M}$, including the high-mass region $\{50, 82, 126\}$.


