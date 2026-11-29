The proof has two steps:

1. **Algebraic identity**: for any real
   $q \ne 0$,

   $$
     \frac{q - q^{-1}}{q + q^{-1}} = \frac{q^2 - 1}{q^2 + 1}.
   $$

   Clearing denominators reduces it to a polynomial identity.

2. **Transcendental bridge**: for any real
   $q > 0$,

   $$
     \tanh(\ln q) = \frac{q - q^{-1}}{q + q^{-1}}.
   $$

   Follows from $e^{\ln q} = q$ and the definitions of $\sinh$, $\cosh$,
   $\tanh$.

Composing the two steps gives the immediate
corollary: $\tanh(\ln q) = (q^2-1)/(q^2+1)$ for $q > 0$. $\qquad\blacksquare$
