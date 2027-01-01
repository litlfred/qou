A tensor in $M \otimes N$ is fixed by $S_n$ exactly when a permutation applied to the first factor can be moved, as its inverse, to the second. The group algebra is a product of matrix algebras, so this rule can be tested on matrix units. It then says that a fixed tensor is known as soon as one corner of it is known in each block, and that the corners can be chosen freely. The corner of the block $\lambda$ is $\mathbb{S}_\lambda(A) \otimes \mathbb{S}_\lambda(B)$.

*Setting.* Let $\Lambda = R[S_n]$. By [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion) (ii) at $q = 1$, where the sums are the integers $2, \dots, n$, one has $\Lambda \cong \prod_\lambda \mathrm{End}_R(V_\lambda)$. Let $v_i$ be the basis of $V_\lambda$, indexed by the standard tableaux of shape $\lambda$, and let $e_{ij} \in \Lambda$ be the matrix units of the block $\lambda$, so that $e_{ij} v_j = v_i$. Fix one index $b$ for each $\lambda$. For a $\Lambda$-module $M$ the map $f \mapsto f(v_b)$ is an isomorphism $\mathrm{Hom}_\Lambda(V_\lambda, M) \cong e_{bb} M$, with inverse $x \mapsto (v_i \mapsto e_{ib} x)$.

*Step 1: inversion of permutations is the transpose, up to units.* Let $x \mapsto x^*$ be the $R$-linear map of $\Lambda$ with $g^* = g^{-1}$ for $g \in S_n$. It reverses products. It fixes every transposition, hence the commuting Jucys--Murphy sums $Z_k = \sum_{j<k} (j\,k)$. The idempotents $e_{ii}$ are polynomials in the $Z_k$, by the interpolation in the proof of the criterion, so $e_{ii}^* = e_{ii}$. Therefore $e_{ij}^* = (e_{ii} e_{ij} e_{jj})^*$ lies in $e_{jj} \Lambda e_{ii} = R\, e_{ji}$, say $e_{ij}^* = c_{ij}\, e_{ji}$. Applying $*$ to $e_{ij} e_{jk} = e_{ik}$ gives $c_{ij} c_{jk} = c_{ik}$, and $c_{ii} = 1$. So every $c_{ij}$ is a unit, and with $w_i = c_{ib}$ one has $c_{ij} = w_i w_j^{-1}$ and $w_b = 1$.

*Step 2: fixed tensors in a product of two modules.* Let $M$ and $N$ be $\Lambda$-modules and let $S_n$ act on $M \otimes N$ by $g \otimes g$. A tensor $t$ is fixed if and only if $(g \otimes 1) t = (1 \otimes g^{-1}) t$ for all $g$, which by linearity is
$$
  (x \otimes 1)\, t = (1 \otimes x^*)\, t \qquad \text{for all } x \in \Lambda. \tag{$*$}
$$
The claim is that
$$
  \Phi : \bigoplus_\lambda \mathrm{Hom}_\Lambda(V_\lambda, M) \otimes \mathrm{Hom}_\Lambda(V_\lambda, N) \to (M \otimes N)^{S_n}, \qquad
  f \otimes g \mapsto \sum_i w_i^{-1} f(v_i) \otimes g(v_i),
$$
is an isomorphism. The sum is fixed: applying $e_{jk} \otimes 1$ to it gives $w_k^{-1} f(v_j) \otimes g(v_k)$, and applying $1 \otimes e_{jk}^* = c_{jk}\, (1 \otimes e_{kj})$ gives $c_{jk} w_j^{-1} f(v_j) \otimes g(v_k)$, which is the same; matrix units of the other blocks give $0$ on both sides.

For the inverse, send a fixed tensor $t$ to its corners $t_\lambda = (e_{bb} \otimes e_{bb}) t$, one for each $\lambda$. They lie in $e_{bb} M \otimes e_{bb} N$, which is a direct summand of $M \otimes N$ and is the $\lambda$-term of the left side. The corner of $\Phi(f \otimes g)$ is $w_b^{-1} f(v_b) \otimes g(v_b)$, so the corners recover the element that $\Phi$ started from. Conversely, write $t = \sum_{\lambda, i} (e_{ii} \otimes 1) t$ and $e_{ii} = e_{ib} e_{bi}$. By $(*)$,
$$
  (e_{ii} \otimes 1)\, t = (e_{ib} \otimes 1)(1 \otimes e_{bi}^*)\, t = c_{bi}\, (e_{ib} \otimes e_{ib})\, t = w_i^{-1} (e_{ib} \otimes e_{ib})\, t_\lambda ,
$$
because $e_{ib} = e_{ib} e_{bb}$. The sum over $i$ and $\lambda$ says that $t$ is $\Phi$ of its corners. So $\Phi$ is bijective.

*Step 3: part (i).* Rearranging the factors identifies $(A \otimes B)^{\otimes n}$ with $A^{\otimes n} \otimes B^{\otimes n}$, and a permutation of the $n$ factors $A \otimes B$ becomes the same permutation on both sides. Step 2 with $M = A^{\otimes n}$ and $N = B^{\otimes n}$ is the decomposition. A linear map $\varphi : A \to A'$ acts on $\mathbb{S}_\lambda(A)$ by $f \mapsto \varphi^{\otimes n} \circ f$, and similarly for $B$. The basis $v_i$ and the units $w_i$ do not depend on $A$ and $B$, so the formula for $\Phi$ commutes with these maps.

*Step 4: part (ii).* By the setting, $\mathbb{S}_\lambda(R^d) \cong e_{bb} (R^d)^{\otimes n}$. This is the module that [the dimension formula](#meqou-foundations:prop:weyl-module-dimension) (ii) describes at $q = 1$, where $\sigma_i$ exchanges two neighbouring factors. It is free, and its rank is the number of semistandard tableaux.

*Step 5: part (iii).* The number of semistandard tableaux is $\prod_{\square} (d + c(\square))/h(\square)$. For $\lambda = (3)$ it is $d(d+1)(d+2)/6$, which is $4$ for $d = 2$ and $10$ for $d = 3$. For $\lambda = (2,1)$ it is $(d-1)d(d+1)/3$, which is $2$ and $8$. For $\lambda = (1^3)$ it is $d(d-1)(d-2)/6$, which is $0$ and $1$. By (i) the rank of the symmetric tensors is $40 + 16 + 0 = 56$, in agreement with the count $\binom{8}{3}$ of monomials of degree $3$ in six variables. $\square$
