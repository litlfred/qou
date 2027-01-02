A module map out of the trivial module is determined by the image of $1$, and that image can be any vector killed by the raising and lowering operators and fixed by $K$. So each part asks for the invariant vectors, and it is enough to test a vector against $E$ and $F$: together they move every coordinate to a neighbouring one, and only the middle coordinate can survive.

**Part 1.** Write a traceless matrix as $x = \begin{pmatrix} a & b \\ c & -a \end{pmatrix}$. Then
$$
[E, x] = \begin{pmatrix} c & -2a \\ 0 & -c \end{pmatrix}, \qquad
[F, x] = \begin{pmatrix} -b & 0 \\ 2a & b \end{pmatrix}.
$$
If $x$ is invariant, then $b = c = 0$ and $2a = 0$. Conversely, let $x = \mathrm{diag}(a, -a)$ with $2a = 0$. The bracket of any traceless matrix with $x$ has zero diagonal, and its off-diagonal entries are multiples of $2a$, so $x$ is invariant. Hence a non-zero invariant exists exactly when some $a \neq 0$ has $2a = 0$. Over a ring in which $2 = 0$ the identity matrix is an example: it is traceless and central.

**Part 2.** At $q = 1$ the number $[m]$ is $m$, so on $V_1$ the operators are $E v_1 = 2 v_0$, $E v_2 = v_1$, $F v_0 = v_1$, $F v_1 = 2 v_2$. In $\mathfrak{sl}_2(R)$ one has $[E, -H] = 2E$, $[E, -F] = -H$, $[F, E] = -H$ and $[F, -H] = -2F$, the same formulas for $v_0 = E$, $v_1 = -H$, $v_2 = -F$. The matrix $H$ acts on $v_0, v_1, v_2$ by $2, 0, -2$. These are the weights $n - 2i$ whose $q$-powers are the eigenvalues of $K$.

**Part 3.** Let $v = a_0 v_0 + a_1 v_1 + a_2 v_2$ be a vector of $V_1$. Since $[2] = q + q^{-1}$,
$$
E v = (q + q^{-1})\, a_1 v_0 + a_2 v_1, \qquad F v = a_0 v_1 + (q + q^{-1})\, a_1 v_2 .
$$
Both vanish exactly when $a_0 = a_2 = 0$ and $(q + q^{-1})\, a_1 = 0$, and $K$ fixes $v_1$. So the maps $\mathbf{1} \to V_1$ are the elements $a_1$ annihilated by $q + q^{-1}$. At $q = 1$ this is the condition $2a = 0$ of part 1, as part 2 requires.

**Part 4.** If $q^{2m} - 1$ is a unit, then so is $[m]$, because $q^m (q - q^{-1}) [m] = q^{2m} - 1$. So all $[m]$ with $m \geq 1$ are units.

*Stable submodules.* Let $S \subseteq V_{n/2}$ be stable, and let $I$ be the ideal of all $a \in R$ with $a v_0 \in S$. If $a \in I$, then applying $F$ and dividing by $[1], [2], \dots$ in turn gives $a v_i \in S$ for every $i$. Hence $I\, V_{n/2} \subseteq S$. Conversely, let $v = \sum a_i v_i \in S$ and let $j$ be the largest index with $a_j \neq 0$. Applying $E$ to $v$ exactly $j$ times leaves only a multiple of $v_0$, and its coefficient is $a_j$ times the unit $[n-j+1] \cdots [n]$. So $a_j \in I$, hence $a_j v_j \in S$, and $v - a_j v_j$ is an element of $S$ with fewer terms. By induction all $a_i$ lie in $I$, so $S = I\, V_{n/2}$. Clearly every $I\, V_{n/2}$ is stable.

*Simple modules: reduction to a field.* Let $W$ be as in the statement. Being finitely generated and non-zero, $W$ has a maximal $R$-submodule $N$, and the annihilator $\mathfrak{m}$ of the simple $R$-module $W/N$ is a maximal ideal. Then $\mathfrak{m} W \subseteq N \neq W$. The submodule $\mathfrak{m} W$ is stable, because $E$, $F$ and $K$ are $R$-linear, so $\mathfrak{m} W = 0$. The annihilator of $W$ therefore contains $\mathfrak{m}$, and it is proper because $W \neq 0$, so it is $\mathfrak{m}$. Hence $W$ is a finite-dimensional module over the field $R / \mathfrak{m}$. There $q$ is not a root of unity, since $q^m - 1$ is a unit of $R$ and does not lie in $\mathfrak{m}$.

*Simple modules over a field.* The [argument for the spin labels](#prop:spin-labels) gives a highest weight vector $w$ with $K w = \varepsilon q^n w$, where $\varepsilon = \pm 1$ and $\dim W = n + 1$, and shows that $\varepsilon$ and $n$ determine $W$. By hypothesis $\varepsilon q^n = q^j$ in $R/\mathfrak{m}$ for some integer $j$. Then $q^{2(j-n)} = \varepsilon^2 = 1$, so $j = n$ and $\varepsilon = 1$. Hence $W \cong V_{n/2} / \mathfrak{m} V_{n/2}$.

*Only one $n$.* In $V_{n/2} / \mathfrak{m} V_{n/2}$ the vectors killed by $E$ are the multiples of $v_0$, because $[1], \dots, [n]$ are units, and $K$ acts on them by $q^n$. If the same module were a quotient of $V_{n'/2}$ with $n' \neq n$, then $q^n - q^{n'}$, a unit, would kill a non-zero vector.

*No invariants.* Let $n \geq 1$ and let $v = \sum a_i v_i$ be killed by $E$ and $F$. The coefficient of $v_{i+1}$ in $F v$ is $[i+1]\, a_i$ for $i < n$, so $a_i = 0$ for $i < n$. The coefficient of $v_{n-1}$ in $E v$ is $[1]\, a_n = a_n$, so $a_n = 0$ too. Hence $v = 0$ and $\mathrm{Hom}(\mathbf{1}, V_{n/2}) = 0$. $\square$
