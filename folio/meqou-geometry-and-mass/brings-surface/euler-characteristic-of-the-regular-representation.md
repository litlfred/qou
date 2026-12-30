The Frobenius–Hopf object $A$ of the $\mathrm{SU}_q(2)$ universe is the regular representation: by Peter–Weyl it is the direct sum, over $m \geq 1$, of $V_{m-1} \otimes V_{m-1}^{*}$, where $V_{m-1}$ is the irreducible object of quantum dimension $[m]_q$. Its quantum dimension would be

$$
  \dim_q(A) \;=\; \sum_{m \geq 1} [m]_q^{2}, \qquad [m]_q = \frac{q^m - q^{-m}}{q - q^{-1}},
$$

and for every real $q > 1$ this series diverges, since $[m]_q$ grows like $q^{m}$. So $\mathrm{tr}(\mathrm{id}_A)$ is not a number until a regularisation is chosen, and standard choices give different answers.

Write $u = q - q^{-1}$, so that $[m]_q^2 = (q^{2m} + q^{-2m} - 2)/u^2$. The generating function is rational:

$$
  F(t) = \sum_{m \geq 1} [m]_q^2\, t^m = \frac{t(1+t)}{(1 - q^2 t)(1 - t)(1 - q^{-2} t)},
$$

an identity of power series over every commutative ring in which $q$ is a unit. For real $q > 1$ the series converges for $|t| < q^{-2}$. The function has simple poles at $t = q^{-2}$, $1$ and $q^2$; the first two lie in the closed unit disc.

*Zeta regularisation* continues each geometric series to its rational value and replaces $\sum_{m \geq 1} 1$ by $\zeta(0) = -\tfrac{1}{2}$. The two geometric pieces sum to

$$
  \frac{q^{2}}{1 - q^{2}} + \frac{q^{-2}}{1 - q^{-2}} \;=\; -1
$$

for every $q$ with $q^2 \neq 1$ (an identity in $\mathbb{Q}(q)$), and the constant piece contributes $-2\,\zeta(0) = +1$, so $\dim_q^{\zeta}(A) = 0$ for every $q$. Classically the same scheme gives $\sum m^2 = \zeta(-2) = 0$; the value is the Euler characteristic of the group manifold $\mathrm{SU}(2) \cong S^3$, which is what a regularised dimension of a regular representation ought to be.

*The Hadamard finite part* at $t = 1$ expands $F$ in a local coordinate $w$ that vanishes at $t = 1$, discards the pole and evaluates the rest at $w = 0$. The result depends on $w$. If $w = (1-t) + c\,(1-t)^2 + \cdots$, then

$$
  F = -\frac{2}{u^2}\cdot\frac{1}{w} + \frac{1 - 2c}{u^2} + O(w).
$$

The coordinate $1 - t$ has $c = 0$ and gives $1/u^2$, approximately $22.9$ at the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}. The coordinate $t^{-1} - 1$ has $c = 1$ and gives $-1/u^2$. The coordinate $-\log t$ has $c = \tfrac12$ and gives $0$, the zeta value. A suitable $c$ gives any prescribed value.

*Why.* Put $s = 1 - t$ and $P(s) = s\,F(1-s)$, a power series in $s$. The denominator of $F$ without the factor $1-t$ is $-u^2 + u^2 s + \cdots$ and the numerator is $2 - 3s + \cdots$, so $P = -\tfrac{2}{u^2} + \tfrac{1}{u^2}s + \cdots$. With $w = s(1 + cs + \cdots)$ the finite part is the coefficient of $s$ in $P(s)\,(1 + cs + \cdots)$, which is $\tfrac{1}{u^2} - \tfrac{2c}{u^2}$.

So the regularised trace is scheme-dependent, and none of these values is $-6$ at $q_0$. For real $q > 1$ the value $-1/u^2$ equals $-6$ exactly when $u^2 = 1/6$, that is at $q \approx 1.2247$; the others are never negative. The :refterm[fundamental object]{#meqou-foundations:fundamental-object}, by contrast, has the finite quantum dimension $[2]_q = q + q^{-1} \approx 2.011$. The number $-6$ that the :refterm[Descartes condition]{#archimedean-condition} fixes is therefore not a trace of the identity of anything; it is $\chi_{\mathrm{eu}}(M_0)$, the Euler characteristic of the base curve ([three Euler characteristics](#rem:three-euler-characteristics)). This says only that the standard regularisations do not produce $-6$. A coordinate chosen for the purpose would, so a regularised value means nothing until its scheme is fixed.
