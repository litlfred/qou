The idea is that a trace on a semisimple algebra is nothing more than a choice of one weight per block. For generic $q$ (not a root of unity) the Hecke algebra $H_r(q)$ splits into matrix blocks indexed by partitions $\lambda \vdash r$, so the Markov trace is a weighted sum of the irreducible characters. All three parts read off those weights. Part (i) computes them, part (ii) says the form they define is intrinsic but is not pinned down by diagonality alone, and part (iii) evaluates the trace on the powers of $\gamma$, in a model where $\gamma$ is almost a rotation.

**(i) The weights and the radical.** The form is defined by its values $d_\lambda\,\delta_{\lambda\mu}$ on classes; what has to be proved is that the Markov trace produces these values. In a matrix block every linear functional that vanishes on commutators is a multiple of the matrix trace, so $\mathrm{tr}_M = \sum_\lambda w_\lambda\,\chi_\lambda$ with $w_\lambda = \mathrm{tr}_M(p_\lambda)$ for a minimal idempotent $p_\lambda$ of the block. The weights depend on $z$ through Ocneanu's formula ([Markov trace](#meqou-foundations:thm:jones-markov-trace), [Markov parameter reconciliation](#meqou-geometry-and-mass:rem:markov-z-reconciliation)). At $z = q^3/(q^2+1)$ the framing ratio $z/(z - (q - q^{-1}))$ equals $q^4$, and the formula becomes a product over the cells $(i, j)$ of $\lambda$, rows and columns counted from $0$, with $c = j - i$ and $h$ the hook length:
$$
  w_\lambda = \prod_{(i,j) \in \lambda} \frac{q^{2i}\,(q^{4 + 2c} - 1)}{(q^2 + 1)\,(q^{2h} - 1)}
  = \prod_{(i,j) \in \lambda} \frac{q^{\,i + j + 1 - h}}{[2]_q}\,\frac{[2 + c]_q}{[h]_q} .
$$
The powers $q^{\,i+j+1-h}$ multiply to $1$, because the hook lengths of $\lambda$ and the numbers $i + j + 1$ have the same sum over the cells. So $w_\lambda = d_\lambda(q)/[2]_q^{\,r}$.

The hook--content formula explains the radical. In a partition with at least three rows, the first cell of the third row has content $-2$, so its factor $[2 + c(\Box)]_q = [0]_q = 0$ and $d_\lambda = 0$. In a partition with at most two rows every content is at least $-1$, so every factor $[2 + c(\Box)]_q$ and every hook $[h(\Box)]_q$ is a nonzero quantum integer for $q$ not a root of unity, and $d_\lambda \neq 0$. Hence the form $\langle[\lambda], [\mu]\rangle = d_\lambda\,\delta_{\lambda\mu}$ has radical spanned by the classes with more than two rows and is non-degenerate on the classes with at most two rows. This is the Schur--Weyl picture: the fibre is the two-dimensional fundamental of $U_q(\mathfrak{sl}_2)$, so only partitions with at most two rows occur in its tensor powers.

**(ii) The form from idempotents, and what fixes it.** Minimal idempotents in different blocks multiply to zero, and $p_\lambda^2 = p_\lambda$, so $[2]_q^{\,r}\,\mathrm{tr}_M(p_\lambda p_\mu) = [2]_q^{\,r}\,w_\lambda\,\delta_{\lambda\mu} = d_\lambda\,\delta_{\lambda\mu}$. Any two minimal idempotents in the same block are conjugate, and a trace is constant on conjugacy classes, so the value does not depend on the choice. Writing $x$ block by block gives the equivalent form $[2]_q^{\,r}\,\mathrm{tr}_M(x) = \sum_\lambda d_\lambda(q)\,\chi_\lambda(x)$.

For a fixed $z$ the Markov trace with $\mathrm{tr}_M(1) = 1$ is unique ([recursive reducer](#meqou-geometry-and-mass:prop:markov-trace-recursive-reducer)): every element of $H_r(q)$ is a combination of words containing $\sigma_{r-1}$ at most once, and the Markov property $\mathrm{tr}_M(x\,\sigma_{r-1}) = z\,\mathrm{tr}_M(x)$ then determines it inductively on $r$. So the form is determined by $z$. Diagonality is a much weaker condition. A form that is diagonal in the irreducible classes, and zero on those with more than two rows, still has one free entry for each remaining class, and the normalisation $\mathrm{tr}_M(1) = 1$ is a single linear condition. At $r = 4$ there are three such classes, $(4)$, $(3,1)$ and $(2,2)$, so the normalised diagonal forms make a two-parameter family. The same happens for every $r \geq 2$: if $\lambda \neq \mu$ are classes with at most two rows, of dimensions $f^\lambda$ and $f^\mu$, adding $f^\mu$ to the entry of $\lambda$ and subtracting $f^\lambda$ from the entry of $\mu$ keeps the value at $1$. Diagonality and normalisation therefore do not single out the Rosso--Jones form; the Markov property does.

**(iii) Torus knots.** The torus knot $\tau(r, s)$, $\gcd(r, s) = 1$, is the closure of $\gamma^s$, that is, $r$ strands turned $s$ times by the angle $2\pi/r$, and $\gamma^r$ is the full twist $\Delta^2$. The rest is a computation of traces. The element $\gamma^r$ is the product of the Jucys--Murphy elements $J_1 = 1$, $J_{k+1} = \sigma_k J_k \sigma_k = \sigma_k \cdots \sigma_1 \sigma_1 \cdots \sigma_k$ of $H_r(q)$. To see this, write $\gamma_r$ for $\gamma$ and $\gamma_{r-1} = \sigma_1 \cdots \sigma_{r-2}$. The braid relations give $\sigma_{i+1} \gamma_r = \gamma_r \sigma_i$ for $i \leq r - 2$. By induction on $j \leq r - 1$ it follows that $\gamma_r^{\,j} = \gamma_{r-1}^{\,j}\, \sigma_{r-1} \sigma_{r-2} \cdots \sigma_{r-j}$, since $\sigma_{r-1} \cdots \sigma_{r-j}\, \gamma_r = \gamma_r\, \sigma_{r-2} \cdots \sigma_{r-j-1}$ and $\gamma_r = \gamma_{r-1} \sigma_{r-1}$. For $j = r - 1$ one more factor $\gamma_r$ gives $\gamma_r^{\,r} = \gamma_{r-1}^{\,r-1}\, J_r$, and induction on $r$ finishes the proof. In the seminormal basis of $V_\lambda$, indexed by standard tableaux, the $k$-th of them is diagonal with entry $q^{2c}$, where $c$ is the content of the cell holding $k$. The product runs over every cell once, so $\gamma^r$ acts by the scalar $\theta_\lambda = q^{2c_\lambda}$.

For the trace of $\gamma^s$, part (ii) lets us choose the model. The $R$-matrix representation of $H_r(q)$ on $V^{\otimes r}$, with $V$ two-dimensional, carries the quantum trace, the trace weighted by $q^{-1}$ for each $0$ and $q$ for each $1$. The weighted partial trace of the $R$-matrix over the last factor is the scalar $q^2$, and that of the identity is $[2]_q$, so after normalisation the quantum trace has the Markov property with $z = q^2/[2]_q$. By uniqueness it is the Markov trace. Splitting $V^{\otimes r}$ by the number $m$ of ones in a basis state, and writing $T_m(x)$ for the plain trace of $x$ on that weight space, this says
$$
  [2]_q^{\,r}\,\mathrm{tr}_M(x) = \sum_{m=0}^{r} q^{2m - r}\, T_m(x).
$$

On the two extreme weight spaces each generator acts by $q$, so $T_0(\gamma^s) = T_r(\gamma^s) = q^{s(r-1)}$. The other weight spaces are compared through the raising operator $E$ of $U_q(\mathfrak{sl}_2)$. The braid $\gamma$ moves the last letter to the front, so it is close to a cyclic rotation of the letters. Write a basis state as $c \cdot x$, with $x$ its last letter, and let $c$ have $a$ zeros and $b$ ones. Since each generator either passes a letter or exchanges a $1$ for a $0$,
$$
  \gamma(c \cdot 0) = q^{a}\,(0 \cdot c), \qquad
  \gamma(c \cdot 1) = q^{b}\,(1 \cdot c) + (q - q^{-1}) \sum_{j :\, c_j = 0} q^{\,u_j + v_j}\,(0 \cdot c^{(j)}),
$$
where $c^{(j)}$ is $c$ with its $j$-th letter changed to $1$, $u_j$ is the number of ones to the right of $j$ in $c$, and $v_j$ the number of zeros to its left. Define two weighted rotations and an operator that lowers the weight by one:
$$
\begin{aligned}
  \rho(c \cdot 0) &= q^{a}\,(0 \cdot c), & \rho(c \cdot 1) &= q^{b-2}\,(1 \cdot c), \\
  \rho'(c \cdot 0) &= q^{a-2}\,(0 \cdot c), & \rho'(c \cdot 1) &= q^{b}\,(1 \cdot c), \\
  K(c \cdot 0) &= 0, & K(c \cdot 1) &= (q - q^{-1})\,q^{a-1}\,(0 \cdot c).
\end{aligned}
$$
The raising operator $E$ changes one $0$ to a $1$ in all possible ways, with a factor $q$ for each $1$ and $q^{-1}$ for each $0$ to its right. Then
$$
  \gamma = \rho + E K, \qquad \rho E = E \rho', \qquad K E = \gamma - \rho'.
$$
Each identity is checked on $c \cdot 0$ and $c \cdot 1$. For the first, $E$ applied to $0 \cdot c$ either changes the new front letter, which adds $(q - q^{-1})q^{b-1}$ to $q^{b-2}$ and gives $q^b$, or changes a zero of $c$, which gives the sum over $j$. The third is the same count in the other order. For the second, take first a letter of $c$ that is raised: moving $x$ from its right to its left changes the factor in $E$ by $q$ or $q^{-1}$, and the changed count $a$ or $b$ gives the same factor once more, which together is the ratio $q^{\pm 2}$ between $\rho$ and $\rho'$. If instead a final $0$ is raised, both sides give $q^{b-2}\,(1 \cdot c)$.

The three identities give $\gamma E = E\rho' + E(\gamma - \rho') = E\gamma$ and $\rho^s E = E\rho'^s$. Put $K_0 = 0$ and $K_{s+1} = K\rho^s + \gamma K_s$. Then, by induction on $s$,
$$
  \gamma^s = \rho^s + E K_s, \qquad K_s E = \gamma^s - \rho'^s .
$$
Since $E K_s$ on weight $m + 1$ and $K_s E$ on weight $m$ have the same trace,
$$
  T_{m+1}(\gamma^s) - T_{m+1}(\rho^s) = T_m(\gamma^s) - T_m(\rho'^s).
$$
A weighted rotation raised to the power $s$ has a nonzero diagonal entry only at a state fixed by rotation through $s$ places. When $\gcd(r, s) = 1$ such a state is constant, so $\rho^s$ and $\rho'^s$ have trace zero on every weight $0 < m < r$. Hence $T_m(\gamma^s)$ is the same for all these $m$, and the step from $m = 0$ gives its value. On the state with all letters $0$, $a = r - 1$ and $\rho'$ acts by $q^{r-3}$, so the value is $q^{s(r-1)} - T_0(\rho'^s) = q^{s(r-1)} - q^{s(r-3)}$. Summing over $m$, with $\sum_{m=0}^{r} q^{2m-r} = [r+1]_q$ and $\sum_{m=1}^{r-1} q^{2m-r} = [r-1]_q$,
$$
  [2]_q^{\,r}\,\mathrm{tr}_M(\gamma^s) = [r+1]_q\,q^{s(r-1)} - [r-1]_q\,q^{s(r-3)}.
$$

This is the signed sum over hooks. The hook $(r-j, 1^j)$ has $2c_\lambda = r(r-1-2j)$, so $\theta_\lambda^{s/r} = q^{s(r-1-2j)}$ has an integer exponent. By part (i) only the hooks with at most two rows have $d_\lambda \neq 0$. For $j = 0$ the partition $(r)$ has $d = [r+1]_q$ and exponent $s(r-1)$. For $j = 1$ the partition $(r-1, 1)$ has $d = [r-1]_q$, sign $-1$ and exponent $s(r-3)$. These are the two terms above. In this form the result is the theorem of Rosso and Jones \cite{rosso-jones1993}, whose signs come from the $r$-th Adams operation on the fundamental representation.

The signs can be seen on characters. Let $s_\lambda$ be the Schur function of $\lambda$ in $N$ variables, the character of the irreducible representation $\lambda$ of $\mathrm{GL}_N$. The Adams operation $\psi^r$ replaces each variable by its $r$-th power, so it takes the fundamental character $x_1 + \dots + x_N$ to $x_1^r + \dots + x_N^r$, and
$$
  x_1^r + \dots + x_N^r = \sum_{j=0}^{r-1} (-1)^j\, s_{(r-j,1^j)}(x_1, \dots, x_N).
$$
To prove this, multiply the left side by the alternant $a_\delta = \det(x_i^{N-k})_{i,k}$. Each power $x_i^r$ raises the exponent of $x_i$ by $r$, so the product is the sum of the alternants in which one exponent of $\delta = (N-1, \dots, 1, 0)$ is raised by $r$. If the raised exponent equals another one, two columns agree and the alternant is $0$. Otherwise it has moved past $j$ others, and sorting the columns gives the sign $(-1)^j$. The sorted exponents are $\delta + (r-j, 1^j)$, so the alternant is $(-1)^j a_\delta\, s_{(r-j,1^j)}$, and $a_\delta$ cancels. The hooks are therefore the only partitions that occur, each with coefficient $\pm 1$.

Multiplying by the unknot and framing normalisation $[2]_q^{-1}\,q^{-2s(r-1)}$ gives $t^{(r-1)(s-1)/2}\,(1 - t^{r+1} - t^{s+1} + t^{r+s})/(1 - t^2)$ at $t = q^{-2}$, which is the Jones polynomial of $\tau(r, s)$ \cite{jones1987}. As a check, $r = 2$, $s = 3$ gives the trefoil polynomial $t + t^3 - t^4$. $\square$
