*Let $N \geq 3$ and $q = e^{i\pi/N}$, and let $\mathbf{V}_0, \ldots, \mathbf{V}_{N-2}$ and $S$ be the simple objects and the matrix of [the modularity proposition](#prop:observable-mtc-modular). Write $d_i = (-1)^i [i+1]_q$ for the dimension of $\mathbf{V}_i$ and $\theta_i = (-1)^i\, t^{\,i(i+2)}$, with $t = e^{i\pi/(2N)}$, for its twist. Put $D^2 = \sum_l d_l^2$ and $p = \sum_l \theta_l d_l^2$. All sums run over $0, \ldots, N-2$.*

1. ***(Fusion rules.)*** $\mathbf{V}_i \otimes \mathbf{V}_j \cong \bigoplus_l N_{ij}^{\,l}\, \mathbf{V}_l$. *Here $N_{ij}^{\,l} = 1$ if $|i - j| \leq l \leq \min(i + j,\; 2N - 4 - i - j)$ and $i + j + l$ is even, and $N_{ij}^{\,l} = 0$ otherwise.*
2. ***(Verlinde formula.)***

$$
  N_{ij}^{\,m} = \frac{1}{D^2} \sum_{l} \frac{S_{li}\, S_{lj}\, S_{lm}}{d_l} .
$$

3. ***(Relations of $\mathrm{SL}_2(\mathbb{Z})$.)*** *The numbers $D^2$ and $p$ are not zero, and*

$$
  \sum_l S_{il} S_{lj} = D^2\, \delta_{ij}, \qquad
  \theta_i \theta_j \sum_l S_{il}\, \theta_l\, S_{lj} = p\, S_{ij}, \qquad
  p \sum_l \theta_l^{-1} d_l^2 = D^2 .
$$

4. ***(Dimension in genus $g$.)*** *Let $\mathcal{N}_g$ be the sum, over all $i_1, \ldots, i_g$, of the dimensions of $\mathrm{Hom}\bigl(\emptystrand,\, (\mathbf{V}_{i_1} \otimes \mathbf{V}_{i_1}) \otimes \cdots \otimes (\mathbf{V}_{i_g} \otimes \mathbf{V}_{i_g})\bigr)$. Then for $g \geq 1$*

$$
  \mathcal{N}_g = \sum_l \left( \frac{D^2}{d_l^2} \right)^{g-1} .
$$

*This is $2^g$ for $N = 3$ and $2^{g-1}(2^g + 1)$ for $N = 4$. For $g = 4$ the values at $N = 3, 4, 5, 6$ are $16$, $136$, $800$ and $3611$.*

*Items 2 to 4 hold for every modular category whose simple endomorphism rings reduce to scalars and whose global dimension $D^2$ and Gauss sum $p$ are invertible in the base ring, with the multiplicities, dimensions, twists and Hopf links of its simple objects. In general the dual $\mathbf{V}_{j^*}$ takes the place of $\mathbf{V}_j$ in one slot: the first sum in item 3 is $D^2$ when $i = j^*$ and $0$ otherwise, the second has $S_{l j^*}$ on the left, item 2 has $S_{l m^*}$, and item 4 counts $\mathrm{Hom}\bigl(\emptystrand, \bigotimes_{k} (\mathbf{V}_{i_k} \otimes \mathbf{V}_{i_k^*})\bigr)$. With $\mathbf{V}_{i_k} \otimes \mathbf{V}_{i_k}$ the count differs: in the pointed $\mathbb{Z}/3$ modular category at $g = 1$ it is $1$, while the formula gives $3$.*
