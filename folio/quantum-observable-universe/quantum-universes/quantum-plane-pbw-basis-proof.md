The relation lets $u$ move to the right past $v$ at the cost of a factor $q$. So every word can be put in order, and the only question is whether the ordered words are independent. A representation on a free module answers it; this is Bergman's diamond lemma \cite{bergman1978} for the single rule $uv \mapsto q\,vu$, done by hand.

*Spanning.* Applying the relation $b$ times gives $u\, v^b = q^b\, v^b u$. Hence
$$
  u \cdot v^b u^a = q^b\, v^b u^{a+1}, \qquad v \cdot v^b u^a = v^{b+1} u^a .
$$
So the span of the ordered monomials is stable under left multiplication by the
generators, hence by every element. It contains $1$, so it is a left ideal containing $1$,
which is all of $\mathcal{O}_q$.

*Independence.* Let $M$ be the free $R$-module with basis $e(a, b)$, $a, b \ge 0$, and define operators by $U e(a, b) = q^b\, e(a+1, b)$ and $V e(a, b) = e(a, b+1)$. Then $UV e(a, b) = q^{b+1} e(a+1, b+1) = q\, VU e(a, b)$. So $u \mapsto U$, $v \mapsto V$ defines an action of $\mathcal{O}_q$ on $M$. In it $U^a e(0,0) = e(a, 0)$, because the second index stays $0$, and then $V^b e(a, 0) = e(a, b)$. So $v^b u^a$ sends $e(0,0)$ to $e(a,b)$. A relation $\sum c_{ab}\, v^b u^a = 0$, applied to $e(0,0)$, gives $\sum c_{ab}\, e(a,b) = 0$, so every $c_{ab}$ is $0$.

*Degrees.* The words of length $k$ are spanned by the ordered monomials with $a + b = k$, since the reordering above keeps the length. There are $k + 1$ of them, and they are independent, so the degree-$k$ part is free of rank $k + 1$.
