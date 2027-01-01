The lemma is a composition of its two hypotheses: the first says where the
kernel goes as $q \to 1$, the second says what that destination is. The only
point to check is that the composition is legitimate, which it is because the
destination does not depend on $q$.

Fix $s, t$ with $\gamma(s) \neq \gamma(t)$; both hypotheses are pointwise
statements at such a pair, so nothing is lost by working at one pair at a
time.

By the Hodge-star reduction (hypothesis 1), the family of numbers
$K_{\mathrm{FH}}(q; s, t)$ converges, as $q \to 1$, to the classical kernel
$K_{\mathrm{Kill}}(s, t)$ of the [Frobenius pairing](#meqou-foundations:def:frobenius-pairing)
$\int_A \circ \mu$. Concretely: for every $\varepsilon > 0$ there is a
$\delta > 0$ with
$\lvert K_{\mathrm{FH}}(q; s, t) - K_{\mathrm{Kill}}(s, t) \rvert < \varepsilon$
whenever $0 < \lvert q - 1 \rvert < \delta$.

The limit $K_{\mathrm{Kill}}(s, t)$ is the kernel of the undeformed pairing, so
it is a single number attached to the pair $(s, t)$, with no residual
dependence on $q$. The Killing-form reduction (hypothesis 2) evaluates that
number: $K_{\mathrm{Kill}}(s, t) = 1/\lvert \gamma(s) - \gamma(t) \rvert^2$,
which is finite because $\gamma(s) \neq \gamma(t)$. Since the limit is a fixed
number, replacing it by an equal number leaves the $\varepsilon$–$\delta$
estimate unchanged, and the convergence of the first step becomes

$$
  \mathrm{tr}\bigl(
    \Delta(\gamma(s)) \otimes \Delta(\gamma(t))
  \bigr)
  \xrightarrow{q \to 1}
  \frac{1}{\lvert \gamma(s) - \gamma(t) \rvert^2}.
$$

As $s, t$ were an arbitrary off-diagonal pair, the Frobenius–Hopf kernel
collapses to the repulsive inverse-square kernel at every point where it is
defined. Neither reduction is derived here: the content of the lemma is that
the two reductions together fix the classical limit of the kernel, and the
argument is exactly the substitution of the second into the first. $\square$
