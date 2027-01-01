*Let $R$ be a commutative ring, $q \in R$ a unit, $h = q - q^{-1}$. Let $V = R^2$ with the basis $u, d$, and let $\check R$ act on $V \otimes V$ by $\check R(uu) = q\,uu$, $\check R(dd) = q\,dd$, $\check R(ud) = du$, $\check R(du) = ud + h\,du$. Let $\check R_i$ act on the factors $i, i+1$ of $V^{\otimes 6}$, and let $H$ be the algebra that $\check R_1, \dots, \check R_5$ generate. For $0 \le a, b \le 3$ let $P_{a,b}$ be the projection on the span of the basis vectors with $a$ letters $u$ in the first three places and $b$ in the last three. Put*
$$
  C = (\check R_1\check R_2^{-1})^3(\check R_4\check R_5^{-1})^3, \qquad T_Y(a,b) = \operatorname{tr}(P_{a,b}\,C\,Y) \quad (Y \in H) .
$$

*(a) There is a bijective $R$-linear map $Y \mapsto Y'$ from $H$ to $H$ with $1' = 1$ and*
$$
  T_Y(a,b) = T_{Y'}(3-b,\,3-a) \quad\text{for all } a, b .
$$

*(b) $T_1(a,b) = \bigl(3 - h^4(q^2 + 1 + q^{-2})\bigr)^2$ for $a, b \in \{1,2\}$.*

*(c) Let $R$ be the field $\mathbb Q(q)$. Then for every function $f \colon \{1,2\}^2 \to R$ there is a $Y \in H$ with $T_Y(a,b) = f(a,b)$ for all $a, b \in \{1,2\}$.*

The first three strands are one nucleon and the last three are another. A nucleon with two letters $u$ is a proton and one with one letter $u$ is a neutron, and $C$ is the Borromean core on each of the two. The map in (a) exchanges two protons with two neutrons, and it takes a proton followed by a neutron to itself. If $Y' = Y$, then the two values for equal nucleons are the same. This is so for the full twist of the two bundles, and [the mirror symmetry of the full twist](#prop:two-block-full-twist-mirror) has this case, also with other braids in place of the core.

*Reading.* By (b) the four values of $T_1$ are equal. So (c) is also true for the normalised values $T_Y/T_1$, and the weight $K^{\otimes 6}$ with $K = \operatorname{diag}(q, q^{-1})$ changes nothing, because it is the number $q^{2(a+b)-6}$ on the image of $P_{a,b}$ and cancels in the quotient. In particular some $Y$ has the Coulomb form
$$
  \frac{T_Y(a,b)}{T_1(a,b)} = c + \kappa\,(a-1)(b-1), \qquad \kappa \ne 0,
$$
on the four pairs of nucleons. That no element of $H$ gives [a Coulomb pair term](#meqou-foundations:def:writhe-character) is a statement about all sixteen pairs $(a,b)$, which include blocks with three equal letters. For protons and neutrons alone the algebra over $\mathbb Q(q)$ excludes nothing. A Coulomb term that is found on these four pairs is a choice of $Y$ and not a consequence of the braid relations.

> **Scope.** The result says nothing about which $Y$ describes a physical exchange. With the weight $K^{\otimes n}$, (a) holds on six strands for the quotients $T_Y/T_1$. The proof does not extend to further strands, because then this weight is not a number on the image of $P_{a,b}$. Strands to the right of the pair change nothing, and a strand between the two nucleons breaks the symmetry of the quotients ([the Coulomb-charge definition](#meqou-foundations:def:writhe-character), item 2).
