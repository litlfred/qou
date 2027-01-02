The idea is to average over the group, as in the proof that representations of a finite group over a field of characteristic $0$ do not deform. The average still works because the terms cancel in pairs.

*Well defined.* Two reduced words of $w$ are connected by braid relations. This is Matsumoto's theorem. So $a_w$ and $b_w$ depend only on $w$.

*Part 1.* Let $s \in S$. The group $W$ is the union of pairs $\{w, sw\}$ with $\ell(sw) = \ell(w) + 1$. For such a pair $a_{sw} = a_s a_w$ and $b_{(sw)^{-1}} = b_{w^{-1}}\,b_s$. Put $X = a_w\,b_{w^{-1}}$. The two terms of the pair in $F$ are $X$ and $a_s X b_s$, and
$$
\begin{aligned}
  a_s\,(X + a_s X b_s) &= a_s X + z_s\,a_s X b_s + X b_s , \\
  (X + a_s X b_s)\,b_s &= X b_s + z_s\,a_s X b_s + a_s X .
\end{aligned}
$$
These are equal. The sum over all pairs gives $a_s F = F\,b_s$.

*Part 2.* Modulo $I$ we have $a_s b_s \equiv a_s^2 \equiv 1$. Let $w = s_1 \cdots s_k$ be reduced. Then
$$
  a_w\,b_{w^{-1}} = a_{s_1} \cdots a_{s_k}\, b_{s_k} \cdots b_{s_1} \equiv 1 \pmod I ,
$$
by cancelling from the middle. So $F \equiv |W|$ and $U = F/|W| \equiv 1$ modulo $I$. By the assumption on $I$ the element $U = 1 + (U - 1)$ is a unit. Part 1 gives $a_s U = U\,b_s$.

*The case of power series.* Let $A$ be the matrices over $K = k[[h]]$ and $I = hA$. Then $1 + x$ is a unit for $x \in I$. If the two actions agree at $h = 0$, then $a_s \equiv b_s$, and $a_s^2 = z_s a_s + 1 \equiv 1$.
