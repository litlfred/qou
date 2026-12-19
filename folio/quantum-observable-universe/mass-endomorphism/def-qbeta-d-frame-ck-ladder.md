*Let $m_e$ be the electron mass, $\hbar_q = 1 - q^{-1}$, and let the scored $\mathfrak{Q}_\beta$ functional be*

$$
  \mathfrak{Q}_\beta = \bigl|\varepsilon_{\mathrm{flavour}}(V^3)\bigr|\, E_0,
  \qquad
  E_0 = m_e\,\frac{q^4+1}{q^2(q^2-1)}\,\frac{1}{1-\hbar_q^2},
$$

*where $\varepsilon_{\mathrm{flavour}}$ is read at the canonical Markov parameter $z = q^3/(q^2+1)$. In the variable $x = \hbar_q$, with base point $q = 1$ (that is, $x = 0$), the ratio $R(x) = \mathfrak{Q}_\beta/m_e$ is a rational function with $R(0) = 3/4$. The **:defterm[$\mathfrak{Q}_\beta$ product ladder at $z = q^3/(q^2+1)$]{#qbeta-d-frame-ck-ladder}** is the unique sequence of rungs $c_k$ with*

$$
  R(x) = \tfrac{3}{4} \prod_{k \ge 1} \bigl(1 + c_k\, x^k\bigr)
$$

*as formal power series in $x$.*

The first eight rungs are

| $k$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| $c_k$ | $-1$ | $3/2$ | $1/2$ | $-15$ | $-135/4$ | $-238/3$ | $-1211/8$ | $-4559/16$ |

All of them lie in $\mathbb{Z}[1/6]$. The rungs exist because $R(0) \neq 0$: a power series with nonzero constant term factors uniquely as a product $\prod_k (1 + c_k x^k)$, the $k$-th rung being fixed by the coefficient of $x^k$ once the lower rungs are known.

This ladder is a different object from the one in [the closed-form conjectures for $c_4, \dots, c_7$](#conj:qbeta-c-k-closed-forms), which is formulated in a different variable, $u = b\,\hbar_q^2$, at the auxiliary loop parameter of that conjecture. The closed forms there do not hold here, and no rescaling $x \mapsto \lambda x$ maps one sequence to the other: matching $c_3$ needs $\lambda^3 < 0$, while matching $c_7$ needs $\lambda^7 > 0$.
