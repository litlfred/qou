Let $J(b;\zeta)$ be the state integral of $5_2$ and $J'(b;\zeta)$ that of the mirror image, as in [the theorem on the matrix $S^{+}$](#thm:fivetwo-stokes-connection). Both are functions of $\zeta$ and $b$ that are analytic for $\operatorname{Re} b > 0$, $|b| < 1$ and all $\zeta \in \mathbb{C}$. Put $N(b) = e^{-\pi i (b^2 + b^{-2} + 3)/4}$, which has absolute value $1$ for real $b$.

**The three saddle points**

The polynomial $X^3 - X + 1$ has one real root $-p$ and one root $\xi$ in the lower half plane, $p \approx 1.3247$ and $\xi \approx 0.6624 - 0.5623\,i$. Put $z = \tfrac{3}{\pi i} \log \xi$, so that $\xi = 1 + e^{\pi i z}$, and
$$
  e_0 = \frac32 \int_0^{z} \log\bigl(2 \cos \tfrac{\pi u}{2}\bigr)\, du + \frac{\pi i}{8}(z^2 - 1), \qquad
  s = \frac{1}{2\pi} \Bigl( 9 (\log p)^2 - \frac{\pi^2}{2} + 3\, \mathrm{Li}_2(p^{-3}) \Bigr) .
$$
Then $\operatorname{Re} e_0 < 0$ and $s + \operatorname{Im} e_0 < 0$. Numerically $e_0 \approx -0.4501 - 0.2195\, i$ and $s \approx -0.4390$. For small $t > 0$ define
$$
\begin{aligned}
  F_1(t) &= N(\sqrt t)\, J'(\sqrt t; 0)\, e^{-e_0/t}, & F_2(t) &= N(\sqrt t)\, J(\sqrt t; 0)\, e^{-\bar e_0/t}, \\
  F_3(t) &= N(\sqrt t)\, J(\sqrt t; -1/\sqrt t)\, e^{-is/t}, & F_4(t) &= N(\sqrt t)\, J'(\sqrt t; 1/\sqrt t)\, e^{is/t} .
\end{aligned}
$$
$F_1$ and $F_2$ belong to the complex saddle point of the mirror image and of the knot, $F_3$ and $F_4$ to the real one. For real $t$ we have $F_2 = \overline{F_1}$ and $F_4 = \overline{F_3}$.

**The integers**

Let $S^{\pm}(q)$ be the [Stokes matrices of $5_2$](#prop:fivetwo-stokes-unimodular). Since $S^{+}_{11}$ and $S^{-}_{22}$ have constant term $1$, there are integers with
$$
  1 - \frac{1}{S^{+}_{11}} = \sum_{n \ge 1} p_n q^n, \qquad
  \frac{S^{+}_{31}}{S^{+}_{11}} = \sum_{n \ge 0} k_n q^n, \qquad
  -\frac{S^{+}_{21}}{S^{+}_{11}} = \sum_{n \ge 1} l_n q^n, \qquad
  \frac{S^{-}_{32}}{S^{-}_{22}} = \sum_{n \ge 1} k'_n q^n, \qquad
  -\frac{S^{-}_{12}}{S^{-}_{22}} = \sum_{n \ge 1} l'_n q^n .
$$
We have $k_0 = -3$.

**Statement**

Put $a = -2 \operatorname{Re} e_0$ and $w = -e_0 - is$. Then
$$
  a = \frac{V}{\pi},
$$
where $V$ is the [hyperbolic volume of the complement of $5_2$](#meqou-geometry-and-mass:prop:five-two-volume-constant). So $a > 0$, and $w$ has real part $a/2$ and positive imaginary part. Let $0 < \delta < \operatorname{Im} w$ with $\delta \le a$ and $\delta \le 2$.

1. *(Asymptotic series.)* Each $F_j$ has an asymptotic power series $F_j(t) \sim \sum_{n \ge 0} c_{j,n} (-t)^n$ as $t \to 0$, to all orders. The Borel transform $B_j(\zeta) = \sum_{n \ge 0} c_{j,n+1}\, \zeta^n/n!$ converges for $|\zeta| < \delta$. Moreover $c_{2,n} = \overline{c_{1,n}}$ and $c_{4,n} = \overline{c_{3,n}}$.

2. *(Leading coefficients.)* Both are given by the same formula, at the root of $X^3 - X + 1$ that belongs to the saddle point:
$$
  c_{1,0}^2 = \frac{\xi}{3 - 2\xi}, \qquad c_{3,0}^2 = \frac{-p}{3 + 2p}, \qquad c_{3,0} = -i \sqrt{\frac{p}{2p + 3}} .
$$
In particular $c_{j,0} \ne 0$ for all $j$.

3. *(Four singular functions.)* There are functions $\Phi_1, \dots, \Phi_4$, holomorphic on $\mathbb{C} \smallsetminus (-\infty, 0]$, such that for $0 < s_0 < \delta$
$$
  \Phi_j(\zeta) = \frac{c_{j,0}}{\zeta} + B_j(\zeta) \log \zeta + h_j(\zeta) \qquad \text{for } |\zeta| < s_0,\ \zeta \notin (-\infty, 0],
$$
with $h_j$ holomorphic for $|\zeta| < s_0$.

4. *(All singularities.)* For every $M \ge 0$ there are functions $H_1, \dots, H_4$, holomorphic on the strip $-\delta < \operatorname{Im}\zeta < 2\pi M$, such that for $|\zeta| < \delta$ in this strip
$$
\begin{aligned}
  2\pi i\, B_1(\zeta) = H_1(\zeta) + 4\, \Phi_2(a - \zeta) &- \sum_{n=1}^{M} p_n\, \Phi_1(\zeta - 2\pi i n) + \sum_{n=0}^{M-1} k_n\, \Phi_3(w + 2\pi i n - \zeta) \\
  &+ \sum_{n=1}^{M} l_n\, \Phi_2(a + 2\pi i n - \zeta), \\
  2\pi i\, B_2(\zeta) = H_2(\zeta) - 4\, \Phi_1(a - \zeta) &- \sum_{n=1}^{M} p_n\, \Phi_2(\zeta - 2\pi i n) + \sum_{n=1}^{M} k'_n\, \Phi_4(\bar w + 2\pi i n - \zeta) \\
  &+ \sum_{n=1}^{M} l'_n\, \Phi_1(a + 2\pi i n - \zeta), \\
  2\pi i\, B_3(\zeta) = H_3(\zeta) &+ \sum_{n=0}^{M-1} k_n \bigl( \Phi_2(\zeta + \bar w - 2\pi i n) - \Phi_1(w + 2\pi i n - \zeta) \bigr), \\
  2\pi i\, B_4(\zeta) = H_4(\zeta) &+ \sum_{n=1}^{M} k'_n \bigl( \Phi_1(\zeta + w - 2\pi i n) - \Phi_2(\bar w + 2\pi i n - \zeta) \bigr) .
\end{aligned}
$$

**What the formulas say**

As in [the theorem on $4_1$](#thm:figure-eight-borel-all-singularities), the right sides are holomorphic on the strip without horizontal rays. So the $B_j$ continue to the half plane $\operatorname{Im}\zeta > -\delta$ without these rays. Since $B_2(\bar\zeta) = \overline{B_1(\zeta)}$ and $B_4(\bar\zeta) = \overline{B_3(\zeta)}$, the formula for one of the two functions describes the other one in the lower half plane. The possible singular points of $B_1$ are
$$
  a, \qquad 2\pi i n, \quad a + 2\pi i n \quad (n \ne 0), \qquad w + 2\pi i n \quad (n \in \mathbb{Z}),
$$
and those of $B_3$ are $w + 2\pi i n$ and $-\bar w + 2\pi i n$ for $n \in \mathbb{Z}$. The positions are the differences of the exponents $e_0$, $\bar e_0$, $\pm is$, up to multiples of $2\pi i$.

By part 3 the singularity at each point is a pole plus a logarithm times one of the four Borel transforms. So the three asymptotic series determine each other: each one appears in the singularities of the others. The series of the real saddle point is an exception in one respect. It does not appear in its own singularities. The points $2\pi i n$ are therefore regular points of $B_3$. Its other constants are $\pm k_n$, the same at both towers of points.

No $c_{j,0}$ is $0$, so each term with a nonzero integer in part 4 gives a pole. So a point of the list with imaginary part $\ge 0$ is a singular point exactly when its integer is not $0$. Since $k_0 = -3$, the points $a$ and $w$ are singular points of $B_1$, with constants $4$ and $-3$, and $w$ and $-\bar w$ are singular points of $B_3$, with constants $3$ and $-3$. These numbers are entries of $S^{\pm}(0)$ up to sign.

**Where the points come from**

As for $4_1$, the first singular point on the positive real axis is $V/\pi$. Numerically $V \approx 2.8281$ and $a \approx 0.9002$. The multiples of $2\pi i$ come from $\tilde q = e^{-2\pi i/\tau}$, as for $4_1$.

**Known results**

Garoufalidis, Gu and Mariño found the positions and the integers by numerical experiment and stated the general pattern as a conjecture \cite{garoufalidis-gu-marino2023peacock}. Fantini and Wheeler proved for $4_1$ and $5_2$ that the perturbative series are resurgent and Borel summable, and they compute the resummation as a combination of state integrals \cite{fantini-wheeler2024}. The proof here takes another way. It uses the $q$-difference equation of order three, the exact connection formula and the size of the integrals. The Borel transforms are explicit sums of translates of four functions, and the relations between the integers follow from $S^{+}(q)^{\mathsf T} S^{-}(q) = I$.

**Non-claims**

The continuation of the $B_j$ across the rays, to further sheets, is not described. That the asymptotic series agree with the perturbative series computed from a triangulation is not stated.
