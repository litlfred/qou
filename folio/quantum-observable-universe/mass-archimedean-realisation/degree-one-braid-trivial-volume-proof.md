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

**Why the volume is not linear ($n \ge 3$).** The two cases above cannot be combined by extending $\mathrm{Vol}$ to a linear functional on $H_n(q)$, because for $n \ge 3$ no such linear extension exists. Start with $n = 3$. The
six positive permutation braids $\mathbf{1}, \sigma_1, \sigma_2, \sigma_1\sigma_2,
\sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$ span $H_3(q)$, and their closures
(unlinks, the unknot, the Hopf link) all have volume $0$. A linear map that
agreed with $\mathrm{Vol}$ on them would vanish on all of $H_3(q)$, including on
$\beta = \sigma_1\sigma_2^{-1}\sigma_1\sigma_2^{-1}$, whose closure is $4_1$ with
$\mathrm{Vol}(4_1) = 2.0299\ldots \neq 0$ \cite{thurston1978}.

For $n \ge 4$, put $s = \sigma_3\sigma_4\cdots\sigma_{n-1} \in H_n(q)$. The assignment $\sigma_i \mapsto \sigma_i$ ($i = 1, 2$) is an algebra map $H_3(q) \to H_n(q)$, because the defining relations of $H_3(q)$ hold in $H_n(q)$. So the expansion $\beta = \sum_w c_w T_w$ over the six permutation braids $T_w$ also holds in $H_n(q)$, and multiplying on the right by $s$ gives $\beta s = \sum_w c_w\, T_w s$. Each word $T_w s$ is obtained from the $3$-strand braid $T_w$ by $n - 3$ Markov stabilisations ($b \mapsto b\,\sigma_k$ from $k$ to $k+1$ strands, for $k = 3, \dots, n-1$), and a stabilisation does not change the closure. So $\overline{T_w s} = \overline{T_w}$ has volume $0$, while $\overline{\beta s} = \overline{\beta} = 4_1$ has nonzero volume. A linear map agreeing with $\mathrm{Vol}$ on braid words would give $0 = \sum_w c_w \mathrm{Vol}(\overline{T_w s}) = \mathrm{Vol}(4_1) \neq 0$. The argument uses three facts: a linear map that vanishes on a set vanishes on its span, Markov stabilisation preserves the closure, and the figure-eight knot complement is hyperbolic with nonzero volume.

For $n = 2$ the clause fails, which is why it is stated for $n \ge 3$: every braid word in $B_2$ is $\sigma_1^k$, its closure is the $(2,k)$-torus link (an unlink or unknot for $|k| \le 1$), none of these is hyperbolic, and the zero map agrees with the volume on all of them.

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
