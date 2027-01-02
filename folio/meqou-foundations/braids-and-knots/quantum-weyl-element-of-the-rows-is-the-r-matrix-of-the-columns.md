Take polynomials in the entries of a matrix with two rows and $n$ columns. One quantum group acts on the two rows, another one on the $n$ columns. To exchange the two rows we can use the Weyl element of the first group. We can also use the braiding of the second group, because the polynomials are a tensor product with one factor for each row. Here we show that the two operators are the same, up to a sign and a power of $q$ that depend only on the degree of one row. So in this case, up to this factor and the exchange of the rows, the R-matrix of a large group is the Weyl element of a small one.

*The space.* Let $R$ be a commutative ring and $q \in R^\times$, such that $q - q^{-1}$ and all $[m] = q^{m-1} + q^{m-3} + \dots + q^{1-m}$ with $m \ge 1$ are units. Let $P = R[x_1, \dots, x_n]$, $n \ge 1$. The space $P \otimes P$ has the basis $x^a \otimes x^b$ with $a, b \in \mathbb{N}^n$. The first factor belongs to the first row and the second one to the second row, so $a_l$ and $b_l$ are the exponents in the column $l$. Let $\epsilon_l$ be the unit vectors.

*The action on the rows.* The quantum group of $\mathfrak{sl}_2$ acts by
$$
\begin{aligned}
  E\,(x^a \otimes x^b) &= \sum_{i=1}^{n} q^{\,\sum_{l > i} (a_l - b_l)}\,[b_i]\; x^{a + \epsilon_i} \otimes x^{b - \epsilon_i} , \\
  F\,(x^a \otimes x^b) &= \sum_{j=1}^{n} q^{-\sum_{l < j} (a_l - b_l)}\,[a_j]\; x^{a - \epsilon_j} \otimes x^{b + \epsilon_j} ,
\end{aligned}
$$
and $x^a \otimes x^b$ has the weight $|a| - |b|$, with $|a| = \sum_l a_l$. Terms with $[b_i] = 0$ or $[a_j] = 0$ are zero. For each $d \in \mathbb{N}^n$ the $x^a \otimes x^b$ with $a + b = d$ span a weight module with finitely many weights, and $P \otimes P$ is the direct sum of these. Let $T$ be the operator on $P \otimes P$ that is [the quantum Weyl element](#prop:coproduct-of-the-quantum-weyl-element) on each of them.

*The action on the columns.* For $i < j$ the root vectors of the quantum group of $\mathfrak{gl}_n$ act on $P$ by
$$
  E_{i j}\,x^a = q^{\,\sum_{i < l < j} a_l}\,[a_j]\; x^{a + \epsilon_i - \epsilon_j} , \qquad
  E_{j i}\,x^a = q^{-\sum_{i < l < j} a_l}\,[a_i]\; x^{a - \epsilon_i + \epsilon_j} .
$$
Let $D_l\,x^a = a_l\,x^a$. The R-matrix of this group, for the coproduct $E \mapsto E \otimes K + 1 \otimes E$, $F \mapsto F \otimes 1 + K^{-1} \otimes F$ and in its product form over the positive roots \cite[(6.11)]{toledano-laredo2000}, acts on $P \otimes P$ by
$$
  \mathcal{R} = q^{\,\sum_l D_l \otimes D_l} \cdot \prod_{j=2}^{n}\, \prod_{i=1}^{j-1}\, \sum_{k \ge 0} c_k\,(E_{i j} \otimes E_{j i})^k , \qquad c_k = q^{\,k(k-1)/2}\,\frac{(q - q^{-1})^k}{[1] \cdots [k]} ,
$$
where the first factor is the multiplication of $x^a \otimes x^b$ by $q^{\,\sum_l a_l b_l}$, and the others are in the order of increasing $j$ and, for equal $j$, of increasing $i$, from left to right. On each vector the sums are finite. Let $\tau (f \otimes g) = g \otimes f$.

*For all $a, b \in \mathbb{N}^n$*
$$
  T\,(x^a \otimes x^b) = (-q)^{|a|}\; \tau\,\mathcal{R}\,(x^a \otimes x^b) .
$$

*Examples.* For $n = 1$ this is $T (x^a \otimes x^b) = (-q)^a q^{a b}\,x^b \otimes x^a$. For $|a| = |b| = 1$ the space is $R^n \otimes R^n$, with $e_l = x_l$, and $-q^{-1}\,T$ is the braiding
$$
  e_l \otimes e_l \mapsto q\; e_l \otimes e_l , \qquad e_i \otimes e_j \mapsto e_j \otimes e_i , \qquad e_j \otimes e_i \mapsto e_i \otimes e_j + (q - q^{-1})\; e_j \otimes e_i \qquad (i < j) .
$$
This is Jimbo's braiding \cite{jimbo1986}.

**Earlier work.** This is Theorem 6.5 of Toledano Laredo \cite{toledano-laredo2000}, for two rows. He works over formal power series. He states it for any number of rows and for the Weyl elements of neighbouring rows, and he deduces this from the case of two rows. His R-matrix is the one of $\mathfrak{sl}_n$. It differs from the one here by the factor $q^{-|a| |b| / n}$, so his formula has another diagonal factor. He remarks that Baumann had noted the case where all rows have degree $1$. He uses the theorem to find [the monodromy of the Casimir connection](#meqou-geometry-and-mass:prop:colour-tube-monodromy-quantum-weyl). He compares the two operators on the highest weight vectors of the quantum group that acts on the columns. Here we split the matrix into its columns and use the coproduct formula, which we proved with the highest weight vectors of $\mathfrak{sl}_2$.
