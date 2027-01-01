*Let $K$ be a commutative ring without zero divisors, $q \in K$ a unit with $q^2 \ne 1$, and $h = q - q^{-1}$. Let $V$ have the basis $u, d$. For $a, b, c \in K$ with $b \ne 0$ let $R'$ act on $V \otimes V$ by*
$$
  uu \mapsto qa\,uu, \qquad ud \mapsto b\,du, \qquad du \mapsto b\,ud + hb\,du, \qquad dd \mapsto qc\,dd .
$$
*If $R'_1R'_2R'_1 = R'_2R'_1R'_2$ on $V^{\otimes 3}$, where $R'_1$ acts on the first two factors and $R'_2$ on the last two, then*
$$
  a = b \qquad\text{or}\qquad aq^2 = -b .
$$

For $a = b = c = 1$ this is the braiding $\check R$ of [quantum $\mathfrak{sl}_2$](#meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts). In general $R'$ is $\check R$ after a diagonal factor $a$ on $uu$, $b$ on $ud$ and $du$, and $c$ on $dd$. This is the most general diagonal factor that does not depend on the order of the two strands.

*Reading.* Let the factor be a Coulomb phase $t^{9QQ'}$ with the quark charges $Q_u = \tfrac23$ and $Q_d = -\tfrac13$. Then $a = t^4$, $b = t^{-2}$ and $c = t$. For real $q > 1$ and real $t > 0$ the second case is impossible, because both sides would have different signs. The first case is $t^6 = 1$, so $t = 1$ and the coupling is zero. If $t$ is a complex number with $|t| = 1$ and $q > 1$ is real, the second case is impossible too, because $|aq^2| > |b|$. Then $t^6 = 1$, and only six phases $t$ are left.

The reason is the term $hb\,du$, in which the two strands keep their order. For two strands with different charges a pure exchange, without this term, would allow any phase. So a Coulomb coupling with a continuous value cannot be a phase of the crossings that depends only on the two charges, as long as $h \neq 0$. It has to enter in another way, for example as an energy that is added.

*The converse.* The coefficient of $ddu$ in the image of $ddu$ gives in the same way $c = b$ or $cq^2 = -b$. If both conditions hold, all entries of $R'_1R'_2R'_1 - R'_2R'_1R'_2$ are zero. So for $b \ne 0$ these four cases are exactly the ones in which the braid relation holds.
