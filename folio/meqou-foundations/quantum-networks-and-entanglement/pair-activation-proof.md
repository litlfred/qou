The idea is that a double crossing differs from no crossing only by $h$ times a single crossing, and that the singlet sees a single crossing as a number. Everything else is bookkeeping with these two facts.

*Item 1.* On $e_a \otimes e_a$ the relation $x^2 = hx + 1$ says $q^2 = hq + 1$. On the other pairs of letters it follows by applying $x$ twice. The weights $q^{N-1-2b}$ of $E$ add up to $[N]$. So $E$ fixes the singlet and $E^2 = E$, and the diagonal entries of $E$, which are $q^{N-1-2b}/[N]$ for $b = c$ and $0$ otherwise, add up to $1$.

*Item 2.* The product $E x E$ closes one strand of the crossing. Fix the letter $a$ of the passing strand and add over the letter $b$ of the closed strand, with its weight. Only $b = a$ and $b < a$ contribute:
$$
  q \cdot q^{N-1-2a} + h \sum_{b < a} q^{N-1-2b} .
$$
For $a = 0$ this is $q^N$. Passing from $a$ to $a + 1$ changes it by $q^{N-2-2a} - q^{N-2a} + h\, q^{N-1-2a} = 0$. So it is $q^N$ for every $a$. Dividing by $[N]$ gives the claim.

*Item 3.* Put $x^2 = hx + 1$ into $(1 - E)\,x^2 E$. The term with $1$ is $(1 - E)E = 0$, and the term with $hx$ is the right side.

*Item 4.* In the same way $E\,x^2(1 - E) = h\,E x (1 - E)$. Since $(1 - E)^2 = 1 - E$, the product in item 4 is $h^2\, E x (1 - E) x E = h^2\bigl(E x^2 E - (E x E)^2\bigr)$. With $c = q^N/[N]$, item 2 and $x^2 = hx + 1$ turn this into $h^2 (1 + hc - c^2)\,E$. It remains to compute the number. Since $h\,[N] = q^N - q^{-N}$,
$$
  [N]^2 (1 + hc - c^2) = [N]^2 + (q^N - q^{-N})\, q^N - q^{2N} = [N]^2 - 1 .
$$
Finally $[N+1] = q[N] + q^{-N}$ and $[N-1] = q^{-1}[N] - q^{-N}$, and multiplying these two gives $[N-1][N+1] = [N]^2 - 1$. $\square$
