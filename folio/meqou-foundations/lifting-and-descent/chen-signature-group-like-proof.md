*Part 1.* Fix a shuffle $w$ of $u$ and $v$ and a cut point $k$. The first $k$ letters of $w$ are a shuffle of a prefix $u_{<i}$ and a prefix $v_{<j}$ with $i + j = k$, and the remaining letters are a shuffle of $u_{\ge i}$ and $v_{\ge j}$. Conversely, a shuffle of the two prefixes followed by a shuffle of the two suffixes is a shuffle of $u$ and $v$, cut at $i + j$. These two assignments are inverse bijections between the pairs $(w, k)$ and the quadruples (i, j, a shuffle of the prefixes, a shuffle of the suffixes). Summing $F(w_{<k})G(w_{\ge k})$ over both sides gives the identity.

*Part 2.* Since $R$ is commutative, $P_x(w)$ depends only on the letters of $w$ with multiplicity. Every shuffle of $u$ and $v$ has the letters of $u$ and $v$, so each of the $\binom{|u|+|v|}{|u|}$ shuffles contributes $P_x(u)P_x(v)$.

*Part 3.* $(S \star T)(\varnothing) = S(\varnothing)T(\varnothing) = 1$. By part 1 and group-likeness,
$$
  \langle S \star T, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_{i,j} S(u_{<i})S(v_{<j})\,T(u_{\ge i})T(v_{\ge j}) = (S \star T)(u)\,(S \star T)(v),
$$
where the last step regroups the commuting factors.

*Part 4.* In a $\mathbb{Q}$-algebra every $n!$ is a unit. $S_x(\varnothing) = 1$. Every shuffle of $u$ and $v$ has length $m + n$, where $m = |u|$ and $n = |v|$. So by part 2,
$$
  \langle S_x, u \mathbin{\sqcup\!\sqcup} v \rangle = \frac{1}{(m+n)!}\binom{m+n}{m}P_x(u)P_x(v) = \frac{P_x(u)}{m!}\cdot\frac{P_x(v)}{n!} = S_x(u)\,S_x(v).
$$
