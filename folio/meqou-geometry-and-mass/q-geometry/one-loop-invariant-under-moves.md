The $1$-loop invariant of Dimofte and Garoufalidis is a number that one computes from the shapes of ideal tetrahedra. For a hyperbolic knot they expect that its inverse square root gives, up to elementary factors, the constant factor after the exponential growth in the asymptotics of the Kashaev invariant. To be a number of the space, it must be the same for all ways to cut the space into tetrahedra. Here we show that it does not change when one cut is turned into another by [2–3 moves](#thm:two-three-move) and 0–2 moves. The shapes may lie in any commutative ring.

*Setting.* Let $R$ be a commutative ring. Let $\mathcal{T}$ be an ideal triangulation of an oriented manifold with one cusp, by $n$ tetrahedra, whose link at the cusp is a torus. Then it has $n$ edges. Each tetrahedron $i$ has a shape $z_i \in R$ such that $z_i$ and $1 - z_i$ are units, and we put $z_i' = (1 - z_i)^{-1}$ and $z_i'' = 1 - z_i^{-1}$. Each of the three numbers belongs to a pair of opposite edges of the tetrahedron. Let $\mu$ be a closed curve in the link that runs through the triangles and turns around one corner in each of them. An edge, and also the curve $\mu$, has an equation
$$
  \prod_{i} z_i^{\,G_i}\, (z_i')^{\,G_i'}\, (z_i'')^{\,G_i''} = 1 \qquad \text{with } G_i, G_i', G_i'' \in \mathbb{Z} ,
$$
where the exponents count the corners at the edge, or the corners that the curve cuts off, with a sign for the side. We suppose that the shapes solve the equations of all edges and of $\mu$, and we call $S = (\mathcal{T}, z, \mu)$ a *solution*.

A *flattening* is a choice of integers $f_i, f_i', f_i''$ with $f_i + f_i' + f_i'' = 1$ for every tetrahedron, such that $\sum_i (G_i f_i + G_i' f_i' + G_i'' f_i'')$ is $2$ for every edge and $0$ for $\mu$. Leave out the equation of one edge and put the equation of $\mu$ in its place. Let $G, G', G''$ be the square arrays of the exponents, and put $A = G - G'$ and $B = G'' - G'$. We write
$$
  \delta \;=\; \det\bigl( A \operatorname{diag}(z'') + B \operatorname{diag}(z^{-1}) \bigr)\, \prod_i z_i^{\,f_i''}\, (z_i'')^{-f_i} .
$$
An element $v \in R$ is a *value* of $S$ if $v = \pm\,\delta$ for some edge that is left out and some flattening. If $2$ is a unit, then $\delta / 2$ is the $1$-loop invariant \cite[§1.3]{dimofte-garoufalidis-2013}.

*The moves.* A move leads from a solution $S$ to a solution $S'$. It is one of these:

- *2–3 move.* Two different tetrahedra with a common face are replaced by three tetrahedra around a new edge. Let $z$ and $y$ be the shapes of the two at one edge of the common face. Then the shapes of the three at the new edge are $z y$, $z' y''$ and $z'' y'$.
- *0–2 move.* Two different faces with a common edge are opened along this edge, and two tetrahedra are put between them. The new tetrahedra are glued to each other along two faces. These two faces meet in a new edge, which touches only these two tetrahedra.
- *New numbers* for the tetrahedra, and for the vertices of each tetrahedron by an even permutation.
- *Another curve*, which is isotopic to $\mu$ or to $\mu$ with the opposite direction.

In the first two moves all other tetrahedra keep their shapes, and the curve of $S'$ is one that corresponds to $\mu$: it crosses the changed part between the same ends and has the same rotation number there. In exponents this means the following. The row of the new curve is the old row, carried over as for the edges, plus $\alpha$ times the row of the new edge and $\beta_i$ times $(1, 1, 1)$ in the tetrahedron $i$, with $2 \alpha + \sum_i \beta_i = 0$. In a 0–2 move there may also be equal entries at the two angles of the new tetrahedra that lie side by side at an outer edge.

*Then:*

1. *Suppose that a chain of moves, each of them forwards or backwards, joins the solutions $S$ and $S'$. Then $S$ and $S'$ have the same values.*

2. *Suppose also that $2$ is a unit in $R$. Let $\tau$ and $\tau'$ be the $1$-loop invariants of $S$ and $S'$, computed with any edge that is left out, any flattening, and any choice in each tetrahedron of the pair of opposite edges that has the shape $z_i$, where the curves are primitive, which means that some closed path along the sides of the link crosses them once, counted with signs. Then $\tau' = u\,\tau$ with $u \in R$ and $u^2 = 1$.*

3. *Let two tetrahedra of a solution have a common face, with $z$ and $y$ as above. If $1 - z y$ is a unit, then the three new tetrahedra of the 2–3 move have shapes, and these solve the equations of all edges after the move. For every closed curve there is a corresponding one after the move, and its equation holds after the move exactly when it held before. In a 0–2 move the new shapes at the new edge are $x$ and $x^{-1}$, where $x^{-1}$ is the product of the old shapes at one half of the divided edge. So the move is possible only if $1 - x$ is a unit. What we said about curves holds for a 0–2 move too.*

If $R$ is a domain, then $u$ is a sign.

*The figure-eight knot.* Its complement is glued from two tetrahedra \cite{thurston1978}. Let $\omega$ be a unit of $R$ with $\omega^2 - \omega + 1 = 0$. Then both tetrahedra can have the shape $\omega$, and with the meridian as the curve, $1 - 2\omega$ is a value. Its square is $-3$. Over the complex numbers this is the $1$-loop invariant $\pm\sqrt{-3}/2$ of \cite[§3.1]{dimofte-garoufalidis-2013}.

4. *(a) A 0–2 move leads to a solution with four tetrahedra of the shapes $\omega, \omega, \omega^{-1}, \omega$. So $1 - 2 \omega$ is a value of it too.*

   *(b) Suppose that $3$ is a unit in $R$. Then new numbers and a 2–3 move lead to a solution with three tetrahedra, which all have the shape $\omega^2$ at the new edge. So $1 - 2\omega$ is a value of it too. If $3$ is not a unit, then no 2–3 move starts from two tetrahedra of the shape $\omega$.*

So over a ring a move can be impossible although the equations have a solution before it. An example is the field with three elements, with $\omega = -1$. There $1 - 2\omega = 0$. In general $3 = -(1 - 2\omega)^2$, so the 2–3 move in item 4 is possible exactly when the value $1 - 2 \omega$ is a unit.

*What is not shown.* We take the chain of moves as given. Kalelkar, Schleimer and Segerman prove that 2–3 and 0–2 moves and their inverses join any two essential ideal triangulations of a compact connected $3$-manifold with boundary through essential ones, if its universal cover has infinitely many boundary components \cite[Corollary 1.2]{kalelkar-schleimer-segerman2024}. With their theorem the $1$-loop invariant of a hyperbolic manifold, for the discrete and faithful representation, does not depend on the essential triangulation \cite[Corollary 1.3]{kalelkar-schleimer-segerman2024}. We do not use or prove that theorem.

**Earlier work.** Over the complex numbers these results are known. Dimofte and Garoufalidis define the invariant and show that it depends on the choices in item 2 and on the meridian loop only up to a sign \cite[Theorem 1.3]{dimofte-garoufalidis-2013}, and that it does not change under 2–3 moves between regular triangulations \cite[Theorem 1.4]{dimofte-garoufalidis-2013}. Pandey and Wong prove the same for 0–2 moves \cite[Proposition 5.1]{pandey-wong-2023}. What we add is that the same computation works with units of any commutative ring, item 1 also where $2$ is not a unit, the remark that the 2–3 move in item 4 needs $\tfrac13$, and a proof that is checked by computer. For $2$-bridge knots [the invariant is the inverse of a torsion](#meqou-standard-model:prop:two-bridge-one-loop-torsion), also over every commutative ring.
