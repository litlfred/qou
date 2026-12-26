*Let $I$ be a finite index set.*

1. *(Flatness in a ring of operators.) Let $S$ be a commutative algebra over a commutative ring $R$, with elements $z_i$ and $u_{ij}$ ($i, j \in I$) such that $u_{ij}(z_i - z_j) = 1$ for $i \ne j$, and $R$-linear derivations $\partial_i$ of $S$ with $\partial_i z_j = \delta_{ij}$. Let $E$ be a ring with a ring homomorphism $s \mapsto \bar s$ from $S$ to $E$, and elements $d_i$, $h$ and $x_{ij}$ ($i, j \in I$) such that*
   - *$d_i\, \bar s = \bar s\, d_i + \overline{\partial_i s}$ for all $s \in S$, and $d_i d_j = d_j d_i$;*
   - *the $x_{ij}$ satisfy the $\mathfrak{gl}$ relations $x_{ij} x_{kl} - x_{kl} x_{ij} = \delta_{jk}\, x_{il} - \delta_{li}\, x_{kj}$, and commute with every $\bar s$ and every $d_i$;*
   - *$h$ commutes with every $d_i$, every $\bar s$ and every $x_{ij}$.*

   *Put $K_{ij} = x_{ij} x_{ji} + x_{ji} x_{ij}$ and*
$$
  \nabla_i \;=\; d_i \;-\; h \sum_{j \ne i} \bar u_{ij}\, K_{ij} .
$$
   *Then $\nabla_i \nabla_j = \nabla_j \nabla_i$ for all $i, j \in I$.*

2. *(The hypotheses are met.) Let $R$ be a commutative ring, $n \ge 0$, and $S_n = R[z_1, \dots, z_n]\bigl[\prod_{i \ne j}(z_i - z_j)^{-1}\bigr]$, the functions on the configuration space of $n$ distinct points, with $u_{ij} = (z_i - z_j)^{-1}$ and the partial derivatives $\partial_i$. On $S_n^{\,n}$ let $d_i$ apply $\partial_i$ to each component, let $x_{ij}$ be the matrix unit $e_{ij}$ acting pointwise, and let $h \in R$ act by multiplication. Then for every $h \in R$ the connection $\nabla_i = \partial_i - h \sum_{j \ne i} (z_i - z_j)^{-1} K_{ij}$ on $S_n^{\,n}$, the $R^n$-valued functions on the configuration space, is flat: $\nabla_i \nabla_j = \nabla_j \nabla_i$.*

Here $K_{ij}$ is the Casimir $\kappa_\alpha = e_\alpha f_\alpha + f_\alpha e_\alpha$ of the root $\alpha = \varepsilon_i - \varepsilon_j$, with $e_\alpha = x_{ij}$ and $f_\alpha = x_{ji}$, which is the normalisation of the [branch-point monodromy of the colour tube](#def:colour-tube-casimir-monodromy) for roots with $\langle \alpha, \alpha \rangle = 2$. So $\nabla$ is the Casimir connection of $\mathfrak{gl}_n$ on the complement of the diagonals. Its flatness is the type-A case of the theorem of Toledano Laredo \cite{toledano-laredo2000}; the integrability argument is the one for the Knizhnik–Zamolodchikov connection \cite{kohno1987}. The statement is ring-first: no field, no analysis, and any number $|I|$ of points.
