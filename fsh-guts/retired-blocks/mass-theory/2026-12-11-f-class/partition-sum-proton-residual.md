*Let $\mathfrak{m}^{\mathrm{tower}}(\mathfrak{p}, q_0)$ be the pure-tower :refterm[proton]{#categorical-proton} mass. The proton tower residual equals the :refterm[electron]{#electron-knot} mass times the inverse-quantum-dimension sum over partitions of $3$:*

$$
    \Delta m_{\mathfrak{p}}
    \;:=\;
    m_{\mathfrak{p}}^{\mathrm{CODATA}} - \mathfrak{m}^{\mathrm{tower}}(\mathfrak{p}, q_0)
    \;\overset{?}{=}\;
    m_e\sum_{\lambda\vdash3}\frac{1}{\dim_q\lambda}
    \;=\;
    m_e\Bigl(2 + \frac{1}{[2]_q}\Bigr).
$$

The second equality is proved, as a formal sum, in [Frobenius Casimir of $H_3(q)$](#prop:h3-frobenius-casimir-markov-trace) (item 4). The same proposition shows that this sum is not the Markov trace of the Frobenius Casimir of $H_3(q)$: at $z = q^3/(q^2+1)$ that trace is $(q^4+q^2+1)(q^6+q^4+q^2+5)/(q^2+1)^2$, which is $6$ at $q=1$ where the sum is $5/2$. The element $C_{\dim_q}$ whose trace is the sum is built to have that trace, and at $z = q^3/(q^2+1)$ it is undefined because the $(1^3)$ block has Markov weight $0$; the sum over the surviving blocks is $1+1/[2]_q$. Consequently, the Markov trace of the Frobenius Casimir on $H_3(q)$ does not equal the inverse-quantum-dimension sum over partitions.

Both sides are treated as symbols: a residual $\Delta$, a mass scale $m_e$ and a unit $b$ standing for $[2]_q = q + q^{-1}$. The partition sum $1 + 1 + 1/[2]_q$ over $(3)$, $(1^3)$ and $(2,1)$ satisfies $[2]_q \cdot S = 2[2]_q + 1$, so at the classical point $[2]_q = 2$ it gives $2S = 5$. The conjectured identity $\Delta = m_e S$ is therefore equivalent to the fraction-free identity $[2]_q\,\Delta = m_e(2[2]_q + 1)$. This does not assert that the identity holds for the actual proton residual.

Whenever the residual is non-positive the identity fails, and the reason is a sign, so no number is needed to see it. For $q > 0$ the quantum integer $[2]_q = q + q^{-1}$ is positive, so its inverse is positive and the partition sum $S = 2 + 1/[2]_q$ exceeds $2$. With a positive mass scale the right-hand side $m_e S$ is therefore positive, and the identity cannot hold for any residual $\Delta \le 0$. The live tower is such a case when $q_0$ is pinned at the proton: $q_0$ is then solved from the production identity $m_{\mathfrak{p}} = \mathfrak{m}^{\mathrm{tower}} - 12\,m_e$, so the residual is $-12\,m_e$ by construction, whatever the inputs. For that residual the identity fails at every $q > 0$, and over any commutative ring it reduces to $m_e(14[2]_q + 1) = 0$, which over a field holds only at $[2]_q = -1/14$ or $m_e = 0$. The residual at the muon pin is not fixed by construction; its value, the evaluation at $q_0$ and the comparison with the measured proton mass are in [the measured comparison](#rem:partition-sum-proton-residual-measured-comparison).
