In the classical setting, circuits of reversible Toffoli gates \cite{toffoli1980,bennett1973} compute every finite bit function and three-dimensional steady contact Reeb flows simulate arbitrary Turing machines ([classical Reeb Turing completeness](#meqou-geometry-and-mass:prop:reeb-turing-completeness-classical)), while on the unit circle $|q| = 1$ at admissible roots of unity $q^2 = e^{2\pi i / r}$ unitary braid representations achieve special-unitary density on irreducible Jones--Wenzl summands ([Freedman--Larsen--Wang summand density](#meqou-geometry-and-mass:prop:flw-jones-wenzl-density)). For real $q > 0$ with $q \neq 1$, finite Hecke schedules remain algebraically invertible, because the quadratic relation makes each generator invertible, though non-unitary. Whenever arithmetic is encoded into such a countable braid-program repertoire ([Skein Turing machine](#meqou-geometry-and-mass:rem:skein-turing-machine)), Gödel's first incompleteness theorem \cite{goedel1931} and Turing's halting theorem \cite{turing1936} guarantee true degree-$0$ predicates that no finite derivation or terminating algorithm decides.

Within the QOU, Turing undecidability, Gödel incompleteness, and horizon opacity arise as three faces of a single structural mechanism: **the inaccessibility of degree-$0$ sections** ([the geometry of incompleteness](#meqou-geometry-and-mass:thm:geometry-of-incompleteness)).

**The triangle.**

| Vertex | Statement | Algebraic form |
|--------|-----------|---------------|
| Countable braid computation | Every finite program is encoded by a finite braid word | Sections factoring through finite $\beta \in B_n$ span $\Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)$ |
| Gödel--Turing diagonalisation | Arithmetic encoding forces functions and truths outside finite derivation | $\Gamma(\mathcal{S}, A_0) \supsetneq \Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)$: the full section space strictly contains the computable fragment |
| Horizon degree-$0$ opacity | Degree-$0$ answers vanish along the horizon boundary while higher jets persist | $\Gamma(\mathcal{H}_c, A_0) = 0$: inaccessible degree-$0$ data sit behind the horizon locus |

All three vertices rest on the filtration split between degree-$0$ data (the decision value, truth value, or bulk identity) and degree $\geq 1$ data (partial witnesses, bounded-order jet truncations, or boundary radiation).

**Incompleteness is computational-horizon non-emptiness.**

Any section $E \in \Gamma(\mathcal{S}, A_0) \setminus \Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)$ that does not factor through a finite braid computation acts as a Gödelian degree-$0$ datum. The locus cut out by such sections is the [computational horizon](#meqou-geometry-and-mass:def:computational-horizon) $\mathcal{H}_c = V(\mathfrak{h}_c)$, bounding the :refterm[polynomial observable subcategory]{#meqou-geometry-and-mass:polynomial-observable-subcategory} $\mathcal{R}^{\circ}$ along the [computational boundary](#meqou-geometry-and-mass:def:computational-boundary):

$$
  \text{G\"{o}del--Turing diagonal witness}
  \;\;\longleftrightarrow\;\;
  E \in \Gamma(\mathcal{S}, A_0) \setminus
    \Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)
  \;\;\longleftrightarrow\;\;
  E\big|_{\mathcal{H}_c} = 0.
$$

**Comparison with physical horizon opacity.**

In the physical horizon dictionary developed later in this chapter, the jet-horizon condition $\Gamma(\mathcal{H}, A_0) = 0$ mirrors $\Gamma(\mathcal{H}_c, A_0) = 0$: degree $\geq 1$ boundary evidence can propagate across the horizon surface while exact degree-$0$ interior answers remain unextractable by bounded external observers \cite{hawking1975}. Under this reading, information behind a horizon is neither algebraically destroyed nor finitely computable from outside: it occupies the semantic complement $\Gamma(\mathcal{S}, A_0) \setminus \Gamma_{\mathrm{fin}}(\mathcal{S}, A_0)$ forced whenever a countable computation system embeds arithmetic ([incompleteness implies non-empty horizon](#meqou-geometry-and-mass:prop:incompleteness-implies-horizon)).

**Self-reference across regimes.**

1. Reversible Toffoli circuits and three-dimensional contact Reeb flows encode universal classical arithmetic circuits, and on $|q| = 1$ at admissible roots of unity $q^2 = e^{2\pi i / r}$ (unitary Jones--Wenzl summand density) countable braid programs encode universal quantum ones. For real $q > 0, q \neq 1$ the braid schedules remain algebraically bijective on finite lattices, and no encoding of a reversible gate by them is claimed.
2. Any countable program repertoire $(P, e, \mathrm{eval})$ carrying an $\mathbb{N}$-embedding admits diagonal degree-$0$ functions outside $\mathrm{im}(\mathrm{eval})$.
3. Those non-computable sections populate $\mathcal{H}_c \neq \varnothing$, while super-polynomial $3^{3n}$ skein-tree inspection furnishes an independent physical bandwidth witness of degree-$0$ inaccessibility even when formal provability is unrestricted.
