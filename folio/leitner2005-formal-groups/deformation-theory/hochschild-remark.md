**2.1.3.1.** We give explicitly the formula for the co-boundary map for $\varphi \colon A^{\otimes 2} \to A$ as

$$
\delta_\cdot\varphi(a, b, c) := a\cdot\varphi(b, c) - \varphi(a\cdot b, c) + \varphi(a, b\cdot c) - \varphi(a, b)\cdot b.
$$

In general for $\varphi \colon A^{\otimes n} \to A$ we have

$$
\delta_\cdot\varphi(a_1,\dots,a_{n+1}) := a\cdot\varphi(a_2,\dots,a_{n+1}) - \varphi(a_1\cdot a_2, a_3,\dots,a_{n+1}) + \dots + (-1)^{n+1}\varphi(a_1,\dots,a_n)\cdot a_{n+1}.
$$

**2.1.3.2.** We denote the cohomology groups of this complex by $HH^n(A, A)$ and one can identify the first two as follows: $HH^0(A, A)$ is the center of the algebra $A$ with multiplication $\cdot$; $HH^1(A, A)$ is the derivations of $A$ modulo inner derivations.

**2.1.3.3.** Let us assume that $n < \infty$. If we suppose that $\star_\lambda = \sum_{0\le i\le n}\lambda^i\star_i$ defines a $k[\lambda]/\lambda^{n+1}$-algebra structure, asking that it integrates to order $n+1$ is to ask for a $\star_{n+1}$ such that associativity holds modulo $\lambda^{n+2}$ for $\star'_\lambda := \star_\lambda + \lambda^{n+1}\star_{n+1}$. Collecting the $\lambda^i$-terms of

$$
a\star'_\lambda(b\star'_\lambda c) - (a\star'_\lambda b)\star'_\lambda c) \overset{\mathrm{REQ}}{=} 0
$$

for $0 \le i \le n$, we see that associativity of $\star_\lambda$ ensures their vanishing. Thus we are only left to consider the $\lambda^{n+1}$ term, which we may write as

$$
\delta_\cdot\star_{n+1} = \sum_{\substack{i+j=n+1\\ i,j\ge 1}} \star_i\,\bar\circ\,\star_j \tag{2.1.3.3.1}
$$

where $f\,\bar\circ\, g(a, b, c) := f(g(a, b), c) - f(a, g(b, c))$ for $k$-linear maps $f, g \colon A \to A$. We note that the right hand side of (2.1.3.3.1) is automatically a co-cycle and it is a co-boundary if and only if $\star'_\lambda$ is associative (\cite{gerstenhaberschack1992} Thm. 3).

**2.1.3.4.** Suppose that we have an infinitesimal deformation $\cdot + \lambda\star_1$. In order for this deformation to lift to order 2 we have by (2.1.3.3.1) the requirement that $\delta_\cdot\star_2 = \star_1\bar\circ\star_1$. Suppose now that $\star_\lambda = \cdot + \lambda\star_1$ and $\hat\star_\lambda = \cdot + \lambda\hat\star_1$ are equivalent infinitesimal deformations with equivalence given by $\mathrm{id} + \lambda f_1$. Collecting the $\lambda$ terms we have

$$
\star_1(a, b) + f_1(a\cdot b) = f_1(a)\cdot b + a\cdot f_1(b) + \hat\star_1(a, b)
$$

so that $\star_1 - \hat\star_1 = \delta_\cdot f_1$ is a co-boundary. It follows that we may identify $HH^2(A, A)$ with the infinitesimal deformations modulo trivial infinitesimal deformations.

> **Erratum E2.2.** In 2.1.3.1 the last term of $\delta_\cdot\varphi(a,b,c)$ is printed $\varphi(a,b)\cdot b$; it is $\varphi(a,b)\cdot c$. In the general formula the first term is printed $a\cdot\varphi(a_2,\dots)$; it is $a_1\cdot\varphi(a_2,\dots,a_{n+1})$. Both follow from the general pattern, and the corrected forms are the ones used in 2.1.3.3 and in [Remark 2.2.1](#rem:kks-natural).

> **Erratum E2.3.** In 2.1.3.3 the associativity expression has an unbalanced parenthesis: it is $a\star'_\lambda(b\star'_\lambda c) - (a\star'_\lambda b)\star'_\lambda c$. The operation $f\,\bar\circ\,g$ is defined "for $k$-linear maps $f, g\colon A\to A$"; it needs $f, g \colon A\otimes A \to A$, since both are applied to two arguments. With 2.1.3.1, one checks that the $\lambda^{n+1}$-coefficient of the associator is $\delta_\cdot\star_{n+1} - \sum\star_i\bar\circ\star_j$, so (2.1.3.3.1) has the right sign.

> **Erratum E2.4.** "it is a co-boundary if and only if $\star'_\lambda$ is associative": the right hand side of (2.1.3.3.1) does not involve $\star_{n+1}$. What is meant is that it is a co-boundary if and only if some $\star_{n+1}$ makes $\star'_\lambda$ associative modulo $\lambda^{n+2}$; (2.1.3.3.1) then says which $\star_{n+1}$ do. Typographical: "the the co-boundary map".
