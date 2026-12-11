*Fix the :refterm[aether deformation parameter]{#aether-parameter} $q$. Sort the Wedderburn-block knot operators by energy:*

$$
  0 \;<\; E_1(q) \;\leq\; E_2(q) \;\leq\; \cdots \;\leq\; E_m(q),
$$

*where $E_\ell(q)$ is the $\ell$-th distinct nonzero value of $\{E(\lambda, q) : \lambda \vdash k,\; k \leq k_{\max}\} \cup \{E(\lambda, q) : \lambda \vdash n\}$, and set $E_0(q) := 0$. For $q$ in the generic locus, $H_n(R, q)$ is semisimple, with central primitive idempotents $e_\lambda$, $\lambda \vdash n$. One defines the **:defterm[confinement filtration]{#confinement-level}** $J^\bullet(q)$ of $H_n(R, q)$ as the sum of Wedderburn blocks*

$$
  J^\ell(q)
  \;:=\;
  \bigoplus_{\lambda \vdash n,\; E(\lambda, q) \leq E_\ell(q)} H_n(R, q)\, e_\lambda ,
  \qquad \ell = 0, 1, \ldots, m .
$$

*Each $J^\ell(q)$ is a two-sided ideal, $J^0(q) \subseteq J^1(q) \subseteq \cdots \subseteq J^m(q) = H_n(R, q)$, and $J^0(q)$ is the sum of the blocks of energy $0$.*

*Tied operators enter the filtration together at the level of their common energy. The filtration is well-defined under degeneracy.*

*A closed braid $K$ with :refterm[Hecke normal form]{#hecke-normal-form} $T_w \in H_n(R, q)$ is **confined at level $\ell$ at $q$** if and only if $\ell$ is the smallest integer with $T_w \in J^\ell(q)$. One writes $\ell(K, q) := \min\{\ell : T_w \in J^\ell(q)\}$.*

**Per-atom truncation $k_{\max}(K, q)$.**
*The truncation $k_{\max}$ is not a global parameter. The interaction-strand requirement determines it per atom-knot $K$ at $q$. It is the smallest $k$ such that the NF $T_w$ of $K$ requires no partition of size $> k$ to express its operator content. Concretely:*

1. *Compute the NF $T_w \in H_{n(K)}(q)$.*
2. *Determine the maximal $k \leq n(K)$ such that the operator $T_w$ has a nonzero projection on some Wedderburn block $\lambda \vdash k$ with $d_\lambda \geq 2$.*
3. *Set $k_{\max}(K, q)$ to this value.*

*Non-magic atoms typically have small $k_{\max}$. Magic configurations have larger $k_{\max}$ because shell closure forces additional operator content. One computes this once per atom-knot and witnesses it as part of $K$'s NF data.*
