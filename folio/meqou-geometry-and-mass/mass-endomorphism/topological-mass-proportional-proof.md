If the pieces were not proportional, two of them could be made to cancel against each other by a suitable combination of cycles, and cancellation is what the equality forbids. The proof writes that combination down.

*From all pieces to two.* Suppose the equality holds for a cycle, and choose two indices $i \ne j$. Bound the total by grouping $f_i + f_j$ together and leaving the other pieces alone:
$$
  \sum_k |f_k| = \Bigl| \sum_k f_k \Bigr| \le |f_i + f_j| + \sum_{k \ne i, j} |f_k| .
$$
The other pieces cancel, which leaves $|f_i| + |f_j| \le |f_i + f_j|$. No two pieces can cancel, even partly.

*A combination that cancels.* Put $D = f_i(\varrho) f_j(\varrho') - f_j(\varrho) f_i(\varrho')$. The combination
$$
  \zeta = \bigl( f_i(\varrho') + f_j(\varrho') \bigr)\,\varrho - \bigl( f_i(\varrho) + f_j(\varrho) \bigr)\,\varrho'
$$
is chosen so that $f_i(\zeta) + f_j(\zeta) = 0$. Expanding gives $f_i(\zeta) = D$ and $f_j(\zeta) = -D$. By the first step, $|D| + |{-D}| \le |0| = 0$, so $D = 0$. This is item 1.

*Item 2.* With $f_j(\varrho) = 0$, item 1 reads $f_i(\varrho)\,f_j(\varrho') = 0$, and $f_i(\varrho)$ can be cancelled. $\blacksquare$
