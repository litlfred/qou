All five identities are Laurent-polynomial identities in $q$ and $q^{-1}$. They come from two observations. First, $h^2$ is a balanced Laurent polynomial: $h^2 = q^2 - 2 + q^{-2}$, so adding an integer to $h^2$ gives $q^2 + c + q^{-2}$ for some integer $c$. Second, an even $q$-integer factors by the difference of squares, $q^{2k} - q^{-2k} = (q^k - q^{-k})(q^k + q^{-k})$. Each identity places one of the balanced trinomials $q^2 + c + q^{-2}$ ($c = 1, 0, -1$) inside a $q$-integer. Every step uses only $q\,q^{-1} = 1$, so the identities hold in any commutative ring in which $q$ is a unit, with no division and no ordering.

**$3 + h^2 = [3]_q$.** Expanding, $h^2 = (q - q^{-1})^2 = q^2 - 2qq^{-1} + q^{-2} = q^2 - 2 + q^{-2}$. Adding $3$ gives $q^2 + 1 + q^{-2}$, which is $[3]_q$ by definition.

**$(2 + h^2)[2]_q = [4]_q$.** Here $2 + h^2 = q^2 + q^{-2}$, and
$$
  (q^2 + q^{-2})(q + q^{-1}) = q^3 + q + q^{-1} + q^{-3} = [4]_q .
$$
This is the difference-of-squares factorisation $[4]_q = [2]_q\,(q^2 + q^{-2})$, read from $q^4 - q^{-4} = (q^2 - q^{-2})(q^2 + q^{-2})$ and $q^2 - q^{-2} = (q - q^{-1})[2]_q$.

**The muon cross-multiplied identity.** Substituting the first two identities into the left-hand side,
$$
  (3 + h^2)\,[4]_q = [3]_q\,(2 + h^2)\,[2]_q ,
$$
which is the right-hand side up to the order of the factors. Over a field, with $2 + h^2 \neq 0$ and $[4]_q \neq 0$, dividing both sides by $(2 + h^2)[4]_q$ gives the ratio form $(3 + h^2)/(2 + h^2) = [3]_q[2]_q/[4]_q$. Conversely, multiplying the ratio form back out returns the cross-multiplied identity, so the two say the same thing whenever the quotients are defined.

**$[6]_q = [2]_q[3]_q(1 + h^2)$.** Apply the difference of squares with $k = 3$:
$$
  [6]_q = \frac{q^6 - q^{-6}}{q - q^{-1}} = \frac{q^3 - q^{-3}}{q - q^{-1}}\,(q^3 + q^{-3}) = [3]_q\,(q^3 + q^{-3}).
$$
The sum of cubes factors as $q^3 + q^{-3} = (q + q^{-1})(q^2 - 1 + q^{-2}) = [2]_q\,(1 + h^2)$, because $1 + h^2 = q^2 - 1 + q^{-2}$. Together these give the identity. The division by $q - q^{-1}$ in the display is only bookkeeping. The same result follows without division by expanding $[2]_q[3]_q = q^3 + 2q + 2q^{-1} + q^{-3}$ and multiplying by $q^2 - 1 + q^{-2}$. The coefficients of $q^{\pm 5}, q^{\pm 3}, q^{\pm 1}$ come out as $1,\ 2 - 1,\ 1 - 2 + 2$, that is, all equal to $1$, which is $[6]_q$.

**The tau cross-multiplied identity.** Multiplying the previous identity by $[5]_q$ gives $[5]_q[6]_q = [5]_q[3]_q[2]_q(1 + h^2)$. Over a field, with $[6]_q \neq 0$ and $[2]_q(1 + h^2) \neq 0$, this is equivalent to the ratio form $[5]_q[3]_q/[6]_q = [5]_q/\bigl([2]_q(1 + h^2)\bigr)$.

So the muon and tau factors both come from writing an even $q$-integer as $[2]_q$ or $[3]_q$ times a balanced trinomial in $q^{\pm 2}$, and those trinomials are exactly $h^2$ shifted by an integer. ∎
