Let $R$ be a commutative ring.

*Then the following algebraic identities hold across the hierarchy from a generic finite-rank fundamental strand $Y = R^\iota$ to rank $2$, together with integer-arithmetic degree and jet-class identities at $g = 4$:*

1. **Generic rank-$k$ fundamental strand ($Y = R^\iota$, finite $\iota$).** For $v, \alpha \colon \iota \to R$, define the dual pairing $\langle \alpha, v \rangle = \sum_{i \in \iota} \alpha_i v_i$ and the rank-$1$ endomorphism $T_{v,\alpha}(w) = \langle \alpha, w \rangle\, v$ with coordinate kernel $(T_{v,\alpha})_{ij} = v_i \alpha_j$. Then $\operatorname{tr}(T_{v,\alpha}) = \langle \alpha, v \rangle$, $T_{v,\alpha} \circ T_{v,\alpha} = \langle \alpha, v \rangle\, T_{v,\alpha}$, and every $2 \times 2$ minor of $T_{v,\alpha}$ vanishes; in particular, on the incidence flag locus $\langle \alpha, v \rangle = 0$ every $T_{v,\alpha}$ is traceless and square-zero nilpotent ($T_{v,\alpha}^2 = 0$). For arbitrary finite $\iota, \kappa$, the multiplicative Segre tensor $(x \otimes y)_{ij} = x_i y_j$ has all $2 \times 2$ minors zero and is equivariant under bilinear coordinate-kernel actions $(f, g)$, while an additive split $\iota_1 \sqcup \iota_2$ decomposes both $\langle \alpha, v \rangle$ and the quadratic norm $s = \sum_i z_i^2$ additively. On any affine chart $z \colon \iota \to R$, the cleared generalized Cayley sphere and hyperboloid identities hold:
   $$
     (1 - s)^2 + \sum_{i \in \iota} (2 z_i)^2 = (1 + s)^2,
     \qquad
     (1 + s)^2 - \sum_{i \in \iota} (2 z_i)^2 = (1 - s)^2,
   $$
   normalizing to unit norm whenever $1 + s \in R^\times$ (sphere $S^{k-1}$) or $1 - s \in R^\times$ (hyperboloid $H^{k-1}$).
2. **Rank-$2$ collapse ($k = 2$, $V = R^2$).** The canonical symplectic form $\omega(u, v) = u_1 v_2 - u_2 v_1$ satisfies automatic self-incidence $\omega(v, v) = 0$. Composing the rank-$2$ diagonal Segre endomorphism with $J = \bigl(\begin{smallmatrix} 0 & 1 \\ -1 & 0 \end{smallmatrix}\bigr)$ maps $(u, v)$ identically onto the traceless element $\bigl(\begin{smallmatrix} -uv & u^2 \\ -v^2 & uv \end{smallmatrix}\bigr)$ on the Killing null conic $\det = -(h^2 + ef) = 0$ of the [exceptional divisor](#def:exceptional-divisor). Under the left/right action $(A, B) \cdot M = A M B^{\mathsf{T}}$ on $2 \times 2$ endomorphisms, $\det(A M B^{\mathsf{T}}) = \det(A)\det(M)\det(B)$, $(-I, -I)$ acts trivially, and right multiplication by $J$ intertwines $(A M B^{\mathsf{T}}) J = A (M J)\,\mathrm{adj}(B)$. Specializing $\iota = \mathrm{Unit}$ reduces $S^{k-1}$ and $H^{k-1}$ to the circle ($1 + z^2 \in R^\times$, compact chart) and hyperbola ($1 - z^2 \in R^\times$, split chart with $(1+z)+(1-z)=2$ and $(1-z)(1+z) = 1 - z^2$), each with multiplicative projective composition norms.
3. **Integer-arithmetic degree and jet-class identities at $g = 4$.** In $\mathbb{Z}$ and $\mathbb{N}$: for base Euler number $e_{\mathrm{Hopf}} = -1$ and $g = 4$ ($\chi = 2 - 2g = -6$), the degree-$3$ and degree-$6$ pullback products equal $3(-1) = -3$ and $6(-1) = -6 = 2(-3) = \chi$; the number of unordered $(2,3)$ coordinate splits of five coordinates is $\binom{5}{2} = 10$; and the polynomial $n(d + (n-1)(g-1))$ at $g = 4$ vanishes uniquely among integers $n > 0$ at $n = 2$ for $d = -3$ and at $n = 3$ for $d = -6$. (Geometrically on Bring's curve, which has two distinct $g^1_3$ pencils satisfying $g^1_3 + (g^1_3)' = K_{\mathcal{B}}$ rather than $2 g^1_3 = K_{\mathcal{B}}$, the integer $e = -3$ is minus the degree of a $g^1_3$ line bundle, not $K_{\mathcal{B}}^{-1/2}$.)

```tex
\[
\begin{tikzcd}[column sep=2.2em, row sep=2.5em]
  \substack{\text{Generic rank-}k\text{ strand } Y = R^k\\
    \mathbb{P}(Y) \cong \mathbb{P}^{k-1}_R,\; S^{k-1}\text{ / }H^{k-1}}
    \ar[r, "{\langle\alpha,v\rangle = 0}"]
    \ar[d, "{k = 2}"']
  & \substack{\text{Incidence flag }\mathbb{F}(1,k-1;Y)\\
    T_{v,\alpha}^2 = 0,\; 2\times 2\text{ minors} = 0}
    \ar[d, "{\omega(v,v) = 0}"]
  & \substack{\text{Strand decompositions}\\
    Y\otimes Y'\text{ (Segre)} \;\mid\; Y_p \oplus Y_r\text{ (split)}}
    \ar[d, "{(2,2)\text{-Segre} \;\mid\; (2,3)\text{-split}}"]
  \\
  \substack{\text{Rank-}2\text{ strand } V = R^2\\
    \mathbb{P}(V) = \mathbb{P}^1_R,\; 1 \pm z^2 \in R^\times}
    \ar[r, hook, "{(\cdot)J}"]
  & \substack{\text{Killing null conic } h^2 + ef = 0\\
    \subset \mathbb{P}(\mathrm{Ad}(V))}
  & \substack{\text{Integer arithmetic at }g = 4\\
    d = -3\;(n=2) \;\mid\; d = -6\;(n=3)}
\end{tikzcd}
\]
```

The Lean reference `generic_fundamental_strand_incidence_and_cayley_package` proves all polynomial and finite-sum identities of items 1 and 2 over an arbitrary commutative ring $R$ together with the $\mathbb{Z}$ and $\mathbb{N}$ arithmetic identities of item 3 (the localized unit-norm corollaries in items 1–2 are proved in `cayley_sphere_gen_unit`, `cayley_hyperboloid_gen_unit`, `cayley_circle_unit`, and `cayley_hyperbola_unit` in the same module); no Archimedean or spacetime identification is adopted here.
