The degree of a sum can only drop below the larger degree when the top coefficients cancel. Positive leading coefficients cannot cancel, because a sum of positive elements of an ordered ring is positive. That one observation gives all three items.

For item 1, suppose first that $\deg f < \deg g$. The top term of $f + g$ is the top term of $g$, so $\deg(f + g) = \deg g$ and the leading coefficient is that of $g$, which is positive. The case $\deg g < \deg f$ is the same. If $\deg f = \deg g$, the coefficient of $q^{\deg f}$ in $f + g$ is the sum of the two leading coefficients. It is positive, hence nonzero, so $f + g$ still has degree $\deg f$ and its leading coefficient is positive.

For item 2, the coefficient of $q^{\deg f + \deg g}$ in $fg$ is the product of the two leading coefficients. A product of positive elements is positive, hence nonzero, so it is the leading coefficient of $fg$ and $\deg(fg) = \deg f + \deg g$.

Item 3 is item 1 applied repeatedly: induct on the finite set, adding one summand at a time. Each partial sum stays in $P$, and its degree is the maximum of the degrees seen so far.

The Laurent case follows by multiplying every polynomial by a common power $q^N$: this keeps leading coefficients and shifts all degrees by $N$, so maxima and sums of degrees are preserved.
