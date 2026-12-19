Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) with fundamental source object $V_{\mathrm f}$ whose transcribed fibre $\tau(V_{\mathrm f}) \cong R^n$ is free of finite rank $n$.

1. **(Classical specialization forces $n = 2$, conditional on [fibre-rank naturality](#conj:fibre-rank-naturality))** Suppose $(\mathbf{C}, A, \tau)$ admits a specialization $q \mapsto 1$ along $\varphi_1 \colon R \to S$ to a nonzero commutative ring $S$ at which the transcribed braiding $\tau_1(\beta_{V_{\mathrm f},V_{\mathrm f}})$ on $S^n \otimes_S S^n$ specializes to the symmetric tensor flip $\mathrm{swap}_{S^n,S^n}$, and assume that the antisymmetric volume quotient is formed compatibly with this base change, so that $\tau_1(\Lambda^2 V_{\mathrm f})$ is the classical exterior square $\Lambda^2_S(S^n)$, free of rank $\binom{n}{2} = n(n-1)/2$ (the antisymmetric channel rank of [fibre-rank naturality](#conj:fibre-rank-naturality)). Since the volume constraint makes the same quotient isomorphic to $S$, of rank $1$, one has $\binom{n}{2} = 1$, which holds if and only if $n = 2$. No inner product is assumed.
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
3. **(Rank two from polynomial growth, no specialization)** Suppose the simple objects $W_k$, with $W_0 = \mathbf{1}$ and $W_1 = V_{\mathrm f}$ the fundamental object, satisfy the Clebsch--Gordan rule $W_1 \otimes W_{k+1} \cong W_k \oplus W_{k+2}$, so that the fibre ranks $d_k = \operatorname{rank}\tau(W_k)$, which are additive and multiplicative under $\tau$, obey $d_0 = 1$, $d_1 = n$ and $d_{k+2} = n\,d_{k+1} - d_k$. If these ranks grow at most polynomially in $k$, then $n = 2$ and $\operatorname{rank}\tau(W_k) = k + 1$. The [Noetherian vacuum algebra](#def:quantum-observable-universe) (condition 3(b), former [N46](#conj:fibre-polynomial-growth)) forces $n = 2$ through cited steps: its degree-$k$ piece has rank $d_k$ (Zhang), a Noetherian graded ring has subexponential growth (Stephenson–Zhang), and subexponential growth already excludes $n \ge 3$. No parameter $q$, classical limit or inner product enters.

**Remark (not part of the proved statement).** The base-change hypothesis of item 1 is not a consequence of the axioms: the Temperley--Lieb fibre functors of \cite{bichon2003} exist in every rank $n \ge 2$ and are not unitary for $n \ge 3$. Where the hypothesis holds, item 1 excludes them by the size of the exterior square at $q = 1$ rather than by a positivity test. Once $n = 2$, the ranks $\operatorname{rank}\tau(W_k) = k + 1$ of the simple objects follow from the Clebsch--Gordan recurrence, as in item 3.
