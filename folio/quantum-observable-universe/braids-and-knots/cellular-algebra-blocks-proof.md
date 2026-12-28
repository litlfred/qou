The heart is a central idempotent for each union $X$ of linkage classes, which exists over
any commutative ring. *Separating two cells.* If $C^\lambda$ and $C^\mu$ have no common
simple subquotient, their annihilators $I_\lambda, I_\mu$ (two-sided ideals) satisfy
$I_\lambda + I_\mu = A$. Otherwise both lie in a maximal right ideal $J$, and the simple
module $A/J$ is a subquotient of each cell module, since $a \mapsto (c_t\, a)_t$ embeds
$A/I_\lambda$ in a direct sum of $|T(\lambda)|$ copies of $C^\lambda$, and a simple
subquotient of a finite direct sum is a subquotient of a summand. If $1 = a + b$ with $a
\in I_\lambda$, $b \in I_\mu$, then $b$ is the identity on $C^\lambda$ and zero on
$C^\mu$. For $\lambda \in X$, the product of the separating elements over the cells
outside $X$ is the identity on $C^\lambda$ and zero outside $X$. Elements $b$, $c$ of this
kind for two subsets of $X$ combine to $b + c - bc$, so one $b$ is the identity on
$C^\lambda$ for all $\lambda \in X$.

*From $b$ to a central idempotent.* As $b - b^2$ kills every cell module, right
multiplication by it pushes each $c^\lambda_{st}$ into $A^{>\lambda}$; since $\Lambda$ is
finite, it is nilpotent. If $(b - b^2)^n = 0$, then $e = 1 - (1 - b^{n+1})^{n+1}$ is
idempotent and acts on each cell module as $b$ does. The products $e^* A (1 - e)$ and
$(1 - e^*) A e$ vanish: for idempotents $p, q$ the map $a \mapsto p a q$ is idempotent,
and here it sends each $c^\lambda_{st}$ into $A^{>\lambda}$, as on each layer one factor
acts as zero; by induction down the finite poset it kills every $c^\lambda_{st}$. At $a =
1$ this gives $e = e^*$, and then $e a = e a e = a e$, so $e$ is central. Likewise a
central idempotent is determined by its action on the cell modules.

*The theorem.* A central idempotent acts on each $C^\lambda$ as a scalar $r$ with $r^2 =
r$, so as $0$ or $1$, the same on two cell modules with a common simple subquotient. Let
$e$ be the idempotent of the linkage class $X$ of $\lambda$; it is nonzero since it fixes
a nonzero vector of $C^\lambda$. If $\mu$ is linked to $\lambda$, $e$ is a block
idempotent for both. A central idempotent $f$ with $f e = f$ is zero outside $X$ and acts
as $0$ or as the identity on all of $X$, so $f = 0$ or $f = e$. Conversely, let a block
idempotent $g$ be the identity on $C^\lambda$ and $C^\mu$ with $\mu \notin X$. Then $e g$
is a central idempotent with $(e g) g = e g$, so $e g = 0$ or $e g = g$; the first fails
on $C^\lambda$, where $e g$ is the identity, and the second on $C^\mu$, where $e$ is zero.
