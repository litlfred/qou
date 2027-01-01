*(a)* Clearly $P_K(1) = (K_{11} + K_{22})\cdot 1$. From the definition of $\check R$,
$$
  P_K(\check R) = \begin{pmatrix} q K_{11} & K_{12} \\ K_{21} & h K_{11} + q K_{22} \end{pmatrix}.
$$
If this is a scalar matrix, then $K_{12} = K_{21} = 0$ and $qK_{11} = hK_{11} + qK_{22}$, that is $q^{-1}K_{11} = qK_{22}$, so $K_{11} = q^2K_{22}$. The entry in the first row then reads $qK_{11} = z\,(1 + q^{-2})K_{11}$. Multiplying by $q^2$ gives the second equation. Conversely, for $K = \mathrm{diag}(a, q^{-2}a)$ both diagonal entries of $P_K(\check R)$ are $qa$, and $z\,(1 + q^{-2})a = qa$ for $z = q^3/(q^2+1)$.

*(b)* Over the first strand the diagonal entries are $qK_{11} + hK_{22}$ and $qK_{22}$, and the other two are $K_{12}$ and $K_{21}$. The same argument gives $K_{22} = q^2K_{11}$. With (a), $K_{11} = q^2K_{22} = q^4K_{11}$.

*(c)* $k_1^{a+1}k_2^{b} = q^2\,k_1^{a}k_2^{b+1}$. $\square$
