*Let $y_1, y_2, y_3$ be the three roots of $y^3 - 2y^2 + 3y - 1$, with $y_1, y_2$ the complex-conjugate
pair and $y_3$ the real root. Each root satisfies $y^2 = (1-y)^3$ (the cubic is equivalent to this
equation for $y \ne 0, 1$) and $y, 1-y \ne 0$. Throughout, $\log$ is the principal branch. Then,
for any $y$ with $y \ne 0$, $1 - y \ne 0$ and $y^2 = (1-y)^3$:*

1. *there is an integer $k$ with*
   $$2\log y - 3\log(1-y) = 2\pi i\,k ;$$
2. *if $\mathrm{Li}$ is any function on $\mathbb{C}$ with
   $\mathrm{Li}(z) + \mathrm{Li}(1-z) = \pi^2/6 - \log z\,\log(1-z)$ for all $z$, and $\varepsilon_j$ are
   integers with $2\log y_j - 3\log(1-y_j) = 2\pi i\,\varepsilon_j$, then*
   $$
   \sum_j \mathrm{Li}(y_j) + \sum_j \mathrm{Li}(1-y_j)
   = \frac{\pi^2}{2} - \frac23\sum_j (\log y_j)^2
   + \frac{2\pi i}{3}\sum_j \varepsilon_j \log y_j .
   $$

*Proof.* Item 1: $y^2 = (1-y)^3$ gives $\exp\bigl(2\log y - 3\log(1-y)\bigr) = y^2/(1-y)^3 = 1$, and
$\exp w = 1$ exactly when $w \in 2\pi i\,\mathbb{Z}$. Item 2: solve item 1 for
$\log(1-y_j) = \bigl(2\log y_j - 2\pi i\,\varepsilon_j\bigr)/3$. The reflection hypothesis at $y_j$ then
reads
$$
\mathrm{Li}(y_j) + \mathrm{Li}(1-y_j)
= \frac{\pi^2}{6} - \frac23(\log y_j)^2 + \frac{2\pi i}{3}\,\varepsilon_j \log y_j,
$$
and summing over $j$ gives the claim. $\square$

Numerically the integers are $(\varepsilon_1, \varepsilon_2, \varepsilon_3) = (+1, -1, 0)$ up to the
ordering of the conjugate pair, and $\varepsilon_3 = 0$ because $y_3 > 0$ makes
$2\log y_3 - 3\log(1-y_3)$ real. The formalisation proves only that such integers exist, not their
values, and takes the equivalence of the cubic with $y^2 = (1-y)^3$ from a separate algebraic lemma. This identity is one equation in the two unknowns
$\sum \mathrm{Li}(y_j)$ and $\sum \mathrm{Li}(1-y_j)$, so it does not by itself give the
[sum rule for the $5_2$ saddle values](#prop:fivetwo-saddle-sum-rule); that rule is proved
elsewhere from the complex five-term identity. Here $\mathrm{Li}$ is abstract and the only property
used is reflection for all complex $z$, so the result is exactly as strong as that hypothesis. The
series dilogarithm has reflection only on $(0,1)$ (see the
[Rogers reflection lemma](#lem:rogers-dilogarithm-reflection)); a carrier valid at the complex roots,
where $|y_1| > 1$, is the continued dilogarithm \cite{garoufalidis-gu-marino2023peacock}, and the
instantiation is not formalised here.
