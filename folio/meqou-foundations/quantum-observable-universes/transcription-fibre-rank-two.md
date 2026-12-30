Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) with fundamental source object $V_{\mathrm f}$ whose transcribed fibre $\tau(V_{\mathrm f}) \cong R^n$ is free of finite rank $n$.

1. **(Classical specialization forces $n = 2$)** Suppose $(\mathbf{C}, A, \tau)$ admits a specialization $q \mapsto 1$ along $\varphi_1 \colon R \to S$ to a nonzero commutative ring $S$ at which the transcribed braiding $\tau_1(\beta_{V_{\mathrm f},V_{\mathrm f}})$ on $S^n \otimes_S S^n$ specializes to the symmetric tensor flip $\mathrm{swap}_{S^n,S^n}$, and assume that the antisymmetric volume quotient is formed compatibly with this base change, so that $\tau_1(\Lambda^2 V_{\mathrm f})$ is the classical exterior square $\Lambda^2_S(S^n)$, free of rank $\binom{n}{2} = n(n-1)/2$. Since the volume constraint makes the same quotient isomorphic to $S$, of rank $1$, one has $\binom{n}{2} = 1$, which holds if and only if $n = 2$. No inner product is assumed.
2. **(Standard form and emergent unitarity at rank $2$)** Let $R$ be a commutative ring, $q \in R^{\times}$, and let $E = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \in \mathrm{GL}_2(R)$ be a rank-$2$ duality matrix satisfying Bichon's Temperley--Lieb loop equation $\operatorname{Tr}(E^{-1} E^{\mathsf{T}}) = -(q + q^{-1})$, equivalently $2ad - b^2 - c^2 = -(q + q^{-1})(ad - bc)$ (\cite{bichon2003}). Then
   $$
     q\,(b - c)^2 \;=\; (q + 1)^2 (ad - bc),
     \qquad
     q\,\bigl((b + c)^2 - 4ad\bigr) \;=\; (q - 1)^2 (ad - bc) .
   $$
   Suppose also that $q^2 - 1$ is a unit, and let $L = \ker(E + q^{-1}E^{\mathsf T})$ and $L' = \ker(E^{\mathsf T} + q^{-1}E)$ in $R^2$. Then $R^2 = L \oplus L'$, and there is a change of basis $G \in \mathrm{GL}_2(R)$ with
   $$
     G^{\mathsf{T}} E G \;=\; E_{\mathrm{std}} \;:=\; \begin{pmatrix} 0 & 1 \\ -q^{-1} & 0 \end{pmatrix}
   $$
   if and only if $L$ is free of rank one. This is always the case when $R$ is a local ring, in particular a field, or a principal ideal domain. No square root is adjoined.

   If moreover $R$ is linearly ordered, the metric $H := (G G^{\mathsf{T}})^{-1}$ is positive definite: $v^{\mathsf{T}} H v > 0$ for all $0 \neq v \in R^2$. Positive-definite fibre unitarity ([inner-product preservation](#lem:su2-emergence-dagger-unitarity)) therefore emerges algebraically from the rank-$2$ loop equation rather than entering as an independent axiom.
3. **(Rank two from polynomial growth or a Noetherian vacuum algebra, no specialization)** Suppose the simple objects $W_k$, with $W_0 = \emptystrand$ and $W_1 = V_{\mathrm f}$ the fundamental object, satisfy the Clebsch--Gordan rule $W_1 \otimes W_{k+1} \cong W_k \oplus W_{k+2}$, so that the fibre ranks $d_k = \operatorname{rank}\tau(W_k)$, which are additive and multiplicative under $\tau$, obey $d_0 = 1$, $d_1 = n$ and $d_{k+2} = n\,d_{k+1} - d_k$. Then $n = 2$ and $\operatorname{rank}\tau(W_k) = k + 1$ under either of the following conditions:
   - the ranks $d_k$ grow at most polynomially in $k$ ([N46](#conj:fibre-polynomial-growth)). For $w = \tau(\eta)$ this is axiom N0 of a [quantum observable universe](#def:quantum-observable-universe), because $d_k$ is the rank of the vacuum algebra in degree $k$;
   - $R \ne 0$ and, for some $w \in \tau(V_{\mathrm f}) \otimes \tau(V_{\mathrm f})$, the ring $R\langle \tau(V_{\mathrm f})\rangle/(w)$ is Noetherian.

   The second condition can be met. Let $R$ be a nonzero commutative Noetherian ring, $M$ a free $R$-module of rank $n$, and $w = \sum_{i,j} E_{ij}\, x_i \otimes x_j \in M \otimes M$ with $E$ invertible. Then $R\langle x_1, \dots, x_n\rangle/(\sum_{i,j} E_{ij}\, x_i x_j)$ is left and right Noetherian if and only if $n \le 2$. Over a field this is a theorem of Zhang \cite{zhang1998}. No parameter $q$, classical limit or inner product enters.

**Remark (not part of the proved statement).** The base-change hypothesis of item 1 is not a consequence of the axioms: the Temperley--Lieb category has [fibre functors of every rank $n \ge 3$](#prop:fibre-functors-from-forms), over every ring and for every loop value $\delta$. A unitary one has $n \le |\delta|$, so for $|\delta| < 3$ none of rank $n \ge 3$ is unitary. Where the hypothesis holds, item 1 excludes them by the size of the exterior square at $q = 1$ rather than by a positivity test. Once $n = 2$, the ranks $\operatorname{rank}\tau(W_k) = k + 1$ of the simple objects follow from the Clebsch--Gordan recurrence, as in item 3.
