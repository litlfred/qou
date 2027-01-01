**Idea.** A trace cannot tell apart two elements that differ by a commutator. So passing to the cocentre $H_3/[H_3, H_3]$ merges basis words that are conjugate, or that become equal after a commutator is moved. In $H_3$ this happens in three ways, one at each positive length: the two generators are identified, the two length-two words are identified, and the longest word reduces to shorter ones. What survives is one class in each of lengths $0, 1, 2$. Three representations of $H_3$ show that these three classes really are independent.

Throughout, $R$ is any commutative ring, and $\sigma_1, \sigma_2$ satisfy $\sigma_i^2 = a\,\sigma_i + b$ together with the braid relation $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$. The Hecke normalisation is $a = h$, $b = 1$, and $x \equiv y$ denotes $x - y \in [H_3, H_3]$.

**Step 1: $E_1$.** $H_3$ is free on the six standard words $T_w$, $w \in S_3$, and the length of $T_w$ is the Coxeter length $\ell(w)$, its number of inversions. Sorting $S_3$ by inversions gives one word of length $0$ ($\mathbf{1}$), two of length $1$ ($\sigma_1, \sigma_2$), two of length $2$ ($\sigma_1\sigma_2, \sigma_2\sigma_1$), and one of length $3$ ($\sigma_1\sigma_2\sigma_1$). These are the $E_1$ ranks $1, 2, 2, 1$ of the associated graded of $F_k$.

**Step 2: length $1$, the two generators agree.** Expand the right side of the stated commutator identity:
$$
[\sigma_1, \sigma_2\sigma_1] - [\sigma_2, \sigma_1\sigma_2] - a\,[\sigma_1, \sigma_2]
= (\sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2) - \sigma_2\sigma_1^2 + \sigma_1\sigma_2^2 - a\,\sigma_1\sigma_2 + a\,\sigma_2\sigma_1 .
$$
The braid relation removes the bracketed pair. The quadratic relation gives $\sigma_2\sigma_1^2 = a\,\sigma_2\sigma_1 + b\,\sigma_2$ and $\sigma_1\sigma_2^2 = a\,\sigma_1\sigma_2 + b\,\sigma_1$. The $a$-terms then cancel, leaving $b(\sigma_1 - \sigma_2)$. Since $b$ is a unit, $\sigma_1 \equiv \sigma_2$. So the length-one difference $\sigma_1 - \sigma_2$ is zero in the cocentre, and every trace takes the same value on the two generators.

**Step 3: length $2$, the two words agree.** $\sigma_1\sigma_2 - \sigma_2\sigma_1 = [\sigma_1, \sigma_2]$ is itself a commutator.

**Step 4: length $3$, the top word drops.** Moving the last $\sigma_1$ to the front changes $\sigma_1\sigma_2\sigma_1$ by a commutator. Then the quadratic relation applies:
$$
\sigma_1\sigma_2\sigma_1 \equiv \sigma_1\cdot\sigma_1\sigma_2 = \sigma_1^2\sigma_2 = a\,\sigma_1\sigma_2 + b\,\sigma_2 .
$$
So the length-three class lies in filtration $2$, and it contributes nothing new to $E_\infty$.

**Step 5: $E_\infty$ and the trace values.** By Steps 2–4 the cocentre is spanned by $[\mathbf{1}], [\sigma_1], [\sigma_1\sigma_2]$, one class in each of lengths $0, 1, 2$, and none in length $3$. These are the $E_\infty$ ranks $1, 1, 1, 0$. Every trace $\tau$ factors through the cocentre, so it is determined by $t_0 = \tau(\mathbf{1})$, $t_1 = \tau(\sigma_1)$ and $t_2 = \tau(\sigma_1\sigma_2)$. With $b = 1$, its values on the six standard words $\mathbf{1}, \sigma_1, \sigma_2, \sigma_1\sigma_2, \sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$ follow from the three steps: $t_0,\ t_1,\ t_1,\ t_2,\ t_2,\ a\,t_2 + t_1$.

**Step 6: the three classes are independent.** Spanning only bounds the rank above. To bound it below, evaluate on three traces that are known exactly. Pass to $T_i = q\,\sigma_i$ and $Q = q^2$, so that $T_i^2 = (Q-1)T_i + Q$. This rescales the three classes by the units $1, q, q^2$ and does not affect independence. The trivial representation $T_i \mapsto Q$, the sign representation $T_i \mapsto -1$, and the two-dimensional reflection representation of the [Wedderburn decomposition](#meqou-foundations:prop:hecke-three-strand-wedderburn) have characters on $\mathbf{1}, T_1, T_1T_2$ equal to
$$
(1,\ Q,\ Q^2), \qquad (1,\ -1,\ 1), \qquad (2,\ Q-1,\ -Q).
$$
The third row is the trace of $\begin{pmatrix} Q & 1\\ 0 & -1\end{pmatrix}$ and of its product with $\begin{pmatrix} -1 & 0\\ Q & Q\end{pmatrix}$. Expanding the $3\times 3$ determinant along the first row gives
$$
1\cdot(Q - Q + 1) - Q\,(-Q - 2) + Q^2(Q + 1) = Q^3 + 2Q^2 + 2Q + 1 = (Q+1)(Q^2+Q+1).
$$
Suppose $x_0[\mathbf{1}] + x_1[T_1] + x_2[T_1T_2] = 0$. Then all three characters vanish on it, and multiplying by the adjugate shows that $(Q+1)(Q^2+Q+1)\,x_j = 0$ for each $j$. When $[2]_Q[3]_Q = (Q+1)(Q^2+Q+1)$ is not a zero divisor, all $x_j = 0$. In that case the cocentre has rank exactly $3$, the number of partitions of $3$. This matches the count of simple blocks in the Wedderburn decomposition, since each simple block of a semisimple algebra carries one independent trace. ∎
