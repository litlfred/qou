**Idea.** In Young's seminormal form the generator $\sigma_1$ acts diagonally on the tableau basis, because the entries $1$ and $2$ of a standard tableau are always adjacent in the corner: $2$ sits either to the right of $1$ or below it. So $\chi_\lambda(\sigma_1)$ is just a count of tableaux of two kinds, weighted by the two Hecke eigenvalues $q$ and $-q^{-1}$. For a self-conjugate shape, transposition matches the two kinds one-for-one, the weights combine into $q - q^{-1} = h$, and the coefficient is half the number of standard tableaux, which the hook-length formula supplies.

Throughout, $H_n$ is the Hecke algebra with $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, $q$ generic, and $h = q - q^{-1}$.

**Step 1 — the seminormal form.** The irreducible $H_n$-module $S^\lambda$ has a basis $\{v_T\}$ indexed by standard Young tableaux $T$ of shape $\lambda$, on which $\sigma_i$ acts by $\sigma_i v_T = a_\rho\, v_T + b_T\, v_{s_i T}$, where $\rho$ is the axial distance (content of the cell of $i+1$ minus content of the cell of $i$), $a_\rho = h/(1 - q^{-2\rho})$, and the second term is absent when $s_i T$ is not standard \cite{hoefsmit1974}; at $q = 1$ it is Young's seminormal form of $S_n$. Two values of $a_\rho$ matter here: if $i, i+1$ are in the same row then $\rho = 1$ and $a_1 = h q^2/(q^2-1) = q$; if they are in the same column then $\rho = -1$ and $a_{-1} = h/(1-q^2) = -q^{-1}$. These are exactly the two roots of the Hecke quadratic, as they must be, since swapping $i$ and $i+1$ is then impossible and $v_T$ is an eigenvector.

**Step 2 — the single-generator character for every $\lambda$.** In any standard tableau, $1$ is at the corner $(0,0)$ and $2$ is at $(0,1)$ or $(1,0)$, the only cells it can occupy. So every $T$ is of exactly one of two kinds, row ($1,2$ in the same row) or column, and $\sigma_1$ is diagonal with entries $q$ and $-q^{-1}$. Writing $r_\lambda$ and $k_\lambda$ for the numbers of the two kinds,
$$
\chi_\lambda(\sigma_1) = r_\lambda q - k_\lambda q^{-1} = \frac{r_\lambda q^2 - k_\lambda}{q^2 - 1}\, h .
$$
The coefficient $c_\lambda = (r_\lambda q^2 - k_\lambda)/(q^2-1)$ lies in $\mathbb{Q}(q^2)$. This proves the first claim for every $n$, in particular for $n \leq 7$.

**Step 3 — self-conjugate shapes.** If $\lambda = \lambda'$, transposing a tableau gives a standard tableau of the same shape and exchanges the two kinds; transposing twice is the identity, so this is a bijection and $r_\lambda = k_\lambda$. Then $c_\lambda = r_\lambda (q^2-1)/(q^2-1) = r_\lambda$, an integer, and since $r_\lambda + k_\lambda = f^\lambda$ (the number of standard tableaux), $c_\lambda = f^\lambda/2$. The hook-length formula $f^\lambda = n!/\prod_{x} h(x)$ \cite{sagan2001} gives:

| $\lambda$ | hook lengths | $f^\lambda$ | $c_\lambda$ |
|:--:|:--:|:--:|:--:|
| $[2,1]$ | $3,1,1$ | $6/3 = 2$ | $1$ |
| $[3,1,1]$ | $5,2,1,2,1$ | $120/20 = 6$ | $3$ |
| $[3,2,1]$ | $5,3,1,3,1,1$ | $720/45 = 16$ | $8$ |
| $[4,1,1,1]$ | $7,3,2,1,3,2,1$ | $5040/252 = 20$ | $10$ |

which is the tabulated column.

**Step 4 — the $[3,1,1]$ pair and triple characters.** Each of the three elements lies in a parabolic subalgebra, and on such an element the character is read off from the restriction of $S^{[3,1,1]}$ to that subalgebra. By Tits deformation, at generic $q$ the restriction of $S^\lambda$ to a parabolic subalgebra $H_\nu$ decomposes with the same multiplicities as the restriction of the Specht module of $S_n$ to $S_\nu$ \cite[Ch.~9]{geckpfeiffer2000}. Write $V=S^{[3,1,1]}$; at $q=1$ it is $\Lambda^2$ of the four-dimensional standard representation of $S_5$.

*(i) $\sigma_i\sigma_j$ with $|i-j|\ge2$.* Take $\sigma_1,\sigma_3$. They commute and generate $H_2\otimes H_2$, whose irreducibles are the four characters $\sigma_1\mapsto\epsilon_1$, $\sigma_3\mapsto\epsilon_3$ with $\epsilon\in\{q,-q^{-1}\}$. At $q=1$ the character of $V$ is $6$ at the identity, $0$ at $s_1$ and $s_3$ (for $\Lambda^2$, $\chi(g)=\tfrac12(\chi_{\mathrm{std}}(g)^2-\chi_{\mathrm{std}}(g^2))=\tfrac12(4-4)$), and $-2$ at $s_1s_3$ ($\tfrac12(0-4)$). Solving for the multiplicities $m_{\epsilon_1\epsilon_3}$ of the four sign characters of $S_2\times S_2$ gives $m_{++}=m_{--}=1$ and $m_{+-}=m_{-+}=2$. Hence
$$
\chi_{[3,1,1]}(\sigma_1\sigma_3)=q^2+q^{-2}-4=h^2-2 .
$$

*(ii) $\sigma_i\sigma_{i+1}$.* Take $\sigma_1\sigma_2\in H_3$. Two applications of the branching rule give $V\!\downarrow_{H_3}=[3]\oplus2[2,1]\oplus[1^3]$. On these, $\sigma_1\sigma_2$ has trace $q^2$, $-1$ and $q^{-2}$. (On $[2,1]$, Step 1 gives the matrices of $\sigma_1,\sigma_2$, and the trace of their product is $-1$; it is $-1$ at $q=1$ too, the character of a $3$-cycle.) So
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2)=q^2-2+q^{-2}=h^2 .
$$

*(iii) $\sigma_i\sigma_{i+1}\sigma_{i+2}$.* Take the Coxeter element $c=\sigma_1\sigma_2\sigma_3\in H_4$, so that $V\!\downarrow_{H_4}=[3,1]\oplus[2,1,1]$. With the standard generators $T_i=q\sigma_i$, which satisfy $T_i^2=(q^2-1)T_i+q^2$, a Coxeter element of $H_4$ has character $0$ on non-hook irreducibles and $(-1)^kq^{2(3-k)}$ on the hook $(4-k,1^k)$ \cite[Ch.~8]{geckpfeiffer2000}. Dividing by $q^3$ gives $\chi_{(4-k,1^k)}(c)=(-1)^kq^{3-2k}$, so
$$
\chi_{[3,1,1]}(\sigma_1\sigma_2\sigma_3)=-q+q^{-1}=-h .
$$

*Independence of $i$.* Each element is a product of simple reflections of minimal length in its conjugacy class, and Hecke characters are constant on such elements \cite[Ch.~8]{geckpfeiffer2000}. So the values hold for every admissible $i$ and $j$.

*Cross-check.* An exact symbolic computation builds the six $6\times6$ seminormal matrices of $\sigma_1,\dots,\sigma_4$ on $S^{[3,1,1]}$. It verifies the quadratic, braid and far-commutation relations, and it gives the same three values for every $i$ and $j$, together with $\chi(\sigma_i)=3h$.
