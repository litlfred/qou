*Let $C$ be Bring's curve, the curve $\sum x_i = \sum x_i^2 = \sum x_i^3 = 0$ in $\mathbb{P}^4$ over a field $F$ of characteristic zero. It lies in the space $\sum x_i = 0$ of dimension $3$. A plane of this space is called tritangent if it contains the tangent line of $C$ at three different points of $C$ over $F$. Let $\alpha, \beta, \gamma \in F$ be the roots of $X^3 + 2X^2 + 3X + 4$, and let $h(X) = (X - 1)(X + 4)$.*

1. *Every tritangent plane is one of the planes*
$$\beta x_i = \gamma x_j, \qquad \gamma x_i = \alpha x_j, \qquad \alpha x_i = \beta x_j, \qquad h(\alpha) x_i + h(\beta) x_j + h(\gamma) x_k = 0$$
*with different indices $i, j, k$.*
2. *If $F$ also contains the roots of $X^2 - X + 4$, that is $\sqrt{-15}$, then all of these planes are tritangent. There are $120$ of them, and $S_5$ permutes them in four orbits of sizes $20, 20, 20, 60$.*
3. *Let $F$ be algebraically closed. If a plane is tritangent, then it meets $C$ in $2D$, where $D$ is the sum of the three points of contact. The map from the plane to the class of $D$ is a bijection from the $120$ tritangent planes onto the $120$ odd theta characteristics of $C$.*
4. *Let $F$ be algebraically closed. If a plane meets $C$ in $2D$ for some divisor $D$, then the plane is tritangent. So $D$ is a sum of three different points.*

A theta characteristic is a class $\theta$ of divisors with $2\theta$ canonical, and it is odd if the dimension of $L(\theta)$ is odd. [Their orbits under $S_5$](#prop:bring-theta-characteristic-orbits) have the same sizes. Braden and Disney-Hogg give the list of planes and the bijection in \cite{braden-disney-hogg-2022}.

Item 4 does not hold for every curve of genus $4$. A plane can touch a curve with order $4$ at one point and with order $2$ at another. Its section is then $2(2p + q)$, and its theta characteristic is odd too. On Bring's curve this does not occur.
