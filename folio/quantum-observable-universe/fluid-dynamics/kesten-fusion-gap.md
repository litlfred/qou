Kesten \cite{kesten1959} compared two numbers attached to a symmetric random walk on a group: the norm of the walk operator on $\ell^2$ and the number of steps it can take. The group is amenable exactly when they agree. Popa \cite{popa1994} found the same comparison for subfactors, and Banica \cite{banica1998-quantum-subfactors} for compact quantum groups (his Theorem 6.1). In each case the comparison can be read in a semisimple rigid monoidal category, braided or not.

Let $X$ be a self-dual object, let $N_{AB}$ be the multiplicity of the simple object $B$ in $A \otimes X$, and let $d$ be a positive dimension function, so that $\sum_B N_{AB}\, d_B = d_X\, d_A$. Self-duality and Frobenius reciprocity make $N$ symmetric. The **Kesten comparison** sets the $\ell^2$ norm of $N$, acting on finitely supported vectors on the simple objects, against $d_X$.

**Proposition.**

*(a)* Let $S$ be a finite set of simple objects with $\sum_{B \in S} N_{AB}\, d_B \le d_X\, d_A$ for every $A \in S$. Then for every vector $x$ on $S$,
$$
  \sum_{A, B \in S} N_{AB}\, x_A x_B \;\le\; d_X \sum_{A \in S} x_A^2 .
$$
So the $\ell^2$ norm of $N$ is at most $d_X$.

*(b)* On the half-line $V_0 - V_1 - V_2 - \cdots$ with unit weights, the fusion graph of $V_1$ in $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$, every vector supported on $V_0, \dots, V_n$ has
$$
  \sum_{i < n} 2\,x_i x_{i+1} + x_0^2 + x_n^2 \;\le\; 2 \sum_{i \le n} x_i^2 ,
$$
and the constant vector has quotient $2n/(n+1)$. So the $\ell^2$ norm of the half-line is exactly $2$.

*(c)* With $d_X = [2]_q = q + q^{-1}$ and $q\,q^{-1} = 1$, the gap satisfies $q\,([2]_q - 2) = (q-1)^2$. Over an ordered field with $q > 0$ and $q \ne 1$ it is positive, $[2]_q > 2$. The gap equals $-Q_n$, where $Q_n = 2 - [2]_q$ is the bulk [quantum pressure](#prop:discrete-quantum-pressure) of the same graph.

*(d)* The Kesten ratio $\rho = 2/[2]_q$ and $o = (q - q^{-1})/(q + q^{-1})$ satisfy $\rho^2 + o^2 = 1$, from the ring identity $2^2 + (q - q^{-1})^2 = (q + q^{-1})^2$.

**Proof.** Part (a) is the Schur test with the positive weight $d$. Write $x_A = y_A d_A$. For each pair, $2\,y_A y_B \le y_A^2 + y_B^2$; multiply by $N_{AB} d_A d_B \ge 0$ and sum. By the symmetry of $N$ the two halves are equal, and each is $\sum_A y_A^2 d_A \sum_B N_{AB}\, d_B \le d_X \sum_A y_A^2 d_A^2 = d_X \sum_A x_A^2$. No division is needed. Part (b) is induction on $n$: passing from $n$ to $n+1$ adds $2x_n x_{n+1} + x_{n+1}^2 - x_n^2$ to the left side and $2x_{n+1}^2$ to the right, and the difference is $(x_n - x_{n+1})^2 \ge 0$. The constant vector gives $2n/(n+1)$, and $2 - 2n/(n+1) = 2/(n+1)$ falls below any $\varepsilon > 0$. Part (c): $q\,(q + q^{-1} - 2) = q^2 - 2q + 1$ uses only $q\,q^{-1} = 1$. If $q > 0$ and $q \ne 1$, then $(q-1)^2 > 0$, so $[2]_q - 2 > 0$. Part (f) of [the discrete quantum pressure](#prop:discrete-quantum-pressure) gives $Q_n = 2 - [2]_q$ for $n \ge 1$. Part (d): the two sides differ by $4 - 4\,q\,q^{-1} = 0$. $\square$

By (a), the half-line bound of (b) is strictly sharper than $d_X$ whenever $q \ne 1$: the quantum dimension $[2]_q$ is an eigenvalue of the half-line for the vector $d$, which is not in $\ell^2$, while every $\ell^2$ vector sees at most $2$. In the language of Kesten and Popa, the dimension function $d$ on $\mathrm{Rep}\,U_q(\mathfrak{sl}_2)$ is not amenable for $q \ne 1$, and the amount by which it fails is the quantum pressure. The dimension function of a fibre functor, by contrast, gives $V_1$ dimension $2$, equal to the norm; this is Banica's statement that the Woronowicz algebra $C(SU_q(2))$ is amenable for $q > 0$ (his Corollary 6.2). The equivalence "amenable if and only if the norm equals the dimension" is cited from \cite{kesten1959}, \cite{popa1994} and \cite{banica1998-quantum-subfactors} and is not proved here; (a) to (d) are proved.

On the plane-wave side the same numbers appear as momenta. The symbol of the path Laplacian's adjacency at real momentum $k$ is $2\cos k \le 2$, the bound of (b). At imaginary momentum $k = -i \ln q$ it is $q + q^{-1} = [2]_q$, the eigenvalue of the Reeb amplitudes $q^{\pm n}$ in [the fusion-graph Laplacian remark](#rem:fusion-graph-reeb-laplacian). The Kesten gap is the distance between these two values at $k = 0$. In (d), $\rho = 1/\cosh(\ln q)$ and $o = \tanh(\ln q)$.
