*Let $C$ be Bring's curve, the curve $\sum x_i = \sum x_i^2 = \sum x_i^3 = 0$ in $\mathbb{P}^4$ over an integral domain $A$ of characteristic zero. It lies in the space $\sum x_i = 0$ of dimension $3$. A plane of this space is called tritangent if it contains the tangent line of $C$ at three different points of $C$ with coordinates in $A$. Let $\alpha, \beta, \gamma \in A$ be the roots of $X^3 + 2X^2 + 3X + 4$, and let $h(X) = (X - 1)(X + 4)$.*

1. *Every tritangent plane is one of the planes*
$$\beta x_i = \gamma x_j, \qquad \gamma x_i = \alpha x_j, \qquad \alpha x_i = \beta x_j, \qquad h(\alpha) x_i + h(\beta) x_j + h(\gamma) x_k = 0$$
*with different indices $i, j, k$.*
2. *If $A$ also contains the roots of $X^2 - X + 4$, then all of these planes are tritangent, and there are $120$ of them. If $A$ is a field, then $S_5$ permutes them in four orbits of sizes $20, 20, 20, 60$. In this case, for the first three kinds, all three points of contact are Weierstrass points of $C$, that is, points where some plane meets $C$ with order at least $4$. For the fourth kind exactly one of them is.*
3. *Let $A$ be an algebraically closed field. If a plane is tritangent, then it meets $C$ in $2D$, where $D$ is the sum of the three points of contact. The map from the plane to the class of $D$ is a bijection from the $120$ tritangent planes onto the $120$ odd theta characteristics of $C$.*
4. *Let $A$ be an algebraically closed field. If a plane meets $C$ in $2D$ for some divisor $D$, then the plane is tritangent. So $D$ is a sum of three different points.*

Here a point is given by a nonzero vector with coordinates in $A$, and two vectors give the same point if one is a multiple of the other over the field of fractions. A plane over $A$ is given by its vectors with coordinates in $A$.

A theta characteristic is a class $\theta$ of divisors with $2\theta$ canonical, and it is odd if the dimension of $L(\theta)$ is odd. [Their orbits under $S_5$](#prop:bring-theta-characteristic-orbits) have the same sizes. The Weierstrass points are [the $60$ points with two equal coordinates](#prop:bring-weierstrass-point-orbits). Braden and Disney-Hogg state these results in \cite{braden-disney-hogg-2022}. They take the list of planes from Edge (1981) and the bijection from a theorem of Harris and Len on curves of genus $4$. Here both are proved.

Item 4 does not follow from the definition. A plane that touches a curve with order $4$ at one point and with order $2$ at another also has a section of the form $2D$. No plane does this on Bring's curve.
