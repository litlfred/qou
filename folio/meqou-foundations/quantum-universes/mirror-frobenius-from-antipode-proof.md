The idea is to conjugate the given relation by $S$, which exchanges the left and right sides of every product.

First, $S \otimes S$ reverses products in $A \otimes_R A$: on pure tensors, $(S \otimes S)\bigl((a \otimes b)(c \otimes d)\bigr) = S(ac) \otimes S(bd) = S(c)S(a) \otimes S(d)S(b) = (S(c) \otimes S(d))(S(a) \otimes S(b))$, and both sides are biadditive. The flip $\sigma$ is an algebra automorphism of $A \otimes_R A$. Also $S(1) = 1$: taking $a = 1$ and $b = S(1)$ in the product-reversal law gives $S(S(1)) = S(S(1))\,S(1)$, that is, $1 = S(1)$, since $S \circ S = \mathrm{id}$.

Now fix $a, b$ and put $y = S(b)\,S(a)$. Since $S$ reverses products and is an involution, $S(y) = S(S(a))\,S(S(b)) = ab$. Hence
$$
  \Delta(ab) = \Delta(S(y)) = \sigma\bigl((S \otimes S)(\Delta(y))\bigr).
$$
By the first hypothesis, $\Delta(y) = \Delta(S(b))\,(1 \otimes S(a))$. Applying $S \otimes S$, which reverses products, gives $(S(1) \otimes S(S(a)))\,(S \otimes S)(\Delta(S(b))) = (1 \otimes a)\,(S \otimes S)(\Delta(S(b)))$. Applying $\sigma$, which is multiplicative, gives
$$
  \Delta(ab) = (a \otimes 1)\,\sigma\bigl((S \otimes S)(\Delta(S(b)))\bigr) = (a \otimes 1)\,\Delta(S(S(b))) = (a \otimes 1)\,\Delta(b),
$$
where the middle step is the hypothesis $\Delta \circ S = \sigma \circ (S \otimes S) \circ \Delta$ applied to $S(b)$, and the last uses $S \circ S = \mathrm{id}$.
