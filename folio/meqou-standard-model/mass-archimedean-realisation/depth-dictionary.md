Give the quantum logarithm $\log_q$ the weight $1$ and the quantum polylogarithm $\mathrm{Li}_k^q$, for $k \geq 2$, the weight $k$. Let
$G^{(n)}$ be the span, over the scalars, of the products of these functions of total weight at most $n$. So $G^{(0)}$ consists of the
scalars, and a product of elements of $G^{(m)}$ and $G^{(n)}$ is in $G^{(m+n)}$. The *depth dictionary*, also called the
*depth correspondence*, compares a product in $G^{(n)}$ with the product of the classical values of its factors at algebraic arguments. This value
lies in the step $\mathcal{P}_n$ of the [filtration by weight](#prop:polylog-weight-filtration).

| Step $n$ | Model side | Values |
|---|---|---|
| 0 | scalars | algebraic numbers |
| 1 | $\log_q$ | $\log\alpha$, $\alpha \in \overline{\mathbb{Q}}$ |
| 2 | $\mathrm{Li}_2^q$, $\log_q \cdot \log_q$ | $\mathrm{Li}_2(\alpha)$ and products of two logarithms; volumes of hyperbolic 3-manifolds |
| $n$ | $\mathrm{Li}_n^q$ and products of total weight $n$ | $\mathrm{Li}_n(\alpha)$ and products of total weight $n$; all multiple polylogarithms of weight $n$ only for $n \leq 3$ |

The quantum exponential is not in the table, because the values of $\exp$ at algebraic numbers
[are not in $\mathcal{P}_0$](#prop:polylog-weight-filtration). The dictionary is a way of
sorting values, and it makes no prediction. That a value of step $n$ is not already in step $n - 1$ is a separate question of transcendence. It is
settled for some value [at $n = 1$](#prop:polylog-weight-filtration) and [at $n = 2$](#prop:polylog-weight-second-step), and it is
[a conjecture for $n \geq 3$](#conj:gb-depth-period-correspondence).

The index $n$ is the weight. Where other pages call it the depth, they mean this index. It is not the depth in the sense of Deligne and Goncharov,
for which $\mathrm{Li}_n$ has depth $1$ \cite[§6.1]{deligne-goncharov2005}. Every multiple polylogarithm of weight $2$ is a combination of
$\mathrm{Li}_2$ values and products of logarithms. In weight $3$, $\mathrm{Li}_{2,1}$ and $\mathrm{Li}_{1,1,1}$ reduce to $\mathrm{Li}_3$ modulo products
\cite[§1.1, §3.1, Prop. 1]{gangl2016-weight4} \cite[p. 309]{lewin1981} \cite{goncharov1995}. In weight $4$ this stops, and a function
such as $\mathrm{Li}_{3,1}$ is needed \cite[§3.3]{gangl2016-weight4}. So for $n \geq 4$ the space $\mathcal{P}_n$ holds only the part of the periods
of weight $n$ that comes from classical polylogarithms.

**Example of weight 2.** The [figure-eight knot](#rem:figure-8-archimedean-illustration) has the hyperbolic volume
$2\,\mathrm{Cl}_2(\pi/3) = 2\,\mathrm{Im}\,\mathrm{Li}_2(e^{i\pi/3})$, which is in $\mathcal{P}_2$. That it is not in $\mathcal{P}_1$ is not known.
