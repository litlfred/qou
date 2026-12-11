The hyperbolic volume vanishes on every non-hyperbolic link, by
convention ([Kashaev--Murakami--Murakami convention](#conj:kashaev-volume-conjecture)).

Two classical facts say which of these closures are hyperbolic \cite{martelli2016}. A hyperbolic $3$-manifold is irreducible (Cor. 9.2.17), and the complement of a link is reducible exactly when the link is split (§11.2), so an unlink of two or more components is not hyperbolic. The unknot is the $(p, 1)$-torus knot (Ex. 11.2.4), and torus knots are not hyperbolic (Thm. 14.1.10 and the remark after it: torus, satellite and hyperbolic knots are mutually exclusive). So no unlink, of any number of components, is hyperbolic.

1. **Identity.** $\overline{\mathbf{1}}$ is $n$ parallel circles bounding disjoint discs, the $n$-component unlink, so $\mathrm{Vol}(\overline{\mathbf{1}}) = 0$.

2. **One crossing.** $\sigma_i^{\pm 1}$ joins strands $i$ and $i+1$ by a single
   crossing, so in the closure they form one component whose diagram has a single
   kink; a Reidemeister I move removes it. The closure is an unknot together with $n-2$
   disjoint unknotted circles, the $(n-1)$-component unlink, so
   $\mathrm{Vol}(\overline{\sigma_i^{\pm 1}}) = 0$.

These are all the words in the support of $\gamma$.

**Why the volume is not linear.** The two cases above cannot be combined by extending $\mathrm{Vol}$ to a linear functional on $H_n(q)$, because no such linear extension exists. The
six positive permutation braids $\mathbf{1}, \sigma_1, \sigma_2, \sigma_1\sigma_2,
\sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$ span $H_3(q)$, and their closures
(unlinks, the unknot, the Hopf link) all have volume $0$. A linear map that
agreed with $\mathrm{Vol}$ on them would vanish on all of $H_3(q)$, including on
$\sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$, whose closure is $4_1$ with
$\mathrm{Vol}(4_1) = 2.0299\ldots \neq 0$ \cite{thurston1978}. The argument uses two facts: a linear map that vanishes on a set vanishes on its span, and the figure-eight knot complement is hyperbolic with nonzero volume.

**Scope.** The lemma establishes only the *archimedean shadow* — the
real-valued volume image. It does **not** identify $\gamma$ with the
gauge boson of any physical theory; that identification is interpretive
and is discussed in [breit-wheeler-vertex](#rem:breit-wheeler-vertex)
and the photon-energy section of the manuscript.

**Exclusion.** Every braid word in the support of a degree-one element has
volume $0$, so a degree-one element cannot reach a hyperbolic closure through any
of its words. A hyperbolic closure needs a word with at least two crossings
(in fact at least four, since every link with crossing number at most $3$ is
non-hyperbolic).

**Relation to higher-degree contributions.** When the :refterm[photon]{#photon} couples to
a massive state $\beta_m$, the product $\gamma \cdot \beta_m$ shifts in
the degree-lex filtration by $+1$ but otherwise transforms representation
content through the Pieri rule
([Pieri photon shift](#prop:pieri-photon-shift)). The lemma here is the
*base case* of that ladder. $\blacksquare$
