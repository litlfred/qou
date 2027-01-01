*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Reidemeister-torsion $24^k$ denominator law](#meqou-geometry-and-mass:thm:torsion-rescaling-24k-denominators); this annex entry preserves the original cross-reference target and annex context.

**Why the $4_1$ saddle cumulants carry powers of $3$ and $24$**

Written in powers of $\pi$, the figure-eight saddle cumulants $\widehat{\omega}_k = \omega_k(4_1)/\pi^k$ recorded in [the three-tier saddle and five-knot separation theorem](#thm:all-orders-saddle-and-knot-cut-separation) exhibit rapidly growing composite denominators $108$, $27$, $21870$, $729$, $688905$, $295245$, $26572050$, $18600435$, and $49718962755$, alternating between $\mathbb{Q}\sqrt{3}$ and $\mathbb{Q}$. Those powers of $\sqrt{3}$ and $3$ are not intrinsic arithmetic denominators of the perturbative expansion: they come from expanding in $\pi / N$ rather than in the natural one-loop Reidemeister-torsion expansion unit $u = \frac{2\pi}{3\sqrt{3}}$ determined by the geometric flat connection of $S^3 \setminus 4_1$ \cite{dimofte-garoufalidis-2013,garoufalidis-zagier2023}.

*In the quadratic trace ring $\mathbb{Q}[\sqrt{3}]$, define the dimensionless torsion unit $\widehat{u} = u / \pi = \frac{2}{9}\sqrt{3}$ (so $\widehat{u}^2 = 4/27$). Then:*

1. ***Exact rational cumulant factorization and one-loop split.*** *For every $1 \le k \le 9$, the normalized saddle cumulant factors as $\widehat{\omega}_k = z_k \,\widehat{u}^k$ ($\omega_k(4_1) = z_k\,u^k$) with pure positive rational coefficients*

$$
  (z_1, \dots, z_9) \;=\;
  \left(
    \frac{11}{24},\;
    \frac{1}{2},\;
    \frac{1081}{720},\;
    \frac{49}{8},\;
    \frac{110011}{3360},\;
    \frac{51973}{240},\;
    \frac{32729683}{19200},\;
    \frac{69709147}{4480},\;
    \frac{860118209659}{5322240}
  \right),
$$

*where the leading coefficient $z_1 = 11/24$ splits additively into the two-loop Gaussian Wick Feynman contribution $(-3/4 + 5/6) = 2/24$ and the discrete Euler–Maclaurin boundary and $B_2$ correction $(3/2 - 3/8 - 3/4) = 9/24$.*

2. ***The $24^k$ Bernoulli denominator law and even-rung factorial integrality.*** *Multiplying $z_k$ by $24^k$ clears every factor of $2$ and $3$ across $1 \le k \le 9$: the reduced denominators of $24^k z_k$ are*

$$
  \bigl(\mathrm{den}(24^k z_k)\bigr)_{k=1}^9 \;=\; (1,\, 1,\, 5,\, 1,\, 35,\, 5,\, 25,\, 35,\, 385),
  \qquad
  \gcd\bigl(\mathrm{den}(24^k z_k),\, 6\bigr) \;=\; 1,
$$

*supported solely on von Staudt–Clausen Bernoulli primes $p \ge 5$ ($5$, $7$, and $11$). Moreover, on the four even rungs $2m \in \{2, 4, 6, 8\}$, the factorial-cleared cumulants $(2m)!\,z_{2m}$ are exact positive integers:*

$$
  \bigl((2m)!\,z_{2m}\bigr)_{m=1}^4 \;=\; (1,\, 147,\, 155919,\, 627382323).
$$

3. ***Exponential–cumulant bridge to the unlogged asymptotic series.*** *Exponentiating the scaled cumulant series $\exp\!\bigl(\sum_{k=1}^9 z_k (24 v)^k\bigr) = \sum_{k=0}^9 \frac{A_k}{B_k}\frac{v^k}{k!}$ via the formal differential-equation recurrence $c_0 = 1$, $c_k = \sum_{j=1}^k j! \binom{k-1}{j-1} (24^j z_j)\,c_{k-j}$ yields in lowest terms the Garoufalidis numerator and denominator sequences \cite{garoufalidis2018} (OEIS A301732 and A301733):*

$$
  (A_0, \dots, A_6) \;=\; (1,\, 11,\, 697,\, 724351,\, 278392949,\, 244284791741,\, 1140363907117019),
$$

$$
  (A_7, A_8, A_9) \;=\; (212114205337147471,\, 367362844229968131557,\, 44921192873529779078383921),
$$

$$
  (B_0, \dots, B_9) \;=\; (1,\, 1,\, 1,\, 5,\, 5,\, 7,\, 35,\, 5,\, 5,\, 275),
$$

*with the second-cumulant equivalence $A_2 / B_2 = 697 \iff 697 - 11^2 = 24^2 \iff z_2 = 1/2$.*

**How $u = 2\pi/(3\sqrt{3})$ absorbs both Galois parity and $3$-adic denominators**

At the stationary-phase saddle of Kashaev's figure-eight sum \cite{zagier2010,bettin-drappeau2019}, the Hessian curvature introduces $\sqrt{-3}$, whose square norm is the one-loop Reidemeister torsion $\lvert\tau_{\mathrm{DG}}(4_1)\rvert^2 = 3/4$. Passing from $\pi$ to $u = \frac{2\pi}{3\sqrt{3}}$ replaces even powers $\pi^{2m}$ by $(27/4)^m u^{2m}$ and odd powers $\sqrt{3}\,\pi^{2m+1}$ by $\frac{9}{2}(27/4)^m u^{2m+1}$. For example, at $k = 1$ and $k = 2$,

$$
  \frac{11\sqrt{3}}{108}\,\pi \;=\; \frac{11}{24}\cdot \frac{2\pi}{3\sqrt{3}} \;=\; z_1 u,
  \qquad
  \frac{2}{27}\,\pi^2 \;=\; \frac{1}{2}\cdot \frac{4\pi^2}{27} \;=\; z_2 u^2.
$$

Under the Faà di Bruno cumulant relation $c_2 = c_1^2 + 2!\,(24^2 z_2)$ with $c_1 = 24 z_1 = 11$, the non-vanishing even cumulant $z_2 = 1/2$ manifests directly in the integer difference $A_2 - A_1^2 = 697 - 121 = 576 = 24^2$. Meanwhile, the $2$ and $3$ factors in the denominators of $z_k$ arise from the second Bernoulli denominator $\mathrm{den}(B_2) = 6$ and the Gaussian Wick contractions, both of which are absorbed by $24^k$; primes $p \ge 5$ enter at loop order $k \ge p - 2$ when higher Bernoulli numbers $B_{p-1}$ cross the von Staudt–Clausen threshold $p - 1 \mid 2m$ (first $p = 5$ via $B_4 = -1/30$ at $k = 3$, then $p = 7$ via $B_6 = 1/42$ at $k = 5$, and $p = 11$ via $B_{10} = 5/66$ at $k = 9$).

**Scope**

The asymptotic loop coefficients of $4_1$ and their integer rescaling are due to Zagier \cite{zagier2010}, Dimofte and Garoufalidis \cite{dimofte-garoufalidis-2013}, Garoufalidis \cite{garoufalidis2018}, and Garoufalidis and Zagier \cite{garoufalidis-zagier2023}. What is established here is the exact arithmetic verification in $\mathbb{Q}[\sqrt{3}]$ and $\mathbb{Q}$ through $k = 9$: the identity $\omega_k(4_1) = z_k u^k$, the $(2/24) + (9/24)$ Feynman–Euler–Maclaurin decomposition of $11/24$, coprimality of $\mathrm{den}(24^k z_k)$ to $6$, integrality of $(2m)!\,z_{2m}$ for $m \in \{1, 2, 3, 4\}$, and the polynomial Faà di Bruno identity matching $z_1, \dots, z_9$ to $A_0/B_0, \dots, A_9/B_9$.

These arithmetic identities hold at finite truncation order $1 \le k \le 9$; proving $\gcd(\mathrm{den}(24^k z_k), 6) = 1$ or $(2m)!\,z_{2m} \in \mathbb{Z}$ uniformly for all $k \ge 1$ is an all-orders $p$-adic integrality question beyond finite cumulant evaluation.
