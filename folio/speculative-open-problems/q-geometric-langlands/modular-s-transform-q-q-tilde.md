Let $\tau$ be a complex number with $\mathrm{Im}\,\tau > 0$, and put
$$
  q = e^{2\pi i \tau}, \qquad \tilde q = e^{-2\pi i/\tau}.
$$
Then $\tilde q$ is the value of $q$ at $-1/\tau$.

1. *(No action on $q$.)* There is no function $f$ with $\tilde q = f(q)$ for all $\tau$. Also, $\tilde q \neq q^{-1}$ for every $\tau$.

2. *(Hecke coefficients.)* Let $P$ and $Q$ be Laurent polynomials in one variable over $\mathbb{C}$. Let $k$ be a real number, and let $c$ be a function of $\tau$ with $|c(\tau)| = |\tau|^k$. If
$$
  P(\tilde q) = c(\tau)\, Q(q) \qquad \text{for all } \tau ,
$$
then $P = Q = 0$, or $k = 0$ and $P$ and $Q$ are constants of the same absolute value.

3. *(Functions meromorphic at $q = 1$.)* Let $G$ and $H$ be functions of one complex variable with values in a complex normed space, and let $c$ and $k$ be as in item 2. Suppose that $G$ is meromorphic at $1$ and that $G(\tilde q) = c(\tau)\, H(q)$ for all $\tau$. Then $H(q) = 0$ for all $0 < |q| < 1$, or $k = 0$ and $|H(q)|$ is constant on $0 < |q| < 1$.

4. *(Weight.)* Let $f$ be any function of $q$, and let $k$ be a complex number. Suppose that $f(\tilde q) = (-i\tau)^k f(q)$ for all $\tau$, with the principal value of the power, and that $f(q) \neq 0$ for some $\tau$. Then $k = 4n$ for an integer $n$.

5. *(The theta function.)* The Jacobi theta function $\vartheta(\tau) = \sum_{n \in \mathbb{Z}} e^{\pi i n^2 \tau}$ satisfies $\vartheta(-1/\tau) = (-i\tau)^{1/2}\, \vartheta(\tau)$, and it is not a function of $q$.

**What this says about the Hecke algebra.** In a basis, every element of $H_n(q)$ has coefficients that are Laurent polynomials in $q$ ([the normal form](#meqou-foundations:def:hecke-normal-form)). They continue to $q = e^{2\pi i\tau}$ by substitution. By item 2, no such coefficient obeys a modular law unless it is constant. By item 3 and the maximum principle, the same holds for a rational function of $q$ without poles in $0 < |q| < 1$; a pole at $q = 1$ is allowed. More generally, a nonconstant holomorphic function on $0 < |q| < 1$ that obeys such a law is not meromorphic at $q = 1$.

**Real $q > 1$.** The [aether](#meqou-annexes:rem:glossary-aether) has $q_0 > 1$, so its $\tau$ has $\mathrm{Im}\,\tau < 0$, and $q_0^{-1}$ lies in the disc. Items 1 and 2 hold for $|q| > 1$ as well: the substitution $\tau \mapsto -\tau$ replaces $P(q)$ by $P(q^{-1})$. For real $q$ in $(0, 1)$ close to $1$, one choice of $\tau$ lies on the positive imaginary axis close to $0$, and for it $\tilde q$ is real and close to $0$. The choices $\tau + n$ with an integer $n \neq 0$ give the same $q$, and for them $\tilde q$ is close to the root of unity $e^{-2\pi i/n}$. The variable $\tau$ of this page is not the period of the [Descartes curve](#meqou-geometry-and-mass:prop:descartes-elliptic-curve).

**Bar and the modular transform.** The [bar involution](#meqou-foundations:def:bar-involution) $q \mapsto q^{-1}$ is $\tau \mapsto -\tau$, and the Hermitian star $q \mapsto 1/\bar q$ is $\tau \mapsto \bar\tau$. Both are functions of $q$, and both exchange $0 < |q| < 1$ with $|q| > 1$. The modular transform keeps $0 < |q| < 1$ and is not a function of $q$, because $\tau$ and $\tau + 1$ give the same $q$ and different $\tilde q$. So it does not extend the bar involution. On nonreal $\tau$ the three maps are commuting involutions, and only the modular one does not descend to $q$.

**Where $\tilde q$ does occur.**

- *As the parameter of a commuting algebra.* Two Weyl algebras, with parameters $q$ and $\tilde q$, commute with each other, and a swap exchanges them. This is the modular double. It is defined over every commutative ring, for any two invertible half-twist parameters with squares $q$ and $\tilde q$; there $\tilde q$ need not be the modular transform of $q$ ([item 3 there](#meqou-geometry-and-mass:prop:complexified-cartan-modular-double-hitchin)).
- *In a pairing.* A product $f(q) f(\tilde q)$ is unchanged by the modular transform for every function $f$, so invariance alone says nothing about $f$. The state integral of the figure-eight knot says more. For $\mathrm{Im}\,\tau > 0$ it is a bilinear combination of two $q$-series at $q$ and at $\tilde q$, with elementary coefficients in $\tau$ \cite[§1.3]{garoufalidis-kashaev2017}. The combination continues analytically to all $\tau$ outside $(-\infty, 0]$. Garoufalidis and Wheeler prove the corresponding extension for the cocycle of the $q$-difference module of the knot \cite[Theorem 1.7]{garoufalidis-wheeler-modular}.

For holomorphic modular forms, item 4 is the classical fact that the sign of the law is fixed by the weight. Here $f$ need not be continuous.
