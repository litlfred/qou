Let $R$ be an integral domain of characteristic $0$, and let $S$ be the free module on the $32$ [sets of strands](#prop:even-strand-generation). Let $W$ be free of rank $10$ on the vectors $e_i$, which stand for adding strand $i$, and $e_i^*$, which stand for removing it, with $(e_i^*)^* = e_i$. For basis vectors $a, b$ let $a \wedge b$ act on $W$ by
$$
(a \wedge b)\,x = [x = b^*]\,a - [x = a^*]\,b ,
$$
where a bracket is $1$ if the equation holds and $0$ if not. These elements span the complexified Lie algebra of $\mathrm{SO}(10)$, with coefficients in $R$. It acts on $S$ by the spin representation, over the field of fractions of $R$ where $\tfrac12$ is needed. The element $e_i \wedge e_i^*$ measures the charge of strand $i$, which is $n_i - \tfrac12$ on a set, with $n_i = 1$ if strand $i$ is present and $0$ if not.

Let $B(x, y)$ be a symmetric bilinear map on $W$ that is equivariant for the Lie algebra. Its values are linear maps $S \to S$, or they are bilinear forms on $S$.

1. **No strand twice.** $B(x, x) = 0$ for each of the ten basis vectors.
2. **Only dual pairs.** $B(x, y) = 0$ for basis vectors with $y \neq x^*$.
3. **One value.** $B(x, x^*)$ is the same for all ten basis vectors.
4. **The traceless part.** Let $c_{xy} \in R$ with $\sum_x c_{x x^*} = 0$. Then $\sum_{x, y} c_{xy}\,B(x, y) = 0$.

The traceless symmetric tensors form the $54$-dimensional representation of $\mathrm{SO}(10)$. Over a field of characteristic $0$, an invariant coupling of the $54$ extends to all symmetric tensors, by zero on the trace. So item 4 says that the $54$ has no invariant coupling to a set of strands and a conjugate set, and none to two sets. This is the known fact that neither $16 \otimes \overline{16}$ nor $16 \otimes 16$ contains the $54$, on which Hall and Harigaya rely \cite{hall-harigaya2019}. The strands show the reason: the $54$ contains the instruction to add the same strand twice.

The trace itself does couple, through the identity map. The antisymmetric tensors couple as well: $a \wedge b$ acts on $S$ by changing two strands, or for $e_i \wedge e_i^*$ by measuring a charge, and this is the action of the gauge fields \cite{baez-huerta2010}.
