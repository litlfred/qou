*Let $T$ be a disjoint-block multiplicative Markov trace with parameter $z$ on an Iwahori--Hecke algebra $A$ over a commutative ring $R$ ([Jones--Markov trace](#thm:jones-markov-trace)). For any layered chain word assembled from disjoint single-generator blocks $b_k$ and affine link letters $\sigma_{m_k} + d_k$ in strictly increasing generator order, with trailing block $\mathrm{last}$, the Markov trace factors exactly:*

$$
  T.\mathrm{tr}\bigl(\mathrm{chainWord}(L, \mathrm{last})\bigr)
  = \Bigl(\prod_{(b, m, d) \in L} T.\mathrm{tr}(b)\Bigr)
    \cdot \Bigl(\prod_{(b, m, d) \in L} (z + d)\Bigr)
    \cdot T.\mathrm{tr}(\mathrm{last}).
$$

*In particular, when a braid word is grouped by generator in increasing order as $X_0 X_1 \cdots X_{m-1}$ with each single-generator factor reduced via [single-generator polynomial reduction](#prop:hecke-single-generator-polynomial-reduction) to $X_i = a_i \sigma_i + b_i$, its Markov trace evaluates as $\prod_{i=0}^{m-1} (z a_i + b_i)$. The generator-ordering hypothesis is essential: interleaved words such as $\sigma_1 \sigma_2 \sigma_1$ need not factor into per-crossing $z$ powers.*
