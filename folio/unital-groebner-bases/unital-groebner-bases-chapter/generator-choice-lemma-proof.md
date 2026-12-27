The argument of the source comes first, as printed; the proof of this edition
follows it.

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

**Proof (this edition).** The argument above gives a representation of $h$ with
one top term. The division step needs a little more: it uses the leading term of
$u \cdot h \cdot v$, and when $\mathcal{B}$ is not closed under multiplication
the products $u \cdot u_k$ and $v_k \cdot v$ need not be basis elements. The idea
is to apply the Gröbner basis property to $u \cdot h \cdot v$ itself, and to read
off one coefficient.

Let $f \ne 0$, $h \in I$, $u, v \in \mathcal{B}$ and $\lambda \in R^{\ast}$ with
$\lambda\,\LT(u \cdot h \cdot v) = \LT(f)$. Put $y := u \cdot h \cdot v$. Then
$y \in I$, and $y \ne 0$ because $\LT(f) \ne 0$. Let $\alpha := \LM(y)$. Since
$\mathcal{G}$ is a Gröbner basis,

$$
y = \sum_{k \in K} \lambda_k\, t_k, \qquad
t_k := u_k \cdot g_{\gamma_k} \cdot v_k, \qquad
\LM(t_k) \le \alpha \text{ whenever } t_k \ne 0.
$$

*Some $t_k$ has leading monomial $\alpha$.* Compare the coefficients of the basis
element $\alpha$ on the two sides. On the left it is $\LC(y) \ne 0$. On the right
it is $\sum_k \lambda_k$ times the coefficient of $\alpha$ in $t_k$, so this
coefficient is not $0$ for some $k$. For that $k$ we have $t_k \ne 0$ and
$\alpha \le \LM(t_k)$, hence $\LM(t_k) = \alpha$.

*This $k$ gives the divisor.* The leading coefficient $c := \LC(t_k)$ is a unit,
because $\mathcal{G}$ is unital. So $\alpha = c^{-1}\,\LT(t_k)$ and

$$
\LT(f) = \lambda\,\LC(y)\,\alpha = \lambda'\,\LT(u_k \cdot g_{\gamma_k} \cdot v_k),
\qquad \lambda' := \lambda\,\LC(y)\,c^{-1}.
$$

Here $\lambda' \ne 0$, since $\LT(f) \ne 0$. This is the lemma. So in each step of
the division algorithm $\lambda' u_k \cdot g_{\gamma_k} \cdot v_k$ may be
subtracted in place of $\lambda u \cdot h \cdot v$. $\square$
