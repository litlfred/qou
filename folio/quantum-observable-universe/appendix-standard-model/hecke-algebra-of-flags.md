*Let $\Lambda$ be a finite modular lattice with least element $0$ and greatest element $1$. A flag is a maximal chain $0 = c_0 \lessdot c_1 \lessdot \dots \lessdot c_{n+1} = 1$. For two flags $c$, $d$ and $1 \le i \le n+1$ let $w(i)$ be the least $k$ with $d_i \le d_{i-1} \vee c_k$. Then $w$ is a permutation of $\{1, \dots, n+1\}$, the position of $d$ relative to $c$, and it is the identity exactly when $c = d$.*

*Let $q \ge 0$ be an integer such that there are exactly $q + 1$ elements $y$ with $a \lessdot y \lessdot b$ whenever there is at least one. Let $R$ be a commutative ring. On the functions $f$ from the flags to $R$ let*

$$
  (T_i f)(c) = \sum_{d} f(d), \qquad (A_w f)(c) = \sum_{d'} f(d'),
$$

*where $d$ runs over the flags other than $c$ that agree with $c$ except at the place $i$, for $1 \le i \le n$, and $d'$ over the flags in position $w$ to $c$. Let $s_i$ be the exchange of $i$ and $i+1$.*

1. *$A_w T_i = A_{w s_i}$ if $w(i) < w(i+1)$, and $A_w T_i = (q-1) A_w + q\, A_{w s_i}$ otherwise.*
2. *Hence $(T_i - q)(T_i + 1) = 0$, $T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}$, and $T_i T_j = T_j T_i$ for $|i - j| \ge 2$. The resulting map from the Hecke algebra $H_{n+1}$ with these relations over $R$ takes the standard basis element of $w$ to $A_w$. If $R \ne 0$, $q \ge 1$ and there is a flag, the map is injective. Its image consists of the operators whose coefficient at a pair of flags depends only on their position.*
3. *For every flag $c$ there are $q^{\ell(w)}$ flags in position $w$ to $c$, where $\ell(w)$ is the number of inversions of $w$. So if there is a flag, there are $\sum_w q^{\ell(w)}$, and if also $q \ge 1$, every permutation is the position of some flag relative to it.*

*Let $S$ be a simple module over a ring $A$ with exactly $q$ endomorphisms, let $V$ be a module isomorphic to $S^{n+1}$, and suppose that the lattice $\Lambda$ of its submodules is finite. For a finite field $A = S = K$ with $q$ elements, $V$ is a vector space of dimension $n+1$ over $K$, $\Lambda$ is the lattice of its subspaces and the automorphism group $\mathrm{Aut}(V)$ is $\mathrm{GL}(V)$.*

4. *The condition on $q$ holds. Two pairs of flags have the same position exactly when an element of $\mathrm{Aut}(V)$ takes one pair to the other.*
5. *(Iwahori) For $R \ne 0$, the Hecke algebra $H_{n+1}$ at the parameter $q$ is isomorphic, by $T_i \mapsto T_i$, to the algebra of the operators on the functions on the flags that commute with $\mathrm{Aut}(V)$. There are $\sum_w q^{\ell(w)}$ flags, and this number times the order of the stabiliser of a flag is the order of $\mathrm{Aut}(V)$.*

For a finite field, statement 5 is Iwahori's theorem for the general linear group \cite{iwahori1964}. The group $\mathrm{GL}(V)$ acts transitively on the flags, with the upper triangular group $B$ as a stabiliser. So the operators in 5 correspond to the functions on $\mathrm{GL}(V)$ that are invariant under $B$ on both sides, with convolution over the cosets of $B$, which is the usual form of the theorem.

Statements 1 to 3 need no module. For $n = 2$ they apply to every finite projective plane of order $q$, whether or not it comes from a field: the lattice consists of $0$, the points, the lines and $1$.

> **Scope.** Lean proves statements 1 to 5. The translation into functions on $\mathrm{GL}(V)$ is not formalised.
