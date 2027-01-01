This section collects the open problems of this chapter, each stated
with a falsifiable test.

**Consolidated inventory.**
Every structural ingredient the chapter uses, with its tier
([the root-system section](#sec:a2-root-system)).  Items marked *open*
name the missing object precisely.  The "Where" column points to the
numbered items below by *name* rather than by number, so that reordering
the list cannot silently break the pointers.

| Ingredient | Status | Where |
|---|---|---|
| $H_3(q)$ has Coxeter type $A_2$; $W(A_2) \cong S_3$ | standard, and true by construction ($B_n$ has type $A_{n-1}$) | [$A_2$ from three strands](#meqou-foundations:prop:a2-from-three-strands) |
| $A_2$ Cartan datum is independent of $q$ under Drinfeld--Jimbo quantisation | true by construction: $\mathcal{U}_q(\mathfrak{g})$ is built from the Cartan matrix | [$q$-deformation](#rem:q-deformation-weight-lattice) |
| Serre exponent; root-angle ratio; the "two $2$s" separation (the Serre coefficient $[2]_q$ *moves* with $q$ while the Cartan datum does not) | proved | [$q$-deformation](#rem:q-deformation-weight-lattice) |
| Weight multiplicities and tensor product multiplicities are $q$-independent, for $q$ not a root of unity; the modules are still not tensor-equivalent to those of $\mathfrak{g}$ | **proved** ([weight multiplicities](#meqou-foundations:prop:quantum-group-weight-multiplicities), [no symmetry](#prop:quantum-modules-no-symmetry)) | [$q$-deformation](#rem:q-deformation-weight-lattice) |
| Quantum Schur–Weyl duality $\mathcal{U}_q(\mathfrak{gl}_N) \leftrightarrow H_n(q)$ | standard, [Jimbo's theorem](#meqou-foundations:prop:quantum-schur-weyl-duality) \cite{jimbo1986}; at generic $q$ over a field the trace side is **proved**: the Markov trace of the Jimbo action is the level-$N$ Wenzl sum $\sum_\lambda w_\lambda \chi_\lambda$, its kernel is the trace radical, and each multiplicity space has trace $s_\lambda(1, q^2, \dots, q^{2(N-1)})$, the $q$-Weyl character. The double centraliser is **proved** over any field, for every $q \neq 0$ that is not a root of unity | [Schur–Weyl](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels) |
| $\mathbf{3} \otimes \bar{\mathbf{3}} = \mathbf{8} \oplus \mathbf{1}$; $\dim \mathrm{Sym}^3(W_3^*) = \binom{5}{3} = 10$; quantum $[3]_q^3 = (q^2 + q^{-2})[5]_q + 2[2]_q[4]_q + 1$; weight tables | decomposition of $V \otimes V^*$ into irreducibles of $U_q(\mathfrak{sl}_N)$, polynomial-module dimension $10 \neq 4$, and generic-$q$ quantum dimension balance **proved**; the decuplet weight is the Markov trace of the three-strand cable symmetriser at the $\mathfrak{sl}_3$ parameter, $[3]^3 \operatorname{tr}(P_{(3)}) = [4][5]/[2]$ (the hook-content dimension, $10$ at $q = 1$; here $N = 3$, $k = 2$), and the colour singlet $(1,1,1)$ has $\operatorname{tr}(P_{(1^3)}) = 1/[3]^3$; applicability to $\mathrm{SU}(3)_{\mathrm{f}}$ **conditional on $N = 3$** | [meson octet](#prop:meson-octet-decomposition), [decuplet](#prop:borromean-decuplet) |
| $N = 2$ cannot host the eightfold-way decomposition | **proved**: $\dim V_{(1^3)} = \binom{N}{3}$ by the [dimension formula](#meqou-foundations:prop:weyl-module-dimension), and $\binom{N}{3} = 0 \iff N < 3$. For the singlet channel there is also a direct proof: the alternating part of $(\mathbb{Q}^N)^{\otimes 3}$ is zero if and only if $N < 3$ (pigeonhole one way, a determinant witness the other), with no hook-content formula. The general row cap $\ell(\lambda) \le N$ is **proved** for the Jimbo action at generic $q$ and for the Wenzl weights, and from the Markov rule alone for the antisymmetriser: at $[N] z = q^N$ the antisymmetriser on $N+1$ or more strands has trace $0$. The quantum dimensions are the principal specialisations $s_\lambda(1, q^2, \dots)$; for the one-row shapes the hook-content form is derived from the Markov trace of the cable symmetriser | [Schur–Weyl](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels) |
| $\dim V = N = 3$ for the rank-three fundamental $W$ (the colour triple) | **postulated**: the framework supplies $\dim V = 2$ (given the [continuum axiom](#meqou-foundations:def:quantum-observable-universe), axiom N0) and no $q$ raises the row cap, so $N = 3$ enters as the axiom datum $W$ of [the flavoured definition](#def:flavoured-quantum-observable-universe) (a second fundamental strand, of degree three; [degree and rank](#meqou-foundations:prop:fundamental-strand-degree) then give rank three, and $W$ not self-dual). The *obstruction* is proved; a *construction* of $W$ from the :refterm[aether]{#meqou-annexes:aether} is still missing | item *The $N = 3$ problem* |
| No object of the single-fibre category reaches $\dim W = 3$ through the $\mathrm{Sym}^2$ gate | **proved**, and at *object* level rather than only for irreducible summands: the Frobenius--Schur count forces a passing $W$ to be a sum of pairwise *distinct* even-dimensional irreps, so $\dim W$ is even, and $3$ is odd | item *The $N = 3$ problem* |
| Inequivalent fibre functors of the single-fibre category | **proved**: [they exist at every dimension](#meqou-foundations:prop:fibre-functors-from-forms) $n \ge 2$ and are real at $q_0$; and **proved** that [none of them supplies a one-dimensional summand](#prop:fibre-functor-cube-no-singlet) of $V^{\otimes 3}$ --- every summand has rank $rn$ or $n^3 - rn$ with $r \le 2$, which excludes $\mathbf{10} \oplus \mathbf{8} \oplus \mathbf{8} \oplus \mathbf{1}$ at every $n$ | item *The $N = 3$ problem* |
| Writhe-to-isospin map $w \mapsto I_3$ on the nucleon doublet | derived, scale-free, no fitted parameters, for the writhe of the inter-nucleon arc; the nucleon braid word has writhe $0$ for both nucleons | [flavour charges](#rem:flavor-charge-assignments) |
| Hypercharge and split-bundle $F = V_2 \oplus W_3^*$ coupling | **derived up to one premise**, given the colour datum $W$ of axiom S0 ([the Standard Model](#def:standard-model)): single-fibre writhe map falsified ($p$, $n$ share the strong hypercharge $Y_s = +1$); on $F = V_2 \oplus W_3^*$ ($z_3 = q^3/[3]_q$), tracelessness $2y_2 + 3y_3 = 0 \iff y_3 = -\tfrac{2}{3}y_2$ is **proved** (fixing doublet $y_2 + y_3 = +\tfrac{1}{6}$ at $y_2 = \tfrac12$, Killing Weinberg ratio $3/8$, and separating $\bar u = -\tfrac{2}{3}$ from $d = -\tfrac{1}{3}$); and, given the postulated $W$ of [the flavoured definition](#def:flavoured-quantum-observable-universe), the hypercharge generator is **unique up to scale**: a traceless operator on $V \oplus W^*$ commuting with $\mathfrak{sl}(V)$ and $\mathfrak{sl}(W^*)$ is a multiple of $\mathrm{diag}(3,3,-2,-2,-2)$, tracelessness coming from $\Lambda^5 F \cong \Lambda^2 V \otimes \Lambda^3 W^* \cong \emptystrand$; the scale is fixed by one neutral line of $V$, part of :refterm[N12]{#meqou-foundations:named-choice-n12} (neutral lepton fixes charges), so the weak hypercharge $Y$ (with $Q = T_3 + Y$) is **derived up to that premise**; no second crossing invariant is needed | [flavour charges](#rem:flavor-charge-assignments), item *Hypercharge* |
| Baryon octet weight degeneracy and $H_3(q)$ $S^{(2,1)}$ diquark split | **proved** (exclusion + operator split), **open** (scale): weight-only formulas give $m_\Lambda = m_{\Sigma^0}$ (excluded at $77\;\mathrm{MeV}$), while internal $S^{(2,1)}$ diquark projectors $P_\Lambda, P_{\Sigma^0}$ give $\mathrm{tr}(P_\Lambda V^3) - \mathrm{tr}(P_{\Sigma^0} V^3) = (q - q^{-1})^3(q^2 + q^{-2})[3]_q/[2]_q \neq 0$ ($31.5\;\mathrm{MeV}$ at $q_0$ vs empirical $77.0\;\mathrm{MeV}$) | [baryon octet](#prop:baryon-octet-decomposition) |
| Ordered three-strand clasp $\beta_{\mathrm{clasp}}(n_1, n_2)$ on neutral mesons | **proved** (invariants), **open** (absolute mass scale): $\mathrm{SL}_2(\mathbb{Z})$ trace $2n_1n_2 + n_1 + n_2 + 3 \ge 27 > 2$ across $\{3,5,7\}^2$, separating $\bar D^0 = (-5,+3)$ from $K^0 = (+3,-5)$ in both $z_2$ and $z_3$ Markov traces | [meson mass splitting](#rem:meson-mass-splitting), [dictionary supplement](#rem:dictionary-flavor-layer) |
| $\mathrm{PSL}(2,7) \cong \mathrm{GL}(3,\mathbb{F}_2)$, order $168$, irreps $\{1,3,\bar 3,6,7,8\}$ | standard; machine-verified numerically | [colour from $G_2$](#prop:color-su3-from-g2) |
| $S_4$ bridge: transitive on local Fano lines | **proved** | [Fano symmetries](#prop:fano-symmetries-lift-to-octonions) |
| The $S_4$ bridge selects the Klein quartic | **refuted** (verified by exact computation), and not narrowly: the $S_4$-invariant quartics form a pencil, so *infinitely many* pairwise non-isomorphic genus-3 curves admit $S_4$ (Fermat is the member $t = 0$ of the pencil, $t$ being the pencil parameter, not a partition). The datum has essentially no separating power | [colour from $G_2$](#prop:color-su3-from-g2) |
| Bring $\to$ Klein-quartic genus degeneration | **excluded** under its own three premises (a structural exclusion): the pinch supplies an $S_4$-stable pair of marked points, and $S_4$ has *no orbit of size $\le 2$* on $\mathbb{P}^2$, since the $3$-dimensional representation and its restriction to $A_4$ are both absolutely irreducible ([**proved**](#prop:octahedral-quartic-pencil)). No smooth plane quartic carries such a pair, and Klein is not :refterm[hyperelliptic]{#meqou-geometry-and-mass:hyperelliptic-quintic}. Rescue requires explicitly dropping one premise: hyperelliptic target, multi-node/separating pinch, or non-faithful $S_4$ | [colour from $G_2$](#prop:color-su3-from-g2) |
| Octonionic $\mathbf{3}$ passes the $\mathrm{Sym}^2$ gate | **proved**: at dimension three, passing the gate forces a complex-type summand, and the Günaydin--Gürsey triple is complex type --- every $J_6$-compatible $\mathfrak{su}(3)$-invariant bilinear form on the colour triplet vanishes, so $\mathrm{Sym}^2(\mathbf{3})$ has no singlet and $\mathbf{3} \not\cong \bar{\mathbf{3}}$ | [Schur–Weyl](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels) |
| The octonion algebra $\mathbb{O}$ and $G_2 = \mathrm{Aut}(\mathbb{O})$ | **established**: [definition](#def:octonion-algebra) in [the colour-algebra section](#sec:color-algebra), with $\mathrm{Der}(\mathbb{O}) = \mathfrak{g}_2$ (\cite{baez2002}) and the Baez-convention multiplication | [definition](#def:octonion-algebra) |
| Continuous $G_2$ completion ($S^6 = G_2/\mathrm{SU}(3)_{\mathrm{c}}$) | Lie-algebra level **proved**: $\dim \mathrm{Der}(\mathbb{O}) = 14$ and the stabilizer of a unit imaginary has $\dim = 8$, so $\dim \mathfrak{g}_2 - \dim \mathfrak{su}(3) = 6 = \dim S^6$. **Open**: the continuous Lie group $G_2$ and the coset $S^6$ themselves — an infrastructure gap, not a structural one | item *Continuous $G_2$ completion* |
| Flavour vs. colour ($\mathrm{SU}(3)_{\mathrm{f}}$ vs. $\mathrm{SU}(3)_{\mathrm{c}}$) \cite{greenberg1964} | **shared**: one $W$ serves both roles; $\mathrm{SU}(3)_{\mathrm{f}}$ is approximate and an exact flavour object is Open | item *Flavour versus colour separation* |
| Gell-Mann–Okubo has no discriminating power | **proved**: $4m_K^2 - 3m_\eta^2 - m_\pi^2 = 0$ identically for *any* first-order octet breaking | [meson mass splitting](#rem:meson-mass-splitting) |
| :refterm[Meson]{#categorical-meson} mass splitting; the GMO **deviation** | **partially resolved** (sign), **open** (magnitude): rational quantum Casimir gives $(4M_K - 3M_\eta - M_\pi)/(M_\pi - M_\eta) = -((q-1)/(q+1))^2$ (**proved**, matching both meson $+$ and baryon $-$ signs at $q_0$), but accounts for only $1.21\%$ of the $6.43\%$ meson deviation; $\eta$--$\eta'$ mixing remains open | [meson mass splitting](#rem:meson-mass-splitting), item *The Gell-Mann--Okubo deviation* |
| Spin–flavour–colour selection of the Young symmetriser | **reduced to two labelled inputs**: given Fermi statistics and a colour singlet, the spin $\otimes$ flavour factor is forced symmetric, at $N_c = 3$ the colour singlet is unique up to scale, and symmetry of the spin $\otimes$ flavour factor pairs spin $3/2$ with the decuplet and spin $1/2$ with the octet (**proved**). **Open**: deriving either input from the braid structure | item *Spin--flavour--colour selection rule* |
| Truncation ("freeze-out") mechanism | **open**: heuristic, no derivation; the Müger-centre reading is excluded at generic $q$ and gives only $\mathrm{SU}(2)$ at $q \to 1$ | item *Truncation mechanism* |
| Three generations | **superseded as the generation assignment** ([named choice](#meqou-foundations:sec:introduction-named-choices) N5): the charged leptons are the even ladder $T(2,2g)$, $g = 1,2,3$, and the count of three is proved on that ladder (*Conditional* on null-homologous components). The odd-winding filter $n \in \{3,5,7\}$ from an essential Seifert boundary (former N39, retired) is kept below as a record of the earlier route; it feeds nothing current | item *Three generations* |

The chapter cannot do without **$N = 3$**: the meson octet, the baryon
multiplets, and every quark row of the dictionary are conditional on a
three-dimensional partner, which is unavailable from a single fibre.  As
shown in the Standard Model appendix and in
[the flavour-charges remark](#rem:flavor-charge-assignments),
**hypercharge** is coupled to that same missing partner: on the split
bundle $F = V_2 \oplus W_3^*$ ($z_3 = q^3/[3]_q$), tracelessness forces
$y_3 = -\tfrac{2}{3}y_2$ with no free parameter, whereas without $W_3^*$
the chapter reproduces $I_3$ alone and cannot close the
Gell-Mann--Nishijima relation.

1. **The $N = 3$ problem.**
   Schur--Weyl duality \cite{jimbo1986}
   ([Proposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels))
   requires the fundamental representation to be $3$-dimensional.  The
   single-fibre tower has $\dim V = 2$ (the standard single-fibre
   construction; the :refterm[Descartes condition]{#meqou-geometry-and-mass:archimedean-condition} $\chi(\mathcal{A}) = -6$ is
   compatible with but does not uniquely force $N = 2$).  That $N = 2$
   *cannot* host the decomposition is proved
   (the alternating channel
   $\binom{N}{3}$ vanishes iff $N < 3$, and the decuplet dimension forces
   $N = 3$) --- so the obstruction is settled and only the construction is
   missing.  In [the flavoured definition](#def:flavoured-quantum-observable-universe), the rank-three fundamental is
   *postulated* as the axiom datum $W$ (read as the colour triple; flavour is derived) of
   [the flavoured definition](#def:flavoured-quantum-observable-universe), with
   axiom W2 for both $V$ and $W$; results that use $W$ are consequences of the
   extended axioms, not derivations from the original ones.  *Open:* construct a
   three-dimensional object $W$ in the multi-fibre groupoid whose
   symmetric square $\mathrm{Sym}^2(W)$ is irreducible (no singlet).
   The octonion $G_2$ route supplies a colour $\mathrm{SU}(3)_{\mathrm{c}}$ candidate
   that **passes** the gate: the singlet count $0$ of
   $\mathrm{Sym}^2(\mathbf{3})$ is proved over $\mathbb{Q}$, together with
   $\mathbf{3} \not\cong \bar{\mathbf{3}}$ (see the inventory).  Whether it yields *flavour*
   $\mathrm{SU}(3)_{\mathrm{f}}$ is untested.

   **What such a construction must supply is a theorem, and it is one
   property rather than a list.**  Putting the two halves
   together: a three-dimensional object
   passing the gate must contain a complex-type irrep, and a category all of whose irreps
   are self-dual contains none — which is precisely the single-fibre case,
   since every $\mathrm{SU}(2)$ irrep is self-dual.  So *the property a
   groupoid construction must exhibit is exactly the property one fibre
   lacks*: **non-self-duality**.  This yields a screening test: a candidate whose three-dimensional
   object is isomorphic to its own dual is dead, and can be discarded
   before its $\mathrm{Sym}^2$ decomposition is computed.  It does not
   construct anything — Route A stays open — but it replaces "more
   structure" with a single checkable condition.

   **The same condition is reachable from the row cap, independently.**
   The Descartes characteristic $\chi_{\mathrm{eu}}(M_0) = -6$ forces $\mathrm{SU}(2)$,
   hence $\dim V = 2$, hence partitions of at most two rows, so the
   $(1^3)$ block drops at $n = 3$ and a three-dimensional object cannot
   be a tensor power of the single fibre.  That argument reaches
   non-self-duality without the $\mathrm{Sym}^2$ gate and without the
   Frobenius--Schur trichotomy, as the gate-and-trichotomy argument
   reaches it without the Euler characteristic and without Schur--Weyl.
   A third route reaches the same negative from a different direction
   again: $N \neq 3$ follows from the rank of the fibre ($N = 2$ given
   the [continuum axiom](#meqou-foundations:def:quantum-observable-universe) (axiom N0, consistent with $\Lambda^2 V \cong \emptystrand$), without the
   $\mathrm{Sym}^2$ gate, the row cap or the Euler characteristic.

   The three are not three votes on one proposition, and the difference
   is what matters here.  The row-cap and volume-form arguments bound the
   **fibre**: they say $N = 2$, so one fibre cannot supply a
   three-dimensional object.  The gate-and-trichotomy argument bounds any
   **candidate**: it says which property a candidate must have, and so
   yields a test that can be applied to an object nobody has built yet.
   The negative is over-determined; the screen is what is additive.

   *That the search is confined to the groupoid level is a theorem,
   not an extrapolation.*  The parity criterion decides the $\mathrm{Sym}^2$ gate for a single
   **irreducible** summand, and a three-dimensional $W$ need not be
   irreducible --- $W = V_{1/2} \oplus V_0$ has dimension $3$, sits in the
   tensor category generated by the fibre, and is not an irrep, so that
   criterion does not reach it.  The multiplicity form closes the case: counting
   singlets by Frobenius--Schur type, a passing $W$ must be a sum of
   pairwise *distinct* even-dimensional irreps, hence $\dim W$ is even.
   Since $3$ is odd, **no** three-dimensional object of the single-fibre
   category passes the gate, reducible or not.  Any $N = 3$ must therefore
   come from genuinely multi-fibre structure --- which is what the route
   above asserts, with a proved invariant behind it (a structural
   exclusion, the invariant being the Frobenius--Schur indicator
   $(-1)^{2j}$).  Even dimension is *necessary, not sufficient*:
   $V_{1/2}^{\oplus 2}$ has dimension $4$ and fails the gate too, so the
   parity invariant prunes candidates rather than characterising them.
   The octonionic candidate is no counterexample to this: it is not an
   object of the single-fibre category at all, arising instead from
   $G_2 = \mathrm{Aut}(\mathbb{O})$, which is precisely why the parity
   exclusion leaves it standing.

   The mechanism behind that escape is proved, and
   it is worth stating because it bounds how far the exclusion reaches.
   The parity argument runs through self-duality: every $\mathrm{SU}(2)$
   irrep satisfies $V^* \cong V$, so the cross terms $V_i \otimes V_j$
   contribute no singlet and the survivors are forced to be distinct
   even-dimensional irreps.  A **complex-type** representation
   ($\mathrm{FS} = 0$, $\mathbf{3} \not\cong \bar{\mathbf{3}}$) pairs to a
   singlet only against its conjugate, so one whose conjugate is *absent*
   from the object passes the gate at any dimension, odd included ---
   and such an object is exhibited at
   dimension exactly $3$.  So the even-dimension exclusion above is a structural
   exclusion **within the self-dual sector** and is silent, not negative,
   outside it.  This is the same non-self-duality that
   [the colour construction](#prop:color-su3-from-g2) already identifies as
   what the $\mathrm{Sym}^2$ gate consumes.

   **Nor is the fibre functor the missing knob.**  The single-fibre category
   admits [fibre functors of every dimension](#meqou-foundations:prop:fibre-functors-from-forms) $n \ge 2$: for
   $E \in \mathrm{GL}_n$ with $\mathrm{tr}(E^{-1}E^{t}) = -q - q^{-1}$ the
   comodule category of the bilinear-form :refterm[quantum group]{#meqou-foundations:quantum-su2} $B(E)$ is monoidally
   equivalent to that of $\mathcal{O}_q(\mathrm{SL}_2)$ \cite{bichon2003}, and such $E$ exist
   over $\mathbb{R}$ at $q_0$ for every $n \ge 3$.  So a three-dimensional
   image of $V$ is available.  It does not help, because a fibre functor is
   monoidal and therefore preserves the Clebsch--Gordan rule: under a
   three-dimensional fibre functor $V^{\otimes 3} \cong V_{3/2} \oplus
   V_{1/2} \oplus V_{1/2}$ has dimensions $21 + 3 + 3$, and under a fibre
   functor of any dimension the spin-$0$ summand the decomposition
   $\mathbf{10} \oplus \mathbf{8} \oplus \mathbf{8} \oplus \mathbf{1}$
   requires is absent from $V^{\otimes 3}$ by parity.  Dimension is a
   property of the fibre functor; the multiplet structure is a property of
   the category.  This closes the single-fibre reading of Route A --- the
   question *does the category admit inequivalent fibre functors?* is
   answered affirmatively and turns out not to bear on $N = 3$ --- and
   relocates the missing object to the category itself: an object $W$ with
   $\Lambda^3 W \neq 0$, which the categorical volume constraint
   ([Definition](#meqou-foundations:def:quantum-observable-universe), axiom W2) forbids for
   the fundamental.

2. **Hypercharge.**
   The writhe-to-isospin map $w \mapsto I_3$ is derived.  The
   strong hypercharge $Y_s$ is not: the writhe map is falsified as a $Y_s$
   assignment (:refterm[proton]{#categorical-proton} and :refterm[neutron]{#categorical-neutron} share $Y_s = +1$ while their writhes
   differ).  The weak hypercharge $Y$ ($Q = T_3 + Y$) is derived instead from the determinant: an abelian
   charge on $V \oplus W^*$ that commutes with $\mathfrak{sl}(V)$ and
   $\mathfrak{sl}(W^*)$ and preserves
   $\Lambda^5(V \oplus W^*) \cong \emptystrand$ is fixed up to one scale,
   and one neutral line of $V$, part of :refterm[N12]{#meqou-foundations:named-choice-n12},
   fixes the scale (neutral lepton fixes charges).
   That neutral line is the one premise left, and it is not a statement
   about $H_3(q)$: the line charges lie in the centre of
   $\mathfrak{gl}(V)$, which commutes with $H_n(q)$.  No second crossing
   invariant is needed.  A class asking for one identifies none: any
   witness $B$ satisfies $a w + b B = 2Q - w$, and there is no witness
   on states that include a single quark, since $2Q = \tfrac43$ is not
   an integer.
   Combinatorial count: of $10{,}000$ helon-style
   assignments, $4$ survive
 --- but that ratio
   carries *no* corroboration, and is not a $2500\!:\!1$ filter.
   It is proved that the spectrum
   battery is exactly $T = 3Q$ (the $-2I_3$ common to candidate and
   target cancels, leaving the defining equation of
   $Q_{\mathrm{twist}}$, not a test of it); the nucleon check is
   entailed by charge additivity and states one condition twice; and
   the $\mathbb{Z}_6$ condition never sees the assignment, so it
   filters nothing.  Each flavour is thus filtered independently by
   one linear equation, and $4 = 1 \times 2 \times 2 \times 1$ counts
   multisets with totals $3Q = (2,-1,0,-3)$ --- the "uniquely
   determined" $u$ and :refterm[electron]{#electron-knot} multisets being the two totals that
   admit a single multiset.
   A parameter-free repair using the *canonical* ribbon twist
   ($Q = c(\lambda)/3$, $c$ the content sum) was tested and fails: at
   $n = 3$ it gives the integer charges $\{+1,0,-1\}$, and no
   $n \le 8$ yields both quark charges; a route-specific negative for
   that reading only.
   Whether the twist multisets are forced by the categorical braid
   words stays open, but it is not a route to $Y$.
   In the split-bundle framing $F = V_2 \oplus W_3^*$ ($z_3 = q^3/[3]_q$)
   of the Standard Model appendix and
   [the flavour-charges remark](#rem:flavor-charge-assignments),
   tracelessness of $\mathrm{diag}(y_2, y_2, y_3, y_3, y_3)$ forces
   $y_3 = -\tfrac{2}{3}y_2$, pinning the exterior-pair doublet hypercharge
   $y_2 + y_3 = +\tfrac{1}{6}$ at $y_2 = \tfrac12$ with Killing Weinberg ratio
   $3/8$, and separating $\bar u$ ($-\tfrac{2}{3}$) from $d$ ($-\tfrac{1}{3}$)
   despite their shared crossing sign $-1$.  With $W$ the colour datum of axiom S0
   ([the Standard Model](#def:standard-model)), this is the same determinant
   statement.

3. **Continuous $G_2$ completion.**
   The discrete skeleton of $\mathrm{SU}(3)_{\mathrm{c}} \subset G_2 =
   \mathrm{Aut}(\mathbb{O})$ is verified
   ($\mathrm{GL}(3, \mathbb{F}_2) \cong \mathrm{PSL}(2,7)$ Fano
   symmetry of the associator), and so is the Lie-algebra level:
   $\mathrm{Der}(\mathbb{O})$ has dimension $14$ and the stabilizer of
   $e_1$ has dimension $8$, matching $\dim S^6 = 14 - 8$.  The continuous Lie-group completion
   --- specifically the coset $S^6 = G_2/\mathrm{SU}(3)_{\mathrm{c}}$ --- not
   constructed here: the continuous Lie group $G_2$ is not available.
   This is an infrastructure obstruction, not a structural one.

4. **Flavour versus colour separation.**
   The two are distinct. One object $W$
   gives only the one-dimensional $\Lambda^3 W$, while a totally
   antisymmetric three-quark state needs the colour singlet
   $\Lambda^3 C$ tensored with the symmetric flavour part
   $\mathrm{Sym}^3 F$ \cite{greenberg1964}. The axiom datum $W$ is
   therefore read as the colour triple, and the flavour triple $u, d, s$
   is derived (the two weights of $V$ and the generation-two down
   strand), so flavour $\mathrm{SU}(3)$ is approximate. The discussion
   below records why the $\mathrm{Sym}^2$ gate alone could not decide it.

   The octonionic $\mathrm{SU}(3)_{\mathrm{c}}$ is colour.  The eightfold-way
   classification requires flavour $\mathrm{SU}(3)_{\mathrm{f}}$.  Whether these
   are the same, different, or related by a groupoid-level duality
   is open, and **the $\mathrm{Sym}^2$ gate cannot settle it.**

   In particular the gate does not show that the two *cannot* both
   come from the same construction. That it excludes the icosahedral
   triple $T_1$ while the $G_2$ route passes compares **two different
   objects** and establishes only that those two differ, not that one
   construction cannot supply both roles. (The $T_1$ comparison is in
   [the Schur--Weyl proposition](#meqou-foundations:prop:three-fold-quantum-schur-weyl-channels), where it
   is stated as a proved pass: the octonionic triple is complex type.)

   The failure is structural, not a repairable gap in the inference.
   It is proved that
   at dimension three, passing the gate is equivalent to carrying a
   complex-type irrep.  Any two three-dimensional objects that both
   pass are therefore both complex type, and the gate has returned the
   same verdict for each --- two distinct such objects are
   exhibited.  A flavour triple and a colour
   triple that each pass are, to this gate, indistinguishable.

   What the gate *does* establish is a class exclusion: no real or
   quaternionic construction reaches dimension three through it, so
   $T_1$'s failure is a consequence of its Frobenius--Schur type and
   not a fact about the icosahedron.  Whatever separates flavour from
   colour lies elsewhere --- as it does for the $\mathbb{Z}/3$ grading,
   which
   is likewise shown to be blind to the identification.

   **The two blindnesses are one blindness.**  Both gates read only
   *object-level* data --- a dimension, a Frobenius--Schur type, a
   triality class --- and on that data the two triples coincide: the
   colour triple is the $\mathbb{C}^3$ of
   $\mathrm{Im}(\mathbb{O}) = \mathbb{R}\oplus\mathbb{C}^3$, of complex
   dimension $(7-1)/2 = 3$; the flavour triple is the fundamental with
   Dynkin label $(1,0)$, of Weyl dimension $2\cdot 1\cdot 3/2 = 3$;
   both are complex type with triality $1$.
   This is a class exclusion, and a proved
   one --- **no** gate reading only object data separates
   them, so there is no third such gate to look for.  This is a structural exclusion,
   with the invariant named: equal data, equal verdict.

   **Where a discriminator can live is item 7 below, not a further
   invariant of the object.**  The obstruction lifts as soon as a gate
   may also read *which Young-symmetry channel of $V^{\otimes 3}$ carries
   the physical state*: colour occupies the totally antisymmetric channel
   $\lambda = (1^3)$, flavour the symmetric $\lambda = (3)$ for the
   decuplet and the mixed $\lambda = (2,1)$ for the octet.  These are
   distinct $S_3$-irreps, and
   a gate is exhibited that tells them apart.  Item 7 already names this data, in the
   form *"colour antisymmetric and spin symmetric force flavour
   symmetric"*; items 4 and 7 are the same question seen from two sides.

   This locates the discriminator; it does not establish one.  The
   channel assignment is an **input**, and item 7 records that the
   chapter derives neither the spin factor nor the colour antisymmetry
   that would supply it.  What is settled is the negative half --- and
   the negative half is what redirects the search.

5. **Truncation mechanism.**
   Why does the observable-scale symmetry reduce to a finite-dimensional
   Lie group rather than the full groupoid symmetry?  Root-of-unity
   truncation is a candidate, but no derivation of the specific
   root of unity from QOU axioms exists.
   The Müger-centre reading has been tested on the subcategory generated
   by $V$ \cite{muger2000-galois}: the transparent objects are only the
   unit at generic $q$ and at every root of unity up to level $24$ (where
   the largest symmetric piece is $\langle V_0, V_k\rangle$, giving at most
   $\mathbb{Z}/2$), and they are everything only at $q \to 1$, where the
   reconstructed group is $\mathrm{SU}(2)$. So neither root-of-unity
   truncation nor de-equivariantisation by the Müger centre produces a
   larger Lie group from $V$ alone.

6. **Three generations.**
   *Superseded as the generation assignment by the even lepton ladder
   $T(2,2g)$ (named choice N5); the odd-winding
   reduction below is kept as the record of the earlier route, and former
   N39 (essential boundary) is retired.*
   The $A_2$ root system and eightfold-way classification are
   generation-independent.  Why there are exactly three generations
   of fermions is a separate open problem, not addressed here.

   **Reduction to one premise.**  The Seifert-genus filter
   $g(T(2,n)) = (n-1)/2 \le g(\Sigma_4) = 4$ admits $n \in \{3,5,7,9\}$.
   Refine its own premise rather than adding a filter: the minimal Seifert
   surface $F$ of the lepton sits in the aether surface $\Sigma_4$, so
   $\partial F$ is a separating curve with sides of genus $k = g(K)$ and
   $4 - k$.  *Premise (labelled, not derived):* a lepton is stable on the
   aether only if $\partial F$ is essential (not null-homotopic).  By the
   cited classification (a separating curve is null-homotopic iff it bounds a
   disk; Epstein 1966, Farb--Margalit §1.3), this means $0 < k < 4$, so
   $n \in \{3, 5, 7\}$, and for a genus-$g$ aether there are exactly $g - 1$
   generations.  The single criterion removes both ends: $n = 1$ (the
   Seifert side is a disk) and $n = 9$ (the complement is a disk).  Among all
   torus knots the essential ones are $T(2,3), T(2,5), T(2,7), T(3,4)$.
   All of this is proved, with no empirical input.

   *What stays open.*  (i) The essentiality premise itself.  (ii) The count
   is of curves with a chosen side; the complement involution $k \mapsto 4-k$
   pairs $n = 3 \leftrightarrow 7$ and fixes $n = 5$, so up to that
   involution there are only $2$ curve types.  Whether the electron and the
   tau are distinct or complementary views of one curve type is not settled,
   and this is the same three-versus-two tension that the $S_5$-equivariant
   filter exhibits.  (iii) Why leptons are the two-strand
   ladder is the dictionary's premise; $T(3,4)$ also passes.

7. **Spin--flavour--colour selection rule.**
   The identification $\lambda = (3) \leftrightarrow$ decuplet,
   $\lambda = (2,1) \leftrightarrow$ octet
   ([Proposition](#prop:borromean-decuplet)) currently matches
   dimensions and weights only.  What physically forces the symmetric
   flavour channel for the spin-$3/2$ decuplet is antisymmetry of the
   total wavefunction once colour is included --- colour antisymmetric
   and spin symmetric force flavour symmetric.  This chapter derives
   neither the spin factor nor the colour antisymmetry.  *Open:*
   produce the spin degree of freedom and the colour-antisymmetry
   constraint from the braid structure, and show that together they
   determine the Young symmetriser.  Compatibility with it is what the
   chapter currently establishes.

   **The step between the inputs and the conclusion is proved.**  If the
   three-quark wavefunction $\chi(c)\,\varphi(r)$ is alternating under
   simultaneous permutation (Fermi statistics) and the colour factor $\chi$ is
   a nonzero colour singlet, then $\varphi$ is symmetric;
   at $N_c = 3$ the colour-singlet
   channel is one-dimensional, spanned by the determinant.  A symmetric
   spin--flavour factor pairs spin $3/2$ with the decuplet and spin $1/2$ with
   the octet ($4 \cdot 10 + 2 \cdot 8 + 0 \cdot 1 = 56$), by
   [the Cauchy decomposition](#prop:cauchy-decomposition).  What remains open is
   exactly the two inputs: Fermi statistics and colour antisymmetry are not
   derived from the braid structure.

   **This item is where item 4's discriminator lives.**  Item 4 asks
   what separates flavour from colour and shows that no invariant of
   the *object* can; the Young-symmetry channel named here is data
   about the *role*, and
   a gate is exhibited that reads it and does separate them.  So deriving the
   colour-antisymmetry constraint would settle more than the
   selection rule --- it would supply the one input item 4 is missing.

8. **The Gell-Mann--Okubo deviation.**
   The relation $4m_K^2 = 3m_\eta^2 + m_\pi^2$ is *not* a target
   for derivation: it holds identically for any first-order octet
   breaking, whatever the mechanism, as proved in
   [the meson mass-splitting remark](#rem:meson-mass-splitting).  Reproducing it would therefore
   be no evidence for the framework.  An unconstrained second-order
   polynomial in $(I(I+1), Y_s)$ surjects onto every scalar residual and
   likewise carries no separating power.  Replacing the classical Casimir
   by the parameter-free rational quantum Casimir
   $d_q(I, Y_s) = [I]_q[I+1]_q - [Y_s/2]_q^2$ (a variant of the $q$-deformed Casimir mass terms of \cite[§5]{gavrilik2001}, on the $q$-deformed isospin of \cite{kleinkreisler1996}) yields
   the $(a,b,c)$-free bar-even ratio
   $(4M_K - 3M_\eta - M_\pi)/(M_\pi - M_\eta) = -((q - 1)/(q + 1))^2$,
   equal to $-2.7168 \times 10^{-3}$ at $q_0$.  This predicts the observed
   signs on *both* the pseudoscalar meson octet ($+$) and the baryon octet
   ($-$) without free parameters, while accounting for only $1.21\%$ of
   the $6.43\%$ isospin-averaged meson deviation and $0.82\%$ of the
   $-0.57\%$ baryon deviation.  *Open:* the remaining $\approx 6.3\%$
   meson residual, dominated by $\eta$--$\eta'$ singlet mixing and
   higher-order $\mathrm{SU}(3)_{\mathrm{f}}$ breaking.  The former $\approx 3.3\%$
   comparison against $\dim_q(\text{adjoint})$ remains withdrawn as a
   category error (a dimension is not a mass splitting).

9. **Ocneanu/Markov trace parameter.**
   The Markov trace $\tau$ on $H_n(q)$ involves a second parameter
   $z$ (the trace parameter).  In QOU, $q$ is the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}
   (observed at the point of observation as $q_0$, not derived from Bring topology).
   Along the Wenzl family $z_r = q^r/[r]_q$, a fibre of quantum dimension
   $[r]_q$ pins $z = z_r$ with nothing left to choose: $V_2$ fixes
   $z_2 = q^3/(q^2+1)$ and a rank-$3$ partner $W_3^*$ fixes
   $z_3 = q^3/[3]_q = q^5/(q^4+q^2+1)$.  The two parameters satisfy
   $z_2(q) - z_3(q) = q^3 / ((q^2+1)(q^4+q^2+1)) \neq 0$ ($0.1634$ at
   $q_0$) and induce non-proportional Ocneanu weight vectors on $H_3(q)$
   ($w_{(1^3)}(q, z_2) = 0$ whereas $w_{(1^3)}(q, z_3) = [3]_q^{-3} \neq
   0$).  These are the Markov ratios of one braiding on two modules, so they do
   not conflict.  On $V^{\otimes n}$ the ratio is $z_2$, also when $V^{\otimes n}$
   is read inside $W^{\otimes n}$ for the Levi object $W = V \oplus \det^{-1}$
   (the $z_3$ pivotal trace restricts to the two-row parameter $z_2 = q^3/(q^2+1)$ there).  On $W^{\otimes n}$, with
   the $\mathfrak{gl}_3$ braiding datum on $W$, the ratio is $z_3$.
   The weight $w_{(1^3)}$ is the column cap at $z_2$ (with $N = 2$)
   and the colour singlet at $z_3$.  An exact check at $q = 3/2$ confirms all three for
   $n \le 4$.
   *Open:* an object inside the :refterm[aether]{#meqou-annexes:aether} carrying this $\mathfrak{gl}_3$ braiding datum, which is
   what constructing the rank-$3$ object $W_3$ at the $r = 3$ level
   means.
