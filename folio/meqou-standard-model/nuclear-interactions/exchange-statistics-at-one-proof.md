The idea is that a one-dimensional representation has no room for the order of the crossings. The braid relation then makes all $\sigma_i$ act by the same number, and the quadratic relation leaves two values for it.

**Item 1.** By the quadratic relation, $\sigma_i^2 = 1$ if and only if $(q - q^{-1})\,\sigma_i = 0$. The element $\sigma_i = T_{s_i}$ belongs to [the standard basis](#meqou-foundations:prop:hecke-standard-basis), so this holds only if $q - q^{-1} = 0$. Then $(q-1)(q+1) = q\,(q - q^{-1}) = 0$, and $q = \pm 1$ because $R$ is a domain.

**Item 2.** Let $\chi \colon H_n(q) \to R$ be an algebra map and $x_i = \chi(\sigma_i)$. The quadratic relation can be written $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, so $x_i = q$ or $x_i = -q^{-1}$, and in both cases $x_i \neq 0$. The braid relation gives

$$
  x_i\,x_{i+1}\,x_i = x_{i+1}\,x_i\,x_{i+1} .
$$

The numbers $x_i$ commute, so we can cancel $x_i x_{i+1}$ and get $x_i = x_{i+1}$. Hence all $x_i$ are equal, and $\chi$ is one of the two maps in the statement. Conversely, each of the values $q$ and $-q^{-1}$ satisfies the quadratic relation, and the braid relations hold for equal numbers. So both maps exist.

**Item 3.** At $q = 1$ the first map sends every $s_i$ to $1$ and the second sends every $s_i$ to $-1$. The trivial character and the sign character take the same values on the $s_i$, because $s_i$ is a transposition. The $s_i$ generate $S_n$, so the maps agree.

**Item 4.** Send $\sigma_i \in H_m(q)$ to $\sigma_i$ and $\sigma_j \in H_n(q)$ to $\sigma_{m+j}$ in $H_{m+n}(q)$. The defining relations of $H_m(q)$ and $H_n(q)$ are among those of $H_{m+n}(q)$, so these are algebra maps. For $i \le m-1$ and $j \ge 1$ the indices $i$ and $m + j$ differ by at least $2$, so $\sigma_i$ and $\sigma_{m+j}$ commute. Hence the images of the two maps commute, and together they give an algebra map from the tensor product.

At $q = 1$ the image of $\sigma_i$ is $s_i$, which exchanges $i$ and $i+1$ among the first $m$ letters. The image of $\sigma_j$ is $s_{m+j}$, which exchanges the $j$-th and the $(j+1)$-st of the last $n$ letters. These are the images of $s_i \in S_m$ and $s_j \in S_n$ under $S_m \times S_n \subset S_{m+n}$. Two algebra maps that agree on generators are equal. $\square$
