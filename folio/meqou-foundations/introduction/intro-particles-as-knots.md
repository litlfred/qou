The state space on which all of this lives is not free to take any
shape. It is a compact Riemann surface, and its Euler characteristic
$\chi = 2 - 2g$ records its genus $g$. The axioms leave $g$ free: asking for a
nonzero lifting obstruction excludes only $g = 1$
([steps 4 and 5 of the chain](#meqou-geometry-and-mass:ex:chi-minus-six-derivation)).
The *:refterm[Descartes condition]{#meqou-geometry-and-mass:archimedean-condition}*
$\chi = -6$, which is a choice, fixes $g = 4$. Among the universes satisfying that
condition whose surface carries a faithful action of the symmetric
group $S_5$, the surface is always Bring's curve of genus four, whose
automorphism group is $S_5$
([Descartes theorem](#meqou-geometry-and-mass:thm:descartes);
[Bring's surface](#def:brings-surface)). The Bring universe is
then the terminal one. It exists over every nonzero Noetherian ring in
which $q$ is a square and all $q^n - 1$ are units
([Bring's surface as a QOU](#meqou-geometry-and-mass:rem:brings-is-qou-passage)).

Particles are modelled as knots and links in this setting. The
dictionary is a naming convention for constructions inside the model,
in the way a topologist calls a particular knot "the trefoil": a loop
with no crossings is the lightest, most elusive particle, the
:refterm[neutrino]{#meqou-standard-model:neutrino-knot}; the three-strand braid $\sigma_0\sigma_1\sigma_0$, whose closure is a Hopf link, is the :refterm[electron]{#meqou-standard-model:electron-knot}; two
loops linked once, the Hopf link, is the strong binding of quarks;
three loops linked so that no two are directly joined, the Borromean
rings, is the :refterm[proton]{#meqou-standard-model:categorical-proton} or :refterm[neutron]{#meqou-standard-model:categorical-neutron}. The same objects can be read as
vortex lines in a fluid, and the later chapters use both pictures.

Two signs govern every word in $\sigma_0, \sigma_1, \ldots$. By the right-hand rule a right-handed crossing is $\sigma_i$ and a left-handed one is $\sigma_i^{-1}$ (handedness); the position of a crossing in the word is a separate sign (order). The two commute. Both are stated in full under [Knot and link notation](#sec:knot-notation-convention).

The idea that particles are knots has a history. Helmholtz proved in
1858 that in an ideal fluid a vortex tube moves with the flow and keeps
its strength \cite{helmholtz1858}, so a knotted vortex ring keeps its
knot type. In 1867 William Thomson, later Lord Kelvin, proposed that
atoms are knotted and linked vortex rings in the ether, one knot type
for each element \cite{thomson1867vortexatoms}. Maxwell took the idea
seriously and recorded Gauss's integral for the linking number of two
closed curves \cite{maxwell1873treatise2}, and Tait's tables of knots,
begun to give the vortex atoms a periodic table, started knot theory as
a subject \cite{tait1877knots}. The vortex atom was abandoned by about
1900 \cite{kragh2002vortexatom}, but knotted particles have returned:
as knotted solitons in field theory in the work of Ludvig Faddeev and
Antti J. Niemi \cite{faddeevniemi1997}, in the $\mathrm{SU}_q(2)$
quantum-knot representation model of Robert J. Finkelstein
\cite{finkelstein2007,finkelstein2008}, in the three-strand
braided-ribbon preon models of Sundance Bilson-Thompson
\cite{bilson-thompson2005}, of Sundance Bilson-Thompson, Fotini
Markopoulou, and Lee Smolin \cite{bilsonthompson2007}, and of Sundance
Bilson-Thompson, Jonathan Hackett, and Louis H. Kauffman
\cite{bilson-thompson-hackett-kauffman2009}, and in Jack S. Avrin's band
model, where the unknot and the trefoil bound the surfaces that model
the elementary fermions \cite{avrin-2012}. This paper keeps the
combinatorics of that lineage (knot and braid types and the algebra of
their crossings) rather than the ether or ribbon-twist preon
assignments; the chapter on knots and particles gives a fuller account
([Knots, Particles, and Confinement](#meqou-standard-model:chap:knots-particles-confinement)).

Two later programmes share the categorical setting without the knots.
In algebraic quantum field theory in four spacetime dimensions, Sergio
Doplicher, Rudolf Haag, and John E. Roberts showed that the local
superselection sectors form a symmetric tensor category in which the
:refterm[braid group]{#braid-group} factors through the symmetric group
\cite{doplicher-haag-roberts1971}, and Sergio Doplicher and John E.
Roberts reconstructed a compact gauge group from that category
\cite{doplicher-roberts1989}; braided sector statistics arise in two and
three spacetime dimensions in the frameworks of Klaus Fredenhagen,
Karl-Henning Rehren, and Bert Schroer
\cite{fredenhagen-rehren-schroer1989} and of Jürg Fröhlich and Fabrizio
Gabbiani \cite{frohlich-gabbiani1990}. In categorical quantum
mechanics, Samson Abramsky and Bob Coecke \cite{abramsky-coecke2004} and
Peter Selinger \cite{selinger2007} formulated finite-dimensional quantum
processes inside $\dagger$-compact closed categories, within which Bob
Coecke, Dusko Pavlovic, and Jamie Vicary proved that commutative special
$\dagger$-Frobenius algebras (algebras with a compatible inner product, the :refterm[Frobenius pairing]{#frobenius-pairing}) correspond to orthonormal bases
\cite{coecke-pavlovic-vicary2013}. Both programmes take particle masses
as external parameters. This paper differs in working inside a braided
category with $\sigma_i^2 \neq 1$ and testing whether dimensionless
invariants can be read off closed braids through a :refterm[Markov trace]{#meqou-annexes:markov-trace}. Four
scope boundaries fix what is and is not claimed: every Frobenius object
used in the construction has finite rank; the proton-to-electron ratio
$m_{\mathfrak{p}}/m_e$ serves as the active calibration pin that fixes
the evaluation point $q_0$, not as a derived output (the figure-eight muon
relation $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ is recorded as a
labelled calibration, not a derivation;
[which pin the numbers use](#meqou-empirics:rem:epistemic-status-of-calibrations)); the overall magnitude
of nuclear binding energies is open; and a derivation of the
fermion generation count from Bring's curve is not established. How far
the derived ratios agree with experiment within those boundaries is the
subject of the comparison chapters.

The algebra that describes how such strands cross is the
:refterm[Iwahori–Hecke algebra]{#meqou-annexes:hecke-algebra} $H_n(q)$. Its generator $\sigma_i$ crosses
strand $i$ over strand $i+1$, and the only rule beyond the braid
relations is one quadratic equation,

$$
  (\sigma_i - q)(\sigma_i + q^{-1}) = 0,
$$

which says that a crossing has exactly two eigenvalues, $q$ and
$-q^{-1}$. At $q = 1$ the equation reads $\sigma_i^2 = 1$ and the
algebra is the group algebra $\mathbb{C}[S_n]$ of the symmetric
group, which a first course in representation theory splits into
matrix blocks, one for each irreducible representation. For
$n = 3$ the splitting is
$\mathbb{C}[S_3] \cong \mathbb{C} \oplus \mathbb{C} \oplus M_2(\mathbb{C})$,
of total dimension six; the deformation keeps this shape.

The :refterm[photon]{#meqou-standard-model:photon} stands apart. It is not a knot but an operator that
acts on three copies of any particle. In coordinates it is a blend of the four simplest operations,

$$
  \gamma = 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1} \in H_3(q),
$$

an element of $H_3(q)$, the Iwahori–Hecke algebra of three-strand braids: the identity together with the elementary crossings $\sigma_0$,
$\sigma_1$ and the pair-production vertex $\sigma_0\sigma_1^{-1}$. The [photon](#meqou-standard-model:def:photon) itself is this element up to
scale and conjugation by braids: relabelling the strands moves $\gamma$ to another element of the same
photon, and only that class is intrinsic. The written form $\gamma$ is its standard representative
[on a chart](#meqou-standard-model:def:photon-chart).
It lies on the affine $3$-plane $1 + W$ through the identity, with $(\varphi_0, \varphi_1, \varphi_{01})$ linear
coordinates on $W = \mathrm{span}(\sigma_0, \sigma_1, \sigma_0\sigma_1^{-1})$; $W$ is the tangent space at $1$ of the family of
standard representatives, where infinitesimal photons multiply by adding their weights. This is what lets light build matter:
when two photons meet, their terms multiply out under the quadratic
relation and reach every operator of a six-element basis of
$H_3(q)$ ([pair production](#meqou-empirics:prop:gamma-gamma-generates-particles)).
The embeddability bound on the genus-four surface keeps the operator
content at exactly that six-dimensional algebra, so the list of
elementary interactions is finite.
Two tables in the section for physicists, which follows this
section, summarise the resulting two-photon :refterm[hadron]{#meqou-standard-model:hadron} and
nuclear-junction invariants evaluated at $q_0$, and record which
Eightfold Way and first-generation multiplet statements are proved
over generic commutative rings and which rest on assumed or open inputs.

One object recurs at the framework's hardest edges: an obstruction
class, the precise measure of when local data fails to extend
globally ([lifting condition](#def:yekutieli-lifting-condition)). In
the $q$-deformed settings of the later chapters, questions about the
smoothness of a fluid, about shortcuts in a computation and about the
zeros of a zeta function are each translated into a question about a
class of this kind. The translations are where the open content lies,
and sharing a class does not by itself make the answers agree.
