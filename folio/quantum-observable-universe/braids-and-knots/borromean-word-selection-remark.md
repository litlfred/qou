The Borromean observable takes the word $\beta_{\mathrm{Bor}}$ as input. Three results
fix it.

**It builds the others.** By [the generation proposition](#prop:neutral-braids-from-borromean), every pure three-braid
with zero pairwise linking is a product of conjugates of $\beta_{\mathrm{Bor}}$ and its inverse by pure braids.
No other class has this property. Modulo its centre the group of pure three-braids is free on
$\sigma_0^2$ and $\sigma_1^2$ \cite{kassel2008}, and by a theorem of Magnus two elements of a free group with the
same normal closure are conjugate up to inversion \cite{bogopolski-sviridov2008}. The half twist $\sigma_0\sigma_1\sigma_0$ conjugates
$\beta_{\mathrm{Bor}}$ to its inverse, so up to conjugacy in $B_3$ the choice is unique. This criterion
uses neither length nor energy. It does assume that the word is pure, has zero pairwise linking,
and generates all such words.

**It costs least.** Zero pairwise linking forces writhe $0$. At writhe $0$ the :refterm[crossing energy]{#crossing-energy} of a word is
its length times $(q - q^{-1})/2$, so for $q > 1$ minimising the crossing energy is
minimising length. By [the minimality theorem](#thm:borromean-word-minimal), the
words of least energy among non-trivial pure zero-linking three-braids are exactly the
conjugates of $\beta_{\mathrm{Bor}}$. Minimising crossing energy therefore selects
the word up to conjugacy.

**Its trace leaves no room for a second word.** The Wedderburn form of the Markov trace of a writhe-$0$ three-strand word depends on the
word only through $\chi_{(2,1)}$. By [the character theorem](#thm:borromean-character-fibre),
no other conjugacy class at writhe $0$, of any length, shares the value of
$\chi_{(2,1)}$ with $\beta_{\mathrm{Bor}}$ at $q = i$ and $q = 2$. So the trace
seen by the :refterm[mass identity]{#mass-identity} does not leave room for a second word.
