The idea is that every set in the union is the zero set of a single real rational function that is not identically zero, and such a function has only finitely many zeros. A finite union of finite sets is finite, and a finite subset of $\mathbb{R}$ is both Zariski-closed and Lebesgue-null.

*Each shadow price is a rational function without poles on $Q$.* By [the rationality of shadow prices](#rem:shadow-price-rationality), $u_\lambda(q) = w_\lambda(q)/d_\lambda(q) - 1/[k]_q!$ is a rational function of $q$ with denominator $[k]_q! \cdot d_\lambda(q)$. By the choice of $Q$ this denominator does not vanish on $Q$, so on $Q$ one may write $u_\lambda = P_\lambda / D_\lambda$ with real polynomials $P_\lambda$ and $D_\lambda$, and $D_\lambda(q) \neq 0$ for every $q \in Q$.

*The pairwise loci.* For real numbers $|a| = |b|$ holds exactly when $a^2 = b^2$, so

$$
  \mathcal{B}_{\lambda_1, \lambda_2}
  = \{q \in Q : y_{\lambda_1}(q)^2 - y_{\lambda_2}(q)^2 = 0\}.
$$

Over the common denominator, $y_{\lambda_1}^2 - y_{\lambda_2}^2 = (P_{\lambda_1}^2 D_{\lambda_2}^2 - P_{\lambda_2}^2 D_{\lambda_1}^2)/(D_{\lambda_1} D_{\lambda_2})^2$. The denominator is nonzero on $Q$, so the locus is the set of points of $Q$ where the numerator polynomial $F_{\lambda_1, \lambda_2} = P_{\lambda_1}^2 D_{\lambda_2}^2 - P_{\lambda_2}^2 D_{\lambda_1}^2$ vanishes. The hypothesis $y_{\lambda_1}^2 \not\equiv y_{\lambda_2}^2$ says precisely that $F_{\lambda_1, \lambda_2}$ is not the zero polynomial, so it has at most $\deg F_{\lambda_1, \lambda_2}$ real roots. Hence $\mathcal{B}_{\lambda_1, \lambda_2}$ is finite, and it is Zariski-closed in $Q$ because it is cut out by one polynomial equation. A finite set has dimension $0$, so in the one-dimensional $Q$ it has codimension $1$.

*The vanishing loci.* In the same way $\{q \in Q : u_\lambda(q) = 0\}$ is the set of roots in $Q$ of $P_\lambda$, and the hypothesis $u_\lambda \not\equiv 0$ says $P_\lambda$ is not the zero polynomial; so this set is finite and Zariski-closed. This is where the identically-zero prices must be left out: for $\lambda = (k)$ or $(1^k)$ one has $w_\lambda / d_\lambda = 1/[k]_q!$, so $P_\lambda = 0$ and the vanishing locus would be all of $Q$.

*The union.* Since $\Lambda$ is finite, $\mathcal{B}$ is a finite union of finite sets, hence finite. It is the zero set in $Q$ of the product of the finitely many nonzero polynomials $F_{\lambda_1, \lambda_2}$ and $P_\lambda$ used above, so it is Zariski-closed; and every finite subset of $\mathbb{R}$ has Lebesgue measure zero. $\square$
