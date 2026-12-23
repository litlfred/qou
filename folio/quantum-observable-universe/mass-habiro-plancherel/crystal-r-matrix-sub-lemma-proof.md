The idea is that the diagonal entry is an explicit rational function of $q$ that depends on $T$ only through the integer $\rho = \rho_T(i)$. Its behaviour at $q = 0$ is decided by which power of $q$ dominates the denominator $1 - q^{-2\rho}$. When $\rho < 0$ the denominator is regular and nonzero at $q = 0$, and the factor $q^{-1}$ in the numerator gives a simple pole. When $\rho > 0$ the denominator itself has a pole of order $2\rho$, and this outweighs the numerator, so the entry vanishes instead. Pulling out the right power of $q$ makes this precise.

*What is cited.* By the branching rule \cite{wenzl1988}, the irreducible $\mathbf{H}_n(q)$-module $V_\lambda$ has a basis $\{v_T\}_{T \in \mathrm{SYT}(\lambda)}$ adapted to the chain $\mathbf{H}_1 \subset \cdots \subset \mathbf{H}_n$, and each $(\mu,\nu)$-block of the LR decomposition is spanned by the $v_T$ it contains. [Hoefsmit's seminormal form](#prop:hoefsmit-seminormal-form) \cite{hoefsmit1974}, which is proved there, says that $\sigma_i$ sends $v_T$ to $a_T(i)\,v_T$ plus a multiple of $v_{s_iT}$, where
$$
  a_T(i) = \frac{q - q^{-1}}{1 - q^{-2\rho}}, \qquad \rho = \rho_T(i).
$$
So the diagonal entry of $A^\lambda_{\mu,\nu}(\sigma_i)$ at $T$ is $a_T(i)$. That the blocks of the LR decomposition are spanned by tableau vectors is taken from \cite{wenzl1988}. The rest of the proof is a computation with $a_T(i)$ in the rational function field $K(q)$, valid over any field $K$.

*$\rho$ is never zero.* The entries $i$ and $i+1$ of a standard tableau cannot lie on the same diagonal. If they did, then since entries increase along rows and columns, $i+1$ would sit at $(r+k, c+k)$ with $k \ge 1$, where $(r,c)$ holds $i$. The cell $(r+k-1, c+k)$ directly above it lies in the diagram. It is in row at least $r$ and in a column to the right of $c$, so its entry exceeds $i$, and it is above $i+1$, so its entry is less than $i+1$. No integer lies strictly between $i$ and $i+1$. So $\rho \neq 0$, the denominator $1 - q^{-2\rho}$ is a nonzero element of $K(q)$, and the two cases below cover every tableau.

*Case $\rho = -(m+1)$, $m \ge 0$.* Here $q^{-2\rho} = q^{2(m+1)}$, and factoring $q^{-1}$ out of the numerator $q - q^{-1} = q^{-1}(q^2 - 1)$ gives
$$
  a_T(i) = q^{-1}\cdot\frac{q^2 - 1}{1 - q^{2(m+1)}} .
$$
At $q = 0$ the second factor is a quotient of polynomials with values $-1$ and $1$, so it is regular and nonzero there. Hence $a_T(i)$ has a pole of order exactly $1$. For $m = 0$, the column case, the second factor equals $-1$ identically and $a_T(i) = -q^{-1}$, the eigenvalue of $\sigma_i$ on the sign representation.

*Case $\rho = m+1$, $m \ge 0$.* Now $q^{-2\rho} = q^{-2(m+1)}$. Multiplying the numerator and the denominator by $q^{2(m+1)}$ clears the negative powers:
$$
  a_T(i) = \frac{q^{2m+3} - q^{2m+1}}{q^{2(m+1)} - 1}
  = q^{2m+1}\cdot\frac{q^2 - 1}{q^{2(m+1)} - 1} .
$$
The second factor takes the value $(-1)/(-1) = 1$ at $q = 0$, so $a_T(i)$ vanishes there to order $2m + 1$ and has no pole. For $m = 0$, the row case, $a_T(i) = q$, the eigenvalue on the trivial representation.

Together, the two cases give pole order $1$ when $\rho \le -1$ and $0$ when $\rho \ge 1$, which is the indicator $\mathbf{1}[\rho_T(i) \le -1]$. No crystal structure is used: the pole order is read directly from the seminormal entry. Off-diagonal entries are not considered. ∎
