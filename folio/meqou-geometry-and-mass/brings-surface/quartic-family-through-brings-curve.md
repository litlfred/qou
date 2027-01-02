Let $k$ be an algebraically closed field of characteristic $0$. For $p, q \in k$ with $q \ne 0$ and $27q^2 + 8p^3 \ne 0$ let
$$
  f(t) = t^4 + pt^2 + qt ,
$$
and let $C_{p,q}$ be the curve whose function field is generated over $k(x)$ by the four roots $a, b, c, d$ of $f(t) = x$. In this block $q$ is a coefficient and not the deformation parameter.

*(a) The symmetric group $S_4$ acts on $C_{p,q}$, and $C_{p,q}$ has genus $4$.* [Bring's curve](#meqou-foundations:def:brings-surface) *is the member $(p, q) = (\tfrac58, \tfrac58)$. For $s \ne 0$ the pairs $(p, q)$ and $(s^2p, s^3q)$ give the same curve, so this is a family with one parameter.*

*(b) The quotients of $C_{p,q}$ by $A_4$ and by a cyclic subgroup $C_4$ are the elliptic curves*
$$
  E\colon\ y^2 = \operatorname{disc}_t\bigl(f(t) - x\bigr), \qquad F\colon\ \psi^2 = (\theta + p)^2(\theta - p) - 4q^2 ,
$$
*and their $j$-invariants are*
$$
  j(E) = \frac{4096\,p^3(27q^2 - p^3)^3}{q^2(27q^2 + 8p^3)^3}, \qquad j(F) = \frac{-1024\,p^6}{q^2(27q^2 + 8p^3)} .
$$

*(c) For Bring's curve $j(E) = \dfrac{5\cdot211^3}{2^{15}}$ and $j(F) = -\dfrac{25}{2}$.*

*(d) The Jacobian of $C_{p,q}$ is isogenous to $E \times F^3$. Fix $p \ne 0$ and let $q$ vary. Then $E$ and $F$ are not isogenous over an algebraic closure of $k(q)$.*

*(e) No such family keeps more of the symmetry of Bring's curve: a curve of genus $4$ with a faithful action of $A_5$ or $S_5$ does not vary in a family with that action.*

[The genera of the two quotients of Bring's curve](#prop:bring-quotient-genus) are in the paper. The values in (c) are those found by Harry W. Braden and Linden Disney-Hogg \cite{braden-disney-hogg-2022}. At Bring's curve the two elliptic curves are isogenous, and the Jacobian is isogenous to the fourth power of one curve \cite{riera-rodriguez-1992}, whose [model over the integers](#thm:klein-and-bring-elliptic-quotient-j-invariants) is in the paper. Part (d) says that this does not hold along the whole family: for general $q$ only three of the four factors are isogenous to each other. It also holds at some other members, for example at $p = 0$, where $j(E) = j(F) = 0$.

*The ends of the family.* Fix $p \ne 0$. At $q = 0$ and at $27q^2 + 8p^3 = 0$ both $j(E)$ and $j(F)$ have a pole, so all four elliptic factors degenerate there. The number of factors that degenerate is the number of independent loops in the stable limit curve, by the facts used for [Bring's curve at a prime](#prop:brings-curve-modulo-primes). So the limit curve is made of rational curves that meet in points, with four independent loops.
