The idea is that every transfer factor is a polynomial in one fixed $2\times 2$ matrix. So all factors commute, and each readout is a weighted sum of two eigenvalue products. The two arrangements differ only at their first two positions, and there the difference of the readout products factors into terms whose signs can be read off.

**Step 1: the readout in eigen-coordinates.** By the [transfer-matrix construction](#prop:beta-decay-transfer-matrix), the [typed crossings](#def:typed-crossing-operator) give the factors $T(d) = S + d\,\mathbf{1}$, where

$$
S = T_{pp} = \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}, \qquad h = q - q^{-1},
$$

and $d = 0$, $-h/2$ or $-h$ for a $pp$, $pn$ or $nn$ crossing. The matrix $S$ has trace $h$ and determinant $-1$, hence eigenvalues $\lambda_+ = q$ and $\lambda_- = -q^{-1}$, and it satisfies $S^2 = hS + \mathbf{1}$. Every product $M_i = \prod_{j>i} T(d_{ij})$ is therefore a polynomial in $S$, and it reduces to $M_i = \alpha\mathbf{1} + \beta S$. Because $S$ has bottom row $(1, 0)$, the readout is $\hat V_i = z(M_i)_{12} + (M_i)_{22} = z\beta + \alpha$. On the two eigenvectors of $S$, $M_i$ acts by $\mu_\pm = \alpha + \beta\lambda_\pm = \prod_{j>i}(\lambda_\pm + d_{ij})$. Solving these two equations for $\alpha$ and $\beta$ gives

$$
\hat V_i = c_+\mu_+ + c_-\mu_-, \qquad
c_+ = \frac{z + q^{-1}}{q + q^{-1}},\quad c_- = \frac{q - z}{q + q^{-1}},\quad c_+ + c_- = 1 .
$$

The crossing types contribute the eigenvalue pairs $(\lambda_+ + d, \lambda_- + d)$: $(q, -q^{-1})$ for $pp$, $(\kappa, -\kappa)$ with $\kappa = (q+q^{-1})/2$ for $pn$, and $(q^{-1}, -q)$ for $nn$.

**Step 2: the two arrangements.** In both $p\,n\,n\,n\,n$ and $n\,p\,n\,n\,n$, positions $2, 3, 4$ hold neutrons followed only by neutrons, so their readouts coincide. The arrangements differ only at positions $0$ and $1$:

| | position $0$: $(\mu_+, \mu_-)$ | position $1$: $(\mu_+, \mu_-)$ |
|---|---|---|
| sorted $p\,n\,n\,n\,n$ | $(\kappa^4, \kappa^4)$ | $(q^{-3}, -q^{3})$ |
| prescribed $n\,p\,n\,n\,n$ | $(\kappa q^{-3}, \kappa q^{3})$ | $(\kappa^3, -\kappa^3)$ |

**Step 3: the gap.** Write $R_{\mathrm{sort}} = \hat V_0\hat V_1$ for the sorted arrangement and $R_{\mathrm{int}}$ for the prescribed one. Using $c_+ + c_- = 1$,

$$
R_{\mathrm{sort}} = \kappa^4\,(c_+q^{-3} - c_-q^{3}), \qquad
R_{\mathrm{int}} = \kappa^4\,(c_+q^{-3} + c_-q^{3})(c_+ - c_-) .
$$

Expand $R_{\mathrm{sort}}$ with the factor $c_+ + c_-$ restored. The terms $c_+^2q^{-3}$ and $c_-^2q^3$ cancel against $R_{\mathrm{int}}$, and what is left is

$$
R_{\mathrm{int}} - R_{\mathrm{sort}} = 2\,c_+c_-\,\kappa^4\,\frac{q^6 - 1}{q^3},
\qquad
4c_+c_- = \frac{4q\,(q - z)(qz + 1)}{(q^2+1)^2}.
$$

This is where $z$ matters: it enters the gap only through $c_+c_-$, which is positive exactly when $-q^{-1} < z < q$. For $q > 1$ every other factor is positive, so $R_{\mathrm{int}} > R_{\mathrm{sort}}$. At $q = 1$, $h = 0$, the gap vanishes, and the two arrangements tie.

**Step 4: from the signed gap to $\Phi_q$.** $\Phi_q$ compares absolute values, so the inequality $R_{\mathrm{int}} > R_{\mathrm{sort}}$ settles the question only once $R_{\mathrm{sort}} \ge 0$. Since $\kappa^4 > 0$, this means the sorted position-$1$ readout must be non-negative. In terms of $z$ that condition is $z \ge (q^2-1)(q^4+1)/\bigl(q(q^4 - q^2 + 1)\bigr)$. At the canonical parameter $z = q^3/(q^2+1)$ of the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace), which lies in the window for all $q > 1$ because $q - z = q/(q^2+1) > 0$, the readouts become

$$
\hat V_1^{\mathrm{sorted}} = \frac{q^4 + 1 - q^6}{q^3(q^2+1)}, \qquad
\hat V_2 = \frac{q^4+1}{q^2(q^2+1)}, \qquad
\hat V_3 = \frac{1}{q(q^2+1)}, \qquad \hat V_4 = 1 .
$$

For $1 < q \le 6/5$, $q^6 < q^4 + 1$, since $(6/5)^6 = 2.985984 < (6/5)^4 + 1 = 3.0736$ and $q^6 - q^4$ is increasing for $q > 1$. So $0 < R_{\mathrm{sort}} < R_{\mathrm{int}}$, and the shared readouts are positive. Taking logarithms and adding the shared positions gives

$$
\Phi_q(p\,n\,n\,n\,n) - \Phi_q(n\,p\,n\,n\,n) = \log R_{\mathrm{sort}} - \log R_{\mathrm{int}} < 0 .
$$

The sorted arrangement therefore has strictly smaller volume, and the interleaved, tail-packed arrangement is not the minimiser at $A = 5$, $Z = 1$.

The same last step proves the general clause. For any $q > 1$ and any $z$ in the window, Step 3 gives $R_{\mathrm{int}} > R_{\mathrm{sort}}$; if in addition the sorted position-$1$ readout is non-negative, then $0 \le R_{\mathrm{sort}} < R_{\mathrm{int}}$, and if the shared readouts $\hat V_2, \hat V_3$ are non-zero, multiplying both sides by $|\hat V_2\hat V_3|$ and taking logarithms gives the same strict inequality of volumes. The window condition alone is not enough. When $z$ is close to $-q^{-1}$, $R_{\mathrm{sort}}$ is negative and its absolute value can exceed $R_{\mathrm{int}}$; at $q = 11/10$, $z = 0$ both products are negative and $|R_{\mathrm{sort}}| > |R_{\mathrm{int}}|$. The equality at $q = 1$ is the vanishing of the gap noted in Step 3. ∎
