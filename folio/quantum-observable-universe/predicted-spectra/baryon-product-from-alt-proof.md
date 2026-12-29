**(1) Sign type.** Every permutation multiplies $V$ by its sign, so every product $V g$ with $g$ symmetric is of sign type. Conversely, let $f$ be of sign type and exchange $x_i$ and $x_j$. This turns $f$ into $-f$. After setting $x_i = x_j$ the exchange does nothing, so the restricted polynomial equals its own negative and is $0$. Hence $x_j - x_i$ divides $f$. The three differences are primes of $R[x_1, x_2, x_3]$, and none divides another, so their product $V$ divides $f$. Write $f = V g$. A permutation $\sigma$ multiplies both $f$ and $V$ by $\mathrm{sgn}(\sigma)$, and cancelling these factors gives $\sigma g = g$.

**(2) Formula.** The cubic becomes symmetric in the coordinate $x = \mathbf{c} + z$. There it reads
$$
  F(z, x) = x^3 + (z+1)x^2 + (z^2+z+1)x + (z^3+z^2+z+1),
$$
the sum of all monomials $x^i z^j$ with $i + j \leq 3$. Adding $z$ to all roots, or $1$ to all velocities, does not change their differences, so one may compute with the roots $a, b, c$ of $F$.

Differentiating $F(z, a) = 0$ gives $F_x(z,a)\, \delta a = -F_z(z,a)$, and in the same way for $b$ and $c$. Multiplying the difference of two velocities by both derivatives gives
$$
  F_x(z,a)\, F_x(z,b)\, (\delta b - \delta a) \;=\; F_z(z,a) F_x(z,b) - F_z(z,b) F_x(z,a).
$$
The right side vanishes for $a = b$, so it is $(b - a)\, Q(z, a, b)$ with a polynomial $Q$, symmetric in $a$ and $b$. Carrying out the division gives
$$
  Q(z,a,b) = (4z+1)\,ab + (8z^2+5z+2)(a+b) + 4z^3+7z^2+3z+1 .
$$
Now multiply the three equations for the three pairs of roots. On the left each derivative $F_x$ occurs twice, so
$$
  \bigl(F_x(z,a) F_x(z,b) F_x(z,c)\bigr)^2\, \lambda_{\mathrm{baryon}} \;=\; Q(z,a,b)\, Q(z,a,c)\, Q(z,b,c)\; V(a,b,c).
$$
The two products are symmetric in the roots, so they are polynomials in the coefficients of $F$, that is, in $z$. Reducing them with the relations between roots and coefficients gives $F_x(z,a) F_x(z,b) F_x(z,c) = E(z)$ and $Q(z,a,b)\, Q(z,a,c)\, Q(z,b,c) = s(z)$, which is the formula. The same reduction gives $V(a,b,c)^2 = -E(z)$. No step divides, so the formula holds in every commutative ring.

**(3) The Galois group.** A subgroup of $\mathrm{S}_3$ whose order is divisible by $2$ and by $3$ is all of $\mathrm{S}_3$. One shows that $3$ divides the order because the cubic is irreducible, and that $2$ divides it because the discriminant is not a square.

*The cubic is irreducible.* A cubic that factors has a root, so it is enough to show that $F(z, x)$ has no root $x$ in $K(z)$. The ring $K[z]$ has unique factorisation, so it is integrally closed. As $F$ is monic in $x$ with coefficients in $K[z]$, such a root is therefore a polynomial $x(z)$. If its degree were $d \geq 2$, the term $x^3$ of degree $3d$ could not cancel, since the other terms have degree at most $2d + 1$. So $x = \alpha z + \beta$, and the curve $F = 0$ contains a line. Setting each coefficient of $F(z, \alpha z + \beta)$ equal to zero gives
$$
  \alpha^3 + \alpha^2 + \alpha + 1 = 0, \qquad
  3\alpha^2\beta + \alpha^2 + 2\alpha\beta + \alpha + \beta + 1 = 0,
$$
and the same two equations with $\alpha$ and $\beta$ exchanged. A combination of the four left sides with coefficients in $\mathbb{Z}[\alpha, \beta]$ equals $5$, so they have no common solution. Hence the cubic is irreducible, and $3$ divides the order of its Galois group.

*The discriminant is not a square.* If $-E = r^2$ with $r \in K(z)$, then $r$ is integral over $K[z]$, hence a polynomial. It divides $E$ and also the derivative $E' = -2 r r'$. But $u E + v E' = 8000$ with
$$
  u = -9888z^4 - 9288z^3 + 2092z^2 + 2182z + 2342, \qquad
  v = 1648z^5 + 1960z^4 + 725z^3 + 1310z^2 - 215z - 1228 .
$$
So $r$ divides a nonzero constant and is itself constant, which contradicts the degree $6$ of $E$.

Finally, a field automorphism sends $V(a,b,c)$ to a square root of the same element $-E$, that is, to $\pm V(a,b,c)$. If all automorphisms fixed $V(a,b,c)$, it would lie in $K(z)$ and $-E$ would be a square there. So some automorphism changes the sign of $V(a,b,c) \neq 0$. Its odd powers change the sign too, so its order is even, and $2$ divides the order of the group. $\square$
