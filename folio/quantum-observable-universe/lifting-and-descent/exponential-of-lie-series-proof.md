*Part 1.* Since $S(\varnothing) = 0$, the power $S^k$ vanishes on words with fewer than $k$ letters. So does $D_k$, because $R$ has no additive torsion, and the sum is finite at every word.

Fix words $u$ and $v$. The values of $S^k$ at $u$, at $v$ and at their shuffles depend only on $S$ at the finitely many subwords of consecutive letters. So a Lie polynomial $p$ can take the place of $S$. It is primitive for the coproduct $\Delta$ that is [dual to shuffles](#prop:lie-series-and-shuffles). The elements $p \otimes 1$ and $1 \otimes p$ commute, and the binomial theorem gives
$$
  \Delta(p^k) = \sum_{i=0}^{k} \binom{k}{i}\, p^i \otimes p^{k-i},
  \qquad\text{so}\qquad
  \langle S^k, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_{i=0}^{k} \binom{k}{i}\, S^i(u)\, S^{k-i}(v).
$$
Write $S^j = j!\,D_j$ and use $\binom{k}{i}\, i!\,(k-i)! = k!$. Without additive torsion the factor $k!$ cancels, and $\langle D_k, u \mathbin{\sqcup\!\sqcup} v \rangle = \sum_i D_i(u)\,D_{k-i}(v)$. The sum over all $k$ is $\langle \exp S, u \mathbin{\sqcup\!\sqcup} v \rangle = (\exp S)(u)\,(\exp S)(v)$. At the empty word $\exp S$ is $1$.

*Part 2.* Suppose that all coefficients of $\exp S$ are integers. By part 1 and the [proposition on integer coefficients](#prop:integral-shuffle-character-trivial), $\exp S$ vanishes on every nonempty word. Then $S = 0$, by induction on the length of a word $w$: for $k \ge 2$, each term of $S^k(w)$ contains the value of $S$ at the empty word or at a shorter nonempty word, which is $0$. So $D_k(w) = 0$ for $k \ge 2$, and $S(w) = (\exp S)(w) = 0$.
