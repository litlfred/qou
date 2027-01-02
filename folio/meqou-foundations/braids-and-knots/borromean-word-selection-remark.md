The Borromean observable takes the word $\beta_{\mathrm{Bor}}$ as input. The results
below fix it.

**It builds the others.** By [the generation proposition](#prop:neutral-braids-from-borromean), every pure three-braid
with zero pairwise linking is a product of conjugates of $\beta_{\mathrm{Bor}}$ and its inverse by pure braids.
No other class has this property. Modulo its centre the group of pure three-braids is free on
$\sigma_0^2$ and $\sigma_1^2$ \cite{kassel2008}, and by a theorem of Magnus two elements of a free group with the
same normal closure are conjugate up to inversion \cite{bogopolski-sviridov2008}. The half twist $\sigma_0\sigma_1\sigma_0$ conjugates
$\beta_{\mathrm{Bor}}$ to its inverse, so up to conjugacy in $B_3$ the choice is unique. This criterion
uses neither length nor energy. It does assume that the word is pure, has zero pairwise linking,
and generates all such words.

**It costs least.** Zero pairwise linking forces writhe $0$. At writhe $0$ the :refterm[crossing energy]{#meqou-standard-model:crossing-energy} of a word is
its length times $(q - q^{-1})/2$, so for $q > 1$ minimising the crossing energy is
minimising length. By [the minimality theorem](#thm:borromean-word-minimal), the
words of least energy among non-trivial pure zero-linking three-braids are exactly the
conjugates of $\beta_{\mathrm{Bor}}$. Minimising crossing energy therefore selects
the word up to conjugacy.

**Its trace leaves no room for a second word.** The Wedderburn form of the Markov trace of a writhe-$0$ three-strand word depends on the
word only through $\chi_{(2,1)}$. By [the character theorem](#thm:borromean-character-fibre),
no other conjugacy class at writhe $0$, of any length, shares the value of
$\chi_{(2,1)}$ with $\beta_{\mathrm{Bor}}$ at $q = i$ and $q = 2$. So the trace
seen by the :refterm[mass identity]{#meqou-geometry-and-mass:mass-identity} does not leave room for a second word.

**General-tower knot, link, and braid topology across $d = 1, \dots, 7$.** Codimension-$2$ knotting embeds $S^{d-2}$ in $\mathbb{R}^d$, while Gauss linking pairs spheres of dimensions $k_1, k_2$ satisfying $k_1 + k_2 + 1 = d$. Equal-dimension sphere self-linking ($k + k + 1 = d$ for $k \ge 1$) therefore obeys an exact odd-dimension parity law: it exists if and only if $d$ is odd and $d \ge 3$ ($S^1$--$S^1$ at $d = 3$, $S^2$--$S^2$ at $d = 5$, $S^3$--$S^3$ at $d = 7$) and is strictly forbidden in every even spatial dimension ($d = 2, 4, 6$). Moreover, one-dimensional loop knotting and loop-to-loop linking hold simultaneously if and only if $d = 3$: in every $d \ge 4$, $1 + 1 + 1 < d$ unknots and unlinks all $S^1$ loops, shifting nontrivial topology strictly to higher $(d - 2)$-spheres. At the algebraic exchange level, the Hecke quadratic relation $(T - q)(T + q^{-1}) = 0$ collapses to symmetric/antisymmetric exchange involution $T^2 = 1$ if and only if $q^2 = 1$, whereas every QOU deformation $q > 1$ enforces non-involutive braiding with $q^{-2} < 1 < q^2$ ($0.81165 < 1 < 1.23205$ and $[2]_{q_0} = 2.01090 > 2$ at $q_0$). Requiring both symmetric/antisymmetric exchange dimension and one-dimensional loop knotting selects $d = 3$ uniquely. At $t = q_0^2$ and $u = t + t^{-1} - 2$, the distinguished $d = 3$ links obey exact Jones-polynomial locks: the right-handed trefoil $3_1$ is strictly chiral ($0.79807$ vs. mirror $0.91236$), the figure-eight knot $4_1$ is identically amphichiral ($V_{4_1}(t) = u^2 + 3u + 1 = 1.13303 > 1$), the Hopf link $2_1^2$ yields $-2.79487$, and the three-component Borromean link $6_2^3$ is identically amphichiral with $V_{\mathrm{Bor}}(t) = 4 + u - 3u^2 - u^3 = 4.03789$ ($V_{\mathrm{Bor}}(1) = 4$).

**It has least action.** The [least-action theorem](#thm:borromean-core-least-action) selects the same class by the
principle that selects [the photon vertex](#meqou-standard-model:thm:photon-vertex-least-action), with no count of
crossings. Among braids of exponent sum $0$ the photon vertex $V = \sigma_0\sigma_1^{-1}$ has
least action, $-2$. Its cube is pure with zero linking numbers, and among the non-trivial braids
with these two properties it has least action, $4$. The restriction to pure braids with zero
linking is an input: without it the least action is that of $V$. The trivial braid is excluded as
well, since its action is $0$.
