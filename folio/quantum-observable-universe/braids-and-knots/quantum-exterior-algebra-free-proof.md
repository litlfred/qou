Write $A(n, m) = \Lambda_q(R^n \otimes R^m)$. The proof adds one column at a time: multiplication is an isomorphism of $R$-modules
$$
  A(n, m) \otimes_R A(n, 1) \;\xrightarrow{\ \sim\ }\; A(n, m+1), \qquad a \otimes y \mapsto a\, y ,
$$
where $a$ uses the first $m$ columns and $y$ the last one.

*The column step.* Moving a generator $z_{l,m+1}$ of the new column to the right past an element $a$ of the old columns gives $z_{l,m+1}\, a = \sum_b L_{lb}(a)\, z_{b,m+1}$. The relations show this for a single generator $a = z_{ij}$, where $L(z_{ij})$ is an explicit $n \times n$ matrix with entries in $A(n,m)$. The matrices $L(z_{ij})$ satisfy the defining relations again, so $a \mapsto L(a)$ is an algebra homomorphism into $n \times n$ matrices over $A(n, m)$. On $A(n, m) \otimes A(n, 1)$ let the old generators act by left multiplication on the first factor, and let $z_{l,m+1}$ act by $a \otimes y \mapsto \sum_b L_{lb}(a) \otimes z_{b1}\, y$. These operators satisfy the relations of $A(n, m+1)$. For two of the new operators it is enough to check this on the vectors $1 \otimes y$, since the relation then passes from $w$ to $z_{ij} w$. So $A(n, m+1)$ acts on $A(n,m) \otimes A(n,1)$. Applying an element to $1 \otimes 1$ inverts the multiplication map.

*One column.* The relations are symmetric under $z_{ij} \mapsto z_{ji}$, so $A(n, 1) \cong A(1, n)$. The column step for $A(1, \cdot)$ reduces $A(1, n)$ to $n$ copies of $A(1, 1) = R[z]/(z^2)$, which is free of rank $2$. So $A(n, 1)$ is free of rank $2^n$.

*Conclusion.* By induction on $m$, starting from $A(n, 0) = R$, the algebra $A(n, m) \cong A(n, m-1) \otimes A(n, 1)$ is free, and its rank is $2^{n(m-1)} \cdot 2^n = 2^{nm}$. At $q = 1$ the relations say that the $z_{ij}$ anticommute and square to zero. Then $z_{ij} \mapsto e_i \otimes e_j$ and the universal property of the exterior algebra give inverse algebra maps.
