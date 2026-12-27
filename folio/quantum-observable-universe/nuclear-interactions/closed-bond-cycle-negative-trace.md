*(a) Let $R$, $q$, $\sigma_i$ and $\mathrm{tr}$ be as in [the statement on bonded trees](#prop:bonded-tree-trace), with $(q^2+1)\,z = q^3$, and put $E_i = q - \sigma_i$. Then*
$$
\begin{aligned}
  (q^2+1)^2\,\mathrm{tr}(E_0E_1) &= q^2, & (q^2+1)\,\mathrm{tr}(E_0E_1E_0) &= q, \\
  (q^2+1)^2\,\mathrm{tr}(\sigma_0\sigma_1E_0) &= -q^3, & (q^2+1)^2\,\mathrm{tr}(E_0E_1\sigma_0) &= -q .
\end{aligned}
$$
*If $R$ is an ordered ring and $q > 0$, then $\mathrm{tr}(\sigma_0\sigma_1E_0) < 0$ and $\mathrm{tr}(E_0E_1\sigma_0) < 0$, and $q\,\mathrm{tr}(E_0E_1E_0) = (q^2+1)\,\mathrm{tr}(E_0E_1)$.*

*(b) Let $e_0, e_1$ be elements of an $R$-algebra with $e_1^2 = (q + q^{-1})\,e_1$ and $e_0e_1e_0 = e_0$. Put $\sigma = q - e_1$ and $\sigma^{-1} = q^{-1} - e_1$. Let $\tau$ be an $R$-linear functional with $\tau(e_0) = (q + q^{-1})\,\tau(e_0e_1)$. Then*
$$
  \tau\bigl(e_0e_1 \cdot \sigma e_0 \sigma^{-1}\bigr) = -q^{-3}\,\tau(e_0e_1), \qquad
  \tau\bigl(e_0e_1 \cdot \sigma^{-1} e_0 \sigma\bigr) = -q^{3}\,\tau(e_0e_1).
$$

The words $E_0E_1$ and $e_0e_1$ are trees of two bonds on three strands. In (a) the third letter joins the first two strands a second time. If all three letters are cup–caps, this second bond multiplies the trace by $[2]_q$, while a bond that extends a tree multiplies it by $1/[2]_q$. In the two mixed words of (a) one kind of letter forms the tree and the other kind closes it, and the trace is negative. Other mixed words can have a positive trace, for example $(q^2+1)\,\mathrm{tr}(E_0\sigma_1E_0) = q^3$. In (b) the third bond is a cup–cap between the first and the last strand, so the three bonds form a triangle. The relations in (b) are those of the Temperley–Lieb algebra with its Markov trace. For $q > 0$ the factor is negative, and for $q \ne 1$ it depends on whether the bond passes over or under the middle strand.

So the trace of a network with cycles is not always a nonnegative weight, and its value needs the routing of the bonds.
