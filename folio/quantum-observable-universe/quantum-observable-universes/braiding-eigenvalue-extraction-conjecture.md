Let $V$ be the :refterm[fundamental object]{#fundamental-object}, in the semisimple setting of [SU(2) emergence](#thm:su2-emergence) in which $V \otimes V = S^2 V \oplus \Lambda^2 V$ with $\Lambda^2 V \cong \mathbf{1}$. Then the braiding $c_{V,V}$ acts on $S^2 V$ by a scalar $\lambda_+$ and on $\Lambda^2 V$ by a scalar $\lambda_-$; in the Hecke normalisation $\lambda_+\lambda_- = -1$, with $q := \lambda_+$, the operator $T = \tau(c_{V,V})$ satisfies the Hecke relation

$$
  (T - q)(T + q^{-1}) = 0 ;
$$

and $c_{V,V}^2 = \mathrm{id}$ forces $q = 1$.

The scalar half, that such $\lambda_\pm$ make $q$ a unit with $\lambda_- = -q^{-1}$ and are the roots of the Hecke polynomial, is [braiding eigenvalue extraction](#prop:braiding-eigenvalue-extraction). The expected route is Schur's lemma: $S^2 V$ and $\Lambda^2 V$ are non-isomorphic simple objects, so $\mathrm{End}(V \otimes V)$ is two-dimensional and every endomorphism, $c_{V,V}$ included, acts on each summand by a scalar. For the fundamental representation of $U_q(\mathfrak{sl}_2)$ this is the standard computation of the $R$-matrix on $V_1 \otimes V_1$ \cite{kassel1995}.
