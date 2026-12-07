Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) with fundamental source object $V_0$ whose transcribed fibre $\tau(V_0) \cong R^n$ is free of finite rank $n$.

1. **(Classical specialization forces $n = 2$ without assuming unitarity)** Suppose $(\mathbf{C}, A, \tau)$ admits a specialization $q \mapsto 1$ along $\varphi_1 \colon R \to S$ to a nonzero commutative ring $S$ at which the transcribed braiding $\tau_1(\beta_{V_0,V_0})$ on $S^n \otimes_S S^n$ specializes to the symmetric tensor flip $\mathrm{swap}_{S^n,S^n}$. Because the antisymmetric volume quotient $\tau_1(\Lambda^2 V_0) \cong S$ has rank $1$ while the classical exterior square $\Lambda^2_S(S^n)$ has rank $\binom{n}{2} = n(n - 1)/2$, one has $n(n - 1) = 2$, forcing $n = 2$ and $\operatorname{rank}\tau(V_k) = k + 1$ for all $k \ge 0$. All higher-rank non-unitary Temperley--Lieb fibre functors ($n \ge 3$; \cite{bichon2003}) are thereby excluded without assuming an inner product.
2. **(Rational emergent unitarity at rank $2$)** Over any ordered field $K$ with $q \in K$, $q > 0$, and $q \neq 1$, let $E = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \in \mathrm{GL}_2(K)$ be any rank-$2$ duality matrix satisfying Bichon's Temperley--Lieb loop equation $\operatorname{Tr}(E^{-1} E^{\mathsf{T}}) = -(q + q^{-1})$, equivalently $2ad - b^2 - c^2 = -(q + q^{-1})(ad - bc)$ (\cite{bichon2003}). Then:
   $$
     (b - c)^2 \;=\; \frac{(q + 1)^2}{q}(ad - bc),
     \qquad
     ad - bc \;=\; q\left(\frac{b - c}{q + 1}\right)^2 > 0,
   $$
   and the symmetric part $E + E^{\mathsf{T}}$ has strictly negative determinant and exact-square discriminant in $K$:
   $$
     \det(E + E^{\mathsf{T}}) \;=\; 4(ad - bc) - (b - c)^2 \;=\; -\left(\frac{q - 1}{q + 1}(b - c)\right)^2 < 0,
     \qquad
     (b + c)^2 - 4ad \;=\; \left(\frac{q - 1}{q + 1}(b - c)\right)^2 > 0.
   $$
   Consequently, without adjoining any square root to $K$, there exists an explicit rational change-of-basis matrix $G \in \mathrm{GL}_2(K)$ satisfying
   $$
     G^{\mathsf{T}} E G \;=\; E_{\mathrm{std}} \;:=\; \begin{pmatrix} 0 & 1 \\ -q^{-1} & 0 \end{pmatrix},
   $$
   and the induced symmetric metric $H := (G G^{\mathsf{T}})^{-1} \in \mathrm{GL}_2(K)$ is strictly positive-definite ($v^{\mathsf{T}} H v > 0$ for all $0 \neq v \in K^2$) with $E_{\mathrm{std}}^2 = -q^{-1} I_2$ and $q\,\operatorname{Tr}(E_{\mathrm{std}}^{\mathsf{T}} E_{\mathrm{std}}) = q + q^{-1}$. Positive-definite fibre unitarity ([inner-product preservation](#lem:su2-emergence-dagger-unitarity)) therefore emerges algebraically from the rank-$2$ loop equation rather than entering as an independent axiom.
3. **(Rank two from polynomial growth, no specialization)** Under [named choice N46](#conj:fibre-polynomial-growth), that the fibre ranks $d_k = \operatorname{rank}\tau(V_k)$ of the simple objects grow at most polynomially in $k$, one has $n = 2$ and $\operatorname{rank}\tau(V_k) = k + 1$. No parameter $q$, classical limit or inner product enters.
