The quartic splits into the minimal polynomial of $\varphi$ and the minimal polynomial of $1/\varphi$, so its roots are the two conjugate pairs of these numbers. Two symmetries then move the roots around: Galois conjugation swaps the roots within each pair, and inversion $x \mapsto x^{-1}$ swaps the pairs. Together they reach every root from $\varphi$.

**The root set.** Expanding the product,

$$
  (x^2 - x - 1)(x^2 + x - 1)
  = x^4 + x^3 - x^2 - x^3 - x^2 + x - x^2 - x + 1
  = x^4 - 3x^2 + 1.
$$

The first factor has roots $\varphi$ and $-1/\varphi$ and is the minimal polynomial of $\varphi$ over $\mathbb{Q}$. The second has roots $1/\varphi$ and $-\varphi$ and is the minimal polynomial of $1/\varphi$. So the root set of $P$ is $Q = Q_+ \cup Q_-$ with $Q_+ = \{\varphi, -1/\varphi\}$ and $Q_- = \{1/\varphi, -\varphi\}$.

**Galois orbits.** The nontrivial automorphism $\tau$ of $\mathbb{Q}(\sqrt{5})$ sends $\sqrt{5}$ to $-\sqrt{5}$. It maps $\varphi = (1 + \sqrt{5})/2$ to $(1 - \sqrt{5})/2 = -1/\varphi$, and $1/\varphi = (\sqrt{5} - 1)/2$ to $(-1 - \sqrt{5})/2 = -\varphi$. So $Q_+$ and $Q_-$ are the two Galois orbits, as they must be, being the root sets of two irreducible quadratics.

**The bar involution.** Inversion $\iota(x) = x^{-1}$ sends $\varphi$ to $1/\varphi$ and $-1/\varphi$ to $-\varphi$, so it exchanges $Q_+$ and $Q_-$. Because $\tau$ is a field automorphism, $\tau(x^{-1}) = \tau(x)^{-1}$, so $\tau$ and $\iota$ commute and generate a group $G \cong \mathbb{Z}/2 \times \mathbb{Z}/2$ acting on $Q$. Its four elements send $\varphi$ to four different roots:

| Element of $G$ | Image of $\varphi$ |
|----------------|-------------------|
| $(\mathrm{id}, \mathrm{id})$ | $\varphi$ |
| $(\tau, \mathrm{id})$ | $-1/\varphi$ |
| $(\mathrm{id}, \iota)$ | $1/\varphi$ |
| $(\tau, \iota)$ | $-\varphi$ |

Since $|G| = |Q| = 4$ and the images are distinct, the action is transitive and faithful.

**Why $\mathbb{Q}(\sqrt{5})$ suffices.** The coordinates of :refterm[Bring's surface]{#meqou-foundations:brings-surface} carry an action of $\mathrm{Gal}(\mathbb{Q}(\zeta_5)/\mathbb{Q}) \cong \mathbb{Z}/4$. The golden values are real, and $\mathbb{Q}(\sqrt{5})$ is the largest real subfield of $\mathbb{Q}(\zeta_5)$, so on them this action factors through its quotient of order $2$, which is $\mathrm{Gal}(\mathbb{Q}(\sqrt{5})/\mathbb{Q})$. No arithmetic in $\mathbb{Q}(\zeta_5)$ is needed.

**The discriminant.** For a biquadratic $x^4 + bx^2 + d$ the discriminant is $16d(b^2 - 4d)^2$. With $b = -3$ and $d = 1$ this is $400 = 2^4 \cdot 5^2$. It is a perfect square, as it must be: the splitting field of $P$ is $\mathbb{Q}(\sqrt{5})$, and its Galois group acts on the four roots through $\tau$, which swaps the roots in pairs and is therefore an even permutation. The only odd prime dividing it is $5$, the prime that ramifies in $\mathbb{Q}(\sqrt{5})$. $\square$
