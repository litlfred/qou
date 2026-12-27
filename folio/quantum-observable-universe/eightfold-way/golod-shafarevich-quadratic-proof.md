The proof counts dimensions of products of subspaces. It works for any subspace $V \subseteq D_1$ and $Q \subseteq V^2$, with $V^k$ in place of $D_k$ and pieces $I_k$ in place of $I \cap D_k$; $V = D_1$ gives the statement.

*Products.* If $P \subseteq D_p$ and $P' \subseteq D_{p'}$, then $\dim (P P') = \dim P \cdot \dim P'$: a word of length $p + p'$ splits in exactly one way into words of lengths $p$ and $p'$, so products of basis vectors stay independent. In particular $\dim V^{k} = (\dim V)^{k}$.

*The pieces of the ideal.* Put $I_0 = I_1 = 0$ and $I_{k+2} = I_{k+1} V + V^k Q$. By induction $I_k \subseteq V^k$ and $I_k V \subseteq I_{k+1}$, so, as $Q \subseteq V V$,
$$
  I_k Q \subseteq I_{k+1} V \cap V^k Q .
$$

*Counting.* With $n = \dim V$ and $r = \dim Q$, the dimension of a sum and this inclusion give
$$
  \dim I_{k+2} \le n \dim I_{k+1} + r \dim V^k - r \dim I_k .
$$
Subtracting from $\dim V^{k+2} = n \dim V^{k+1}$ gives $a_{k+2} \ge n\, a_{k+1} - r\, a_k$ for $a_j = \dim V^j - \dim I_j$.

*Back to the quotient.* For $V = D_1$, $I_k = I \cap D_k$. Indeed $I$ is spanned by the subspaces $D_i Q D_j$, each homogeneous of degree $i + 2 + j$ and contained in $I_{i+2+j}$, by induction on $j$ using $I_m D_1 \subseteq I_{m+1}$. The degree-$k$ part of an element of $I \cap D_k$ keeps only the summands with $i + 2 + j = k$, so it lies in $I_k$; conversely each $I_k$ lies in $I \cap D_k$.
