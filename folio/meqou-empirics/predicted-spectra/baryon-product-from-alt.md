Let $a, b, c$ be the three roots of the [colour tube cubic](#meqou-geometry-and-mass:rem:color-tube-cubic) at $z$, the positions of the three colour sheets, and let $\delta$ be differentiation along $z$, so that $\delta z = 1$ and $\delta a, \delta b, \delta c$ are the velocities of the sheets. Write $V(x_1, x_2, x_3) = (x_2 - x_1)(x_3 - x_1)(x_3 - x_2)$ for the Vandermonde product. The *baryon integrand* is

$$
  \lambda_{\mathrm{baryon}} \;:=\; V(\delta a, \delta b, \delta c).
$$

1. **Sign type.** Let $R$ be an integral domain of characteristic $0$. A polynomial $f \in R[x_1, x_2, x_3]$ satisfies $\sigma f = \mathrm{sgn}(\sigma)\, f$ for every permutation $\sigma$ of the variables if and only if $f = V g$ with $g$ symmetric. So $V$ generates the sign type, and $\lambda_{\mathrm{baryon}}$ is the simplest expression in the velocities that changes sign when two sheets are exchanged.

2. **Formula.** Put
$$
  E(z) = 16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16,
$$
$$
  s(z) = (4z^3 + 3z^2 + 2z + 1)(64z^6 + 96z^5 + 120z^4 + 120z^3 + 75z^2 + 21z + 4).
$$
Then $V(a, b, c)^2 = -E(z)$, the discriminant of the cubic, and
$$
  E(z)^2\, \lambda_{\mathrm{baryon}} \;=\; s(z)\, V(a, b, c).
$$
This holds in every commutative ring with a derivation $\delta$ and an element $z$ with $\delta z = 1$ over which the cubic splits as $(\mathbf{c} - a)(\mathbf{c} - b)(\mathbf{c} - c)$.

3. **Galois group.** Let $K$ be a unique factorisation domain of characteristic $0$, for example $\mathbb{Z}$ or a field, and let $K(z)$ be the field of fractions of $K[z]$. The Galois group of the colour tube cubic over $K(z)$ is the full symmetric group $\mathrm{S}_3$ of its three roots.

By item 2 the baryon integrand is a rational function of $z$ times the square root of the discriminant. By item 3 that square root is not itself a rational function: some symmetry of the sheets changes its sign, so the sign type is different from the trivial one. That the baryon is described by the sign type is the definition of $\lambda_{\mathrm{baryon}}$ and not a consequence of these facts.
