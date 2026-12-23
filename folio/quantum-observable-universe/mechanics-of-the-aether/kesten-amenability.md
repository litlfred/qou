Kesten \cite{kesten1959} proved that a group is amenable exactly when the norm of a symmetric random walk on it is as large as it can be. Popa \cite{popa1994} and Banica \cite{banica1998-quantum-subfactors} compare the same two numbers for subfactors and for compact quantum groups. This proposition proves the comparison for every weighted graph, and from it the statements for groups and for compact quantum groups.

A *weighted graph* on a set $I$ is a matrix $N_{ab} \geq 0$, symmetric and with finitely many non-zero entries in each row, together with a positive function $d$ on $I$ and a number $D$ with $\sum_b N_{ab} d_b = D\, d_a$. The fusion graph of a self-dual object $X$ is an example: $d$ is a dimension function and $D = d_X$. Write $\lVert N \rVert$ for the norm of $N$ as an operator on $\ell^2(I)$. For a finite set $S \subseteq I$ put
$$
  m(S) = \sum_{a \in S} d_a^2, \qquad \partial S = \sum_{a \in S,\; b \notin S} N_{ab}\, d_a d_b .
$$
The weighted graph is *amenable* when for every $\varepsilon > 0$ there is a non-empty finite set $S$ with $\partial S \leq \varepsilon\, m(S)$. A *mean* on $I$ is a positive linear functional $\mu$ on the bounded functions with $\mu(1) = 1$. The *outflow* of a bounded function $\varphi$ on $I \times I$ is $(\mathrm{fl}\,\varphi)(a) = d_a^{-1} \sum_b N_{ab} d_b\, \varphi(a, b)$. A mean is *reversible* when $\mu(\mathrm{fl}\,\varphi) = \mu(\mathrm{fl}\,\varphi^{T})$ for every bounded $\varphi$, where $\varphi^{T}(a,b) = \varphi(b,a)$.

**Proposition.**

1. **(Norm.)** For $I \neq \emptyset$, $\lVert N \rVert$ is the supremum of the quotients $\langle x, Nx\rangle / \lVert x\rVert^2$ over the finitely supported real vectors $x \neq 0$, and $\lVert N\rVert \leq D$.
2. **(Kesten's theorem for weighted graphs.)** $\lVert N \rVert = D$ if and only if the weighted graph is amenable, and if and only if it has a reversible mean.
3. **(Groups.)** Let $w \geq 0$ be a finitely supported weight on a group $\Gamma$ with $w(s^{-1}) = w(s)$, whose support generates $\Gamma$. The operator $(x \mapsto \sum_s w(s)\, x(g s))$ on $\ell^2(\Gamma)$ has norm $\sum_s w(s)$ if and only if $\Gamma$ has a left-invariant mean.
4. **(The half-line.)** For $q > 0$ consider the half-line $0 - 1 - 2 - \cdots$ with unit weights, $d_n = [n+1]_q$ and $D = [2]_q = q + q^{-1}$. Its norm is $2$ for every $q$, and it is amenable if and only if $q = 1$.
5. **(Compact quantum groups.)** Let $u$ be a unitary corepresentation of dimension $n$ of a compact quantum group. Assume that the coefficients of $u$ generate the algebra and that its character is self-adjoint. The quantum group is coamenable if and only if the fusion graph of $u$ has norm $n$. In particular, it is coamenable when $n = 2$ and the fusion graph is the half-line, as for $SU_q(2)$ with its fundamental corepresentation.

In part 5 a compact quantum group is given by its $*$-bialgebra $A$ of matrix coefficients. The coefficients of the irreducible unitary corepresentations are a basis of $A$, and $A$ has an invariant state $h$, the Haar state, with $h(x^* x) > 0$ for $x \neq 0$. The fusion graph of $u$ has the irreducible corepresentations as vertices, $N_{ab}$ is the multiplicity of $b$ in $u \otimes a$, and $d_a = \dim a$. *Coamenable* means that the counit $\epsilon$ is bounded by the norm of left multiplication for $\lVert x \rVert_h^2 = h(x^* x)$. That is, if $\lVert a x\rVert_h^2 \leq C \lVert x\rVert_h^2$ for all $x \in A$, then $|\epsilon(a)|^2 \leq C$. So $\epsilon$ extends to the reduced C\*-algebra.

The number $D$ belongs to the function $d$, and $\lVert N \rVert$ does not. The same graph can therefore be amenable for one dimension function and not for another. The half-line is the basic example.
