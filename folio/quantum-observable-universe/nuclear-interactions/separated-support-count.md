*Let $R$ be a commutative ring and let $H$ be a ring that contains a central copy of $R$ and elements $T_w$, $w \in S_n$, linearly independent over $R$, with $T_1 = 1$ and*

$$
  T_x T_y = T_{xy} \qquad \text{whenever } \ell(xy) = \ell(x) + \ell(y),
$$

*where $\ell$ is the number of inversions. The Hecke algebra $H_n(q)$ with its standard basis is such a ring [@iwahori1964; @matsumoto1964]. Cut the strands between two adjacent positions $a < b$, and let $s = s_g$ be the crossing that joins them. Call $u \in S_n$ a* left word *if it fixes every position $\ge b$, and $v$ a* right word *if it fixes every position $\le a$. Let*

$$
  f = \sum_u f_u T_u, \qquad g = g_1 + g_s T_s, \qquad h = \sum_v h_v T_v,
$$

*with $f$ supported on left words and $h$ on right words. Then:*

1. *for every left word $u$, every $x \in \{1, s\}$ and every right word $v$, the lengths add and $T_u T_x T_v = T_{uxv}$;*
2. *the word map $(u, x, v) \mapsto uxv$ is injective on these triples;*
3. *so $f g h = \sum_{(u,x,v)} f_u\, g_x\, h_v\, T_{uxv}$, and every basis word of $fgh$ is $T_{uxv}$ for a single triple. The number of basis words of $fgh$ is at most $|f| \cdot |g| \cdot |h|$, and is exactly $|f|\cdot|g|\cdot|h|$ when $R$ has no zero divisors.*

*Here $|f|$ is the number of basis words of $f$. At $q = 1$ the group ring $R[S_n]$ with $T_w = w$ satisfies the hypotheses.*

In the inductive assembly of the nuclear core $\mathcal{B}_K \in H_{3A}(q)$, one step multiplies $\mathcal{N}_{\le k}$, which lives on the first $3k$ strands, by a typed crossing $C$ on the joining generator and by the next nucleon normal form $\mathfrak{N}_{k+1}$ on the next three strands. Over a ring with no zero divisors, item 3 makes the count exact,

$$
  |\mathcal{N}_{\le k+1}| = |\mathcal{N}_{\le k}| \cdot |C| \cdot |\mathfrak{N}_{k+1}|,
  \qquad
  |\mathcal{N}_{\le k}| = \prod_{j=1}^{k} |\mathfrak{N}_j| \prod_{j=1}^{k-1} |C_j|,
$$

and over any commutative ring both equalities hold with $\le$ in place of $=$. Item 3 is also the no-splitting hypothesis of [inductive Gröbner–Shirshov reduction](#prop:inductive-gb-reduction), derived here from the Hecke basis rule.
