*Let $R$ be a commutative ring and $\Omega \ge 1$. Let $F$ be the free $R$-module on the subsets $J$ of $\{1, \dots, \Omega\}$, with the bilinear form in which the basis $e_J$ is orthonormal. For $\alpha \in \{1, \dots, \Omega\}$ let $b_\alpha^\dagger e_J = e_{J \cup \{\alpha\}}$ if $\alpha \notin J$, and $0$ otherwise. Put $A^\dagger = \sum_\alpha b_\alpha^\dagger$, and let $u_k = \sum_{|J| = k} e_J$.*

*(a) $\langle u_k, u_k\rangle = \binom{\Omega}{k}$, and for $1 \le k \le \Omega$*
$$
  \langle u_k, A^\dagger u_{k-1}\rangle^2 = k\,(\Omega - k + 1)\,\langle u_k, u_k\rangle\,\langle u_{k-1}, u_{k-1}\rangle .
$$

*(b) For $k \ge 1$ and every single orbital $\alpha$, $\;\Omega\,\langle u_k, b_\alpha^\dagger u_{k-1}\rangle = \langle u_k, A^\dagger u_{k-1}\rangle$.*

Here $J$ is the set of occupied pair orbitals of a shell with $2\Omega$ states, and $u_k$ is the state in which $k$ pairs are spread evenly over the shell. It is the state of seniority zero, and $k(\Omega - k + 1)$ is [Racah's weight](#lem:quasi-spin-seniority-energy) \cite{racah1943,kerman1961}, here computed from the states and not from the commutation relations. Where the squared norms are invertible, (a) says that the normalised squared overlap for adding a pair is $k(\Omega - k + 1)$. If $\Omega$ is invertible too, (b) gives $k(\Omega - k + 1)/\Omega^2$ for a pair placed in one fixed orbital. So the squared overlap for $A^\dagger$ is $\Omega^2$ times that for one orbital. One factor $\Omega$ is the squared norm of $A^\dagger e_\emptyset$, so a normalised coherent pair is favoured by the factor $\Omega$. The weight is used in [the preformation factor of $\alpha$ decay](#prop:seniority-alpha-preformation-and-qalpha-split), where one coherent pair of protons and one of neutrons are taken from the parent. That use is a model.
