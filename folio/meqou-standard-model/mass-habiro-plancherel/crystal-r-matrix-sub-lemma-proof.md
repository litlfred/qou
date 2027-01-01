The idea is that the diagonal entry depends on $T$ only through the integer $\rho = \rho_T(i)$, and that its behaviour at $q = 0$ is decided by which power of $q$ dominates the denominator $1 - q^{-2\rho}$. When $\rho < 0$ the denominator has valuation $1$, and the factor $q^{-1}$ in the numerator gives a simple pole. When $\rho > 0$ the denominator itself has a pole of order $2\rho$, and this outweighs the numerator, so the entry vanishes instead. Pulling out the right power of $q$ makes this precise.

*The entry.* By [Hoefsmit's seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), $\sigma_i$ sends $v_T$ to $a_T(i)\,v_T$ plus a multiple of $v_{s_iT}$, where
$$
  a_T(i) = \frac{q - q^{-1}}{1 - q^{-2\rho}}, \qquad \rho = \rho_T(i),
$$
and $v_{s_i T} = 0$ if $s_i T$ is not standard. The tableaux $T$ and $s_i T$ are different, so this is the coefficient of $v_T$. The defining relations are identities between fractions whose denominators are $q$ and factors $1 - q^m$ with $m \neq 0$, so the same matrices give the representation over $R$.

*Valuations of the factors.* For $n \ge 1$ one has $v(q^n) = v(q)^n < 1 = v(1)$. In a sum of two elements of different valuation the larger one decides, so
$$
  v(1 - q^n) = 1 \qquad (n \ge 1).
$$
This is the only fact about $v$ that is used, besides $v(xy) = v(x)v(y)$. Since $v(q)\,v(q^{-1}) = 1$, the value $v(q)$ is invertible.

*$\rho$ is never zero.* The entries $i$ and $i+1$ of a standard tableau cannot lie on the same diagonal. If they did, then since entries increase along rows and columns, $i+1$ would sit at $(r+k, c+k)$ with $k \ge 1$, where $(r,c)$ holds $i$. The cell $(r+k-1, c+k)$ directly above it lies in the diagram. It is in row at least $r$ and in a column to the right of $c$, so its entry exceeds $i$, and it is above $i+1$, so its entry is less than $i+1$. No integer lies strictly between $i$ and $i+1$. So $\rho \neq 0$, the denominator $1 - q^{-2\rho}$ is a unit of $R$, and the two cases below cover every tableau.

*Case $\rho = -(m+1)$, $m \ge 0$.* Here $q^{-2\rho} = q^{2(m+1)}$. Multiplying the entry by its denominator and by $q$ gives an identity without fractions,
$$
  q\,\bigl(1 - q^{2(m+1)}\bigr)\,a_T(i) = q^2 - 1 .
$$
The factors $1 - q^{2(m+1)}$ and $q^2 - 1$ have valuation $1$, so $v(q)\,v(a_T(i)) = 1$. Hence $v(a_T(i)) = v(q)^{-1}$, a pole of order exactly $1$. For $m = 0$, the column case, $a_T(i) = -q^{-1}$, the eigenvalue of $\sigma_i$ on the sign representation.

*Case $\rho = m+1$, $m \ge 0$.* Now $q^{-2\rho} = q^{-2(m+1)}$. Multiplying the entry by its denominator and by $q^{2(m+1)}$ clears the negative powers:
$$
  \bigl(1 - q^{2(m+1)}\bigr)\,a_T(i) = q^{2m+1}\,(1 - q^2) .
$$
Again both brackets have valuation $1$, so $v(a_T(i)) = v(q)^{2m+1} = v(q)^{2\rho - 1}$. The entry vanishes at $q = 0$ to order $2m+1$ and has no pole. For $m = 0$, the row case, $a_T(i) = q$, the eigenvalue on the trivial representation.

Together, the two cases give pole order $1$ when $\rho \le -1$ and $0$ when $\rho \ge 1$, which is the indicator $\mathbf{1}[\rho_T(i) \le -1]$. No crystal structure is used: the pole order is read directly from the seminormal entry. Off-diagonal entries are not considered. ∎
