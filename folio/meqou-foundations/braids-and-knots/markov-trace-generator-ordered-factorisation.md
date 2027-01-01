*Let $T$ be a disjoint-block multiplicative Markov trace with parameter $z$ on an Iwahori--Hecke algebra $A$ over a commutative ring $R$ ([Jones--Markov trace](#thm:jones-markov-trace)). For any layered chain word assembled from disjoint single-generator blocks $b_k$ and affine link letters $\sigma_{m_k} + d_k$ in strictly increasing generator order, with trailing block $\mathrm{last}$, the Markov trace factors exactly:*

$$
  T.\mathrm{tr}\bigl(\mathrm{chainWord}(L, \mathrm{last})\bigr)
  = \Bigl(\prod_{(b, m, d) \in L} T.\mathrm{tr}(b)\Bigr)
    \cdot \Bigl(\prod_{(b, m, d) \in L} (z + d)\Bigr)
    \cdot T.\mathrm{tr}(\mathrm{last}).
$$

*In particular, when a braid word is grouped by generator in increasing order as $X_0 X_1 \cdots X_{m-1}$ with each single-generator factor reduced via [single-generator polynomial reduction](#prop:hecke-single-generator-polynomial-reduction) to $X_i = a_i \sigma_i + b_i$, its Markov trace evaluates as $\prod_{i=0}^{m-1} (z a_i + b_i)$. The generator-ordering hypothesis is essential: interleaved words such as $\sigma_1 \sigma_2 \sigma_1$ need not factor into per-crossing $z$ powers.*

Specifically, cyclicity regroups $\sigma_1\sigma_2\sigma_1$ to $\sigma_1^2\sigma_2$ with trace $(hz + 1)z = hz^2 + z \neq z^3$, while an interleaved word such as $(\sigma_1\sigma_2^{-1})^3$ cannot in general be regrouped at all. At each generator $\sigma_i$, each linear factor $c_j \sigma_i + d_j$ acts on the $(\sigma_i, 1)$ basis via the $2 \times 2$ transfer matrix $T_j = \begin{pmatrix} c_j(q - q^{-1}) + d_j & c_j \\ c_j & d_j \end{pmatrix}$, and the product $M_i$ of the matrices at $\sigma_i$ reads off $(a_i, b_i) = ((M_i)_{21}, (M_i)_{22})$ with trace factor $\hat V_i = z\,(M_i)_{21} + (M_i)_{22}$.
