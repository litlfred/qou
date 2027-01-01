> *General Volume 0 foundation:* The principal one-variable Alexander ideal over any commutative ring and the explicit $T(2, m)$ and $T(3, m)$ formulas are proved in Volume 0 ([one-variable Alexander ideal and torus links](#meqou-foundations:prop:one-variable-alexander-torus)).

Give all strands of a braid word the same colour. For a knot there is no other choice, and for a link this gives the polynomial of the infinite cyclic covering that sends every meridian to the same generator. [The theorem on closed coloured braids](#thm:closed-braid-alexander) needs two colours $c_a, c_b$ without a common factor for its first elementary ideal, so it does not cover this case. Here the ideal is simpler: it is principal.

Let $R$ be a commutative ring and $q$ a unit of $R$. Let $w$ be a word in $\sigma_0^{\pm1}, \dots, \sigma_{n-1}^{\pm1}$ on $n + 1$ strands. As in that theorem, let $E_1(w)$ be the first elementary ideal of the Alexander matrix of the closure, now with every colour equal to $q$. Let $B(w)$ be the Burau matrix at $q$, and $M(w)$ the minor of $I - B(w)$ without the first row and column.

1. *$E_1(w) = M(w)\,R$. So $\Delta \in R$ is an Alexander polynomial of the closure exactly when $\Delta$ and $M(w)$ divide each other.*
2. *Let $m \ge 0$. The torus link $T(2, m)$, the closure of $\sigma_0^m$, and its mirror image, the closure of $\sigma_0^{-m}$, both have $E_1 = \Delta_m(q)\,R$, where*
$$
  \Delta_m(q) = \sum_{j=0}^{m-1}(-q)^j = 1 - q + q^2 - \cdots + (-q)^{m-1} .
$$
3. *Let $m \ge 0$. The torus link $T(3, m)$ is the closure of $(\sigma_0\sigma_1)^m$. The minor $M = M\bigl((\sigma_0\sigma_1)^m\bigr)$ satisfies*
$$
  (1 + q + q^2)\,M = \begin{cases} 1 + q^m + q^{2m}, & 3 \nmid m, \\ (1 - q^m)^2, & 3 \mid m. \end{cases}
$$
4. *$T(3, 4)$ has the Alexander polynomial $1 - q + q^3 - q^5 + q^6$, and $T(3, 5)$ has the Alexander polynomial $1 - q + q^3 - q^4 + q^5 - q^7 + q^8$.*

No condition on $R$ or $q$ is needed. Over $R = \mathbb{Z}[t^{\pm1}]$ with $q = t$ this is the usual Alexander polynomial, determined up to $\pm t^k$. There $1 + t + t^2$ is no zero divisor, so item 3 determines $M$. The polynomial for $T(3, 5)$ is the cyclotomic polynomial $\Phi_{15}$. The formulas are classical \cite{lickorish1997}; the statement over every commutative ring, with no sign or unit left open in the minors, is what the proof adds.

For even $m = 2k$ the sum in item 2 is $\Delta_{2k}(q) = (1 - q)(1 + q^2 + \cdots + q^{2k-2})$. The factor $1 - q$ appears because $T(2, 2k)$ has two components.
