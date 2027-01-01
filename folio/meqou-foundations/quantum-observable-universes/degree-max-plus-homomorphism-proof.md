The degree of a sum can only drop below the larger degree when the top coefficients cancel. Leading coefficients in the cone $C$ cannot cancel, because a sum of elements of $C$ lies in $C$ and so is not $0$. That one observation gives all three items.

For item 1, suppose first that $\deg f < \deg g$. The top term of $f + g$ is the top term of $g$, so $\deg(f + g) = \deg g$ and the leading coefficient is that of $g$, which lies in $C$. The case $\deg g < \deg f$ is the same. If $\deg f = \deg g$, the coefficient of $q^{\deg f}$ in $f + g$ is the sum of the two leading coefficients. It lies in $C$, hence is nonzero, so $f + g$ still has degree $\deg f$ and its leading coefficient lies in $C$.

For item 2, the coefficient of $q^{\deg f + \deg g}$ in $fg$ is the product of the two leading coefficients. A product of elements of $C$ lies in $C$, hence is nonzero, so it is the leading coefficient of $fg$ and $\deg(fg) = \deg f + \deg g$.

Item 3 is item 1 applied repeatedly: induct on the finite set, adding one summand at a time. Each partial sum stays in $P$, and its degree is the maximum of the degrees seen so far.
