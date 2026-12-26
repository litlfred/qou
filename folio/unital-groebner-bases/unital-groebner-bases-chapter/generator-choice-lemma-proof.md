Let us set $h := h_i$, $f := f_i$ to stop the proliferation of subscripts. Then
since $\mathcal{G} = \{ g_{\gamma} \mid \gamma \in \Gamma \}$ is a Gröbner
basis, we may write:

$$
h = \sum_{k \in K} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k \tag{1}
$$

with $\lambda_k \in R^{\ast}$, $u_k, v_k \in \mathcal{B}$ and
$\gamma_k \in \Gamma$. Denote:

$$
\alpha := \LM(h)
$$

As we are free to choose our representation (Equation 1) of $h$ as we wish, we
may choose one so that $\alpha$ is minimal with respect to the ordering $<$.
Denote:

$$
T := \{ k \in K \mid \LM(u_k \cdot g_{\gamma_k} \cdot v_k) = \alpha \}
$$

We can further choose a representation of $h$ so that $|T|$ is minimal. If
$|T| = 1$ we are done. Otherwise, let $k_1 \ne k_2 \in T$, and denote
$c_{k_i} := \LC(u_{k_i} \cdot g_{\gamma_{k_i}} \cdot v_{k_i})$. By the
assumption that $\mathcal{G}$ was a unital Gröbner basis, we have that
$c_{k_i} \in R^{\times}$ so that we may form the $S$-polynomial:

$$
S := \lambda_{k_2} \frac{c_{k_2}}{c_{k_1}} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1} - \lambda_{k_2} u_{k_2} \cdot g_{\gamma_{k_2}} \cdot v_{k_2}
$$

Then we have:

```tex
\begin{align*}
h &= \lambda_{k_1} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1}
   + \lambda_{k_2} u_{k_2} \cdot g_{\gamma_{k_2}} \cdot v_{k_2}
   + \sum_{k \ne k_1, k_2} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k \\
  &= \lambda_{k_1} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1}
   + \left( \lambda_{k_2} \frac{c_{k_2}}{c_{k_1}} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1}
   - \lambda_{k_2} \frac{c_{k_2}}{c_{k_1}} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1} \right)
   + \lambda_{k_2} u_{k_2} \cdot g_{\gamma_{k_2}} \cdot v_{k_2} \\
  &\qquad + \sum_{k \ne k_1, k_2} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k \\
  &= \left( \lambda_{k_1} - \lambda_{k_2} \frac{c_{k_2}}{c_{k_1}} \right) u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1}
   - S + \sum_{k \ne k_1, k_2} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k
\end{align*}
```

We have two possibilities. The first is that we may have succeeded in canceling
all terms with leading monomial $\alpha$, which contradicts the minimality of
$\alpha$. Otherwise, as $\LM(S) < \alpha$, we have written $h$ with no more than
$|T| - 1$ terms containing $\alpha$, contradicting the minimality of $T$. Thus we
conclude that for such a minimal representation we must have $|T| = 1$ as
desired.

*Editorial notes.* (a) The source writes
$\{ g_{\gamma} \mid \gamma \in \mathcal{G} \}$; the index set is $\Gamma$.
(b) In the displayed computation the source writes the right-hand factor of
the terms $\lambda_{k_1} u_{k_1} \cdot g_{\gamma_{k_1}} \cdot u_{k_1}$,
$\lambda_{k_2} u_{k_2} \cdot g_{\gamma_{k_2}} \cdot u_{k_2}$ and
$\lambda_k u_k \cdot g_{\gamma_k} \cdot u_k$ as $u$; it is $v$, as in Equation 1.
(c) The coefficient
$\lambda_{k_1} - \lambda_{k_2} c_{k_2}/c_{k_1}$ in the last line is kept as
printed. With $S$ as defined above, collecting the terms in
$u_{k_1} \cdot g_{\gamma_{k_1}} \cdot v_{k_1}$ gives
$\lambda_{k_1} + \lambda_{k_2} c_{k_2}/c_{k_1}$; the argument that follows does
not depend on this coefficient. **Settled 2026-11-29 (delegated by the author):** The coefficient is corrected to $\lambda_{k_1} + \lambda_{k_2} c_{k_2}/c_{k_1}$.
(d) The minimal representation is not needed. Put $y := u \cdot h \cdot v$
and $\alpha := \LM(y)$. Since $I$ is a two sided ideal, $y \in I$, and
$y \ne 0$ because $\lambda\,\LT(y) = \LT(f) \ne 0$. Write
$y = \sum_{k \in K} \lambda_k u_k \cdot g_{\gamma_k} \cdot v_k$ as in
Equation 1, with $\LM(u_k \cdot g_{\gamma_k} \cdot v_k) \le \alpha$ for
every $k$. Compare the coefficients of the basis element $\alpha$ on both
sides. A term whose leading monomial is below $\alpha$ has coefficient $0$
there, so
$\sum_{k \in T} \lambda_k\,\LC(u_k \cdot g_{\gamma_k} \cdot v_k) = \LC(y) \ne 0$,
with $T$ as above. Hence $T$ is not empty. For $k \in T$ the coefficient
$c_k := \LC(u_k \cdot g_{\gamma_k} \cdot v_k)$ is a unit, because
$\mathcal{G}$ is unital, and
$$
\LT(f) = \lambda\,\LC(y)\,\alpha = \lambda\,\LC(y)\,c_k^{-1}\,\LT(u_k \cdot g_{\gamma_k} \cdot v_k).
$$
So the divisor $g_{\gamma_k}$, with $u_k, v_k$ and the nonzero coefficient
$\lambda\,\LC(y)\,c_k^{-1}$, does what $h$ did.

