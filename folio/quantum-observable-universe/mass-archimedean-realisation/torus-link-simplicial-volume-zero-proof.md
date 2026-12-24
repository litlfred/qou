The strands of $\delta^k$ all play the same part. So the volume cycle can be written as a sum over pairs of strands of one expression, and this expression telescopes in both indices. Write $c \equiv c'$ if $c - c' \in R_3 + \partial C_4$, as in [the theorem on closed braids](#thm:closed-braid-simplicial-volume).

**One sequence of colours.** In $\delta$ the first strand crosses all the others and becomes the last one. The others move one place to the left and keep their colours. Let $y_j$ be the colour of the first strand after $j$ copies of $\delta$. Then the colours of the strands after $j$ copies are $y_j, y_{j+1}, \dots, y_{j+n-1}$. Their product $\zeta$ does not depend on $j$, because a crossing keeps the product of its two colours, and $y_{j+n} = \zeta^{-1} \cdot y_j$. Since the braid is closed, $y_{j+k} = y_j$.

**A crossing is a second difference.** Put $W_j = y_0 y_1 \cdots y_{j-1}$. In the copy of $\delta$ that follows the first $j$ copies, the first strand crosses the strand with colour $y_m$ for $m = j+1, \dots, j+n-1$. At this crossing the product of the colours to the left is $g = W_{j+1}^{-1} W_m$, and the two colours are $g^{-1} \cdot y_j$ and $y_m$. Move the first two of the four simplices of the crossing by $W_m$ and the other two by $W_{m+1}$, which does not change their classes. With base points $p, r \in S$ and
$$
P_m = W_m \cdot p, \qquad s_j = W_j \cdot r, \qquad t_j = W_j \cdot y_j ,
$$
the chain of the crossing becomes
$$
X(j, m) = (P_m, s_{j+1}, t_j, t_m) - (P_m, s_j, t_j, t_m) - (P_{m+1}, s_{j+1}, t_j, t_m) + (P_{m+1}, s_j, t_j, t_m) .
$$
So $z \equiv \sum_{j=0}^{k-1} \sum_{i=1}^{n-1} X(j, j+i)$.

**The double sum over a period is zero.** Suppose that $P_N = P_0$ and $s_N = s_0$. Then $\sum_{j, m = 0}^{N-1} X(j, m) \equiv 0$. To see this, take the boundary of $(P_m, s_j, s_{j+1}, t_j, t_m)$ and of the same simplex with $P_{m+1}$. Their difference gives
$$
X(j, m) \equiv (P_{m+1}, s_j, s_{j+1}, t_m) - (P_m, s_j, s_{j+1}, t_m) + (P_m, s_j, s_{j+1}, t_j) - (P_{m+1}, s_j, s_{j+1}, t_j) .
$$
The last two terms cancel in the sum over $m$. By the boundary of $(P_m, P_{m+1}, s_j, s_{j+1}, t_m)$, the first two are equivalent to
$$
(P_m, P_{m+1}, s_j, t_m) - (P_m, P_{m+1}, s_{j+1}, t_m) - (P_m, P_{m+1}, s_j, s_{j+1}) ,
$$
where the first two terms cancel in the sum over $j$. What is left is the sum of the simplices $(P_m, P_{m+1}, s_j, s_{j+1})$. It is a boundary too: by the boundary of $(P_0, P_m, P_{m+1}, s_j, s_{j+1})$ each simplex is a difference in $m$ plus a difference in $j$, and both cancel over the period.

**Counting.** Take $p = r = y_0$ and $N = nk$. Since $W_{j+n} = W_j \zeta$, we have $W_N = \zeta^k$. Also $\zeta^{-k} \cdot y_0 = y_{nk} = y_0$, so $P_N = P_0$ and $s_N = s_0$, and the double sum is zero. It is also a multiple of $z$, for two reasons.

- *A full period in $m$.* Fix $j$ and let $m = j + bn + i$ with $0 \le b < k$ and $0 \le i < n$. We have $t_{j+n} = t_j$. So the terms with $i = 0$ have a repeated vertex and count as zero. For $i > 0$, the term $X(j, j + bn + i)$ is $X(j, j + i)$ with the base point $\zeta^b \cdot p$ in place of $p$. The class of $z$ does not depend on the base points, by the proof of the theorem on closed braids. So the sum over $0 \le j < k$ and all $m$ in a period is $k\, z$.
- *A full period in $j$.* We have $W_{j+k} = W_k W_j$, so $X(j+k, m+k)$ is $X(j, m)$ moved by $W_k$. The sum over all $j$ in a period is therefore $n$ times the sum over $0 \le j < k$.

Together, $nk\, z \equiv 0$. Over the real numbers this gives $z \equiv 0$, so the norm is $0$.

**Other powers.** For $k = 0$ the closure is an unlink, whose norm is $0$. The chain of the inverse word is minus the chain of the word for the same colouring, so the result for $k$ gives the one for $-k$. ∎
