The braid word $w = (\sigma_0\sigma_1^{-1})^2$ uses only the first two
generators, so it lies in the subalgebra $H_3(R, q)$ of $H_k(R, q)$. Its
trace in any representation of $H_k$ therefore sees only how that
representation restricts to $H_3$. The proof has two parts: the branching
rule says how $\rho_\lambda$ restricts, and three small character values
finish the computation.

**Restriction.** In the [seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form),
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

On the two-dimensional representation $[2,1]$, write $x = \sigma_0\sigma_1^{-1}$,
so that $w = x^2$. For a $2 \times 2$ matrix the Cayley–Hamilton theorem gives
$\operatorname{tr}(x^2) = (\operatorname{tr} x)^2 - 2\det x$, so it suffices
to find the trace and determinant of $x$. Each $\sigma_i$ has eigenvalues
$q$ and $-q^{-1}$ on $[2,1]$, hence determinant $-1$ and trace $h$; so
$\det x = (-1)(-1)^{-1} = 1$. For the trace, the Hecke relation
$\sigma_1^2 = h\sigma_1 + 1$ gives $\sigma_1^{-1} = \sigma_1 - h$, and therefore
$\operatorname{tr} x = \operatorname{tr}(\sigma_0\sigma_1) - h\operatorname{tr}\sigma_0$.
In the seminormal basis $\sigma_0 = \mathrm{diag}(q, -q^{-1})$ and the diagonal
of $\sigma_1$ is $\bigl(-\tfrac{1}{q(q^2+1)}, \tfrac{q^3}{q^2+1}\bigr)$, so
$\operatorname{tr}(\sigma_0\sigma_1) = -\tfrac{1}{q^2+1} - \tfrac{q^2}{q^2+1} = -1$
and $\operatorname{tr} x = -1 - h^2$. Together,
$$
  \chi(w, [2,1]) = (1 + h^2)^2 - 2 = h^4 + 2h^2 - 1 .
$$

**Assembly.** Substituting the three values into the branching sum,
$$
  \chi(w, \lambda)
  = f^{\lambda/[3]} + f^{\lambda/[1^3]} + f^{\lambda/[2,1]}\,(h^4 + 2h^2 - 1)
  = a_\lambda + f^{\lambda/[2,1]}\,(2h^2 + h^4),
$$
which is the stated formula. At $q = 1$ the correction vanishes with $h$,
and $w$ becomes the square of the 3-cycle $s_0 s_1$, again a 3-cycle in
$S_3 \subset S_k$; this is why $a_\lambda$ is the classical character of a
3-cycle.

**Sign of $b_\lambda$.** Since $b_\lambda = f^{\lambda/[2,1]}$ is a count,
it is $\ge 0$. It vanishes exactly when no standard filling of
$\lambda/[2,1]$ exists, that is, when $\lambda$ does not contain the
diagram $[2,1]$; for $k \ge 3$ this means $\lambda = [k]$ or
$\lambda = [1^k]$. So the $q$-correction is absent precisely in the
trivial and sign representations and present in every other one.
[Table 2](#tbl:figure-eight-branching-rule-table2-data) lists
$f^{\lambda/[2,1]}$ for small $k$. $\square$
