*Let $R$ be a commutative ring and $n \ge 1$ an integer such that $n!$ is a unit of $R$. For a partition $\lambda$ of $n$ let $V_\lambda$ be the seminormal module of the symmetric group $S_n$ over $R$, which is free on the standard :refterm[Young tableaux]{#meqou-annexes:young-tableau} of shape $\lambda$ ([the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion) (ii) at $q = 1$). For an $R$-module $A$ put*

$$
  \mathbb{S}_\lambda(A) = \mathrm{Hom}_{S_n}\bigl(V_\lambda, A^{\otimes n}\bigr),
$$

*where $S_n$ permutes the factors of $A^{\otimes n}$.*

*(i) For all $R$-modules $A$ and $B$ the symmetric tensors of $A \otimes B$, that is, the elements of $(A \otimes B)^{\otimes n}$ fixed by $S_n$, decompose as*

$$
  \bigl((A \otimes B)^{\otimes n}\bigr)^{S_n} \;\cong\; \bigoplus_{\lambda \vdash n} \mathbb{S}_\lambda(A) \otimes \mathbb{S}_\lambda(B),
$$

*and the isomorphisms commute with the maps induced by all $R$-linear maps $A \to A'$ and $B \to B'$.*

*(ii) $\mathbb{S}_\lambda(R^d)$ is free. Its rank is the number of semistandard Young tableaux of shape $\lambda$ with entries in $\{1, \dots, d\}$.*

*(iii) Let $n = 3$, let $A$ be free of rank $2$ and $B$ free of rank $3$. The ranks of $\mathbb{S}_\lambda(A)$ and $\mathbb{S}_\lambda(B)$ are $4$ and $10$ for $\lambda = (3)$, $2$ and $8$ for $\lambda = (2,1)$, and $0$ and $1$ for $\lambda = (1^3)$. The symmetric tensors of $(A \otimes B)^{\otimes 3}$ have rank $4 \cdot 10 + 2 \cdot 8 + 0 \cdot 1 = 56$.*

For $\lambda = (n)$ the module $V_\lambda$ is trivial and $\mathbb{S}_\lambda(A)$ consists of the symmetric tensors of $A$; for $\lambda = (1^n)$ it is the sign module and $\mathbb{S}_\lambda(A)$ consists of the alternating ones. Over $\mathbb{C}$ the decomposition is classical \cite{fulton-harris1991}.

**Three quarks.** Read $A$ as the spin space of a quark and $B$ as its flavour space. Suppose, as two inputs that are not derived here, that the total wavefunction of three quarks is antisymmetric and that its colour factor is a singlet. Then the spin--flavour factor is symmetric, so it lies in the module of rank $56$. By (iii), spin $3/2$ (rank $4$) occurs only with the decuplet, spin $1/2$ (rank $2$) only with the octet, and the flavour singlet does not occur, because two spin states have no alternating tensor of degree $3$. Since the decomposition commutes with all linear maps of $A$ and of $B$, it is one of representations of spin and of flavour, and not only a count of dimensions.
