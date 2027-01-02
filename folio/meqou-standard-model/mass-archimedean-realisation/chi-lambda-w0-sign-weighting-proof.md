The weights $\chi_\lambda(w_0)$ are $1, 0, -1$, so the weighted sum only sees
the two one-dimensional irreducibles, and it becomes the difference of two
explicit Laurent polynomials in $q$. Expanding these at $q = 1 + \varepsilon$
is a matter of binomial series for negative powers of $q$; the sign is then
visible because the sign representation carries the deepest negative powers.

**Step 1 (character values at $w_0$).** The longest element
$w_0 \in S_3$ is the involution $(1\,3)$ (cycle type $[2,1]$).
Standard $S_n$ character theory gives:

- $\chi_{(3)}(w_0) = 1$: trivial rep is constant.
- $\chi_{(2,1)}(w_0) = 0$: the standard 2-d rep maps the transposition
  $(1\,3)$ to a reflection; trace of a reflection in 2-d is $0$.
- $\chi_{(1,1,1)}(w_0) = -1$: sign rep gives $\mathrm{sgn}(w_0) = -1$
  (odd permutation).

**Step 2 (per-irrep closed forms at $H_3(q)$).** By
[All three $V_\lambda$ per-irrep character difference closed forms with **cyclotomic factor pattern**](#meqou-geometry-and-mass:rem:chi-per-irrep-cyclotomic-closed-forms),
the three character-difference closed forms are

$$
\begin{aligned}
  \chi_{(3)}(\mathcal{B}_n) - \chi_{(3)}(\mathcal{B}_p)     &= -\tfrac{(q^2+1)^2(q^2-1)}{4q}, \\[4pt]
  \chi_{(2,1)}(\mathcal{B}_n) - \chi_{(2,1)}(\mathcal{B}_p) &= -\tfrac{(q^4+1)(q^2-1)}{4q^3}, \\[4pt]
  \chi_{(1,1,1)}(\mathcal{B}_n) - \chi_{(1,1,1)}(\mathcal{B}_p) &= -\tfrac{(q^2+1)^2(q^2-1)}{4q^5}.
\end{aligned}
$$

**Step 3 (exact even coefficients).** The middle form is multiplied by the
weight $0$ and plays no further part. Multiplying out the other two,
$$
  \chi_{(3)}\text{-diff} = -\tfrac14\bigl(q^5 + q^3 - q - q^{-1}\bigr),
  \qquad
  \chi_{(1,1,1)}\text{-diff} = -\tfrac14\bigl(q + q^{-1} - q^{-3} - q^{-5}\bigr).
$$
Put $q = 1 + \varepsilon$. A polynomial in $q$ of degree at most $5$ is a
polynomial in $\varepsilon$ of the same degree, so the polynomial terms contribute nothing to $[\varepsilon^m]$ for
$m \geq 6$, and $[\varepsilon^m]\,q^{-r} = (-1)^m\binom{m+r-1}{m}$. Hence, for $m = 2k$ with
$k \geq 3$, only $-q^{-1}$ survives on the trivial side and $q^{-1} - q^{-3} - q^{-5}$ on the sign side:
$$
  c_k^{(3)} = \tfrac14,
  \qquad
  c_k^{(1,1,1)} = \tfrac14\Bigl(\tbinom{2k+2}{2} + \tbinom{2k+4}{4} - 1\Bigr),
$$
so that, for instance, $c_5^{(1,1,1)} = \tfrac{533}{2}$ and $c_6^{(1,1,1)} = \tfrac{955}{2}$.

**Step 4 (the weighted sum).** By Step 1 the weights are $(1, 0, -1)$, so for $k \geq 3$
$$
  S_k^{(w_0)} = c_k^{(3)} - c_k^{(1,1,1)}
  = \tfrac14\Bigl(2 - \tbinom{2k+2}{2} - \tbinom{2k+4}{4}\Bigr) < 0,
$$
and the bracket is negative since both binomials exceed $1$ already at $k = 1$. For instance
$S_5^{(w_0)} = -\tfrac{1065}{4}$ and $S_6^{(w_0)} = -\tfrac{1909}{4}$; the same holds for
$k = 1, 2$, where the polynomial terms still contribute and direct expansion gives $S_1^{(w_0)} = -8$ and $S_2^{(w_0)} = -22$. $\square$
