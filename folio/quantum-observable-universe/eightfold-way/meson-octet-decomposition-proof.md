**Proof.** A meson state is an element of $V \otimes V^*$, which is the same as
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
dimensions $1 + 8 = 9$. The idempotent algebra holds in any $k$-linear
category and is checked in Lean (`meson_octet_splitting`, from
`QOU.Eightfold.TraceSplitting`); the rank--nullity count
$\dim \ker e = 8$ is the step just given and is not formalised. At $q = 1$, $V \otimes V^* = \operatorname{End}(V)$,
$c(1) = \mathrm{id}$ and $e = \operatorname{tr}$, so the splitting is
$X = \tfrac13 \operatorname{tr}(X)\,\mathrm{id} + (X - \tfrac13\operatorname{tr}(X)\,\mathrm{id})$,
checked in `QOU.EightfoldWay.MesonOctetTracelessSplit`.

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

What is not proved: that $\ker e$ is irreducible, and that
$U_q(\mathfrak{sl}_3)$ with its pivotal structure is constructed inside the
framework. The particle names in the table are a dictionary, not part of the
proof. $\square$
