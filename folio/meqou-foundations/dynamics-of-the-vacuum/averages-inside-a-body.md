*Let $\mathbf{C}$ be an $R$-linear braided monoidal category over a commutative ring $R$, with $R$-bilinear tensor product.*

1. *Inside. Let $P = P^2$ be a projection of an object $B$, let $f \colon B \to B$, and suppose $P f P = c\,P$ with $c \in R$. Then $\tau(Pf) = c\,\tau(P)$ for every trace $\tau$ on $\mathrm{End}(B)$, that is, every $R$-linear $\tau \colon \mathrm{End}(B) \to R$ with $\tau(f f') = \tau(f' f)$. So where $\tau(P)$ is a unit, $c$ is the trace average $\tau(Pf)/\tau(P)$, the same for all such traces. If the multiples of $P$ are the only maps of the form $P f P$, every $f$ has such a $c$.*
2. *Over and under. Let $u \colon \emptystrand \to B$ and $v \colon B \to \emptystrand$ with $v u = \mathrm{id}$, and put $P = u v$. Then $P$ is a projection, and $P f P = u\,(v f u)\,v$ for every $f$. For every object $X$, the crossing of $B$ over $X$ and the crossing of $B$ under $X$ agree after $P$.*
3. *All joinings. Let $Y$ be a [Hecke strand](#def:hecke-strand) with $\beta_{Y,Y} = r\,g$, where $r$ and $q$ are units, let $k \ge 1$, and let $[1]_q, \dots, [k]_q$ be units. For a permutation $w$ of $k$ strands let $g_w$ be the product of the crossings $g_i$ along a shortest word for $w$. Then*
$$
  \sum_{w \in \mathfrak S_k} (-q)^{-\ell(w)}\, g_w \;=\; q^{-k(k-1)/2}\,[k]_q!\; p_k ,
$$
*where $p_k$ is the [projection on the antisymmetric part](#prop:two-eigenvalue-strand). If $Y$ has degree $k$ and trivial determinant, then $p_k = \omega^*\omega$, and item 2 holds for it.*
4. *Only one shape. If $e \colon Y^{\otimes k} \to Y^{\otimes k}$ satisfies $g_i\, e = q\,e$ for one crossing $g_i$, then the sum in item 3 composed with $e$ is zero.*

**In words.** Adding up all ways to join the strands, each with its weight, is, up to a number, the projection on the part in which every crossing is the number $-q^{-1}$. For a strand of degree $k$ with trivial determinant this part is a copy of the empty strand, and then it no longer matters whether it passes over or under.

The sum in item 3 is the quantum antisymmetriser of Jimbo \cite{jimbo1986} and Woronowicz \cite{woronowicz1989}.
