The restriction is visible in one basis. In the seminormal basis of $V_{(2,1)}$ the generator $\sigma_1$ of $H_2(q)$ is diagonal, with the two different eigenvalues $q$ and $-q^{-1}$, so each basis vector spans one of the two one-dimensional representations. The other generator $\sigma_2$ mixes the two lines, and the size of the mixing is the number $b$.

*The restriction.* The two one-dimensional representations of $H_2(q)$ are $V_{(2)}$, where $\sigma_1$ acts by $q$, and $V_{(1,1)}$, where it acts by $-q^{-1}$. They are different, because $q + q^{-1} \neq 0$. Let $K$ be the ground ring, with $b$ adjoined if necessary, and realise $V_{(2,1)}$ in the seminormal basis $\{v_{T_1}, v_{T_2}\}$, indexed by the two standard tableaux of shape $(2,1)$: the entry $2$ is in the first row of $T_1$ and in the second row of $T_2$. In this basis $\sigma_1$ is diagonal, $\sigma_1 v_{T_1} = q\,v_{T_1}$ and $\sigma_1 v_{T_2} = -q^{-1} v_{T_2}$. So $K v_{T_1} \cong V_{(2)}$ and $K v_{T_2} \cong V_{(1,1)}$ as $H_2$-modules, and $V_{(2,1)}\!\downarrow_{H_2} = V_{(2)} \oplus V_{(1,1)}$.

*Coupling and decoupling.* The generator $\sigma_2$ acts by
$$
  \sigma_2 \mapsto \begin{pmatrix} a_\rho & b \\ b & a_{-\rho} \end{pmatrix}, \qquad \rho = -2, \qquad
  a_{-2} = -\frac{q^{-2}}{[2]_q}, \quad a_{2} = \frac{q^{2}}{[2]_q} ,
$$
where $\rho$ is the axial distance. The two values are $h/(1 - q^{-2\rho})$ with the common factor $h$ cancelled, so they exist as soon as $[2]_q$ is a unit.

These matrices do satisfy the relations of $H_3(q)$. The trace of $\sigma_2$ is $a_{-2} + a_2 = (q^2 - q^{-2})/[2]_q = h$. Its determinant is $-1$ exactly when $b^2 = a_\rho a_{-\rho} + 1$, which is the displayed formula for $b$. By the Cayley–Hamilton theorem $\sigma_2^2 = h\sigma_2 + 1$, and the same holds for $\sigma_1$. For the braid relation, $\sigma_1\sigma_2$ has determinant $1$ and trace $q\,a_{-2} - q^{-1} a_2 = -(q^{-1} + q)/[2]_q = -1$, so $(\sigma_1\sigma_2)^2 = -\sigma_1\sigma_2 - 1$. Multiplying by $\sigma_2^{-1} = \sigma_2 - h$ on the right gives $\sigma_1\sigma_2\sigma_1 = h - \sigma_1 - \sigma_2$. Multiplying the same identity by $\sigma_1^{-1} = \sigma_1 - h$ on the left gives $\sigma_2\sigma_1\sigma_2 = h - \sigma_1 - \sigma_2$, the same element.

A line $K v_{T_i}$ is an $H_3$-submodule if and only if it is
stable under $\sigma_1$ and $\sigma_2$. It is always $\sigma_1$-stable,
and it is $\sigma_2$-stable exactly when the off-diagonal entry in its
column vanishes. Both off-diagonal entries equal $b$. Hence the two
$H_2$-channels are $H_3$-submodules, that is, they decouple, if and
only if $b = 0$.

*Frobenius reciprocity.* For any ring extension $B \subset A$, restriction is left adjoint to coinduction $\mathrm{Coind}\,W = \mathrm{Hom}_B(A, W)$: a $B$-map $\mathrm{Res}\,V \to W$ corresponds to the $A$-map $v \mapsto (a \mapsto f(av))$. This needs no semisimplicity, so $\mathrm{Hom}_{H_2}(\mathrm{Res}\,V_{(2,1)}, W) \cong \mathrm{Hom}_{H_3}(V_{(2,1)}, \mathrm{Coind}\,W)$. The left side is computed directly. An $H_2$-map $f \colon \mathrm{Res}\,V_{(2,1)} \to V_{(2)}$ intertwines $\sigma_1$, so $q f(v_{T_2}) = -q^{-1} f(v_{T_2})$, that is $(q + q^{-1}) f(v_{T_2}) = 0$. Since $[2]_q \neq 0$ in an integral domain, $f(v_{T_2}) = 0$, and $f$ is fixed by the free value $f(v_{T_1})$. So the space has rank $1$, and the same argument with $W = V_{(1,1)}$, now killing $v_{T_1}$, gives rank $1$ again. Each one-dimensional irreducible representation of $H_2(q)$ therefore occurs exactly once in the restriction. $\square$
