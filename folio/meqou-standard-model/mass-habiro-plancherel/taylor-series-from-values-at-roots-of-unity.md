The $N$-dimensional Jones polynomials $J_N$ of a knot are a sequence of polynomials, one for each $N$. An element of [the Habiro ring](#prop:habiro-cyclotomic-series) is one object, which has a value at every root of unity and a Taylor series at $q = 1$. Suppose that its value at the primitive $N$-th roots of unity is the value of $J_N$, for every $N$. Then its Taylor series is that of $J_N$ "at $N = 0$". This sounds strange, as there is no colour $N = 0$. But the Taylor coefficients of $J_N$ are polynomials in $N$, so we can put $N = 0$ there. The reason is a congruence: for a prime $p$, the numbers $N = p, p^2, p^3, \dots$ come near to $0$ in the sense of divisibility by $p$.

*Notation.* Let $\widehat{\mathbb{Z}[q]}$ be [the Habiro ring](#prop:habiro-cyclotomic-series) and $(q;q)_n = \prod_{k=1}^{n} (1 - q^k)$. An element $x$ has a class $x_N$ in $\mathbb{Z}[q] / ((q;q)_N)$ for every $N$. If $z$ is an element of a commutative ring with $z^N = 1$, $N \ge 1$, then $x(z)$ is the value of $x_N$ at $q = z$. This is well defined, because $(q;q)_N$ has the factor $1 - q^N$. It does not depend on $N$: if also $z^M = 1$ and $M \ge N$, then $x_M$ and $x_N$ agree modulo $(q;q)_N$. With $q = 1 + h$, the polynomial $(q;q)_N$ is divisible by $h^N$. So $x$ has a *Taylor series* $T(x) \in \mathbb{Z}[[h]]$: its coefficients up to $h^{N-1}$ are those of any polynomial in the class $x_N$. This is the map $\Omega$ of [the page on the Ohtsuki expansion](#prop:habiro-ohtsuki-expansion).

1. *Let $x \in \widehat{\mathbb{Z}[q]}$ and $e \in \mathbb{Z}$. For every $N \ge 1$ let $J_N \in \mathbb{Z}[q, q^{-1}]$, such that*

   - *$\zeta^e\, x(\zeta) = J_N(\zeta)$ for every primitive $N$-th root of unity $\zeta \in \mathbb{C}$;*
   - *for every $j \ge 0$ there is a polynomial $c_j \in \mathbb{Q}[t]$ such that the coefficient of $h^j$ in $J_N(1 + h)$ is $c_j(N)$, for every $N \ge 1$.*

   *Then the coefficient of $h^j$ in $(1 + h)^e\, T(x)$ is $c_j(0)$, for every $j$.*

2. *Let $F = \sum_{n \ge 0} (q;q)_n$ be the series of Kontsevich and Zagier, and let $J_N$ be [the $N$-dimensional Jones polynomial of the trefoil knot $T(2, 3)$](#meqou-geometry-and-mass:thm:torus-knot-n-dim-jones), with the value $1$ for the unknot. For every $N \ge 1$ and every element $z$ of a commutative ring with $z^N = 1$,*
$$
  z\, F(z) = J_N(z) .
$$

3. *The pair $x = F$, $e = 1$ with these $J_N$ satisfies the conditions of item 1. It follows that*
$$
  q \sum_{n \ge 0} (q;q)_n \;=\; \sum_{m \ge 0} q^{-m(m+2)}\, \bigl((q;q)_m\bigr)^2 \qquad \text{in } \widehat{\mathbb{Z}[q]} .
$$

*Example.* The trefoil has $J_1 = 1$, $J_2 = 1 - 3h^2 + 9h^3 - \dots$ and $J_3 = 1 - 8h^2 + 24h^3 - \dots$. The coefficients of $h^2$ and $h^3$ are $1 - N^2$ and $3N^2 - 3$. At $N = 0$ they are $1$ and $-3$, and indeed
$$
  T(F) = 1 - h + 2h^2 - 5h^3 + 15h^4 - \dots , \qquad (1 + h)\, T(F) = 1 + h^2 - 3h^3 + 10h^4 - \dots
$$

*All torus knots.* The second condition of item 1 holds for the $J_N$ of every torus knot $T(s, t)$ with $1 < s < t$ coprime. So an element of the Habiro ring with the values of these $J_N$, up to a power of $q$, has the Taylor series that one gets at $N = 0$. This is a step in the proof of [the resurgence theorem for torus knots](#meqou-geometry-and-mass:thm:torus-knot-costin-garoufalidis-resurgence), where the argument for item 1 is given for this case.

**Earlier work.** The series $F$ and its values at roots of unity are in Zagier's paper \cite{zagier2001strange}. The formula for $J_N$ in the proof of item 2 is known, from work of Habiro \cite{habiro2000}, Le and Masbaum \cite{masbaum2003}; see \cite[(1.6)]{hikami-lovejoy2014}. Our proof of it uses a finite form of Zagier's functional equation. Item 3 is known too. With $q^{-1}$ in place of $q$ it is the duality $F(q^{-1}) = \sum_m q^{m+1} \bigl((q;q)_m\bigr)^2$ of Bryson, Ono, Pitman and Rhoades \cite{bryson-ono-pitman-rhoades2012} at roots of unity, and Hikami and Lovejoy derive it from two formulas for the trefoil \cite[(1.4) to (1.7)]{hikami-lovejoy2014}. The right side is the element on [the page of the trefoil's expansion](#prop:habiro-trefoil-cyclotomic-expansion). Item 1 is easy to see for a sequence $J_N$ that has an expansion like the one in the proof of item 3, where one can put $N = 0$. We do not know a reference for the form given here. The Habiro ring is due to Habiro \cite{habiro2004cyclotomic}.
