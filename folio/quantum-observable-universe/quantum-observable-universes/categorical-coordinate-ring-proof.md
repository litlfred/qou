**Proof.** The ring is built in two steps, each of which adjoins exactly one piece of chart data and has its own universal property: Laurent polynomials adjoin an invertible element, and the quotient by $i^2 + 1$ adjoins a square root of $-1$. A homomorphism out of the ring is therefore fixed by where $q$ and $i$ go, and it exists as soon as the targets satisfy the same two relations.

*The two relations hold.* In $R[q, q^{-1}]$ the element $q$ has inverse $q^{-1}$, and a ring homomorphism sends units to units, so the image of $q$ in the quotient is still a unit. The class of $i$ is a root of the defining polynomial $X^2 + 1$, so $i^2 = -1$ in the quotient.

*Existence.* Let $S$ be a commutative $R$-algebra with a unit $u$ and an element $j$ with $j^2 = -1$. The Laurent polynomial ring is the group algebra of $\mathbb{Z}$ over $R$, so the group homomorphism $\mathbb{Z} \to S^\times$, $n \mapsto u^n$, extends to an $R$-algebra map $f \colon R[q, q^{-1}] \to S$ with $f(q) = u$. Through $f$ the ring $S$ becomes an $R[q, q^{-1}]$-algebra in which $j$ is a root of $X^2 + 1$, since $j^2 + 1 = 0$. The universal property of adjoining a root then gives an $R[q, q^{-1}]$-algebra map from the quotient to $S$ sending $i$ to $j$; restricting scalars to $R$ gives $\varphi$ with $\varphi(q) = u$ and $\varphi(i) = j$.

*Uniqueness.* Let $\psi$ be another $R$-algebra map with $\psi(q) = u$ and $\psi(i) = j$. On the Laurent part, $\psi$ and $f$ are $R$-algebra maps out of a group algebra of $\mathbb{Z}$ that agree on the generator $q$, so they agree on every power $q^n$ and hence on all of $R[q, q^{-1}]$. So $\psi$ is also an $R[q, q^{-1}]$-algebra map for the structure induced by $f$, and two such maps out of the quotient that agree on the root $i$ are equal. Hence $\psi = \varphi$.

Every ring carrying the chart data thus receives exactly one compatible map from $R[i, q^{\pm 1}]$, which is the sense in which it is the smallest such extension. $\square$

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
categorical-coordinate construction precise.  The convention $q := \lambda_+$ ([the unit-circle convention for the braiding eigenvalue](#rem:braiding-unit-circle-convention))
fixes which Laurent generator is named $q$; the sign of $i$ is
fixed by the braiding orientation
([the imaginary unit $i$ as braiding-orientation datum](#rem:i-as-braiding-orientation)).
