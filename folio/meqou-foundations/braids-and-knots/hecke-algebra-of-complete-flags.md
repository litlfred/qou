*Let $\Lambda$ be a finite modular lattice with least element $0$ and greatest element $1$. A **flag** is a maximal chain $0 = c_0 \lessdot c_1 \lessdot \dots \lessdot c_{n+1} = 1$. For two flags $c, d$ and $1 \le i \le n+1$, let $w(i)$ be the least $k \in \{1, \dots, n+1\}$ such that $d_i \le d_{i-1} \vee c_k$ (so $w(i) \le k \iff d_i \le d_{i-1} \vee c_k$). Then $w \in S_{n+1}$ is a permutation, the **relative position** of $d$ with respect to $c$, and $w = 1$ if and only if $c = d$.*

*Let $q \ge 0$ be an integer such that every interval $a < b$ of length two contains exactly $q + 1$ elements $y$ with $a \lessdot y \lessdot b$ whenever it contains at least one, and let $R$ be a commutative ring. On functions $f$ from the set of flags to $R$, define*

$$
  (T_i f)(c) \;=\; \sum_{d} f(d),
  \qquad
  (A_w f)(c) \;=\; \sum_{d'} f(d'),
$$

*where $d \neq c$ runs over flags agreeing with $c$ except at index $i$ ($1 \le i \le n$), $d'$ runs over flags in relative position $w$ to $c$, and $s_i = (i\;\,i+1)$. Then:*

1. *For all $w \in S_{n+1}$ and $1 \le i \le n$, $A_w T_i = A_{w s_i}$ if $w(i) < w(i+1)$, and $A_w T_i = (q - 1)\,A_w + q\,A_{w s_i}$ otherwise.*
2. *Consequently $(T_i - q)(T_i + 1) = 0$, $T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}$, and $T_i T_j = T_j T_i$ for $|i - j| \ge 2$. The resulting $R$-algebra homomorphism from the Iwahori--Hecke algebra $H_{n+1}$ at parameter $q$ sends $T_i \mapsto T_i$ and each standard basis element $T_w$ to $A_w$; when $R \neq 0$, $q \ge 1$, and a flag exists, this homomorphism is injective, and when $R \neq 0$ its image consists of all operators whose matrix entry at $(c, d)$ depends only on the relative position of $d$ to $c$.*
3. *For every flag $c$ and $w \in S_{n+1}$, exactly $q^{\ell(w)}$ flags have relative position $w$ to $c$, where $\ell(w)$ is the inversion count of $w$; hence the total number of flags is $\sum_{w \in S_{n+1}} q^{\ell(w)}$ whenever a flag exists, and when $q \ge 1$ every $w \in S_{n+1}$ occurs as a relative position to $c$.*

*Now let $S$ be a simple left module over a ring $A$ with finite endomorphism ring of cardinality $q = |\mathrm{End}_A(S)|$ (for any finite ring $A$, $|\mathrm{End}_A(A)| = |A|$, so for a finite field $A = S = K$ one has $q = |K|$), let $V \simeq_A S^{n+1}$, and suppose the submodule lattice $\Lambda = \mathrm{Sub}_A(V)$ has finitely many maximal chains:*

4. *The interval-order hypothesis of parameter $q$ holds on $\mathrm{Sub}_A(V)$, and two pairs of flags $(c, d)$ and $(c', d')$ have the same relative position if and only if some $g \in G = \mathrm{Aut}_A(V)$ satisfies $g \cdot c = c'$ and $g \cdot d = d'$.*
5. *(Iwahori \cite{iwahori1964}) For $R \neq 0$, $T_i \mapsto T_i$ induces an injective $R$-algebra homomorphism whose image is the commutant algebra of $G$-equivariant operators on flag functions; there are $\sum_{w \in S_{n+1}} q^{\ell(w)}$ flags, and for every flag $c$ with stabiliser $B = \mathrm{Stab}_G(c)$, $(\sum_w q^{\ell(w)})\,|B| = |G|$.*
6. *(Bruhat double cosets) Fixing a base flag $c$ with stabiliser $B \le G$, elements $g, g' \in G$ lie in the same double coset $B g B$ if and only if $g \cdot c$ and $g' \cdot c$ have the same relative position to $c$, partitioning $G$ into double cosets $C_w = \{g \in G : g \cdot c \text{ has position } w \text{ to } c\}$ with every $w \in S_{n+1}$ realised (and admitting a coset section $s$ with $s(d) \cdot c = d$ for all flags $d$).*
7. *(Bi-invariant group convolution) For $B$-bi-invariant functions $\varphi, \psi \colon G \to R$, the coset convolution $(\varphi * \psi)(g) = \sum_{d} \varphi(s(d))\,\psi(s(d)^{-1} g)$ is independent of the choice of section $s$; when $R \neq 0$, sending an operator $M$ to $g \mapsto M(c, g \cdot c)$ defines an $R$-algebra isomorphism from $H_{n+1}$ onto the convolution algebra of $B$-bi-invariant functions $G \to R$, sending $1$ to $\mathbf{1}_B$ and $T_w$ to $\mathbf{1}_{C_w}$.*

For a finite field, statement 5 is Iwahori's theorem for the general linear group \cite{iwahori1964}: the stabiliser $B$ is conjugate to the upper-triangular subgroup, and if $|B|$ is invertible in $R$ the convolution is also $|B|^{-1} \sum_{h \in G} \varphi(h)\,\psi(h^{-1} g)$, whereas the sum over coset representatives needs no division and holds over every commutative ring. Statements 1 to 3 need no module: for $n = 2$ they apply to every finite projective plane of order $q$, whether or not it comes from a field, with lattice consisting of $0$, the points, the lines, and $1$.
