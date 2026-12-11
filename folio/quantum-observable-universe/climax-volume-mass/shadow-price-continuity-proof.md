Both claims come from one observation: a shadow price is built from
$q$-integers and quantum dimensions by field operations, so it is a rational
function of $q$, and rational functions are continuous wherever their
denominators do not vanish. The ordering statement then follows because a
strict inequality between continuous quantities survives small perturbations.

*Rationality.* The $q$-factorial $[k]_q! = [1]_q [2]_q \cdots [k]_q$ is a
product of $q$-integers, each a Laurent polynomial in $q$. The quantum
dimension $d_\lambda(q)$ is, by the quantum hook-length formula, a ratio of
products of $q$-integers, so it is a rational function of $q$; the Wedderburn
weight $w_\lambda(q) = d_q(\lambda)^2/[k]_q!$ is then rational as well. The
shadow price of [the knot operator energy](#def:knot-operator-energy),

$$
  u_\lambda(q) = \frac{w_\lambda(q)}{d_\lambda(q)} - \frac{1}{[k]_q!},
$$

is a difference of two quotients. Bringing it over the common denominator
$[k]_q! \cdot d_\lambda(q)$ writes it as one rational function whose
denominator is that product, with coefficients in the base ring.

*Continuity.* On the generic locus, where $[k]_q! \cdot d_\lambda(q) \neq 0$,
$u_\lambda$ is a polynomial divided by a nonvanishing polynomial. In
$\mathbb{R}$ and in $\mathbb{Q}_p$ addition, multiplication and inversion of
nonzero elements are continuous, so such a quotient is continuous; over
$\mathbb{R}$ it is moreover smooth, since polynomials are. Over
$\mathbb{F}_p$ there is no analytic continuity to speak of: the function is
simply well defined at every point of the locus, and the Zariski topology on
the finitely many $\mathbb{F}_p$-points is discrete.

*Local ordering.* Let $q$ lie in the generic locus of both $\lambda_1$ and
$\lambda_2$, so that both shadow prices are defined and continuous near $q$,
and suppose $\lvert y_{\lambda_1}(q) \rvert < \lvert y_{\lambda_2}(q) \rvert$.
The absolute value is continuous, so
$g(q') = \lvert y_{\lambda_2}(q') \rvert - \lvert y_{\lambda_1}(q') \rvert$ is
continuous near $q$ with $g(q) > 0$. The set where $g > 0$ is therefore an
open neighbourhood $U$ of $q$, and on $U$ the inequality
$\lvert y_{\lambda_1}(q') \rvert \le \lvert y_{\lambda_2}(q') \rvert$ holds,
which is exactly the defining condition of
$\lambda_1 \preceq_q \lambda_2$ in
[the local shadow-price ordering](#def:local-shadow-ordering). In the
$\mathbb{F}_p$ case the same conclusion holds with $U = \{q\}$. $\square$
