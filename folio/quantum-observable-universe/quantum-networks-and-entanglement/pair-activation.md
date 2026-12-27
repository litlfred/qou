Let $R$ be a commutative ring with a unit $q$, let $h = q - q^{-1}$, and for $n \ge 0$ let $[n] = q^{n-1} + q^{n-3} + \dots + q^{1-n}$. Let $V$ have basis $e_0, \dots, e_{N-1}$ with $N \ge 1$ and $[N]$ a unit. On $V \otimes V \otimes V^*$, a passing strand followed by a pair, let $x$ be the crossing of the first two strands,
$$
  x(e_a \otimes e_a) = q\, e_a \otimes e_a, \qquad x(e_a \otimes e_b) = e_b \otimes e_a, \qquad x(e_b \otimes e_a) = e_a \otimes e_b + h\, e_b \otimes e_a \qquad (a < b),
$$
and let $E$ be the projector on the singlet of the pair,
$$
  E(e_a \otimes e_b \otimes e_c^*) = \delta_{bc}\, \frac{q^{N-1-2b}}{[N]} \sum_d e_a \otimes e_d \otimes e_d^* .
$$

1. **An inactive pair counts as $1$.** One has $x^2 = hx + 1$ and $E^2 = E$, and for each state of the passing strand the trace of $E$ over the pair is $1$.
2. **The crossing seen by the singlet.** $E x E = \dfrac{q^N}{[N]}\, E$.
3. **One loop activates.** $(1 - E)\, x^2 E = h\,(1 - E)\, x E$. At $q^2 = 1$ this is $0$.
4. **Strength.** One loop that activates the pair, followed by one that returns it to the singlet, is
$$
  E\, x^2 (1 - E)\, x^2 E = h^2\, \frac{[N-1]\,[N+1]}{[N]^2}\; E .
$$

For colour $N = 3$ the factor is $h^2\,[2][4]/[3]^2$, and for isospin $N = 2$ it is $h^2\,[3]/[2]^2$.
