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
[the $A_2$ proposition](#prop:a2-from-three-strands) are $w_u = (1,0)$,
$w_d = (0,1)$, $w_s = (-1,-1)$, and those of $V^*$ are their negatives. The
weight of $x\bar y$ is $w_x - w_y$. The six ordered pairs with $x \neq y$ give
the six table rows $(1,-1), (-1,1), (2,1), (1,2), (-2,-1), (-1,-2)$; applying
$I_3 = \tfrac12(\lambda_1 - \lambda_2)$ and $Y = \tfrac13(\lambda_1 + \lambda_2)$
gives the stated $(I_3, Y)$ entries. The three diagonal pairs $u\bar u, d\bar d,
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

*Irreducibility under $U_q(\mathfrak{sl}_n)$.* Now the torus does the separating. The element $K_i$ multiplies $E_{ab}$ by $q^{w_i(a) - w_i(b)}$, where $w_i$ is $1$ at $i$, $-1$ at $i + 1$ and $0$ elsewhere. These exponents, for all $i$ together, tell the pairs $a \neq b$ apart from each other and from the diagonal, and they differ by at most $4$. So the differences of eigenvalues are units, and $N$ contains $x_{ab} E_{ab}$ for $a \neq b$, and the diagonal part of $x$. If $N$ contains $a E_{kl}$, then the actions of $E_i$ and $F_i$ replace the index $i + 1$ by $i$ and back, up to units, and applied twice they carry $E_{i+1,i}$ to $-(1 + q^{-2}) E_{i,i+1}$, again a unit multiple. So the set of pairs $(k, l)$ with $a E_{kl} \in N$ is stable under the adjacent transpositions. These generate the symmetric group, which is transitive on pairs $k \neq l$, so all $a E_{kl}$ lie in $N$. The action of $E_i$ on the diagonal part of $x$ is $(x_{i+1,i+1} - x_{ii}) E_{i,i+1}$, so the differences of diagonal entries lie in the ideal $I$. The quantum trace $\sum_k q^{2k} x_{kk}$ vanishes on $\ker e$ and $\sum_k q^{2k}$ is a unit, so the diagonal entries lie in $I$, and the argument ends as before. For real $q \neq 0$ with $q^2 \neq 1$ every element named here as a unit is non-zero, and the only ideals of $\mathbb{R}$ are $0$ and $\mathbb{R}$.

*The rank.* An element of $\ker e$ is determined by its $n^2 - 1$ entries other than one chosen diagonal entry, and these can be chosen freely, so $\ker e$ is free of rank $n^2 - 1$ over any commutative ring, for the quantum trace as well as the ordinary one.

The particle names in the table are a dictionary, not part of the proof. $\square$
