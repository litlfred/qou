Write $E(x) = x + x^{-1}$ and $O(x) = x - x^{-1}$ for $\mathrm{barEven}$ and $\mathrm{barOdd}$. The single observation behind all three identities is that $E$ and $O$ are the sum and difference of a unit and its inverse. So

$$
E(q) + O(q) = 2q, \qquad E(q) - O(q) = 2q^{-1}.
$$

Everything that follows is this change of coordinates, from the pair $(q, q^{-1})$ to the pair $(E, O)$. It is the algebraic form of writing $q = e^{\lambda}$ with $E = 2\cosh\lambda$ and $O = 2\sinh\lambda$, but it needs no exponential.

*The hyperbola.* A difference of squares factors into a sum times a difference, and these are $2q$ and $2q^{-1}$:

$$
E(q)^2 - O(q)^2 = (2q)(2q^{-1}) = 4 .
$$

The product $q \cdot q^{-1} = 1$ is what pins the point to a fixed hyperbola, whatever the value of $q$.

*The addition laws.* In the $(q, q^{-1})$ coordinates, composing two turns is just multiplication, $q \mapsto q q'$. Translating back to $(E, O)$ produces the addition laws. Expand the right-hand products:

$$
E(q)E(q') + O(q)O(q') = 2\,(q q' + q^{-1} q'^{-1}) = 2\,E(q q'),
$$

$$
O(q)E(q') + E(q)O(q') = 2\,(q q' - q^{-1} q'^{-1}) = 2\,O(q q').
$$

In both, the mixed terms $q q'^{-1}$ and $q^{-1} q'$ appear with opposite signs and cancel, leaving only the two "aligned" products $q q'$ and $(q q')^{-1}$. These are the $\cosh$ and $\sinh$ addition formulas, so multiplying holonomies adds rapidities. Only $q$ and $q'$ are inverted, so the identities hold over any commutative ring in which $q$ and $q'$ are units. $\square$
