The mechanism is that the full twist $\Delta^2 = (\sigma_1\sigma_2)^3$ acts trivially on $V_{(2,1)}$, and in $B_3$ the braid $\beta_6$ differs from $\sigma_1\sigma_2^{-1}$ by exactly one full twist. The formal proof checks both facts on explicit $2\times 2$ matrices, so it holds over any commutative ring with $q$ and $q^2+1$ invertible.

**The matrices.** Write $\bar q = q^{-1}$ and $t = (q^2+1)^{-1}$. In the seminormal basis,
$$
  \rho(\sigma_1) = \begin{pmatrix} q & 0 \\ 0 & -\bar q \end{pmatrix},\qquad
  \rho(\sigma_2) = \begin{pmatrix} -\bar q t & 1 \\ (q^2-q+1)(q^2+q+1)\,t^2 & q^3 t \end{pmatrix}.
$$
Each satisfies the Hecke relation $\sigma_i^2 = h\sigma_i + 1$, so $\rho(\sigma_2)^{-1} = \rho(\sigma_2) - h$; the formal proof takes this matrix as the candidate inverse and checks $\rho(\sigma_2)\rho(\sigma_2)^{-1} = 1$ entrywise. It also checks the braid relation $\rho(\sigma_1)\rho(\sigma_2)\rho(\sigma_1) = \rho(\sigma_2)\rho(\sigma_1)\rho(\sigma_2)$, so $\rho$ is a representation of $B_3$.

**Step 1: the full twist acts trivially.** Multiplying out, $(\rho(\sigma_1)\rho(\sigma_2))^3 = I$. The reason is Schur's lemma: $\Delta^2$ is central in $B_3$, so it acts on the irreducible $V_{(2,1)}$ by a scalar, and that scalar is $q^{2c}$ with $c = 0 + 1 - 1 = 0$ the content sum of the shape $(2,1)$. Each entry of the matrix identity is a polynomial identity in $q$, $\bar q$, $t$ that follows from $q\bar q = 1$ and $(q^2+1)t = 1$; the formal proof exhibits the combination of these two relations for each entry.

**Step 2: the two braids agree.** The braid relation gives $\sigma_1^{-1}\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2^{-1}$, and so, in $B_3$,
$$
  \beta_6 = (\sigma_1\sigma_2)^2\sigma_2\sigma_1
  = \Delta^2\,\sigma_2^{-1}\sigma_1^{-1}\sigma_2\sigma_1
  = \Delta^2\,\sigma_2^{-1}\sigma_2\sigma_1\sigma_2^{-1}
  = \Delta^2\,\sigma_1\sigma_2^{-1}.
$$
With Step 1 this gives $\rho(\beta_6) = \rho(\sigma_1\sigma_2^{-1})$. The formal proof checks this matrix equality directly, entry by entry, by the same kind of combination of $q\bar q = 1$ and $(q^2+1)t = 1$. Squaring both sides gives $\rho(\sigma_1\sigma_2^{-1})^2 = \rho(\beta_6)^2$.

**Step 3: the common characteristic polynomial.** For the common matrix $M = \rho(\sigma_1)\rho(\sigma_2)^{-1}$, the trace is $q(-\bar q t - h) - \bar q(q^3 t - h) = -(h^2+1)$ after using $q\bar q = 1$ and $(q^2+1)t = 1$, and the determinant is $\det\rho(\sigma_1)\cdot\det\rho(\sigma_2)^{-1} = (-1)(-1) = 1$. A $2\times 2$ matrix has characteristic polynomial $\lambda^2 - (\operatorname{tr}M)\lambda + \det M$, which here is $\lambda^2 + (h^2+1)\lambda + 1$. Since the two operators are the same matrix, they share this polynomial, its roots and their phases. $\square$
