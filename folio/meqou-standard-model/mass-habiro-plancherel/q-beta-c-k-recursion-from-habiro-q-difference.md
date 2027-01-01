*This is a reading, not a theorem.* Its hypothesis is on a series $F$ that the paper does not define as an element of a ring (see below); the implication it draws is the proved [recursion from a $q$-difference equation](#meqou-foundations:prop:q-difference-coefficient-recursions).

Let $c_k(q)$ be the Taylor coefficients of the precision ladder, so that $c_0 = 1$, $c_1 = 0$ and $c_2 = -1$, and let $F(\xi) = \sum_{k \ge 0} c_k(q)\,\xi^k$ be the fibre-level series associated to the operator-valued $T_\beta$ selection ([Min-Frobenius-norm collapse: T_β = S · 1 under the canonical Markov-trace inner product on H_n(R, q)](../../meqou-geometry-and-mass/mass-endomorphism/t-beta-markov-frobenius-collapse.md)). Write $(q;q)_k = \prod_{i=1}^{k}(1 - q^i)$.

One reads the series $F$ as a finite sum of $q$-exponentials,

$$
F(\xi) \;=\; \sum_{\lambda \in \Lambda} d_\lambda(q) \sum_{k \ge 0} \frac{(r_\lambda(q)\,\xi)^k}{(q;q)_k}, \qquad d_\lambda(q),\, r_\lambda(q) \in \mathbb{Q}(q).
$$

If it is one, the numbers $N_k = (q;q)_k\,c_k(q)$, as functions of generic $q$, satisfy a linear recursion of depth $d = |\Lambda|$,

$$
N_{k+1} \;=\; \sum_{j=1}^{d} a_j(q)\,N_{k+1-j}, \qquad a_j(q) = (-1)^{j-1}\,e_j(\{r_\lambda\}).
$$

The second statement follows from the first ([recursions from a $q$-difference equation](#meqou-foundations:prop:q-difference-coefficient-recursions), item 3). The recursion is for the $N_k$ and not for the $c_k$. A $q$-difference equation $F(q\xi) = p(\xi)\,F(\xi)$ alone gives a recursion for the $c_k$ whose coefficients depend on $k$ through $q^k$, and in general none with constant coefficients (items 1 and 2).

That $F$ has this form is a hypothesis. For the colored Jones function of a knot, a nonzero linear $q$-difference recursion, with coefficients polynomial in $q^{\pm 1}$ and $q^n$, always exists, since [the coloured Jones function is $q$-holonomic](#meqou-geometry-and-mass:prop:coloured-jones-q-holonomic) \cite[Thm. 1]{garoufalidis-le-2005}; that $F$ is of this kind is pending, and that theorem gives no bound on the depth.

The operator content is $T_\beta = S \cdot \mathbf{1}$, with $S$ pinned by the SDP constraint. The selector direction is $S$-independent and $q$-rational. The scalar $S = \mathfrak{Q}_\beta/E_0$ is not the ladder normalization. The reading takes $F(q) = \mathfrak{Q}_\beta(q)/[Q_A(q) \cdot \cos(\alpha_{\mathrm{eff}}(q))]$ as a single fibre-level Habiro object whose $q$-difference structure generates the $c_k$. This ratio is not a defined element of a ring in the paper, which is why the statement is a reading.

Given the hypothesis on $F$, the ladder is determined by the structural seed $c_2 = -1$, $d - 1$ further consecutive terms, and the rates $r_\lambda$; the recursion then generates the remaining terms.

Up to the sign $(-1)^{j-1}$ the recursion coefficients $a_j$ are the elementary symmetric polynomials of the per-mode rates $r_\lambda = (q-1)\mu_\lambda$. Under the :refterm[bar involution]{#meqou-foundations:bar-involution} $q \mapsto q^{-1}$ the prefactor is not bar-odd: $q-1 \mapsto q^{-1}-1 = -(q-1)/q$. It is bar-odd only up to the monomial twist $q$, $(q^{-1}-1)\,q = -(q-1)$ (the $j=1$ case of the Habiro-basis monomial twist). If every $\mu_\lambda$ is bar-even, a product of $j$ rates therefore picks up the sign $(-1)^j$ and the twist $q^j$. Then $a_j$ is bar-even for even $j$ and bar-odd for odd $j$, up to $q^j$. Both qualifications are part of the reading. The twist is not optional, and bar-evenness of the $\mu_\lambda$ is a pending hypothesis. Under them, the alternation is the structural law behind the ladder's parity bookkeeping.

Every cyclotomic polynomial $\Phi_n$ for $n > 1$ is self-reciprocal, satisfying $\Phi_n(1/q)\,q^{\varphi(n)} = \Phi_n(q)$, so divisibility by $\Phi_n$ is invariant under the bar involution $q \mapsto q^{-1}$ (in particular for $n \in \{2, 3, 6\}$ and all primes $p$).

In the reading, the Habiro element $F(q)$ is the trace of the $q$-heat kernel over the Hecke modules:

$$Z_q(t) = \sum_{\lambda \in \Lambda} d_\lambda(q) \cdot \exp_q(-\mu_\lambda(q) \cdot t).$$

With $\exp_q(x) = \sum_k x^k/[k]_q!$ and $[k]_q = (1-q^k)/(1-q)$, the mode $\exp_q(-\mu_\lambda t)$ is the $q$-exponential above with the rate $r_\lambda = (q-1)\mu_\lambda$ and $\xi = t$. Each mode satisfies a $q$-difference equation of first order, and the sum satisfies one of order at most $|\Lambda|$. The first ladder coefficients exclude one mode, and they exclude two modes whose rates change sign under $q \mapsto q^{-1}$ ([constraints](#meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions)); so $\Lambda$ is not the set of irreducible modules of $H_2(q)$ or $H_3(q)$ in the variable $\xi = t$. The $c_k(q)$ are specialised at $q_0$ only at the comparison with measurement.

The function $Z_q$ is not a Hahn–Exton $q$-Bessel function in the variable of the ladder. Such a function whose linear coefficient vanishes has no quadratic term either, while $c_1 = 0$ and $c_2 = -1$ ([constraints](#meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions), item 4). Its coefficients also obey [no recurrence of the form above](#rem:q-bessel-c-k-recurrence-cfinite). Because a Hahn--Exton $q$-Bessel function cannot match $(c_1, c_2) = (0, -1)$, that ansatz does not close $c_3$ at the archimedean evaluation. The $q$-Bessel object lives in the brane-tower limit.
