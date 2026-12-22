The idea is that $\Delta_q$ is built from operators that act on columns only, and each coefficient $D^j_{mn}$ is a weight vector for them. So $\Delta_q$ is diagonal in the Peter–Weyl basis. Its value is the same on all columns of one spin and different for different spins, and everything else follows from the fact that the coefficients are a basis.

Write $n = 2j$ and number the columns of $D^j$ by $k = j - (\text{column weight}) = 0, \dots, n$, as in the proof of [the Peter–Weyl theorem](#prop:quantum-peter-weyl). The operators act along the rows of $D^j$: $F$ takes column $k$ to column $k+1$, $E$ takes it back, and $K$ multiplies column $k$ by $q^{2k-n}$.

*Step 1: $\Delta_q$ is diagonal.* The composite $FE$ multiplies column $k$ by a scalar, which the relation between $E$ and $F$ on the chain $\alpha^n, F\alpha^n, F^2\alpha^n, \dots$ gives as $q^{2k-n-1}[k]_q[n+1-k]_q$. The factor $qK^{-1}$ removes the power of $q$, so $qK^{-1}FE$ multiplies column $k$ by $[k]_q[n+1-k]_q$.

*Step 2: the eigenvalue does not depend on the column.* From the definition of $[x]_q$,
$$
(q-q^{-1})^2\,[k]_q[n+1-k]_q = q^{n+1} + q^{-n-1} - q^{2k-n-1} - q^{n+1-2k}.
$$
The torus term of $\Delta_q$ multiplies column $k$ by $(q^{2k-n-1} + q^{n+1-2k} - q - q^{-1})/(q-q^{-1})^2$. In the sum the terms that contain $k$ cancel, and what remains is
$$
\lambda_n = \frac{q^{n+1} + q^{-n-1} - q - q^{-1}}{(q-q^{-1})^2} = [j]_q[j+1]_q .
$$
The torus term was chosen for this cancellation. It is what makes $\Delta_q$ one number on each spin.

*Step 3: the eigenspaces.* For $n \ne n'$,
$$
(q-q^{-1})^2(\lambda_n - \lambda_{n'}) = q^{-n-1}(q^{n-n'} - 1)(q^{n+n'+2} - 1) \ne 0 ,
$$
so different spins have different eigenvalues. The coefficients $D^j_{mn}$ are a basis of $A$. If $\Delta_qx = \lambda_nx$, then comparing coordinates in this basis shows that every coordinate of $x$ of another spin is $0$. So the eigenspace is spanned by the $(2j+1)^2$ coefficients of spin $j$, which are linearly independent.

*Step 4: invariance and symmetry.* A left or right translation takes $D^j_{mn}$ to a combination of coefficients of the same spin, on which $\Delta_q$ is the same scalar. So $\Delta_q$ commutes with translations. Coefficients of different spins are orthogonal, and the eigenvalues are real, so $\int_A(\Delta_qx)^\dagger y = \int_Ax^\dagger\,\Delta_qy$ holds on the basis, and therefore on $A$. $\square$
