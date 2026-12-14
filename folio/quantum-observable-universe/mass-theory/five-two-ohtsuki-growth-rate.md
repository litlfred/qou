Let $y$ be a complex root of $(y-1)^3 = y$ with $\operatorname{Im} y > 0$, and put
$x = 1 - 1/y$ (equivalently $x = 1/(1-y)^2$). Write $\operatorname{Li}_2$ for the analytically continued dilogarithm on $\mathbb{C}\setminus[1,\infty)$, and $D(z) = \operatorname{Im}\operatorname{Li}_2(z) + \arg(1-z)\log|z|$ for the Bloch–Wigner function (Kummer's identity, [here](#thm:kummer-bloch-wigner-identity)). Write

$$
S(y) = \operatorname{Li}_2(xy) + \operatorname{Li}_2\!\Bigl(\frac{1}{xy}\Bigr) + \operatorname{Li}_2(y)
- \operatorname{Li}_2\!\Bigl(\frac1y\Bigr) - \operatorname{Li}_2\!\Bigl(\frac1x\Bigr) - \operatorname{Li}_2(1),
\qquad
\zeta = \frac{S(y)}{2\pi i}.
$$

Let $K_N \in \mathbb{C}$ $(N \ge 1)$ be a sequence, $\omega \in \mathbb{C}$ a number with
$\omega^2 = i(y-1)/(2y+1)$, and $V \in \mathbb{R}$. Assume:

1. **(Asymptotic expansion.)** $K_N \big/ \bigl(e^{N\zeta}\, N^{3/2}\, \omega\bigr) \to 1$ as $N \to \infty$.
2. **(Triangulation.)** $V = 3\,D(\bar{y}^{-1})$, where $\bar{y}^{-1}$ is the complex conjugate of $1/y$. (It is automatically the upper-half-plane root of $t^3 - 2t^2 + 3t - 1$, as follows from $(y-1)^3=y$.)

Then
$$
\frac{2\pi}{N}\,\log |K_N| \;\longrightarrow\; V \qquad (N \to \infty).
$$

*Proof.* From (1), $K_N \ne 0$ for large $N$, and taking logarithms of absolute values gives
$\log|K_N| = N\operatorname{Re}\zeta + \tfrac32\log N + \log|\omega| + o(1)$, using $\omega \ne 0$, which
follows from $\omega^2 = i(y-1)/(2y+1) \ne 0$, since neither $y = 1$ nor $2y+1 = 0$ is a root of the cubic. Multiplying by $2\pi/N$ gives
$\tfrac{2\pi}{N}\log|K_N| \to 2\pi\operatorname{Re}\zeta$.

It remains to show $2\pi \operatorname{Re}\zeta = 3\,D(y)$ and $D(y) = D(\bar{y}^{-1})$. The first
follows from $2\pi\operatorname{Re}\zeta = \operatorname{Im} S(y)$. Kummer's identity gives, for each of
the five arguments $z$ of $S$ other than $1$, $\operatorname{Im}\operatorname{Li}_2(z) = D(z) + \log|z|\,\arg(1-z)$,
and $\operatorname{Im}\operatorname{Li}_2(1) = 0$. Put $w = 1-y$; the cubic says $w^3 = w - 1$, and all
five arguments are, up to inversion and sign, powers of $w$. Using $D(1/z) = -D(z)$ and
$D(x) = D(y)$, the $D$ terms of the five arguments add to $3D(y)$ (the two terms $D(xy)$ cancel against each other).
The correction terms are integer multiples of $\log|w|\arg w$, and the integers cancel; the
terms involving $\arg(2-y)$ cancel in pairs between $\operatorname{Li}_2(xy)$ and
$\operatorname{Li}_2(1/(xy))$. Hence $2\pi\operatorname{Re}\zeta = 3D(y)$. The second claim follows from
$D(\bar z) = -D(z)$ and $D(1/z) = -D(z)$, and $V = 3D(\bar{y}^{-1})$ by (2). $\square$

Hypothesis (1) is the leading term of Ohtsuki's asymptotic expansion of the Kashaev invariant of
the knot $5_2$; hypothesis (1) is Ohtsuki's published expansion, cited \cite{ohtsuki2016} and carried in Lean as the class `OhtsukiAsymptotic`, whose instance is pending; hypothesis (2) is the three-tetrahedron triangulation of the $5_2$ complement, of
volume $3D$ at the [volume constant](#prop:five-two-volume-constant). Neither is proved in this
corpus, and the statement does not assert that either holds. In particular the theorem is not a proof of the
volume conjecture for $5_2$: it shows that, given (1) and (2), the conjectured limit follows with
no further input, and it fixes which two inputs, one analytic and one geometric, a proof of that conjecture would have to
supply. The sequence $K_N$ is arbitrary in the statement; it is the Kashaev invariant of $5_2$ \cite{kashaev1997} only when (1) is read for that knot.
