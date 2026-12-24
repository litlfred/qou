**Structural constraint**

The full-twist $\Delta_n^2$ acts on each Wedderburn block $V_\lambda$ of $H_n(q)$ by the central scalar $q^{2c(\lambda)}$, where $c(\lambda) = \sum_{x \in \lambda}(j_x - i_x)$ provides the content sum of the partition $\lambda \vdash n$ \cite{geckpfeiffer2000, mathas1999}. Trivial action of the full-twist on $\Phi_n$ restricts the partitions in the Wedderburn decomposition of $\Phi_n$ to those with content sum zero, when $q$ is not a root of unity. Every self-conjugate partition $\lambda = \lambda'$ has content sum zero. For $n \leq 14$ these are the only ones, but the converse first fails at $n = 15$, for $(6,3,2,2,2)$, and it fails at $n = 20$, for $(6,4,4,3,3)$. At $n = 2$ no partition has content sum zero, so trivial action of the full twist would mean $\Phi_2 = 0$. The conjecture therefore starts at $n = 8$. From $n = 20$ on, that $\Phi_n$ is supported on self-conjugate partitions at saturated $n$ is a further assumption.

For $n \notin \mathfrak{M}$, the constraint fails. Non-self-conjugate partitions enter $\Phi_n$, and the full-twist acts by a non-trivial scalar. 

**Homological reformulation**

The Hoefsmit seminormal form supplies explicit matrices for $\sigma_i$ on each $V_\lambda$. Direct multiplication recovers the full-twist eigenvalue $q^{2c(\lambda)}$. The matrices were evaluated for $n = 3, \dots, 10$ and give this eigenvalue, as they must. The evaluation does not involve $\Phi_n$, so it says nothing about shells.

The conjecture reformulates this homologically. Instead of verifying $\Phi_n$ with matrices, one verifies the content-sum condition, which is necessary for self-conjugate support. This approach accesses saturation at $n \in \{50, 82, 126\}$ without matrix multiplication.

**Global topological neutrality**

Globally, $\Phi_n$ is identified as the global section of the mass functor over $\mathbf{C}$ ([$\Phi_n$ as global section of the mass functor](#rem:phi-n-global-section)). A non-trivial full-twist action propagates unbounded ribbon flux through the brane tower. Finite observable mass demands global topological neutrality at saturation.

**Operator-level support**

The assumption that $\Phi_n$ is supported on self-conjugate partitions is about the operator: it says that $\Phi_n$ is zero on every other isotypical component of $H_n(q) = \bigoplus_\lambda \mathrm{End}(V_\lambda)$. For $n \leq 14$ it follows from the trivial action of the full twist.

This does not imply the Plancherel-weighted character sum:

$$
\sum_{\lambda = \lambda'} w_\lambda \cdot \chi^\lambda(\beta_{\mathrm{atom}}).
$$

The character sum vanishes identically at certain atomic-braid cycle types. So the conjecture does not give a value for the binding energy at a magic shell.

**Discussion**

No computation tests the conjecture yet: the element $\Phi_n$ has not been constructed for any $n$. What is proved is the content-sum condition above, which holds for every self-conjugate partition.


