The symmetric block is the one-dimensional representation on which every generator acts as $q$. Projecting onto it averages over the whole Hecke algebra with weights chosen so that multiplying by any generator only rescales the average by $q$. That property makes the square of the average a multiple of itself, and dividing by the multiple gives an idempotent. The divisor is a product of $q$-integers, which is where genericity of $q$ enters.

**The averaging element.** The Hecke algebra $H_N(q)$, with $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, has the [standard basis](#meqou-foundations:prop:hecke-standard-basis) $\{T_w\}_{w \in S_N}$: for each permutation $w$, $T_w$ is the product of the generators along any reduced word for $w$, and every reduced word gives the same element. Write $\ell(w)$ for the length of $w$ and set
$$
  x_N \;=\; \sum_{w \in S_N} q^{\ell(w)}\, T_w .
$$

**Each generator rescales it by $q$.** Fix $i$ and split $S_N$ into pairs $\{w, s_i w\}$ with $\ell(s_i w) = \ell(w) + 1$. Then $\sigma_i T_w = T_{s_i w}$, and by the quadratic relation $\sigma_i T_{s_i w} = \sigma_i^2 T_w = (q - q^{-1})T_{s_i w} + T_w$. Applied to the pair's contribution,
$$
  \sigma_i\bigl(q^{\ell}T_w + q^{\ell+1}T_{s_i w}\bigr)
  = q^{\ell+1}T_w + \bigl(q^{\ell} + q^{\ell+2} - q^{\ell}\bigr)T_{s_i w}
  = q\bigl(q^{\ell}T_w + q^{\ell+1}T_{s_i w}\bigr),
$$
with $\ell = \ell(w)$. Summing over the pairs gives $\sigma_i x_N = q\,x_N$, and pairing $\{w, w s_i\}$ instead gives $x_N\sigma_i = q\,x_N$ in the same way.

**Its square is a multiple of itself.** Since $T_w$ is a product of $\ell(w)$ generators, the previous step gives $T_w x_N = q^{\ell(w)} x_N$, and therefore
$$
  x_N^2 = \sum_w q^{\ell(w)}\,T_w x_N = P_N\, x_N,
  \qquad
  P_N = \sum_{w\in S_N} q^{2\ell(w)} = \prod_{k=1}^{N}\bigl(1 + q^2 + \cdots + q^{2(k-1)}\bigr) = q^{N(N-1)/2}\,[N]_q! .
$$
The product formula counts permutations by inversions: a permutation is built by inserting $k$ into a word on $1, \ldots, k-1$, and the $k$ possible positions create $0, 1, \ldots, k-1$ new inversions. Each factor equals $(q^{2k}-1)/(q^2-1) = q^{k-1}[k]_q$.

**The projector.** A product in a commutative ring is a unit exactly when every factor is, so $P_N$ is a unit exactly when every $1 + q^2 + \cdots + q^{2(k-1)}$ with $k \le N$ is. Over a field this holds for generic $q$, meaning that no $[k]_q$ with $k \le N$ is zero. Then
$$
  e_{\lambda,(N)} \;=\; P_N^{-1}\, x_N
$$
satisfies $e_{\lambda,(N)}^2 = P_N^{-2}\,P_N\,x_N = e_{\lambda,(N)}$. It is nonzero, since its coefficient on $T_{\mathrm{id}} = 1$ is $P_N^{-1}$. Every generator acts on its image as the scalar $q$, so it projects onto the one-row block $(N)$, which is the [assembly projector](#def:molecular-assembly-projector) for the target $\mu = (N)$. Conversely, if $c$ is a unit and $c\,x_N$ is idempotent, then $c^2 P_N x_N = c\,x_N$, and the coefficient of $1$ gives $c\,P_N = 1$.

**It is central and unique.** For every $a$ the product $a\,x_N$ is a multiple of $x_N$, because this holds for the generators, and the same is true of $x_N a$ with the same multiple; so $e_{\lambda,(N)}$ is central. If every generator acts on $a$ as $q$, then $x_N a = \sum_w q^{2\ell(w)} a = P_N\,a$, so $e_{\lambda,(N)}\,a = a$. If $E$ is another element with the stated properties, then $E = e_{\lambda,(N)}E = E\,e_{\lambda,(N)} = e_{\lambda,(N)}$.

**Every strand-partition.** The construction does not depend on $\lambda$. For any strand-partition $\lambda$ the generators of the [parabolic subalgebra](#def:parabolic-hecke-subalgebra) $H_\lambda(q)$ are among the $\sigma_i$, so they too act on $e_{\lambda,(N)}$ as $q$; the projector is compatible with every sub-unit decomposition. At $q = 1$ the element $x_N$ is the sum of all permutations and $P_N = N!$, which recovers the classical Young symmetriser of the one-row diagram. $\qquad\blacksquare$
