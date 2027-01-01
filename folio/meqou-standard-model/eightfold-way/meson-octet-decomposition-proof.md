A meson state is an element of $V \otimes V^*$, which is the same as
a linear map $V \to V$. Every such map is a multiple of the identity plus a
traceless part, and this splitting is canonical: the identity is the only
invariant direction, and the trace is the only invariant functional. The octet
is the traceless part and the singlet is the identity. The quantum version
replaces "identity" by coevaluation and "trace" by the pivotal evaluation, and
the only thing that can go wrong is that the quantum trace of the identity,
$[3]_q$, might vanish. The proof checks that it does not and reads off the
weights. The proposition is conditional on a three-dimensional fundamental $V$;
the proof assumes it.

*Splitting.* Let $c \colon \mathbf{1} \to V \otimes V^*$ be coevaluation and
$e \colon V \otimes V^* \to \mathbf{1}$ the evaluation twisted by the pivotal
structure, so that $e \circ c = d \cdot 1_{\mathbf{1}}$ with
$d = [3]_q = q^2 + 1 + q^{-2}$. For real $q \neq 0$, $d \geq 1$, so $d$ is
invertible. Put $p = d^{-1} c \circ e$. Then
$p^2 = d^{-2} c (e c) e = d^{-1} c e = p$, so $p$ and $1 - p$ are
complementary idempotents. Moreover $p c = c$ and $e p = e$, so
$\operatorname{im} p = \operatorname{im} c$, which is one-dimensional, and
$e(1-p) = 0$, so $\operatorname{im}(1-p) \subseteq \ker e$; since $e$ is
onto $\mathbf{1}$, $\dim \ker e = 9 - 1 = 8$ and the inclusion is an
equality. Hence $V \otimes V^* = \operatorname{im} c \oplus \ker e$, of
dimensions $1 + 8 = 9$. The idempotent decomposition holds in any $k$-linear
category, while the rank--nullity count $\dim \ker e = 8$ uses the vector-space dimension just given. At $q = 1$, $V \otimes V^* = \operatorname{End}(V)$,
$c(1) = \mathrm{id}$ and $e = \operatorname{tr}$, so the splitting reduces to
$X = \tfrac13 \operatorname{tr}(X)\,\mathrm{id} + (X - \tfrac13\operatorname{tr}(X)\,\mathrm{id})$.

*Weights.* The weights of $V$ in the coordinates of
[the $A_2$ proposition](#meqou-foundations:prop:a2-from-three-strands) are $w_u = (1,0)$,
$w_d = (0,1)$, $w_s = (-1,-1)$, and those of $V^*$ are their negatives. The
weight of $x\bar y$ is $w_x - w_y$. The six ordered pairs with $x \neq y$ give
the six table rows $(1,-1), (-1,1), (2,1), (1,2), (-2,-1), (-1,-2)$; applying
$I_3 = \tfrac12(\lambda_1 - \lambda_2)$ and $Y_s = \tfrac13(\lambda_1 + \lambda_2)$
gives the stated $(I_3, Y_s)$ entries. The three diagonal pairs $u\bar u, d\bar d,
s\bar s$ all have weight $(0,0)$; the trace vector
$u\bar u + d\bar d + s\bar s$ spans $\operatorname{im} c$, and its orthogonal
complement in the weight-zero space is two-dimensional, spanned by
$u\bar u - d\bar d$ and $u\bar u + d\bar d - 2 s\bar s$, which are the two
weight-zero states of the octet.

*Irreducibility: the idea.* A submodule $N$ of the octet that contains one element with a non-zero entry should contain everything, because the group can move any entry to any other place. Over a ring "non-zero" is replaced by the ideal $I$ of all entries that occur, and the claim becomes that $N$ is as large as $I$ allows. Write $E_{ij}$ for the map $b_j \mapsto b_i$ of a basis $b_1, \dots, b_n$ of $V$, and $x_{ij}$ for the coordinates of $x \in \operatorname{End}(V)$.

*Irreducibility under $\mathrm{SL}(V)$.* Conjugation by $1 + E_{ij}$, $i \neq j$, sends $x$ to $x + [E_{ij}, x] - x_{ji} E_{ij}$, so $N$ contains the difference $[E_{ij}, x] - x_{ji} E_{ij}$. The inverse gives the same with the sign of the commutator changed, and the sum of the two is $-2 x_{ji} E_{ij}$. So $x_{ji} E_{ij} \in N$ if $2$ is a unit. If $n \geq 3$ no division is needed: conjugating by $1 + E_{ij}$ and by $1 + E_{ik}$ and taking the cross term gives $x_{ji} E_{ik} + x_{ki} E_{ij} \in N$, and one more conjugation, by $1 + E_{kj}$, isolates $x_{ji} E_{ij}$. For $n = 2$ the hypothesis that $n$ is a unit says that $2$ is. Once $a E_{ij} \in N$ for one pair $i \neq j$, conjugations move it to $a E_{kl}$ for every pair $k \neq l$, and then to $a (E_{kk} - E_{ll})$. Let $I$ be the ideal of all such $a$. The off-diagonal entries of $x \in N$ lie in $I$ by the first step. The entry of $[E_{ij}, x] - x_{ji} E_{ij}$ at $(i,j)$ is $x_{jj} - x_{ii} - x_{ji}$, so the differences of the diagonal entries lie in $I$, and since they sum to zero, $n x_{ii} \in I$ and so $x_{ii} \in I$. Hence $N$ lies in $I \operatorname{End}(V) \cap \ker e$, and it contains this module because a traceless element with entries in $I$ is a combination of the elements $a E_{kl}$ and $a (E_{kk} - E_{ll})$ found above.

*Irreducibility under $\mathrm{SU}(V)$.* It is enough to show that a complex subspace stable under the unitary group is also stable under the conjugations by $1 \pm E_{ij}$. A unitary and its multiple by an $n$-th root of its determinant act in the same way, so $N$ is stable under all unitaries. Let $A$ be skew-adjoint with $A^3 = -A$. For real $c^2 + s^2 = 1$ the element $1 + sA + (1 - c)A^2$ is unitary, a rotation, and the difference of the conjugations by it and by its inverse is
$$
  2s\bigl([A, x] + (1 - c)(A x A^2 - A^2 x A)\bigr) .
$$
The two rotations with $(c, s) = (0, 1)$ and $(\tfrac35, \tfrac45)$ give two such elements of $N$, and a combination of them is $[A, x]$. The elements $E_{ij} - E_{ji}$ and $\mathrm{i}(E_{ij} + E_{ji})$ are of this kind and span $E_{ij}$ over $\mathbb{C}$, so $[E_{ij}, x] \in N$. Applying this twice gives $-2 E_{ij} x E_{ij} \in N$, and with these two the conjugations by $1 \pm E_{ij}$ preserve $N$.

*Submodules under $U_q(\mathfrak{sl}_n)$: the action.* Let $e_1, \dots, e_n$ be the basis of $V$ with $E_i e_{i+1} = e_i$ and $F_i e_i = e_{i+1}$, let $f_1, \dots, f_n$ be the dual basis, and write $e_{ab} = e_a \otimes f_b$, which is $E_{ab}$ above. Here $e(e_{ab}) = \delta_{ab}\, q^{n+1-2a}$ and $c = \sum_a e_{aa}$. The raising operators, applied often enough, kill everything in $x$ except one entry, and from that entry the operators rebuild the octet. Let $K_i$ act on $e_b$ by $\kappa_i(b) = q$, $q^{-1}$, $1$ for
$b = i$, $b = i+1$ and the other $b$. With $\Delta(E_i) = E_i \otimes K_i + 1 \otimes E_i$,
$\Delta(F_i) = F_i \otimes 1 + K_i^{-1} \otimes F_i$ and the dual action through the antipode,
$$
\begin{aligned}
  E_i\, e_{ab} &= \delta_{a,i+1}\, \kappa_i(b)^{-1}\, e_{i,b} - \delta_{b,i}\; q\, e_{a,i+1}, \\
  F_i\, e_{ab} &= \delta_{a,i}\, e_{i+1,b} - \delta_{b,i+1}\, \kappa_i(a)^{-1} q^{-1}\, e_{a,i}.
\end{aligned}
$$

*The invariants.* The weights $m_a = q^{n+1-2a}$ of $e$ satisfy $m_i = q^2 m_{i+1}$. So
$e(E_i\, e_{i+1,i}) = q^{-1} m_i - q\, m_{i+1} = 0$ and
$e(F_i\, e_{i,i+1}) = m_{i+1} - q^{-2} m_i = 0$; on the other basis vectors both values are $0$ because no
diagonal vector occurs. In the same way $E_i c = (q - q)\, e_{i,i+1} = 0$ and
$F_i c = (1 - q\, q^{-1})\, e_{i+1,i} = 0$. Also $e(c) = \sum_a m_a = [n]_q$. As this is a unit, every $x$ is the
sum of $x - [n]_q^{-1} e(x)\, c \in \ker e$ and a multiple of $c$, and $r c \in \ker e$ only for $r = 0$. Since
$m_1$ is a unit, an element of $\ker e$ is given by its coordinates other than the one at $e_{11}$, and these are
arbitrary. So $\ker e$ is free of rank $n^2 - 1$.

*The classification.* Every $I \cdot \ker e \oplus J c$ is stable, because $e$ and $c$ are invariant. Conversely let $M$ be
stable, and write $x_{ab}$ for the coordinates of $x \in M$.

First, one coordinate can be isolated. For $n \geq 3$ take $i$, $j = i+1$. From the formulas,
$E_i E_j$ sends $e_{i+2,b}$ to a combination of $e_{i,b}$ and, for $b = i$, of
$e_{jj}$; it sends $e_{jj}$ to $-q\, e_{i,i+2}$, it kills every $e_{i,b}$, and it kills every other $e_{ab}$. So
$$
  E_i E_j E_i E_j\, x = q^2\, x_{i+2,i}\; e_{i,i+2}.
$$
For $n = 2$, $E_1^2\, x = -(1 + q^2)\, x_{21}\, e_{12}$, and $1 + q^2 = q\,[2]_q$ is a unit. In both cases there are
$a_0 < b_0$ with $x_{b_0 a_0}\, e_{a_0 b_0} \in M$ for every $x \in M$.

Second, a stable submodule $T$ that contains $e_{a_0 b_0}$ contains $\ker e$. The operators move an off-diagonal
$e_{ab}$ to $e_{a \pm 1, b}$ and $e_{a, b \pm 1}$, up to units, as long as the target is off the diagonal. This
connects all $e_{ab}$ with $a < b$, and it connects all $e_{ab}$ with $a > b$. Next,
$F_i\, e_{i,i+1} = e_{i+1,i+1} - q^{-2} e_{ii} =: h_i \in T$. For $n \geq 3$, $F_2 h_1 = e_{32}$, and for $n = 2$,
$F_1 h_1 = -(1 + q^{-2})\, e_{21}$, so $T$ contains a vector below the diagonal, hence all of them. The off-diagonal
$e_{ab}$ and the $h_i$ span $\ker e$: modulo the $h_i$, $e_{aa} \equiv m_a m_1^{-1} e_{11}$, so a diagonal
$\sum_a x_{aa} e_{aa}$ is congruent to $e(x)\, m_1^{-1} e_{11}$.

Third, the same holds for coordinates. Let $S$ be a set of functionals closed under linear combinations and under
composition with the $E_i$ and $F_i$, and let $S$ contain $x \mapsto x_{b_0 a_0}$. By the transposed formulas $S$
contains every $x_{ab}$ with $a \neq b$ and every $x_{ii} - x_{i+1,i+1}$. Hence it contains
$[n]_q\, x_{aa} - e(x) = \sum_b m_b (x_{aa} - x_{bb})$. So $S$ contains every coordinate of
$p'(x) = x - [n]_q^{-1} e(x)\, c$.

Now let $I$ be the ideal of the $r$ with $r \cdot \ker e \subseteq M$, and $J$ the ideal of the $r$ with
$r c \in M$. For $x \in M$ the submodule $\{y : x_{b_0 a_0}\, y \in M\}$ is stable and contains
$e_{a_0 b_0}$, so it contains $\ker e$; that is, $x_{b_0 a_0} \in I$. The functionals that map $M$ into
$I$ form a set $S$ as above, so all coordinates of $p'(x)$ lie in $I$. As $p'$ is the identity on
$\ker e$, $p'(x) = \sum_{a,b} p'(x)_{ab}\; p'(e_{ab}) \in I \cdot \ker e \subseteq M$. Then
$x - p'(x) = [n]_q^{-1} e(x)\, c$ is in $M$ too, so it is in $J c$. This proves
$M = I \cdot \ker e \oplus J c$. Over a field the only ideals are $0$ and $R$, so the submodules of $\ker e$ are $0$ and $\ker e$, and $[3]_q \ge 1$ for real $q \neq 0$.

*The rank.* An element of $\ker e$ is determined by its $n^2 - 1$ entries other than one chosen diagonal entry, and these can be chosen freely, so $\ker e$ is free of rank $n^2 - 1$ over any commutative ring, for the quantum trace as well as the ordinary one.

The particle names in the table are a dictionary, not part of the proof. $\square$
