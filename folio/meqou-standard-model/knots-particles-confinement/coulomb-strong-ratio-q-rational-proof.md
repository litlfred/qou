The proof has three steps:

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

Composing the two steps gives $\tanh(\ln q) = (q^2-1)/(q^2+1)$ for $q > 0$.

3. **Positive braid closures**: by [the Coulomb charge](#meqou-foundations:def:writhe-character),
   the crossing energy splits into the symmetric term
   $\tfrac12(n_+ - n_-)(q + q^{-1})$ and the antisymmetric term
   $\tfrac12(n_+ + n_-)(q - q^{-1})$. On a positive braid closure
   $n_- = 0$ and $n_+ \geq 1$, so the symmetric term is non-zero for
   $q > 0$ and the ratio is

   $$
     \frac{\tfrac12 n_+ (q - q^{-1})}{\tfrac12 n_+ (q + q^{-1})}
     = \frac{q - q^{-1}}{q + q^{-1}} = \frac{q^2 - 1}{q^2 + 1},
   $$

   independent of $n_+$. Specialising $q = q_0$ gives the second sentence
   of the statement. $\qquad\blacksquare$
