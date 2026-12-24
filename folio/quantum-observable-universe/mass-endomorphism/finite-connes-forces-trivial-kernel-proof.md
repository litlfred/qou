**Scope.** What is proved here is the italicised statement: a finite bound on the
Connes supremum forces $\varphi(k) = \psi(k)$ for every $k$ with $L(k) = 0$. The
identification of the resulting quotient with $TL_n(q)$ is
[the Catalan count](#rem:hecke-radical-is-temperley-lieb), and the positivity of the
star form on that quotient is [star-form positivity](#prop:markov-gram-star-positive);
neither is re-proved here.

The idea is that this is the contrapositive of
[the kernel obstruction](#prop:gram-degeneracy-blocks-connes). A kernel direction of
$L$ costs nothing to move along, so if the two states disagree on it, the objective
$|\varphi - \psi|$ can be pushed past any bound without leaving the unit ball of $L$.
A finite distance therefore leaves no room for such a direction.

Fix the data: a Lipschitz seminorm $L$, two states $\varphi$ and $\psi$, a bound $M$
with $|\varphi(b) - \psi(b)| \le M$ for every $b$ with $L(b) \le 1$, and an element $k$
with $L(k) = 0$. Write $\Delta(b) = \varphi(b) - \psi(b)$; it is linear because both
states are. The unit ball of $L$ is not empty, since $L(0) = 0$, so pick any $a$ with
$L(a) \le 1$.

*Step 1: the line through $a$ in direction $k$ stays admissible.* A seminorm is
subadditive and absolutely homogeneous, so for every scalar $t$
$$
  L(a + tk) \;\le\; L(a) + |t|\,L(k) \;=\; L(a) \;\le\; 1 .
$$
Every point $a + tk$ is a competitor in the supremum.

*Step 2: suppose $\Delta(k) > 0$ and derive a contradiction.* Along the line the
objective is affine in $t$:
$\Delta(a + tk) = \Delta(a) + t\,\Delta(k)$. Take
$t = (M - \Delta(a))/\Delta(k) + 1$. Then
$$
  \Delta(a + tk) \;=\; M + \Delta(k) \;>\; M ,
$$
which is exactly the obstruction of
[the kernel proposition](#prop:gram-degeneracy-blocks-connes): an admissible element
exceeds the proposed bound. This contradicts the hypothesis on $M$, so
$\Delta(k) \le 0$.

*Step 3: the other sign.* The element $-k$ also has $L(-k) = |{-1}|\,L(k) = 0$, so
Step 2 applied to $-k$ gives $-\Delta(k) \le 0$. Together, $\Delta(k) = 0$, that is,
$\varphi(k) = \psi(k)$.

Only the ordered-field structure of the scalars is used: the argument never adjoins a
value $+\infty$, it only exhibits an admissible element beyond each finite bound.

Applied to the Markov--Gram seminorm, the kernel of $L$ contains the radical of the
pairing, so a finite distance requires every state pair under consideration to agree
on the radical. A pair that separates a radical direction has infinite distance, so
the distance can be finite on the whole state space only after the radical is
quotiented away, which is the repair the corollary names. ∎
