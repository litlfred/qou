The idea is that an element of the form $FE + \phi(K, K^{-1})$ is completely
determined by the numbers it produces on highest-weight vectors, and the
eigenvalue condition fixes those numbers.

Let $v_j$ be a highest-weight vector of the spin-$j$ irrep $V_j$, so $E v_j = 0$
and $K v_j = \mu_j v_j$, with $\mu_j = q^{2j}$. Then $FE\,v_j = 0$, and
$$\bigl(FE + \phi(K, K^{-1})\bigr) v_j = \phi(\mu_j, \mu_j^{-1})\, v_j .$$
So if $C' = FE + \phi'(K, K^{-1})$ is another element with eigenvalue
$[j]_q[j+1]_q$ on every $V_j$, then
$\phi'(\mu_j, \mu_j^{-1}) = [j]_q[j+1]_q = \phi(\mu_j, \mu_j^{-1})$ for all
$j \ge 0$.

The difference $\psi = \phi' - \phi$ is a Laurent polynomial. Multiplying by a
large power of the variable turns it into an ordinary polynomial with the same
nonzero roots, and that polynomial vanishes at every $\mu_j$. Because $q$ is not
a root of unity, the points $\mu_j = q^{2j}$ are pairwise distinct, so the
polynomial has infinitely many roots in an integral domain and is zero. Hence
$\psi = 0$, $\phi' = \phi$, and $C' = C_q$.

The form hypothesis matters. The centre of $\mathcal{U}_q(\mathfrak{su}(2))$ is
the polynomial ring in $C_q$ (Joseph--Letzter; Kassel VI.4.9), so $C_q^2$ is
central but is not of the form $FE + \phi(K, K^{-1})$; centrality alone does not
single out $C_q$.
