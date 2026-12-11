---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-025-61-spectral-gaps
section_title: "Spectral gaps"
section_number: 6.1
pages: 46-49
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
their existence, number, and ways of creating them.
6.1.1. Existence of gaps. As we have discussed already, according to
the Borg’s theorem, in 1D every non-constant periodic potential creates
spectral gaps. This is manifestly incorrect in higher dimensions, e.g.:
Theorem 6.1. If n = 2, 3 and the L∞(Rn)-norm of a periodic potential
V (x) is suﬃciently small, the Schr¨odinger operator H = −∆+ V (x)
in L2(Rn) has no spectral gaps.
This is an immediate consequence of the ﬁrst two claims of Theorem
5.11, if one considers H as a perturbation of the free operator −∆.
6.1.2. Maximal abelian coverings and Sunada’s no gap conjecture. Con-
sider the standard covering Rn 7→T (= Rn/Zn). Its deck group is Zn,
which coincides with H1(T, Z). It can also be understood as the quo-
tient of the universal cover of the torus by the commutator subgroup
of the fundamental group π1(T).
Deﬁnition 6.2. The maximal abelian covering of a compact man-
ifold X is the covering Y 7→X with the deck group H1(X, Z), obtained
as the quotient of the universal cover of X by the commutator subgroup
of the fundamental group π1(X).
The following monotonicity result holds [371]:
Theorem 6.3. Let Y 7→X be a Riemannian covering with an amenable
deck group. Then
σ(−∆X) ⊂σ(−∆Y ),
where ∆M denotes the Laplace-Beltrami operator on a Riemannian
manifold M.
Thus, the spectrum of the Laplacian on the maximal abelian covering
is the largest (and thus has the fewest gaps) among all abelian coverings
of the same base. The following, still not proven, no gap conjecture
has been formulated by Sunada [373,375]:
Conjecture 6.4. Let Y 7→X be the maximal abelian covering of a
compact Riemannian manifold X of a constant negative curvature.
Then the spectrum of the Laplace-Beltrami operator −∆Y on Y has
no gaps.
Analogous conjecture has been formulated in the graph case, where
the base graph X is assumed to be regular (i.e., degrees of all its vertices
are the same). The graph version of the conjecture was proven for all
regular graphs of even degree [200] and for various examples of regular
graphs of odd degree [200,249], e.g., the so called K4 graph X.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
47
6.1.3. Number of gaps. Bethe-Sommerfeld conjecture. What about the
possible number of spectral gaps, if they exist at all? In 1D, the state-
ment (3) of Theorem 1.12 shows that generically the number of gaps is
inﬁnite [225].
The situation is quite diﬀerent in dimensions n > 1, as the following
old Bethe-Sommerfeld Conjecture (BSC) [31] shows:
Conjecture 6.5. When n > 1, there can only be a ﬁnite number of
gaps in the spectrum of any periodic Schr¨odinger operator
−∆+ V (x)
in Rn.
By now, after several decades of eﬀorts, the conjecture has been
proven in its full generality. The story started with the works by Popov
and Skriganov [331] and Dahlberg and Trubowitz [85] for n = 2 and by
Skriganov [360] for n = 3. Theorem 5.11 shows that the issue should
become much harder after that, and it does. For n ≥4, the conjecture
was established for the case of rational lattices [359,361]. For n = 4 the
conjecture was proven for arbitrary lattices by Helﬀer and Mohamed
[195]. Finally, in Parnovski’s paper [318], the proof is provided in any
dimension n ≥2 and arbitrary lattice, under smoothness conditions on
the potential (an alternative approach was oﬀered by Veliev [388–390]).
Predictably, the case of presence of magnetic potential turned out to
be even harder. The result was established in the two-dimensional case
by Mohamed [295] and Karpeshina [216]. A major advance both in
techniques and results (allowing pseudo-diﬀerential lower order terms)
was made by Parnovski and Sobolev in [324] (this paper also contains
a nice review and bibliography of the topic). Other related results on
BSC (including, e.g., Maxwell operator) can be found in [21,122,262,
297,319,322,323,343,367,392] and in the historical survey in [324].
Remark 6.6.
(1) A stronger version of BSC- for any second order periodic
elliptic operator, is still not proven, except for H = (−∆)m +
lower order periodic terms (see [324, and references therein]).
(2) The Maxwell operator case is mostly unresolved, except in a
very special case considered in the paper [392] by M. Vorobets.
(3) The validity of BSC for periodic waveguide systems has not
been established and is sometimes questioned.
(4) For periodic graphs/quantum graphs the statement of BSC does
not hold [28].
48
PETER KUCHMENT
6.1.4. Gap creation. Presence of gaps is necessary in many instances.
E.g., they are responsible for properties of semi-conductors.
Fortu-
nately, such materials exist already in nature. The situation is diﬀerent,
for instance, when one tries to create the so called photonic crystals,
where the operator of interest is Maxwell in a periodic medium and one
needs to create such a medium with spectral gaps [207,246]. We know
by now that periodicity, although leading to the band-gap structure of
the spectrum, does not guarantee existence of gaps. We thus address
here brieﬂy how spectral gaps can be “engineered”.
Let us start with the Schr¨odinger operator −∆+ V (x). As we have
just said, engineering gaps is not such a hot issue in this case. It also
happens to be rather easy to create spectral gaps. Indeed, the following
procedure can be easily made precise: creating a local potential well,
one can create a bound state (eigenvalue) below the spectrum of the
Laplacian. Now, repeating periodically copies of the well at large dis-
tances from each other will lead to spreading of this eigenvalue into a
thin spectral band at a distance from the spectrum of the free operator,
and thus creating a periodic medium with a spectral gap.
This potential well technique fails for Maxwell and some other opera-
tors, when local perturbation cannot lower the bottom of the spectrum.
Another deﬁciency here is that the resulting gaps are rather hard to
manipulate.
Another approach is creating very high contrast media, which suc-
ceeds in creating spectral gaps for periodic Maxwell operators [142–
144,146] as well as for Laplace-Beltrami operators on abelian coverings
of compact Riemannian manifolds [198, 332, and references therein].
A two-scale homogenization approach has been developed by Zhikov
[408]. An interesting series of papers on pre-designed gap opening was
written by Khrabustovskyi and Khruslov [222–224].
The high contrast approach also has its deﬁciencies.
First of all,
it is still hard to manipulate the locations and sizes of spectral gaps.
Besides, the high contrast frequently requires non-physical values of
material parameters.
The moral is that in higher dimensions it often is hard to create and
manipulate the spectral gaps arising due to Bragg scattering (i.e., due
to the periodicity of the medium).
A diﬀerent promising mechanism of opening resonant gaps exists.
The author has learned about it ﬁrst from Pavlov’s work [326]. The idea
is that spreading inﬁnitely many small identical resonators throughout
the medium tends to create spectral gaps around the eigenvalues of the
resonator. Regretfully, in the continuous case, this idea apparently has
never been made precise. It has been implemented (as the so called
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
49
Figure 17. A decorated graph (left). An antenna im-
plementing the concept(right).
decoration procedure), in its simplest incarnations in the discrete
situation by Aizenman and Schenker [340], as well as in the quantum
graph case [28,247]. In practice, a more involved “spider decoration”
procedures are desirable (see discussion in [28, 247]), which are at an
initial stage of development (see, e.g., [109, 310]). One can compare
this with the more elaborate zig-zag decoration procedure, used to
create expander graphs (which boils down to controlling the size of
the principal spectral gap) [334].
Resonant gaps can also be used to create “slowing down light” optical
media (e.g., [193,252,362,401]).
