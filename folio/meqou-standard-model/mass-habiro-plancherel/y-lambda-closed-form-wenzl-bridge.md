> *General Volume 0 foundation:* The ring-first Wenzl Schur-element closed form for Jones--Markov trace weights $y_\lambda$ is proved in Volume 0 ([Wenzl Markov trace weights](#meqou-foundations:prop:wenzl-markov-trace-weights)).

*Let $K$ be a commutative ring and let $q \in K$ be a unit such that $1 - q^m$ is a unit for every $m \neq 0$. Put $Q = q^2$. Let $\sigma_i$ be the symmetric Hecke generators, with eigenvalues $q, -q^{-1}$, let $\mathrm{tr}$ be the normalised Jones-Markov trace with $\mathrm{tr}(x\,\sigma_n) = z\,\mathrm{tr}(x)$, and let $X \in K$ satisfy*

$$
  X\,(1 - Q + q z) \;=\; q z .
$$

*Then the coefficients $y_\lambda$ in $\mathrm{tr} = \sum_{\lambda \vdash n} y_\lambda\,\chi^\lambda$ on $n$ strands are determined by the trace, and*

$$
  \boxed{\;
    y_\lambda \;=\; \frac{s_{\lambda, X}(Q)}
                        {\sum_{\mu \,\vdash\, n} d_\mu \, s_{\mu, X}(Q)},
    \qquad
    s_{\lambda, X}(Q) \;=\; Q^{n(\lambda)} \prod_{x \in \lambda} \frac{1 - X\,Q^{c(x)}}{1 - Q^{h(x)}}
  \;}
$$

*where $d_\mu$ is the number of standard tableaux of shape $\mu$, $c(x)$ and $h(x)$ are the content and the hook length of the box $x$, and $n(\lambda) = \sum_i (i-1)\lambda_i$. At $X = Q^r$, $r \ge 1$, which is the parameter*

$$
  q \cdot z \;=\; \frac{Q^r (1 - Q)}{1 - Q^r},
$$

*the numerator is the Schur polynomial $s_\lambda(1, Q, Q^2, \ldots, Q^{r-1})$.*

A solution $X$ exists exactly when $1 - Q + qz$ is a unit, and it is then unique. The standard formulas of Wenzl are written for the generators $g_i = q\,\sigma_i$, which have eigenvalues $Q, -1$ and Markov parameter $z_{\mathrm{GL}} = q z$. The substitution $Q = q^2$, $z_{\mathrm{GL}} = q z$ is the whole difference between the two conventions. The formula avoids explicit linear-system solves and gives each $y_\lambda$ as a rational function of $q$.
