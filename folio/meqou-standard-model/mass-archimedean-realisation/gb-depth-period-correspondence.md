*Let $\mathcal{P}_n$ be the [filtration by weight](#prop:polylog-weight-filtration) of the values of logarithms and polylogarithms at
algebraic numbers. For every $n \geq 3$ there is a number in $\mathcal{P}_n$ that is not in $\mathcal{P}_{n-1}$.*

For $n = 1$ this is [the theorem of Lindemann](#prop:polylog-weight-filtration), and for $n = 2$ it
[follows from a theorem of Roy](#prop:polylog-weight-second-step). For $n \geq 3$ it is open. The period conjecture
\cite{kontsevich-zagier2001} predicts it, because it makes the weight a grading. The transcendence of a
single value is not enough: $\pi^3$ is transcendental, and this does not show that it is outside $\mathcal{P}_2$.

**The correspondence**

The paper uses the filtration as a dictionary. On the side of the model, step $n$ is what is built from the quantum logarithm and
the quantum polylogarithms $\mathrm{Li}_k^q$ with $k \leq n$; write $G^{(n)}$ for it. The classical limits of these functions, at
algebraic arguments, are values in $\mathcal{P}_n$.

| Step $n$ | Model side | Values |
|---|---|---|
| 0 | scalars | algebraic numbers |
| 1 | $\log_q$ | $\log\alpha$, $\alpha \in \overline{\mathbb{Q}}$ |
| 2 | $\mathrm{Li}_2^q$ | $\mathrm{Li}_2(\alpha)$ and products of two logarithms; volumes of hyperbolic 3-manifolds |
| $n$ | $\mathrm{Li}_n^q$ | $\mathrm{Li}_n(\alpha)$ and products of total weight $n$; all multiple polylogarithms of weight $n$ only for $n \leq 3$ |

The quantum exponential is not in the table, because the values of $\exp$ at algebraic numbers
[are not in $\mathcal{P}_0$](#prop:polylog-weight-filtration). The dictionary is a way of sorting values. The conjecture is a statement about
the right-hand column alone.

The index $n$ is the weight. Where other pages call it the depth, they mean this index. It is not the depth in the sense of Deligne and Goncharov,
for which $\mathrm{Li}_n$ has depth $1$ \cite[§6.1]{deligne-goncharov2005}. Every multiple polylogarithm of weight $2$ is a combination of
$\mathrm{Li}_2$ values and products of logarithms. In weight $3$, $\mathrm{Li}_{2,1}$ and $\mathrm{Li}_{1,1,1}$ reduce to $\mathrm{Li}_3$ modulo products
\cite[§1.1, §3.1, Prop. 1]{gangl2016-weight4} \cite[p. 309]{lewin1981} \cite{goncharov1995}. In weight $4$ this stops, and a function
such as $\mathrm{Li}_{3,1}$ is needed \cite[§3.3]{gangl2016-weight4}. So for $n \geq 4$ the space $\mathcal{P}_n$ holds only the part of the periods
of weight $n$ that comes from classical polylogarithms.

**Example of weight 2.** The [figure-eight knot](#rem:figure-8-archimedean-illustration) has the hyperbolic volume
$2\,\mathrm{Cl}_2(\pi/3) = 2\,\mathrm{Im}\,\mathrm{Li}_2(e^{i\pi/3})$, which is in $\mathcal{P}_2$. That it is not in $\mathcal{P}_1$ is not known.
