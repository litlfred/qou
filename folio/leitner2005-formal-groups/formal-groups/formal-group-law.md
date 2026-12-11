**Definition 4.1.1.**

**4.1.1.1** An *$n$-dimensional formal group law* is a system of power series $F = \{F_i\}_{i=1}^n$ in $k[[x_1,\dots,x_n,y_1,\dots,y_n]] = k[[x, y]]$ of the form

$$
F_i(x, y) = x_i + y_i + \sum_{J,K} c^i_{J,K}\, x^J y^K
$$

where we impose the conditions: (a) $c^i_{J,K} = 0$ if $J$ or $K = 0$; (b) the $F_i$ are assumed to satisfy the associativity condition $F(x, F(y, z)) = F(F(x, y), z)$.

**4.1.1.2** We say that a formal group law $F$ is *commutative* if $c^i_{J,K} = c^i_{K,J}$ for all $i$ and all $J, K$.

**4.1.1.3** A *morphism* $\varphi$ of formal group laws $F$ and $G$ is an $n$-tuple $\varphi = \{\varphi_i\}_{i=1}^n$ of power series $\varphi_i\in k[[x]]$ such that $F(\varphi(x), \varphi(y)) = \varphi(G(x, y))$.

**4.1.1.4** If $F$ is a formal group law, then the map $\mathrm{ev}\colon k[[x]]\to k$ sending $x_i\mapsto 0$ is *evaluation at the identity*.

**4.1.1.5** We say that a formal group law $F$ has an *inverse* given by $\mathrm{inv} = \{\mathrm{inv}_i\}_{i=1}^n$ for $\mathrm{inv}_i\in k[[x]]$ if $\mathrm{ev}\circ F(x, \mathrm{inv}(x)) = 0$.

We remark that \cite{hazewinkel1978} deals extensively with such notions, especially in the commutative case. We note that an inverse for a formal group law automatically exists and is unique (c.f. \cite{dieudonne1973} II.2.8). We now give several equivalent definitions of a formal group.

> **Erratum E4.1.** 4.1.1.3: the equation $F(\varphi(x),\varphi(y)) = \varphi(G(x,y))$ makes $\varphi$ a morphism *from $G$ to $F$* (it intertwines $G$ on the source with $F$ on the target), so "a morphism of $F$ and $G$" should be read in that direction; it also needs $\varphi(0) = 0$, i.e. no constant terms, for the substitutions to make sense, and $\varphi$ is an $m$-tuple when $F$ has dimension $m$ and $G$ dimension $n$.

> **Erratum E4.2.** 4.1.1.5: $\mathrm{ev}\circ F(x, \mathrm{inv}(x)) = 0$ only says that $F(0,\mathrm{inv}(0)) = \mathrm{inv}(0) = 0$, which every power series without constant term satisfies. The intended condition is $F(x, \mathrm{inv}(x)) = 0$ as power series (equivalently $F(\mathrm{inv}(x), x) = 0$), which is what makes $\mathrm{inv}$ exist and be unique as stated next.

**4.1.1.5 (this edition).** A formal group law $F$ has an *inverse* $\mathrm{inv} = \{\mathrm{inv}_i\}_{i=1}^n$, $\mathrm{inv}_i \in k[[x]]$ without constant term, if $F(x, \mathrm{inv}(x)) = 0$ in $k[[x]]^n$. Lean: `Leitner2005.Thesis.IsInverse`; that the printed condition holds for every $\mathrm{inv}$ without constant term is `Leitner2005.Thesis.printedInverseCondition_vacuous`.

