The statement is diagonal in the eigenbasis, so it suffices to prove it on one mode. Fix $k$ and write $x = \hbar_q^2\lambda_k^{(q)} \geq 0$. On $e_k$ the operator $T$ acts by $x/(1+x)$ and $\hbar_q^2\Delta_q$ acts by $x$.

**Step 1: Resolvent form.** By definition of the $q$-resolvent, $s R_q(s) e_k = s/(s + \lambda_k^{(q)})\, e_k$. At $s = \hbar_q^{-2}$ this is $(1+x)^{-1} e_k$, so $T(e_k) = \bigl(1 - (1+x)^{-1}\bigr) e_k = x/(1+x)\, e_k$.

**Step 2: Contraction.** For $x \geq 0$, $0 \leq x/(1+x) < 1$, so each coordinate of $T(\rho)$ is at most the corresponding $|c_k|$ in size. Summing the squares over modes, which is Parseval for the orthonormal basis $e_k$, gives $\|T(\rho)\| \leq \|\rho\|$; the series of squares converges because it is dominated termwise by $\sum_k c_k^2$.

**Step 3: Single-jet remainder.** On $e_k$,
$$
  \frac{x}{1+x} - x \;=\; -\frac{x^2}{1+x},
  \qquad
  \Bigl|\frac{x}{1+x} - x\Bigr| \;\leq\; x^2 \;=\; \hbar_q^4\,(\lambda_k^{(q)})^2.
$$
Squaring, multiplying by $c_k^2$ and summing over modes gives, by Parseval, $\|T(\rho) - \hbar_q^2\Delta_q\rho\| \leq \hbar_q^4\|\Delta_q^2\rho\|$.

**Step 4: The series.** For $0 \leq x < 1$ the geometric series gives $\sum_{n \geq 1} (-1)^{n+1} x^n = x/(1+x)$. For $x \geq 1$ the terms $x^n$ do not tend to $0$, so $\sum_{n\geq 1} x^n$ diverges. The formal check is `QOU.Observations.BraneTowerResolvent.brane_tower_q_laplacian_decay`, which proves items 1 and 2 in the coordinates $c_k$ (as inequalities between sums of squares) and item 3 mode by mode. $\square$
