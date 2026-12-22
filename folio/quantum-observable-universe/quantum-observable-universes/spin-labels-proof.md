First take $q$ not a root of unity. By hypothesis $\mathbf{C} \simeq \mathrm{Rep}(\mathrm{SU}_q(2))$ is the category of finite-dimensional type-$1$ modules of $U_q(\mathfrak{sl}_2)$, which is semisimple for such $q$. For such $q$ the simple type-$1$ modules are, up to isomorphism, the highest-weight modules $V_j$, $j \in \tfrac12\mathbb{Z}_{\ge 0}$, with $V_j$ of dimension $2j+1$ and weights $q^{2j}, q^{2j-2}, \ldots, q^{-2j}$ \cite[Ch.~VI]{kassel1995}; under $\tau$ this dimension is $\dim \tau(V_j) = 2j + 1$, while the quantum dimension is $[2j+1]_q$.

The reason is short. A type-$1$ module is the sum of its $K$-eigenspaces, with eigenvalues powers of $q$. In a finite-dimensional simple one $E$ is nilpotent, since it multiplies a $K$-eigenvalue by $q^2$ and the powers of $q$ are distinct; so there is $w \neq 0$ with $Ew = 0$ and $Kw = \lambda w$, $\lambda = q^m$. The commutation relation gives
$$
  E F^{l+1} w \;=\; [l+1]_q\, \frac{q^{-l}\lambda - q^{l}\lambda^{-1}}{q - q^{-1}}\, F^l w .
$$
Let $N$ be the last exponent with $F^N w \neq 0$. Taking $l = N$ makes the left side $0$, so $\lambda^2 = q^{2N}$ and $\lambda = q^N$. The vectors $w, Fw, \ldots, F^N w$ have distinct weights and span a submodule, so they are a basis: the module is $V_{N/2}$. Conversely, in $V_{N/2}$ the coefficients above are non-zero for $l < N$, so from any non-zero submodule one climbs with $E$ to $w$ and descends with $F$ to everything, and $V_{N/2}$ is simple.

At $q = 1$ the hypothesis is $\mathbf{C} \simeq \mathrm{Rep}(\mathrm{SU}(2))$, and the same classification is that of the irreducible representations of $\mathrm{SU}(2)$, equivalently the finite-dimensional simple $U(\mathfrak{sl}_2)$-modules \cite[Ch.~V]{kassel1995}.

Since $j \mapsto 2j + 1$ is injective, $V_{1/2}$ is the only simple object of dimension $2$, so the fundamental object is $V = V_{1/2}$. By the Clebsch--Gordan rule $V_{1/2} \otimes V_{1/2} \cong V_0 \oplus V_1$, and $V^* \cong V$, so $\mathrm{End}(V) \cong V \otimes V^* \cong \mathbf{1} \oplus V_1$. The adjoint object $\mathrm{Ad}(A)$ is the complement of the unit in $\mathrm{End}(V)$, hence $\mathrm{Ad}(A) \cong V_1$, of dimension $3$. The symplectic form $\epsilon\colon \Lambda^2 V \to \mathbf{1}$ of axiom (iii) is the projection onto the summand $V_0$, which occurs once, so it is unique up to scalar.

The dimension bookkeeping is checked directly: $j \mapsto 2j + 1$ is injective, so $V_{1/2}$ is the only label of dimension $2$, the adjoint label has dimension $3$, and $2 \cdot 2 = 1 + 3$. $\square$
