*Let $K$ be an ordered commutative ring.*

*(a) Let $M$ be a $2\times2$ matrix over $K$ with $M_{22} = -M_{11} \ne 0$. For every $c \ne 0$ in $K$ and every invertible diagonal matrix $D$, $c\,DMD^{-1}$ has a negative entry. This applies, for $q \ne 0$, a unit $z$ and $s \ge 0$, to*
$$
  \begin{pmatrix} q & 1 - q^2 \\ 1 & -q \end{pmatrix}
  \qquad\text{and}\qquad
  \begin{pmatrix} q(-q)^s & z^{-1}(1 - q^{2(s+1)}) \\ z & (-q)^{s+1} \end{pmatrix} .
$$

*(b) Let $G$ be a group and $\chi\colon G \to K^\times$ a homomorphism. If $\sigma\tau\sigma = \tau\sigma\tau$ in $G$, then $\chi(\sigma) = \chi(\tau)$. If $\chi(\sigma) > 0$ and some power $\sigma^k$ with $k \ge 1$ is a commutator, then $\chi(\sigma) = 1$.*

[The Hecke crossing on a line](#prop:hecke-crossing-stochastic-tick) is a positive multiple of a stochastic matrix. Two natural ways to leave the line fail.

The first matrix in (a) is, up to transposition, the block on the states $(1,0,1)$ and $(0,1,0)$ of the three-dimensional $R$-matrix that solves the tetrahedron equation \cite{kuniba-maruyama-okado2016-multispecies-totally}, and the second is a block of the associated $L$-operator \cite{kuniba-maruyama-okado2016}. Transposition does not change the diagonal, which is all that (a) uses. By (a) no rescaling of the basis and no normalisation makes either of them stochastic unless $q = 0$.

For (b), suppose a group is represented so that each generator is a positive multiple of a column-stochastic matrix. The row vector of ones is then a common left eigenvector, and its eigenvalue is a character $\chi$ with $\chi(\sigma) = q$ for the Hecke crossing. In the two-strand braid group of the torus $\sigma^2$ is a commutator of loops \cite{bellingeri2004}, so $q = 1$. With $n$ strands the same relation has $\sigma_1\cdots\sigma_{n-1}^2\cdots\sigma_1$ in place of $\sigma^2$, and its character is $q^{2(n-1)}$, with the same conclusion. So on the torus such a carrier exists only at $q = 1$.
