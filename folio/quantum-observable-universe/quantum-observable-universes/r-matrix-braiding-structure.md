Let $k$ be a field with $2 \ne 0$, for example $\mathbb{C}$. Let $q = s^2$ with $s \in k^{\times}$ not a root of unity, and let $\mathcal{U} = \mathcal{U}_q(\mathfrak{su}(2))$ be the algebra over $k$ with the generators and relations of the [quantum group](#def:quantum-su2). Its coproduct is $\Delta(E) = E \otimes K + 1 \otimes E$, $\Delta(F) = F \otimes 1 + K^{-1} \otimes F$, $\Delta(K) = K \otimes K$. A finite-dimensional $\mathcal{U}$-module has *type $1$* if every eigenvalue of $K$ is an integer power of $q$.

A *weight algebra* is a $k$-algebra $X$ with an algebra map $\mathcal{U} \to X$ and orthogonal idempotents $P_a \in X$ for $a \in \mathbb{Z}$, finitely many of them nonzero, such that $\sum_a P_a = 1$, $K P_a = q^a P_a$, $E P_a = P_{a+2} E$ and $F P_a = P_{a-2} F$. For example, $\mathrm{End}(V)$ is one for every finite-dimensional module $V$ of type $1$. The completion $\mathcal{U} \hat{\otimes} \mathcal{U}$ is the algebra of families $x = (x_{X,Y})$, with $x_{X,Y} \in X \otimes Y$ for every pair of weight algebras, that are compatible with all maps of weight algebras. A map of weight algebras is an algebra map $X \to X'$ that respects the maps from $\mathcal{U}$ and carries $P_a$ to $P'_a$. The completions $\hat{\mathcal{U}}$ and $\mathcal{U} \hat{\otimes} \mathcal{U} \hat{\otimes} \mathcal{U}$ are defined in the same way with one and three algebras. The coproduct makes $X \otimes Y$ a weight algebra, with the weights added. On the completions $\Delta$, $\Delta \otimes \mathrm{id}$ and $\mathrm{id} \otimes \Delta$ are evaluation at $X \otimes Y$, at $(X \otimes Y, Z)$ and at $(X, Y \otimes Z)$.

1. The algebras $\mathcal{U}$, $\mathcal{U} \otimes \mathcal{U}$ and $\mathcal{U} \otimes \mathcal{U} \otimes \mathcal{U}$ embed in their completions, and $\Delta : \hat{\mathcal{U}} \to \mathcal{U} \hat{\otimes} \mathcal{U}$ extends the coproduct of $\mathcal{U}$.
2. The universal $R$-matrix $\mathcal{R} \in \mathcal{U} \hat{\otimes} \mathcal{U}$, with
$$
  \mathcal{R}_{X,Y} = \Bigl(\sum_{a,b} s^{ab}\, P_a \otimes P_b\Bigr) \sum_{n \ge 0} \frac{s^{n(n-1)} (q - q^{-1})^n}{[n]!}\, E^n \otimes F^n ,
$$
is invertible and satisfies
$$
  \mathcal{R}\,\Delta(x) = \Delta^{\mathrm{op}}(x)\,\mathcal{R} \quad (x \in \hat{\mathcal{U}}), \qquad (\Delta \otimes \mathrm{id})(\mathcal{R}) = \mathcal{R}_{13} \mathcal{R}_{23}, \qquad (\mathrm{id} \otimes \Delta)(\mathcal{R}) = \mathcal{R}_{13} \mathcal{R}_{12},
$$
and the Yang--Baxter equation
$$
  \mathcal{R}_{12}\mathcal{R}_{13}\mathcal{R}_{23}
  = 
  \mathcal{R}_{23}\mathcal{R}_{13}\mathcal{R}_{12}.
$$
3. Let $V$ be a finite-dimensional module of type $1$ and $n \ge 2$. The braid operator $\check{R} = P \circ \mathcal{R}$ on $V \otimes V$ (with $P$ the tensor swap) gives a representation of the :refterm[braid group]{#braid-group} $B_n$ on $V^{\otimes n}$, where $\sigma_i$ acts by $\check{R}$ on the factors $i$ and $i+1$.
4. For the two-dimensional simple module $V$ of type $1$, the operator $T = s\check{R}$ on $V \otimes V$ satisfies $T^2 = (q - q^{-1})\,T + 1$ and has the two eigenvalues $q$ and $-q^{-1}$, the Hecke channels.
