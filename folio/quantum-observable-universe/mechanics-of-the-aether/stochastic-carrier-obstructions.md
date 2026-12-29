*Let $K$ be a linearly ordered commutative ring in which the product of two positive elements is positive.*

*(a) Let $M$ be an $n\times n$ matrix over $K$ whose diagonal has sum $0$ and is not zero. For every $c \ne 0$ in $K$ and every invertible diagonal matrix $D$, $c\,DMD^{-1}$ has a negative diagonal entry. This applies, for $q \ne 0$, a unit $z$ and $s \ge 0$, to*
$$
  \begin{pmatrix} q & 1 - q^2 \\ 1 & -q \end{pmatrix}
  \qquad\text{and}\qquad
  \begin{pmatrix} q(-q)^s & z^{-1}(1 - q^{2(s+1)}) \\ z & (-q)^{s+1} \end{pmatrix} .
$$

*(b) Let a group $G$ act linearly on a $K$-module $V$, and let $\varepsilon\colon V \to K$ be a linear functional that takes the value $1$. Suppose that each element $g$ of a set of generators multiplies $\varepsilon$ by a scalar, $\varepsilon(gv) = c_g\,\varepsilon(v)$ for all $v$. Then there is a homomorphism $\chi\colon G \to K^\times$ with $\varepsilon(gv) = \chi(g)\,\varepsilon(v)$ for all $g \in G$ and $v \in V$.*

*(c) In (b), let $\sigma_1, \dots, \sigma_m \in G$, $m \ge 1$, satisfy $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$, and let $\sigma_1\cdots\sigma_{m-1}\sigma_m^2\sigma_{m-1}\cdots\sigma_1$ be a commutator in $G$. If $\sigma_1$ multiplies $\varepsilon$ by a scalar $c > 0$, then $c = 1$, and $\varepsilon(\sigma_i v) = \varepsilon(v)$ for all $i$ and $v$.*

[The Hecke crossing on a line](#prop:hecke-crossing-stochastic-tick) is a positive multiple of a stochastic matrix. Two natural ways to leave the line fail.

The first matrix in (a) is, up to transposition, the block on the states $(1,0,1)$ and $(0,1,0)$ of the three-dimensional $R$-matrix that solves the tetrahedron equation \cite{kuniba-maruyama-okado2016-multispecies-totally}, and the second is a block of the associated $L$-operator \cite{kuniba-maruyama-okado2016}. Transposition does not change the diagonal, which is all that (a) uses. By (a) no rescaling of the basis and no normalisation makes either of them stochastic unless $q = 0$.

For (b) and (c), suppose a group is represented on $K^N$ so that each generator is a positive multiple of a column-stochastic matrix. Then (b) applies to the sum of the coordinates $\varepsilon$, and the scalar of a generator is that multiple. For the Hecke crossing it is $q$. In the braid group of the torus on $n = m + 1$ strands the element in (c), which carries one strand around all the others, is a commutator of two loops \cite{bellingeri2004}. So $q = 1$: on the torus such a carrier exists only at $q = 1$.
