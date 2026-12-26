The commutator $[\nabla_i, \nabla_j]$ splits by powers of $h$. The term without $h$ is $[d_i, d_j] = 0$. The terms of first order cancel because the forms $d\log(z_i - z_j)$ are closed. The term of second order vanishes because of the Arnold relation among the $u_{ij}$ together with the infinitesimal braid relations among the $K_{ij}$. Write $\Omega_i = \sum_{k \ne i} \bar u_{ik} K_{ik}$, so that $\nabla_i = d_i - h\,\Omega_i$, and fix $i \ne j$; for $i = j$ there is nothing to prove.

**Identities in $S$.** From $u_{ij}(z_i - z_j) = 1$ and the same with $i, j$ exchanged, $u_{ji} = -u_{ij}$. Applying $\partial_i$ to $u_{jl}(z_j - z_l) = 1$, with $i \ne j$ and $j \ne l$, gives $\partial_i(u_{jl})(z_j - z_l) = u_{jl}\,\delta_{il}$, so
$$
  \partial_i u_{jl} = \begin{cases} u_{jl}^2 & l = i, \\ 0 & l \ne i . \end{cases}
$$
For three distinct indices $i, j, m$, multiplying out with $u_{ji} = -u_{ij}$ and clearing the three units $z_i - z_j$, $z_j - z_m$, $z_i - z_m$ gives the Arnold relation
$$
  u_{ij} u_{jm} + u_{im} u_{ji} - u_{im} u_{jm} = 0 ,
$$
which for $A = z_i - z_j$ and $B = z_j - z_m$ is $\frac{1}{AB} - \frac{1}{(A + B)A} - \frac{1}{(A + B)B} = 0$.

**First order.** The operator $d_i$ commutes with each $K_{jl}$, so $[d_i, \bar u_{jl} K_{jl}] = [d_i, \bar u_{jl}]\,K_{jl} = \overline{\partial_i u_{jl}}\, K_{jl}$. By the derivative above only $l = i$ survives in $\Omega_j$:
$$
  [d_i, \Omega_j] = \bar u_{ji}^{\,2} K_{ji} = \bar u_{ij}^{\,2} K_{ij},
$$
using $u_{ji}^2 = u_{ij}^2$ and $K_{ji} = K_{ij}$. In the same way $[\Omega_i, d_j] = -[d_j, \Omega_i] = -\bar u_{ij}^{\,2} K_{ij}$. Since $h$ commutes with $d_i$, $\bar s$ and the $x$'s, the first-order part of $[\nabla_i, \nabla_j]$ is $-h\bigl([d_i, \Omega_j] + [\Omega_i, d_j]\bigr) = 0$.

**Second order.** It remains to show $[\Omega_i, \Omega_j] = 0$. All $\bar u$'s commute with each other and with the $K$'s, so each bracket $[\bar u_{ik} K_{ik}, \bar u_{jl} K_{jl}]$ equals $\bar u_{ik} \bar u_{jl}\,[K_{ik}, K_{jl}]$. Two relations among the $K$'s follow from the $\mathfrak{gl}$ relations: $K_{ij}$ and $K_{kl}$ commute when $\{i, j\} \cap \{k, l\} = \emptyset$, and for three distinct indices $K_{ij}$ commutes with $K_{ij} + K_{jm} + K_{im}$, because this sum is the Casimir $\sum_{a, b \in \{i,j,m\}} x_{ab}x_{ba}$ of the $\mathfrak{gl}_3$ on $\{i, j, m\}$ minus the diagonal terms $x_{ii}^2 + x_{jj}^2 + x_{mm}^2$, the Casimir commutes with every $x_{ab}$ of that $\mathfrak{gl}_3$, and $K_{ij}$, having weight zero, commutes with each $x_{aa}$. Now sort the pairs $(k, l)$:

- $k = j$, $l = i$: the bracket is $\bar u_{ij}\bar u_{ji}[K_{ij}, K_{ij}] = 0$.
- $k \ne l$ with neither of them in $\{i, j\}$: the two $K$'s have disjoint indices and commute.
- the remaining pairs are grouped by a third index $m \notin \{i, j\}$: $(k, l) = (j, m)$, $(m, i)$ and $(m, m)$.

Put $X = [K_{ij}, K_{jm}]$. The three-index relation for $(i, j, m)$ gives $[K_{ij}, K_{im}] = -X$, so $[K_{im}, K_{ij}] = X$; the one for $(j, m, i)$ gives $[K_{jm}, K_{im}] = -[K_{jm}, K_{ij}] = X$, so $[K_{im}, K_{jm}] = -X$. The contribution of $m$ is therefore
$$
  \bar u_{ij} \bar u_{jm}\, X + \bar u_{im} \bar u_{ji}\, X - \bar u_{im} \bar u_{jm}\, X
  = \overline{\bigl(u_{ij} u_{jm} + u_{im} u_{ji} - u_{im} u_{jm}\bigr)}\; X = 0
$$
by the Arnold relation. So $[\Omega_i, \Omega_j] = 0$, and $[\nabla_i, \nabla_j] = h^2\,[\Omega_i, \Omega_j] = 0$. This proves item 1.

**Item 2.** The localisation $S_n$ makes each $z_i - z_j$ a unit, since it divides the inverted product. The derivation $\partial_i$ extends from polynomials to $S_n$: the map $f \mapsto f + (\partial_i f)\,\epsilon$ into the dual numbers $S_n[\epsilon]/(\epsilon^2)$ is a ring homomorphism on polynomials and sends the inverted product to a unit, so it extends to $S_n$, and its $\epsilon$-part is the derivation. Two derivations agreeing on the $z_j$ agree on polynomials and then on fractions, which gives $\partial_i \partial_j = \partial_j \partial_i$, since their commutator is a derivation vanishing on every $z_k$. On $S_n^{\,n}$ the Leibniz rule is $d_i(s v) = s\, d_i v + (\partial_i s)\, v$; the matrix units satisfy the $\mathfrak{gl}$ relations, act pointwise and so commute with multiplication by functions and with $\partial_i$; and multiplication by a constant $h \in R$ commutes with everything, since $\partial_i h = 0$. All hypotheses of item 1 hold. $\square$
