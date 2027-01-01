*Let $K$ be a commutative ring in which $2$ is a unit, $\mathcal{A}$ an associative $K$-algebra, $\varphi : \mathcal{A} \to K$ a linear functional and $B(f,g) = \tfrac12\bigl(\varphi(fg) + \varphi(gf)\bigr)$. Let $X_0, X_1, \dots$ be linear maps on $\mathcal{A}$ with $X_p(fg) = X_p(f)\,g + f\,X_p(g)$ and $\varphi \circ X_p = 0$. Let $e_0, e_1, \dots \in \mathcal{A}$ be such that every $w_n = \varphi(e_n^2)$ is a unit. Then:*

*(a) $\varphi(u \cdot X_pu) + \varphi(X_pu \cdot u) = 0$ for every $u \in \mathcal{A}$.*

*(b) The couplings $D_{npr} = B(e_n, X_pe_r)/w_n$ satisfy $w_nD_{npr} + w_rD_{rpn} = 0$.*

*(c) Call $(n,p,r)$ a fusion triad if each of $n, p, r$ is at most the sum of the other two and $n + p + r$ is even, and suppose $B(e_n, X_pe_r) = 0$ off the fusion triads. Then $C_{npr} = \tfrac12(D_{npr} + D_{nrp})$ is symmetric in $p, r$, vanishes off the fusion triads and satisfies*
$$
  w_nC_{npr} + w_pC_{prn} + w_rC_{rnp} = 0 .
$$
*For a finite set $S$ of modes and amplitudes $a_n$, the $n$-th mode coefficient of the advection of $u = \sum_{r \in S}a_re_r$ by $X = \sum_{p\in S}a_pX_p$ is the Galerkin transfer,*
$$
  \frac{B(e_n, Xu)}{w_n} = \sum_{p,r \in S} C_{npr}\,a_p\,a_r, \qquad\text{and, if } 3 \text{ is not a zero divisor in } K, \qquad \sum_{n \in S}w_na_n\sum_{p,r\in S}C_{npr}\,a_pa_r = 0 .
$$

The cyclic identity in (c) is Kraichnan's detailed conservation: energy is conserved within each triad. Models of the cascade usually assume it; here it follows from the Leibniz rule and $\varphi \circ X_p = 0$, which stands for incompressibility. Neither commutativity nor $\varphi(fg) = \varphi(gf)$ is needed, because the energy $\varphi(u^2)$ sees only the symmetric form $B$. The Clebsch–Gordan selection rule in (c) is a hypothesis.

The hypothesis that fails on $\mathcal{O}_q(\mathrm{SU}(2))$ is the untwisted Leibniz rule: its covariant fields are twisted, with the defect computed in [the twisted budget](#prop:twisted-transport-energy-budget). Untwisted fields with $\varphi \circ X = 0$ exist there too, namely the commutators $f \mapsto cf - fc$ with $c$ fixed by the modular automorphism.
