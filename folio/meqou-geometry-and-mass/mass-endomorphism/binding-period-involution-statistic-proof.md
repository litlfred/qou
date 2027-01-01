The identity rests on one observation: each balanced quantum dimension is,
up to an explicit power of $q$, Stanley's fake degree evaluated at $q^2$.
The fake degree is the major-index generating function of standard Young
tableaux, and RSK matches tableaux with involutions while preserving
descents. Summing over shapes turns the dimension sum into the involution
statistic. The two combinatorial inputs are the q-hook-length formula and
the descent preservation of RSK on involutions, and both are proved here; the
remaining step rewrites the balanced convention into Stanley's.

Write $b(\lambda) = \sum_{i \geq 1} (i-1)\lambda_i$, so that
$\mathrm{content}(\lambda) = b(\lambda') - b(\lambda)$ with $\lambda'$ the
conjugate partition, and let
$[k]_q = 1 + q + \cdots + q^{k-1}$ denote the unbalanced quantum integer and
$\tilde f^{\lambda}(q) = q^{b(\lambda)} [n]_q! / \prod_{c \in \lambda} [h(c)]_q$
the fake degree of $\lambda \vdash n$ \cite{stanley1999}.

**Step 1 (balanced twist).** Each balanced integer is an unbalanced one in
$q^2$ shifted to be symmetric about zero:
$[k] = (q^k - q^{-k})/(q - q^{-1}) = q^{-(k-1)}[k]_{q^2}$. Applying this to
every factor of $\dim_q^{\mathrm{bal}}(\lambda)$, the numerator contributes
$q^{-\sum_k (k-1)} = q^{-n(n-1)/2}$ and the denominator
$q^{+\sum_c (h(c)-1)}$. By the hook-length identity
$\sum_{c \in \lambda} h(c) = b(\lambda) + b(\lambda') + n$ the latter is
$q^{b(\lambda) + b(\lambda')}$; splitting it as
$q^{2b(\lambda)} \cdot q^{b(\lambda') - b(\lambda)}$, the first factor is exactly
the prefactor of the fake degree at $q^2$ and the second is
$q^{\mathrm{content}(\lambda)}$:

$$
\dim_q^{\mathrm{bal}}(\lambda)
= q^{\sum_{c}(h(c)-1) \, - \, \sum_{k=1}^{n}(k-1)}
  \cdot \frac{\prod_{k=1}^{n}[k]_{q^2}}{\prod_{c \in \lambda}[h(c)]_{q^2}}
= q^{\,\mathrm{content}(\lambda) - n(n-1)/2}\; \tilde f^{\lambda}(q^2).
$$

**Step 2 (the major index of tableaux).** For a standard tableau $S$ let $\mathrm{Des}(S)$ be the set of the $i$ for which $i+1$ lies in a lower row than $i$, and $\mathrm{maj}(S)$ its sum. The claim is Stanley's formula \cite[Cor.~7.21.5]{stanley1999}

$$
\sum_{S \in \mathrm{SYT}(\lambda)} q^{\mathrm{maj}(S)} = \tilde f^{\lambda}(q) .
$$

Both sides are compared with a third generating function. Let a *reverse tableau* $T$ of shape $\lambda$ be a filling with integers $\geq 0$ that decreases weakly along rows and strictly down columns, and let $|T|$ be the sum of its entries.

*Reverse tableaux and the major index.* Number the cells of $T$ by $1, \dots, n$ in the order of decreasing entry, and from left to right among equal entries. Of two cells with equal entries the one further to the right is weakly higher, for otherwise the filling would decrease strictly between them. So the numbering is a standard tableau $S$. Let $b_i$ be the entry of $T$ in the cell numbered $i$. Then $b_1 \geq b_2 \geq \dots \geq b_n \geq 0$, and $b_i > b_{i+1}$ whenever $i \in \mathrm{Des}(S)$. Conversely, if $i \notin \mathrm{Des}(S)$ then $i+1$ lies strictly to the right of $i$, so every pair $(S, b)$ with these properties comes from exactly one $T$: if $i < j$ lie in one column of $S$, a descent lies between them, so $b_i > b_j$. Write $b_i = c_i + \#\{ j \in \mathrm{Des}(S) : j \geq i \}$. The sequences $c$ are all the weakly decreasing ones, and $\sum_i b_i = \mathrm{maj}(S) + \sum_i c_i$. Weakly decreasing sequences of length $n$ have generating function $\prod_{m=1}^n (1-q^m)^{-1}$, so

$$
\sum_T q^{|T|} \;=\; \frac{\sum_{S} q^{\mathrm{maj}(S)}}{\prod_{m=1}^n (1 - q^m)} .
$$

*Reverse tableaux and hooks.* For $N \geq \ell(\lambda)$ let $F_N(\lambda) = \sum_T q^{|T|}$ over the reverse tableaux with entries $< N$, and put $l_i = \lambda_i + N - i$ for $1 \leq i \leq N$, so $l_1 > l_2 > \dots > l_N \geq 0$. Then

$$
F_N(\lambda) \;=\; \prod_{1 \leq i < j \leq N} \frac{q^{l_j} - q^{l_i}}{q^{N-j} - q^{N-i}} .
$$

This is an induction on $N$; for $N = 1$ both sides are $1$. In a reverse tableau the entries $0$ occupy the ends of the rows, at most one in each column. Removing them and lowering the other entries by $1$ leaves a reverse tableau with entries $< N-1$ of a shape $\mu$ with $\lambda_{i+1} \leq \mu_i \leq \lambda_i$ for $i < N$. With $m_i = \mu_i + (N-1) - i$ this says $l_{i+1} \leq m_i < l_i$, and $F_N(\lambda) = \sum_\mu q^{|\mu|} F_{N-1}(\mu)$. By induction and Vandermonde's determinant, $q^{|\mu|} F_{N-1}(\mu)$ is a constant, not depending on $\mu$, times $\det\bigl(q^{j m_i}\bigr)_{1 \leq i,j \leq N-1}$. The sum over $\mu$ can be taken in each row of the determinant separately:

$$
\sum_{\mu} \det\bigl(q^{j m_i}\bigr) = \det\Bigl( \sum_{m = l_{i+1}}^{l_i - 1} q^{jm} \Bigr)
= \prod_{j=1}^{N-1} \frac{1}{1 - q^j} \cdot \det\bigl( q^{j l_{i+1}} - q^{j l_i} \bigr)_{1 \leq i, j \leq N-1} .
$$

The last determinant is, up to sign, the $N \times N$ determinant of the $q^{j l_i}$, $0 \leq j \leq N-1$: subtract from each row the one before it, and expand along the column $j = 0$ of ones. By Vandermonde again, $F_N(\lambda)$ is a constant times $\prod_{i<j} (q^{l_j} - q^{l_i})$. For $\lambda = \varnothing$ one has $F_N = 1$ and $l_i = N - i$, which gives the constant.

The differences $l_i - l_j$ are what the hooks leave out: *for each $i$, the numbers $l_i - l_j$, $j > i$, and the hook lengths in row $i$ are together the numbers $1, \dots, l_i$, each once.* The hook length of the cell $(i, c)$ is $l_i - g_c$ with $g_c = c - 1 + N - \lambda'_c$. The $g_c$ increase strictly with $c$. No $l_j$ equals a $g_c$: if $\lambda_j \geq c$ then $j \leq \lambda'_c$ and $l_j \geq c + N - \lambda'_c > g_c$, and if $\lambda_j < c$ then $j > \lambda'_c$ and $l_j \leq c - 1 + N - \lambda'_c - 1 < g_c$. So these are $(N - i) + \lambda_i = l_i$ different numbers between $1$ and $l_i$. Hence

$$
F_N(\lambda) \;=\; q^{b(\lambda)} \prod_{i=1}^{N} \prod_{m = N-i+1}^{N-i+\lambda_i} (1 - q^m) \cdot \prod_{c \in \lambda} \frac{1}{1 - q^{h(c)}} ,
$$

where the power of $q$ is $\sum_{i<j} \bigl(l_j - (N-j)\bigr) = \sum_j (j-1)\lambda_j = b(\lambda)$. As $N$ grows, the first product tends to $1$ as a power series, because only $i \leq \ell(\lambda)$ contribute. So $\sum_T q^{|T|} = q^{b(\lambda)} \prod_c (1 - q^{h(c)})^{-1}$. Comparing with the first count gives $\sum_S q^{\mathrm{maj}(S)} = q^{b(\lambda)} \prod_{m=1}^n (1-q^m) / \prod_c (1 - q^{h(c)}) = \tilde f^\lambda(q)$.

**Step 3 (descents and involutions).** It remains to move the major index from tableaux to involutions. Row insertion of $w(1), w(2), \dots, w(n)$ gives the insertion tableau $P(w)$ and the recording tableau $Q(w)$, both of shape $\lambda(w)$. The map $w \mapsto (P(w), Q(w))$ is a bijection from $S_n$ onto the pairs of standard tableaux of equal shape: the largest entry of $Q$ marks the cell where the last insertion ended, and each replacement on the way there can be undone. Two more properties are needed.

*Descents: $\mathrm{Des}(w) = \mathrm{Des}(Q(w))$.* Insert $a$ and then $b$ into one row. If $a < b$, then $b$ enters strictly to the right of $a$. If $a$ ended the row, so does $b$. Otherwise $a$ replaced an entry $a'$, and $b$ either ends the row or replaces an entry $b' > a'$, and the argument repeats in the next row with $a' < b'$. So the second insertion ends weakly higher than the first. If $a > b$, then $b$ replaces an entry $b' \leq a$. If $a$ ended the row, the first insertion is over and the second continues below. Otherwise $a$ replaced $a' > a \geq b'$, and the argument repeats in the next row. So the second insertion ends strictly lower. With $a = w(i)$ and $b = w(i+1)$ this says that $i \in \mathrm{Des}(w)$ exactly when $i + 1$ lies in a lower row of $Q(w)$ than $i$.

*Symmetry: $P(w^{-1}) = Q(w)$* (Schützenberger; the argument is Viennot's \cite{sagan2001}). Take any finite set of points $(x, y)$ in the plane with different $x$ and different $y$, and insert the $y$ in the order of the $x$, recording the $x$. A point enters the first row in the column $c$ equal to the length of the longest chain of points, increasing in both coordinates, that ends at it: by induction, when the point is inserted in column $c$, the entry in column $c - 1$ is smaller and came earlier, and the entries of a column only decrease. The points of one class $c$, in the order of $x$, are $(x_1, y_1), \dots, (x_r, y_r)$ with $y_1 > \dots > y_r$, since a later point with larger $y$ would have a longer chain. So the first row of $P$ has $y_r$ in column $c$, the first row of $Q$ has $x_1$, and what is inserted into the rows below is the set of points $(x_2, y_1), (x_3, y_2), \dots, (x_r, y_{r-1})$, for all classes together. Exchanging the coordinates keeps the classes and reverses the order in each. It exchanges $y_r$ with $x_1$, and it carries the set of new points to the set of new points. By induction on the number of points it exchanges $P$ and $Q$. For the points $(i, w(i))$ the exchange replaces $w$ by $w^{-1}$.

So an involution has $P(w) = Q(w)$. Conversely, if $P(w) = Q(w)$ then $w$ and $w^{-1}$ have the same pair, and $w = w^{-1}$. Hence $w \mapsto Q(w)$ is a bijection from the involutions with $\lambda(w) = \lambda$ onto $\mathrm{SYT}(\lambda)$, with $\mathrm{maj}(w) = \mathrm{maj}(Q(w))$, and by Step 2

$$
\sum_{w \in \mathrm{Inv}(S_n),\; \lambda(w) = \lambda} q^{\,2\,\mathrm{maj}(w)}
= \tilde f^{\lambda}(q^2).
$$

Multiplying by $q^{\mathrm{content}(\lambda)}$, summing over $\lambda \vdash n$,
and applying Step 1 termwise yields
$\sum_{w} q^{2\,\mathrm{maj}(w) + \mathrm{content}(\lambda(w))}
= \sum_{\lambda \vdash n} q^{\mathrm{content}(\lambda)} \tilde f^{\lambda}(q^2)
= q^{n(n-1)/2} S^{\mathrm{bal}}(n; q)$. The $q = 1$ specialisation counts the
standard Young tableaux, $\sum_{\lambda \vdash n} f^{\lambda} = I(n)$ with
$f^{\lambda} = \tilde f^{\lambda}(1)$ their number per shape. $\blacksquare$
