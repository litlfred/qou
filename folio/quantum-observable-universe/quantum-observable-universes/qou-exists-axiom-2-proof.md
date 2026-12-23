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

**Part 4.** Now $R$ is a field and $q$ is not a root of unity, so no $[m]$ with $m \geq 1$ vanishes.

*The modules are simple.* The eigenvalues $q^{n-2i}$ of $K$ on $V_{n/2}$ are distinct, so a non-zero submodule contains some $v_i$. The coefficients of $E$ and $F$ along the basis are the non-zero numbers $[1], \dots, [n]$, so from $v_i$ one reaches every other basis vector.

*There are no others.* Let $W$ be a simple finite-dimensional module on which the eigenvalues of $K$ are powers of $q$. By the argument for the [spin labels](#prop:spin-labels), which does not use the eigenvalues, $W$ has a highest weight vector $w$ with $K w = \varepsilon q^n w$, where $\varepsilon^2 = 1$ and $\dim W = n + 1$, and $\varepsilon$ and $n$ determine $W$. By hypothesis $\varepsilon q^n = q^m$ for some integer $m$. Then $q^{2(m-n)} = \varepsilon^2 = 1$, so $m = n$ because $q$ is not a root of unity. Hence $\varepsilon = 1$ and $W \cong V_{n/2}$. The dimension $n + 1$ determines $n$.

*No invariants.* Let $n \geq 1$ and let $v = \sum a_i v_i$ be killed by $E$ and $F$. The coefficient of $v_{i+1}$ in $F v$ is $[i+1]\, a_i$ for $i < n$, so $a_i = 0$ for $i < n$. The coefficient of $v_{n-1}$ in $E v$ is $[1]\, a_n = a_n$, so $a_n = 0$ too. Hence $v = 0$ and $\mathrm{Hom}(\mathbf{1}, V_{n/2}) = 0$. $\square$
