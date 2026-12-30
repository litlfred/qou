Finding a surface of small genus is a matter of drawing one. The work is to show that no surface does better, and for this one needs a number that every surface of the link has to respect. The number used here is the dimension of a space of colourings of a diagram. On one side the surface limits it: a colouring is determined by what it collects along the closed paths in $S$, and there are only $1 - \chi(S)$ independent ones. On the other side it is the degree of the Conway polynomial. For a positive braid both sides are equal to $\ell - n + 1$.

**Colourings.** Let $K$ be a field and let $\mathcal{D}$ be a diagram of $L$. A *colouring* gives each arc of $\mathcal{D}$ a function $\mathbb{Z} \to K$. The function of a strand does not change where it passes above. Where it passes below a strand with function $x$, let $y$ and $y'$ be its functions before and after the crossing. The rule is
$$
  y'(k) - x(k) = y(k+1) - x(k+1) \quad\text{or}\quad y(k) - x(k) = y'(k+1) - x(k+1),
$$
at a positive or negative crossing. Let $\mathcal{C}$ be the space of the colourings that are $0$ on one chosen arc. The shift $k \mapsto k + 1$ maps $\mathcal{C}$ to itself.

**Step 1: the surface limits the colourings.** *If $\dim_K \mathcal{C}$ is finite, it is at most $1 - \chi(S)$.*

A small move of the vertices brings $S$ into general position over the plane; its triangles and its Euler characteristic stay the same, and so does the type of its boundary. From above, $S$ is now a finite number of triangular sheets, and the strands of the diagram are boundary edges of sheets. The *level* of a point of $S$ is the number of sheets above it, counted with the signs of their orientation. It jumps by one when the point passes below a strand, because there a sheet begins or ends.

Let a colouring be given. A path in $S$ collects, whenever it passes below a strand, the value of the function of this strand at the level of the path, with the sign of the passage. A small circuit below a crossing passes twice below each of the two strands, and the rule for colourings says exactly that these four contributions have sum $0$. So the total along a closed path does not change when the path is moved over the surface, and each colouring gives a class in $H^1(S; K)$. Since $S$ is connected and has a boundary, this space has dimension $1 - \chi(S)$. In terms of the triangulation: the values at the interior edges satisfy one condition at each interior vertex, and they count only up to differences of constants on the triangles; this leaves (interior edges) $-$ (interior vertices) $-$ (triangles) $+\,1$ dimensions, and this number is $1 - \chi(S)$ because the boundary has as many vertices as edges.

It remains to see that a colouring in $\mathcal{C}$ with class $0$ is $0$. For such a colouring there is a potential: a value $h$ at each point of $S$ that changes along paths by what they collect. For a point $p$ of the plane that is not on the diagram, let $F_p \colon \mathbb{Z} \to K$ be the sum over the sheets above $p$, in which each sheet puts its value $h$, with its sign, at the place of its level. These functions are $0$ outside a finite interval. Let a strand with function $y$ have the points $p$ on its left and $p'$ on its right, and let $N$ be the signed number of sheets over $p$. Put
$$
  y^{\ast}(k) = F_p(k) - F_{p'}(k+1) + \begin{cases} y(k) & \text{if } k > -N, \\ 0 & \text{otherwise.} \end{cases}
$$
The sheets above the strand and the sheets below it both cancel in this expression: above, nothing changes from $p$ to $p'$ except the place, and below, the change of $h$ is the value of $y$ which the last term adds or leaves out. So $y^{\ast}$ is the same all along the strand, also where it passes above other strands, and the functions $y^{\ast}$ obey the rule at each crossing because the functions $y$ do. They form a colouring which is $0$ for all sufficiently small $k$ and equal to the given one for all sufficiently large $k$.

A space of finite dimension that is mapped to itself by the shift contains no function that is $0$ on one side, except $0$: the translates of such a function start at different places, so they are linearly independent. Subtract from all functions $y^{\ast}$ the one on the chosen arc. This gives a colouring in $\mathcal{C}$ that is $0$ for small $k$, so it is $0$. Therefore the given colouring is $0$ for large $k$, and for the same reason it is $0$.

**Step 2: the colourings know the degree of the Conway polynomial.** Let $q$ be a variable and let $q^2$ act on functions as the shift, or as its inverse. The rules at the crossings are then linear equations with coefficients in $\mathbb{Z}[q, q^{-1}]$. One of them follows from the others: the signed number of sheets on the left of an arc gives powers of $q^2$ with which the equations add up to $0$. Without this equation, and with the function $0$ on the chosen arc, there are as many equations as unknowns. Let $D$ be their determinant. A crossing enters it only through the equations of the two strands that leave the crossing, and expanding the determinant in these gives
$$
  q\,D(L_+) - q^{-1} D(L_-) = (q - q^{-1})\,D(L_0).
$$
Let $w$ be the sum of the signs of the crossings. Then $\Delta = q^{w} D$ satisfies the skein relation of the Conway polynomial for $z = q - q^{-1}$, because $w$ is larger by one for $L_+$, and smaller by one for $L_-$, than for $L_0$. For some choice of the signs the components lie above each other and each of them descends from a starting point. Then the equations can be solved one after the other along the strands: the determinant is $1$ if there is one component, and $0$ if there are more.

Every diagram is reached from these by changing signs and smoothing crossings. So by induction on the number of crossings there is a polynomial $P \in \mathbb{Z}[z]$ with $\Delta = P(q - q^{-1})$, and the same induction shows that $P(s - s^{-1})$ is the value at $L$ of every invariant with the three rules. So $P$ is a Conway polynomial of $L$. It is the only one, since a polynomial $P$ is determined by the Laurent polynomial $P(q - q^{-1})$.

Now let $K = \mathbb{Q}$ and let $P = \nabla_L \ne 0$ have degree $d$ and leading coefficient $a$. The highest and the lowest term of $\nabla_L(q - q^{-1})$ are $a\,q^d$ and $\pm a\,q^{-d}$, so $\Delta$ has the span $2d$ in $q$, which is $d$ steps of the shift. The solutions $\mathbb{Z} \to K$ of a square system of recurrences with determinant $\Delta \ne 0$ have finite dimension, equal to this span: by the Smith normal form it is enough to see it for one equation, and a recurrence of order $d$ has $d$ free initial values. Hence $\dim \mathcal{C} = d$, and Step 1 gives $\deg \nabla_L = d \le 1 - \chi(S)$. This proves item 1; for $\nabla_L = 0$ there is nothing to show.

**Step 3: positive braids.** The surface of $n$ discs and $\ell$ bands is the surface of the closed braid in [the proof of the embeddability closure](#meqou-geometry-and-mass:prf:embeddability-closure). It has $\chi = n - \ell$, and it is connected because each generator occurs, so that the bands join each disc to the next. By item 1 the converse follows from:

*The Conway polynomial of $\widehat{w}$ has no negative coefficients, and its coefficient of $z^{\ell - n + 1}$ is at least $1$.*

This is an induction on $n$ and $\ell$. By the braid relations and by conjugation, a positive word on $n$ strands can be brought into one of two forms, without a change of its length and of the set of its letters. Either a letter occurs twice in a row, $w = u\,\sigma_i\sigma_i\,v$. The skein relation gives
$$
  \nabla(u\,\sigma_i\sigma_i\,v) = \nabla(u\,v) + z\,\nabla(u\,\sigma_i\,v),
$$
where nothing can cancel, and the last word still contains every generator and is shorter by one letter. Or the letter $\sigma_{n-1}$ occurs at most once. If it occurs once, it can be removed together with the last strand by a Markov move, and both $\ell$ and $n$ go down by one. If it does not occur, the last strand is not braided and $\nabla = 0$; this case is not possible when every generator occurs. At the end there is one strand and no letter, with $\nabla = 1$.

So $\ell - n + 1 \le \deg \nabla \le 1 - \chi(S)$, that is $\chi(S) \le n - \ell$, for every connected Seifert surface $S$ of a link of this type.

**Step 4: the genus is a natural number.** The formula $2g = \ell - n - \mu + 2$ determines a genus only if the right side is even and not negative. The components of a closed braid are the cycles of its permutation. Build the word letter by letter, starting from $n$ cycles. Each letter multiplies the permutation by a transposition, and this joins two cycles or splits one, so $\mu$ changes by exactly one. Hence $\mu \equiv n + \ell$ modulo $2$. A letter $\sigma_i$ that occurs for the first time joins two cycles, because until then no strand has passed between the first $i$ places and the others. This happens $n - 1$ times, and each of the other $\ell - n + 1$ letters adds at most one cycle. So $\mu \le n - (n - 1) + (\ell - n + 1) = \ell - n + 2$. This proves item 2.

**Step 5: torus links.** The word $(\sigma_1 \cdots \sigma_{p-1})^q$ has $\ell = q(p-1)$ letters on $p$ strands, and every generator occurs since $q \ge 1$. Its permutation is the $q$-th power of the rotation of $p$ places, which has $\gcd(p,q)$ cycles. Item 2 gives
$$
  2\,g = q(p-1) - p - \gcd(p,q) + 2 = (p-1)(q-1) + 1 - \gcd(p,q). \qquad \square
$$
