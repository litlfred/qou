*Let $F(q) \in \mathbb{Z}[q, q^{-1}]^\wedge$ be a fibre-level Habiro element associated to the operator-valued $T_\beta$ selection ([Min-Frobenius-norm collapse: T_β = S · 1 under the canonical Markov-trace inner product on H_n(R, q)](../mass-endomorphism/t-beta-markov-frobenius-collapse.md)). Let $F(q)$ satisfy a $q$-difference equation of depth $d$:*

$$
F(q\xi) \;=\; R(q,\xi)\cdot F(\xi), \qquad R(q,\xi) \in \mathbb{Q}(q)[\xi, \xi^{-1}] \text{ of degree} \le d.
$$

*Conjecture: the precision-ladder coefficients $c_k(q)$, as functions of generic $q$, satisfy a depth-$d$ linear recursion:*

$$
c_{k+1}(q) \;=\; \sum_{j=1}^{d} a_j(q)\cdot c_{k+1-j}(q), \qquad a_j(q) \in \mathbb{Q}(q),
$$

*with kernel coefficients $\{a_j\}$ extracted from $R(q, \xi)$ via the $(u;u)_m \to u^k$ Habiro change-of-basis.*

The existence of such a recursion is a hypothesis on $F$. For the colored Jones function of a knot, a nonzero linear $q$-difference recursion, with coefficients polynomial in $q^{\pm 1}$ and $q^n$, always exists, since [the coloured Jones function is $q$-holonomic](#prop:coloured-jones-q-holonomic) \cite[Thm. 1]{garoufalidis-le-2005}; that $F$ is of this kind is pending (a hypothesis of this statement), and that theorem gives no bound on the depth $d$.

The operator content is $T_\beta = S \cdot \mathbf{1}$, with $S$ pinned by the SDP constraint. The selector direction is $S$-independent and $q$-rational. The scalar $S = \mathfrak{Q}_\beta/E_0$ is not the ladder normalization. Together, these define $F(q) = \mathfrak{Q}_\beta(q)/[Q_A(q) \cdot \cos(\alpha_{\mathrm{eff}}(q))]$ as a single fibre-level Habiro object. Its $q$-difference structure generates the $c_k$.

Given the hypothesis on $F$, the sequence $c_2, \ldots, c_8$ is determined by the structural seed $c_2 = -1$, the first $d - 1$ further terms, and the kernel $R(q, \xi)$; the recursion then generates the remaining terms.

Write the recursion coefficients as elementary symmetric polynomials $a_j = e_j(\{r_\lambda\})$ of the per-mode rates $r_\lambda = (q-1)\mu_\lambda$. Under the :refterm[bar involution]{#bar-involution} $q \mapsto q^{-1}$ the prefactor is not bar-odd: $q-1 \mapsto q^{-1}-1 = -(q-1)/q$. It is bar-odd only up to the monomial twist $q$, $(q^{-1}-1)\,q = -(q-1)$ (the $j=1$ case of the Habiro-basis monomial twist). If every $\mu_\lambda$ is bar-even, a product of $j$ rates therefore picks up the sign $(-1)^j$ and the twist $q^j$. Then $a_j$ is bar-even for even $j$ and bar-odd for odd $j$, up to $q^j$. Both qualifications are part of the claim. The twist is not optional, and bar-evenness of the $\mu_\lambda$ is a pending hypothesis. Under them, the alternation is the structural law behind the ladder's parity bookkeeping.

The cyclotomic factors $\Phi_d$ for $d \in \{2,3,6\}$ and for all primes $p$ are self-reciprocal. Divisibility by $\Phi_n$ is invariant under the bar involution for every $n > 1$. The identity $\Phi_n(1/q)\,q^{\varphi(n)} = \Phi_n(q)$ guarantees period-3 closure.

The Habiro element $F(q)$ is the trace of the $q$-heat kernel over the Hecke modules:

$$Z_q(t) = \sum_{\lambda \in \Lambda} d_\lambda(q) \cdot \exp_q(-\mu_\lambda(q) \cdot t).$$

The $q$-difference equation for $F(q)$ derives from the depth-1 Jackson equations of each mode. The net partition function satisfies a $q$-difference equation of depth $|\Lambda|$. The $c_k(q)$ are specialised at $q_0$ only at the comparison with measurement.

If, at the fibre level, $Z_q$ is a Hahn--Exton $q$-Bessel function (a hypothesis, pending), then its coefficients obey a recurrence whose coefficients depend on $k$ through $q^k$, and [no recurrence of the conjectured form](#rem:q-bessel-c-k-recurrence-cfinite). So that hypothesis is an alternative to the conjecture, not support for it. Archimedean closure of $c_3$ via an aether-fixed q-Bessel is refuted. The q-Bessel object lives in the brane-tower limit.
