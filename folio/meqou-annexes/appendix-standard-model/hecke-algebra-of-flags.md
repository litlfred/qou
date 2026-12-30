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

*Fix a flag $c$ and let $B$ be its stabiliser in $G = \mathrm{Aut}(V)$. For functions $\varphi, \psi \colon G \to R$ that are invariant under $B$ on both sides, let $(\varphi * \psi)(g) = \sum_h \varphi(h)\, \psi(h^{-1}g)$, where $h$ runs over representatives of the cosets $hB$.*

6. *(Double cosets) Two elements $g, g'$ of $G$ are in the same double coset of $B$ exactly when $gc$ and $g'c$ have the same position relative to $c$. So $G$ is the disjoint union of the double cosets $C_w = \{g : gc \text{ has position } w \text{ to } c\}$, one for each permutation $w$ of $\{1, \dots, n+1\}$.*
7. *(Functions on the group) The convolution does not depend on the representatives. For $R \ne 0$, sending an operator $M$ to the function $g \mapsto$ (coefficient of $M$ at $(c, gc)$) gives an isomorphism of $R$-algebras from $H_{n+1}$ to the functions on $G$ that are invariant under $B$ on both sides, with the convolution. It takes the standard basis element of $w$ to the characteristic function of $C_w$.*

For a finite field, statement 5 is Iwahori's theorem for the general linear group \cite{iwahori1964}. The stabiliser $B$ is then conjugate to the group of upper triangular matrices, and statement 7 is the usual form of the theorem. If $|B|$ is invertible in $R$, the convolution is also $|B|^{-1} \sum_{h \in G} \varphi(h)\, \psi(h^{-1}g)$. The sum over cosets needs no division, so it works over every commutative ring.

Statements 1 to 3 need no module. For $n = 2$ they apply to every finite projective plane of order $q$, whether or not it comes from a field: the lattice consists of $0$, the points, the lines and $1$.
