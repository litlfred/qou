The step respects products, and the only thing that separates its rate from a derivation is a term with an extra factor $h$. Cancelling $h$ once gives the rule for $D$, and setting $h$ to zero removes the extra term.

*Item 1.* The step respects products, so $\sigma(ab) = \sigma(a)\,\sigma(b)$. Write both sides with the rate:

$$
  ab + h\,D(ab) = (a + h\,D(a))\,(b + h\,D(b)) = ab + h\,\bigl(D(a)\,b + a\,D(b) + h\,D(a)\,D(b)\bigr) .
$$

  Since $h$ is not a zero divisor it can be cancelled. The term $h\,D(a)\,D(b)$ is all that separates a finite step from an infinitesimal one.

*Item 2.* That term vanishes in $A/hA$, so $a \mapsto D(a) \bmod h$ is an $R$-linear map with the ordinary Leibniz rule, a derivation of $A$ with values in $A/hA$. The Kähler differentials are the universal target of derivations: every derivation is $\mathrm{d}$ followed by exactly one $A$-linear map. Applied to this derivation, that is the map $f$. $\square$
