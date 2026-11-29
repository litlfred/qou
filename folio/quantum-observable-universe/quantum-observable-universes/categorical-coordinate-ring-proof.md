Existence: $S = R[q, q^{-1}][i]/(i^2+1)$ visibly satisfies the two
requirements of the proposition — (1) the chart-transition coefficient
$q^{-1}$ is a unit, by construction of the Laurent polynomial ring, and
(2) $\rho_p(\iota) = -1$ admits a square root, namely $i$, the image
of the polynomial generator.  The semidirect-product factorisation
follows from $\iota \cdot z \cdot \iota^{-1} = z^{-1}$ on
$\mathbb{G}_m$, which transports through the quantum-plane relation
$y x = q\, x y$ to give $\iota \cdot q \cdot \iota^{-1} = q^{-1}$
on the chart-transition coefficient.

**Semidirect, not direct.**  Composing the three maps in the
chart-transition group on the affine coordinate $z$:

$$
  z  \;\xrightarrow{\iota^{-1}}\;  z^{-1}
   \;\xrightarrow{q\,\cdot}\;  q z^{-1}
   \;\xrightarrow{\iota}\;  (q z^{-1})^{-1}
   \;=\;  q^{-1} z,
$$

so $\iota \cdot q \cdot \iota^{-1} = q^{-1}$.  The chart-swap inverts
the scaling parameter — a non-trivial $\mathbb{Z}_2$ action on
$\langle q \rangle$ — forcing the *semi*direct (not direct) product.
Equivalent reading in terms of the braiding eigenvalues
$\lambda_+ = q$ and $\lambda_- = -q^{-1}$: the chart-swap $q \mapsto q^{-1}$
sends $\lambda_+$ to $-\lambda_- = q^{-1}$, so it exchanges $\lambda_+$
with $-\lambda_-$ (not with $\lambda_-$)
([the unit-circle convention for the braiding eigenvalue](#rem:braiding-unit-circle-convention)).

The same semidirect persists in the commutative limit: in
$R[i, q^{\pm 1}]$ the chart-swap acts on the $i$-generator by

$$
  \iota \cdot i \cdot \iota^{-1}  \;=\;  -i,
$$

since the Galois action $\mathrm{Gal}(R[i]/R) = \mathbb{Z}_2$ on
$\pm i$ coincides with the chart-swap $\mathbb{Z}_2$ (one
$\mathbb{Z}_2$, three faces — chart-swap, Galois, braiding orientation
— see [the imaginary unit $i$ as braiding-orientation datum](#rem:i-as-braiding-orientation)).

Universality: any $R$-algebra $S$ satisfying (1) and (2) admits a
unique $R$-algebra homomorphism $R[q, q^{-1}] \to S$ sending the
Laurent generator to the chosen $q \in S^\times$ (universal property
of Laurent polynomials), and a unique extension to
$R[q, q^{-1}][i]/(i^2 + 1) \to S$ sending $i$ to the chosen square
root (universal property of polynomial-ring quotients).

The two structural pieces — invertible scaling generator and
square root of involution-eigenvalue — are the data
recorded in [affine-chart origin of the categorical coordinates $i$ and $q$](#rem:affine-chart-origin-of-i-and-q).

**Specialisations.**

| Specialisation | Resulting ring | Interpretation |
|----------------|---------------|----------------|
| $q \mapsto 1$, $R = \mathbb{C}$ | $\mathbb{C}[i]/(i^2+1) \cong \mathbb{C} \times \mathbb{C}$; $\mathbb{C}$ after choosing $i \mapsto \sqrt{-1}$ | Archimedean commutative limit |
| $q \mapsto 1$, $R = \mathbb{R}$ | $\mathbb{R}[i]/(i^2+1) \cong \mathbb{C}$ | Smallest archimedean ring with $i$ |
| $q \mapsto \zeta_N = e^{2\pi\sqrt{-1}/N}$, $R = \mathbb{C}$ | $\mathbb{C} \times \mathbb{C}$; $\mathbb{C}$ after choosing $i \mapsto \sqrt{-1}$ | Root-of-unity (anyonic) limit |
| Universal $R = \mathbb{Z}$ | $\mathbb{Z}[i, q, q^{-1}]$ | Lusztig integral form with $i$ |

**Relation to existing structure.**  The proposition does not add new categorical content
beyond [affine-chart origin of the categorical coordinates $i$ and $q$](#rem:affine-chart-origin-of-i-and-q),
but pins down the universal $R$-algebra extension that makes the
categorical-coordinate construction precise.  The convention
$q := \lambda_+$ ([the unit-circle convention for the braiding eigenvalue](#rem:braiding-unit-circle-convention))
fixes which Laurent generator is named $q$; the sign of $i$ is
fixed by the braiding orientation
([the imaginary unit $i$ as braiding-orientation datum](#rem:i-as-braiding-orientation)). $\square$
