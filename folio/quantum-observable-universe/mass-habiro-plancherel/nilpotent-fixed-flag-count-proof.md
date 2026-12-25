A complete flag fixed by the nilpotent $N$ on $W$ starts with a hyperplane $U$ of $W$ that contains $NW$, and goes on with a flag of $U$ fixed by $N|_U$. So we have to know the type of $N|_U$ and count the hyperplanes of each kind.

Let $K_j=W\cap\ker N^j$, an increasing chain. If $K_j\subseteq U$, then $U$ loses one dimension in the image, $\dim N^jU=\dim N^jW-1$. If $K_j\not\subseteq U$, then $W=U+K_j$ and $N^jU=N^jW$. So if $j$ is the last index with $K_j\subseteq U$, the type of $N|_U$ is $\lambda$ with one cell removed from column $j$.

The map $N^j$ sends $NW+K_j$ onto $N^{j+1}W$ with kernel $K_j$. Hence $NW+K_j$ has codimension $\dim N^jW-\dim N^{j+1}W=\lambda'_j$ in $W$. The hyperplanes through a subspace of codimension $a$ number $(q^a-1)/(q-1)$, so those that remove a cell from column $j$ number

$$\frac{q^{\lambda'_j}-q^{\lambda'_{j+1}}}{q-1}=q^{\lambda'_j-1}+O(q^{\lambda'_j-2}),$$

and there are none unless $\lambda'_j>\lambda'_{j+1}$, that is, unless column $j$ ends in a removable corner. That corner lies in row $\lambda'_j$, and removing it lowers $n(\lambda)$ by $\lambda'_j-1$, exactly the exponent just found. By induction every corner $c$ contributes $f^{\lambda\setminus c}\,q^{n(\lambda)}$ to the leading order, and $\sum_cf^{\lambda\setminus c}=f^\lambda$ is the branching rule. $\square$
