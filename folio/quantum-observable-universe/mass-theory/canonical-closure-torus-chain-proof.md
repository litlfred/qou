The word is a chain of blocks that overlap in one strand each, so its closure
is a connected sum, and bridge number adds under connected sum up to the one
shared maximum per sum. A closed $3$-braid that is not two-bridge has bridge
number $3$, so $A$ such pieces give $3A - (A-1) = 2A + 1$. Milnor's theorem then
turns the bridge number into curvature.

**Step 1: the block chain.** Nucleon $k$ uses only generators $3k$ and $3k+1$,
so it acts on strands $3k, 3k+1, 3k+2$. Nucleon $k$ is joined to nucleon $k+1$
by the single interface letter $\sigma_{3k+2}^{\pm 1}$, and each interface
lies between the last strand of one block and the first strand of the next.
The Lean of the [component count](#prop:canonical-nuclear-word-components)
records this shape (`block_support`, `signedWord_gens`).

**Step 2: components.** By the [component count](#prop:canonical-nuclear-word-components),
every branch closure has $\mu = A+1$ components. This is proved, for every $A$.

**Step 3: connected sum.** Cut $W$ just before an interface letter
$\sigma_{3k+2}^{\varepsilon}$. The left part acts on strands up to $3k+2$, and
the right part from $3k+2$ on, so the two parts share exactly that strand. By
the [shared-strand decomposition](#prop:closed-braid-connected-sum)
\cite{birman1974}, the closure is the connected sum of the two closures along
the components through that strand. The interface letter itself closes to
$T(2, \pm 1)$, the unknot, and summing with an unknot changes nothing. Cutting
at every interface gives $L = N_0 \# \cdots \# N_{A-1}$. A connected sum of
two links joins one component of each, so the count is
$2A - (A - 1) = A + 1$, in agreement with Step 2.

**Step 4: the pieces.** Each $N_k$ is the closure of an eleven-letter
$3$-braid, which SnapPy identifies as in the table of the statement, with a
hyperbolic structure. Each has bridge number at most $3$, because it is a
closed $3$-braid. Each is non-split with two components, so its bridge number
is at least $2$. It equals $2$ only if the link is two-bridge. Two-bridge links
are alternating, so $L9n10$ and $L11n202$ are not two-bridge. A two-bridge link
of determinant $p$ is $b(p, q)$ for some $q$ prime to $p$, and $L9a21$ ($p =
50$) and $L11a252$ ($p = 124$) are isometric to none of them. So every piece
on a uniform branch has bridge number exactly $3$.

**Step 5: bridge number.** Bridge number is additive under connected sum up
to the shared maximum: $b(L_1 \# L_2) = b(L_1) + b(L_2) - 1$. Hence
$b(L) = 3A - (A - 1) = 2A + 1$. The upper bound also comes directly: deleting
the $A-1$ interface bands leaves a closed braid on $2A + 1$ strands.

**Step 6: curvature.** [Milnor's theorem](#prop:milnor-total-curvature-bridge)
\cite{milnor1950} states that the infimum of total curvature over the isotopy
class is $2\pi\,b(L)$. With Step 5 this gives $2\pi(2A+1)$.

Steps 1 and 2 are proved in Lean. Steps 3 to 6 rest on inputs that are not
proved here, which is why the result is a conjecture (bean qou-72du): the
shared-strand decomposition, whose locator in the cited source is unchecked;
the identification of the four nucleon links and their non-two-bridge status,
which is computational; the fact that two-bridge links are alternating;
additivity of bridge number for connected sums of links, which Schubert proved
for knots and whose link case still needs a checked source; and Milnor's
theorem for links, since Milnor's paper treats knots.
