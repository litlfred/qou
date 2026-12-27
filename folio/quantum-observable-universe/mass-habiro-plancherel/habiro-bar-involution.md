Let $R$ be a commutative ring, and let $\widehat{R[q]}$, the unit $q^{-1}$ and the cyclotomic series $\sum_n a_n (q;q)_n$ be as in Proposition \ref{prop:habiro-cyclotomic-series}.

1. *(The involution.)* There is a ring endomorphism $x \mapsto \bar x$ of $\widehat{R[q]}$ which at each level $N$ substitutes for $q$ the level-$N$ inverse of $q$. It satisfies $\bar q = q^{-1}$, $\overline{q^{-1}} = q$, and $\bar{\bar x} = x$ for every $x$. In particular it is a ring automorphism of order at most $2$.
2. *(Action on cyclotomic series.)* In any commutative ring, if $ab = 1$ then $(b;b)_n = (-1)^n\, b^{n(n+1)/2}\, (a;a)_n$. Accordingly, for every sequence $a_n \in \widehat{R[q]}$,
$$
  \overline{\sum_{n \ge 0} a_n (q;q)_n} \;=\; \sum_{n \ge 0} \bar a_n\, (-1)^n q^{-n(n+1)/2}\, (q;q)_n \;=\; \sum_{n \ge 0} \bar a_n\, (q^{-1};q^{-1})_n .
$$
Here the last sum is the middle one, with each term rewritten by the identity; it is again a cyclotomic series, with coefficients $\bar a_n (-1)^n q^{-n(n+1)/2}$. The same reading applies to the last sum in part 3.
3. *(Examples.)* For the elements $F = \sum_n (q;q)_n$ and $E = \sum_n (q^{-1};q^{-1})_n (q;q)_n$ of Proposition \ref{prop:habiro-cyclotomic-series},
$$
  \bar E = E, \qquad \bar F = \sum_{n \ge 0} (-1)^n q^{-n(n+1)/2} (q;q)_n = \sum_{n \ge 0} (q^{-1};q^{-1})_n .
$$

The bar involution is the substitution $q \mapsto q^{-1}$, which on the coloured Jones polynomial of a knot gives that of its mirror image \cite[eq. (1.3)]{lovejoy-osburn}. Part 3 is its algebraic shadow for the two series: $E$, the expansion attached to the amphichiral figure-eight knot, is fixed, and $F$ is sent to its mirror series.
