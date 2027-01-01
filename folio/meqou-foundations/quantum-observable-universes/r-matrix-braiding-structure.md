Let $k$ be a commutative ring, let $s \in k^{\times}$ and $q = s^2$, and suppose that $q^n - 1$ is invertible for every $n \ge 1$. If $k$ is a field, for example $\mathbb{C}$, this says that $q$ is not a root of unity. Let $\mathcal{U} = \mathcal{U}_q(\mathfrak{su}(2))$ be the algebra over $k$ with the generators and relations of the [quantum group](#def:quantum-su2). Its coproduct is $\Delta(E) = E \otimes K + 1 \otimes E$, $\Delta(F) = F \otimes 1 + K^{-1} \otimes F$, $\Delta(K) = K \otimes K$. A $\mathcal{U}$-module, not necessarily finitely generated over $k$, has *type $1$* if $\prod_{a \in S} (K - q^a) = 0$ on it for some finite set $S$ of integers.

A *weight algebra* is a $k$-algebra $X$ with an algebra map $\mathcal{U} \to X$ and orthogonal idempotents $P_a \in X$ for $a \in \mathbb{Z}$, finitely many of them nonzero, such that $\sum_a P_a = 1$, $K P_a = q^a P_a$, $E P_a = P_{a+2} E$ and $F P_a = P_{a-2} F$. For example, $\mathrm{End}_k(V)$ is one for every module $V$ of type $1$. The completion $\mathcal{U} \hat{\otimes} \mathcal{U}$ is the algebra of families $x = (x_{X,Y})$, with $x_{X,Y} \in X \otimes Y$ for every pair of weight algebras, that are compatible with all maps of weight algebras. A map of weight algebras is an algebra map $X \to X'$ that respects the maps from $\mathcal{U}$ and carries $P_a$ to $P'_a$. The completions $\hat{\mathcal{U}}$ and $\mathcal{U} \hat{\otimes} \mathcal{U} \hat{\otimes} \mathcal{U}$ are defined in the same way with one and three algebras. The coproduct makes $X \otimes Y$ a weight algebra, with the weights added. On the completions $\Delta$, $\Delta \otimes \mathrm{id}$ and $\mathrm{id} \otimes \Delta$ are evaluation at $X \otimes Y$, at $(X \otimes Y, Z)$ and at $(X, Y \otimes Z)$.

1. The algebras $\mathcal{U}$, $\mathcal{U} \otimes \mathcal{U}$ and $\mathcal{U} \otimes \mathcal{U} \otimes \mathcal{U}$ embed in their completions, and $\Delta : \hat{\mathcal{U}} \to \mathcal{U} \hat{\otimes} \mathcal{U}$ extends the coproduct of $\mathcal{U}$.
2. The universal braiding element $\mathcal{R} \in \mathcal{U} \hat{\otimes} \mathcal{U}$, with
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
3. Let $V$ be a module of type $1$ and $n \ge 2$. The braid operator $\check{R} = P \circ \mathcal{R}$ on $V \otimes V$ (with $P$ the tensor swap) gives a representation of the :refterm[braid group]{#braid-group} $B_n$ on $V^{\otimes n}$, where $\sigma_i$ acts by $\check{R}$ on the factors $i$ and $i+1$. If $k$ is a field with $2 \ne 0$, then a finite-dimensional module has type $1$ as soon as every eigenvalue of $K$ in $k$ is an integer power of $q$.
4. Let $V = k v_0 \oplus k v_1$ be the module with $K v_0 = q v_0$, $K v_1 = q^{-1} v_1$, $E v_1 = v_0$, $F v_0 = v_1$ and $E v_0 = F v_1 = 0$. The operator $T = s\check{R}$ on $V \otimes V$ satisfies $T^2 = (q - q^{-1})\,T + 1$ and has eigenvectors $v_0 \otimes v_0$ and $v_0 \otimes v_1 - q^{-1} v_1 \otimes v_0$ with the eigenvalues $q$ and $-q^{-1}$, the Hecke channels.
