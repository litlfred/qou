Let $K$ be an ordered field and $A$ a $K$-algebra. Let $\sigma \in A$ satisfy the Hecke relation $\sigma^2 = h\,\sigma + 1$ with $h = q - q^{-1}$ \cite{jones1987}, and assume $q \neq 0$ and $q + q^{-1} \neq 0$. Write $\sigma^{-1} = \sigma - h$, which is the inverse of $\sigma$ by the Hecke relation, let $W$ be the weak vertex of [the left-projector proposition](#prop:weak-vertex-left-projector), and let
$$
  C \;=\; \tfrac12\,(\sigma + \sigma^{-1}) \;=\; \sigma - \tfrac{h}{2}
$$
be the symmetric crossing.

1. If $|q| > 1$, then
$$
  W \;=\; \frac{2}{q^2 + 1}\; C .
$$
If $|q| \le 1$, then $W = \dfrac{2q^2}{q^2 + 1}\, C$.
2. Suppose $|q| \neq 1$. The element $\sigma^{-1}$ satisfies the Hecke relation at the parameter $q^{-1}$, so it has its own weak vertex, built from $(q^{-1}, \sigma^{-1})$ by the same definition. That weak vertex is equal to $W$: the weak vertex does not change when $(q, \sigma)$ is replaced by $(q^{-1}, \sigma^{-1})$.
3. For $a,b\in K$ put $\iota(a,b)=a\,(h-\sigma)+b$, the eigenline swap $\sigma\mapsto h-\sigma$ applied to the coefficient pair $(a,b)$ (a well-defined map on elements when $1,\sigma$ are independent), and assume $1 \neq 0$ in $A$. Then $\iota(a,b) = -(a\sigma + b)$ if and only if $a h + 2b = 0$, and in that case $a\sigma + b = a\, C$. If moreover $1$ and $\sigma$ are linearly independent over $K$, then $\iota(a,b) = a\sigma + b$ if and only if $a = 0$.

Part 3 uses neither the order nor the Hecke relation; it holds over any field in which $2 \neq 0$. As an immediate consequence of part 3, the odd shapes $a\sigma + b$ are exactly the multiples of $C$ and the even ones (for independent $1, \sigma$) are the multiples of $1$; by part 1, the weak vertex is odd.
