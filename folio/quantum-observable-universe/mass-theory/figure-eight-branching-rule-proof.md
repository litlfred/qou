The braid word $w = \sigma_0\sigma_1^{-1}\sigma_0^{-1}\sigma_1$ uses only
the first two generators, so it lies in the subalgebra $H_3(R, q)$ of
$H_k(R, q)$. Its trace in any representation of $H_k$ therefore sees only
how that representation restricts to $H_3$. The proof has two parts:
the branching rule says how $\rho_\lambda$ restricts, and three small
character values finish the computation.

**Restriction.** In the [seminormal form](#prop:hoefsmit-seminormal-form),
$\rho_\lambda$ has a basis indexed by standard Young tableaux $T$ of shape
$\lambda$, and $\sigma_0, \sigma_1$ act on $T$ through the positions of the
entries $1, 2, 3$ only. Group the tableaux by the shape $\mu \vdash 3$
occupied by these three entries. Each group is stable under
$\sigma_0, \sigma_1$, and on it they act as on $\rho_\mu$, once for each way
of filling the remaining cells $\lambda/\mu$ with $4, \dots, k$. The number
of such fillings is $f^{\lambda/\mu}$. Since $q > 1$ is not a root of unity,
the algebras are semisimple and
$$
  \rho_\lambda\big|_{H_3(R, q)} \;\cong\; \bigoplus_{\mu \vdash 3} \rho_\mu^{\oplus f^{\lambda/\mu}},
  \qquad
  \chi(w, \lambda) = \sum_{\mu \vdash 3} f^{\lambda/\mu}\, \chi(w, \mu).
$$

**The three characters of $H_3$** ([Table 1](#tbl:figure-eight-branching-rule-table1-data)).
On the one-dimensional representations each $\sigma_i$ acts by a scalar:
by $q$ on $[3]$ and by $-q^{-1}$ on $[1^3]$. In both cases the two
positive and two negative letters of $w$ cancel, so
$\chi(w, [3]) = \chi(w, [1^3]) = 1$.

On the two-dimensional representation $[2,1]$, first simplify $w$. The braid
relation gives $\sigma_1\sigma_0\sigma_1^{-1} = \sigma_0^{-1}\sigma_1\sigma_0$,
so conjugating $w$ by $\sigma_1$ yields $\sigma_0^{-1}\sigma_1$, which has the
same trace. The Hecke relation $\sigma_0^2 = h\sigma_0 + 1$ gives
$\sigma_0^{-1} = \sigma_0 - h$, hence
$\chi(w, [2,1]) = \chi(\sigma_0\sigma_1, [2,1]) - h\,\chi(\sigma_1, [2,1])$.
Here $\sigma_1$ has eigenvalues $q$ and $-q^{-1}$, so its trace is $h$. In the
seminormal basis $\sigma_0 = \mathrm{diag}(q, -q^{-1})$ and the diagonal of
$\sigma_1$ is $\bigl(-\tfrac{1}{q(q^2+1)}, \tfrac{q^3}{q^2+1}\bigr)$, so
$\chi(\sigma_0\sigma_1, [2,1]) = -\tfrac{1}{q^2+1} - \tfrac{q^2}{q^2+1} = -1$.
Together, $\chi(w, [2,1]) = -1 - h^2$.

**Assembly.** Substituting the three values into the branching sum,
$$
  \chi(w, \lambda)
  = f^{\lambda/[3]} + f^{\lambda/[1^3]} - f^{\lambda/[2,1]}
  \;-\; f^{\lambda/[2,1]}\, h^2 ,
$$
which is the stated formula with $a_\lambda$ the constant term and
$b_\lambda$ the coefficient of $h^2$. At $q = 1$ the term $h^2$ vanishes and
$w$ becomes a 3-cycle in $S_3 \subset S_k$, which is why $a_\lambda$ is the
classical character of $(123)$.

**Sign of $b_\lambda$.** Since $b_\lambda = -f^{\lambda/[2,1]}$ is minus a
count, it is $\le 0$. It vanishes exactly when no standard filling of
$\lambda/[2,1]$ exists, that is, when $\lambda$ does not contain the
diagram $[2,1]$; for $k \ge 3$ this means $\lambda = [k]$ or
$\lambda = [1^k]$. So the $q$-correction is absent precisely in the
trivial and sign representations and present in every other one.
[Table 2](#tbl:figure-eight-branching-rule-table2-data) lists
$f^{\lambda/[2,1]}$ for small $k$. $\square$
