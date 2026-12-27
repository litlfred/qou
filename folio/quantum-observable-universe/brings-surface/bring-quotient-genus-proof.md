**The quotient.** Near a point $p$ of $X$ only the stabiliser $H_p$ matters, a finite group of holomorphic maps that fix $p$. If $z$ is a coordinate with $z(p) = 0$, the product of the functions $z \circ h$ over $h \in H_p$ is invariant, and it takes equal values near $p$ only on the orbits of $H_p$. It is a coordinate on $X/H$ near $q(p)$. In these coordinates $q$ is holomorphic, and it vanishes at $p$ to the order $|H_p|$ (`riemann_hurwitz_quotient`).

**(i) The pullback is injective.** The fibres of $q$ are orbits of a finite group, so $q$ is not constant near any point. In charts, $q$ is a holomorphic function $C(z)$, and a differential $f(w)\,dw$ pulls back to $f(C(z))\,C'(z)\,dz$. The zeros of $C'$ are isolated. So if the pullback is $0$, then $f$ is $0$ at the images of all other points near by, and by continuity $f = 0$ everywhere.

**The image.** For $h \in H$ we have $q \circ h = q$, so $h^* q^* \eta = q^* \eta$, and every pullback is invariant. Conversely, let $\omega = u(z)\,dz$ be invariant. At a point where $C' \neq 0$, the only possible value of $f$ is $u/C'$. This value does not depend on the point of the fibre, because any two points $p$ and $h(p)$ of a fibre are exchanged by $H$, and $h^*\omega = \omega$. So $\omega$ determines $f$ outside the finitely many points of $X/H$ over which $q$ is ramified, and there $f$ is holomorphic.

It remains to extend $f$ over a branch point. Let $p$ be a point where $C$ takes the value $C(p)$ to order $e$. Then $C'$ vanishes at $p$ to order $e - 1$. So near the branch point the size of $f = u/C'$ is at most a constant times $|z|^{-(e-1)}$, while $|C(z) - C(p)|$ is comparable to $|z|^e$. Hence $(w - C(p))\,f(w) \to 0$ as $w \to C(p)$, and by Riemann's theorem on removable singularities $f$ extends to a holomorphic function. This gives $\eta$ with $q^*\eta = \omega$. The dimension of the space of holomorphic differentials of $X/H$ is its genus.

**(ii) The genus.** A permutation $\pi \neq 1$ has $2 - 2\psi(\pi)$ fixed points on $X$, where $\psi(\pi) = \operatorname{sgn}(\pi)(\operatorname{fix}(\pi) - 1)$. A fixed point is an eigenvector of $\pi$ that lies on the curve, so this is a check for each of the six cycle types:

- a transposition of two places fixes the $6$ points of the curve that have equal coordinates there;
- a product of two transpositions fixes the $2$ points $(a, -a, b, -b, 0)$ with $b = \pm\sqrt{-1}\, a$;
- a $4$-cycle fixes the $2$ points $(1, \lambda, \lambda^2, \lambda^3, 0)$ with $\lambda = \pm\sqrt{-1}$;
- a $5$-cycle fixes the $4$ points $(1, \zeta, \zeta^2, \zeta^3, \zeta^4)$ with $\zeta^5 = 1$ and $\zeta \neq 1$;
- a $3$-cycle fixes no point, because the eigenvector $(1, \omega, \omega^2, 0, 0)$ has $\sum x_i^3 = 3$ and no $(a, a, a, b, c) \neq 0$ satisfies the three equations. So a permutation of type $(3,2)$ fixes no point either, since its fourth power is a $3$-cycle.

The formula of Riemann and Hurwitz for $q$ is
$$
  2 \cdot 4 - 2 \;=\; |H|\,\bigl(2 g(X/H) - 2\bigr) + \sum_{p}\, \bigl(|H_p| - 1\bigr),
$$
where $H_p$ is the stabiliser of $p$. The last sum counts the pairs of a point and an element $\pi \neq 1$ of $H$ that fixes it. So it equals $\sum_{\pi \neq 1} (2 - 2\psi(\pi)) = 2|H| - 2 - 2\sum_{\pi \in H} \psi(\pi) + 2\psi(1)$, and $\psi(1) = 4$. The terms $2|H|$ cancel, the constants cancel, and what is left is $|H|\, g(X/H) = \sum_{\pi \in H} \psi(\pi)$.

**The table.** Every subgroup is conjugate to one of the $19$, and $\psi$ depends only on the cycle type. So the sum follows from the number of elements of each cycle type in the $19$ groups.

**(iii) The invariant differentials of $\mathrm{Alt}(i)$.** The differential $\omega_a$ is invariant under an even permutation $\pi$ exactly when $a \circ \pi - a$ is a constant vector. For $\pi \in \mathrm{Alt}(i)$ this constant is $0$, because $\pi$ fixes the place $i$. For $j, k, l$ different from each other and from $i$ the group contains the $3$-cycle of $j, k, l$, so $a_j = a_k$. Hence $a$ is a multiple of $e_i$ plus a constant vector, and the invariant differentials are the multiples of $\omega_a$ with $a = 5e_i - (1, \dots, 1)$. By (i) the genus of $X/\mathrm{Alt}(i)$ is $1$, and $\omega_a$ is the pullback of a differential. Finally, $\sum_j a_j x_j = 5x_i$ on the curve, so $\omega_a$ vanishes exactly where $x_i = 0$. $\square$
