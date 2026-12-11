---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 3-7
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Introduction
Exactly-solvable interacting quantum theories, from quantum mechanics and ﬁeld theory through
gauge and string theories, are sparse. This naturally implies that, in practice, most problems
are hard to solve. In principle, one would like to compute (generating functions for) all possible
correlation functions, involving both local and non-local observables.
But, generically, even
focusing on the simplest local observables such as the partition function or the free energy may
already present hard and daunting calculations if not for resorting to perturbation theory. At
ﬁrst this may strike as a reasonable course of action, after all perturbation theory can be applied
to a broad range of diﬀerent systems. The non-trivial question, however, asks what exactly is
computable from the resulting series (in the interaction weak coupling-constant). This, of course,
will very much depend on the convergence properties of such series, determining if any results may
be extracted from it, and how far may one go into the strong-coupling region. Unfortunately,
in most interesting interacting quantum theories, perturbative expansions for large classes of
observables have vanishing radius of convergence (and are dubbed asymptotic).
With hindsight this should not come as a surprise. As discussed long ago by Dyson [108] a
given theory may have dramatically diﬀerent physics when considering positive versus negative
coupling; in particular being unstable at negative coupling—and thus the physical requirement of
ﬁnding a null radius of convergence. To be more speciﬁc, let us consider some observable Φ := ⟨O⟩
and denote by Φ(0)
k
the k-loop coeﬃcients of its perturbative expansion (in some adequate coupling
constant). That this perturbative series is asymptotic translates to a (leading) factorial growth
of these coeﬃcients, Φ(0)
k
∼k! at large order k. In many cases this is precisely due to the factorial
growth of Feynman diagrams relevant at each order k of perturbation theory, see, e.g., [238, 172].
But what can be said about the next-to-leading growth of the coeﬃcients Φ(0)
k ?
This is where the theory of resurgence ﬁrst appears in full glory. Of course early research on
instantons had already made clear that at next-to-leading order one ﬁnds Φ(0)
k
∼k! A−k, with A
the instanton action, and at next-to-next-to-leading order one will start seeing the appearance—
the resurgence—of the perturbative series around the one-instanton background, Φ(1)
ℓ
(a list of
references will follow shortly). But one has to deploy resurgence in order to take this story to
its full conclusion; where it tells us exactly what are all the diﬀerent components appearing in
the exact growth/behaviour of the k-sequence Φ(0)
k . The remarkable feature is that only, and
in fact all, multi-instanton sequences appear, Φ(n)
ℓ
(where here Φ(n)
ℓ
are the coeﬃcients of the
perturbative loop-expansions around the n-instanton sectors). Schematically, the corresponding
resurgence large-order relation is of the form
Φ(0)
k≫1
←→
h
Φ(1)
ℓ
i
+
h
Φ(2)
ℓ
i
+
h
Φ(3)
ℓ
i
+
· · · ,
“predicting”
(1.1)
where we illustrate via the solid arrows how resurgence works: if one knows all multi-instanton
data—including the instanton action A and all perturbative coeﬃcients around all instanton
sectors Φ(n)
ℓ
—then one can predict the exact behaviour of the perturbative coeﬃcients. Initially
written as a large-order relation (thus the subscript k ≫1), the more nonperturbative sectors
one gets a handle of, the less of a large-order and the more of an exact relation one obtains.
– 2 –
While the relations implied by (1.1) are usually taken as expectable, it is sometimes the case
that one forgets that the converse is also true. One can in fact invert the direction of the arrows
in (1.1) and extract the complete nonperturbative content of a given observable out of its exact
perturbative expansion, i.e., the perturbative series already encodes all other nonperturbative
series, even if deep in its large-order behaviour. As such, decomposing the sequence Φ(0)
k
into its
diﬀerent components, be them polynomial ∼k−ℓor exponential ∼n−k or else, one can read the
resurgence large-order relation instead as
Φ(0)
k≫1
←→
h
Φ(1)
ℓ
i
+
h
Φ(2)
ℓ
i
+
h
Φ(3)
ℓ
i
+
· · · .
“decoding”
(1.2)
This makes it clear how the asymptotics of perturbative expansions encode a lot of physics!
Resurgence relations such as (1.1) or (1.2) may in fact be written for any instanton1 sector,
where on the left-hand-side one now ﬁnds the growth of any (multi) instanton k-sequence Φ(n)
k
and, on the right-hand-side, the diﬀerent components describing its complete behaviour; of course
now themselves expressible in terms of all other instanton sectors alongside the perturbative
expansion. This is in fact the reason for the name resurgence: picking any sector of the theory,
by digging deep enough into its large-order behaviour one will eventually ﬁnd the “resurgence”
of all other sectors. Having seen some initial physical developments within quantum mechanics,
e.g., [38, 39, 36, 67, 220, 23, 24, 227, 45, 237, 239, 147, 240, 228, 241, 217, 216, 86, 87, 229–
231, 88, 90, 233] (see [238] for further earlier references) and (non-critical) string theory, e.g.,
[136, 51, 215, 134, 113, 114] (see [119] for further earlier references), the modern (physical)
version of resurgence theory has itself recently resurged in many areas, from quantum mechanics
[8–10, 242–244, 157, 7, 156, 158, 101, 27, 15, 129, 102, 187, 126, 122, 127, 221, 107, 166, 213,
65, 28, 123, 214, 124, 137, 66, 144] through gauge and ﬁeld theories [218, 180, 176, 181, 199,
179, 211, 16, 206, 20, 21, 177, 99, 100, 210, 60, 15, 61, 184, 185, 62, 14, 33, 186, 80, 25, 98,
146, 151, 161, 103, 12, 95, 26, 29, 19, 163, 148, 188, 92, 149, 140, 122, 22, 139, 107, 207, 34,
183, 32, 63, 49, 236, 74, 2, 1, 150, 94, 47, 152, 58, 173, 182] to string theory [175, 180, 176,
131, 181, 112, 132, 199, 179, 130, 164, 97, 16, 177, 210, 15, 77, 135, 78, 226, 145, 76, 81, 79,
65, 137, 66, 64] and cosmology [53, 116, 117, 96, 118, 52]. The modern (mathematical) version
of the theory of resurgence (and name) arises in the seminal work of ´Ecalle [109]. For earlier
reviews on resurgence see, e.g., [55, 56, 69–71, 50, 91, 212, 162]. More modern reviews include,
e.g., [196, 197, 83, 208, 177, 209, 93, 84, 104, 178, 105, 106, 189, 168, 85, 205, 42, 35]; see also
[110] for a review speciﬁcally on transseries. Our (novel) aim in this work sets on an elementary
introduction to these mathematical ideas, within physical contexts, and with an emphasis on
their relation to asymptotics (itself mostly absent in the aforementioned reviews).
While in the main body of the paper we shall be quantitatively precise on the exact nature
of the resurgence relations (1.1) or (1.2), for the moment let us note that they have a somewhat
universal character. This universal structure depends upon the nature of the transseries and of
the bridge equations. Brieﬂy, transseries enlarge power series by the inclusion of non-analytic
terms and, as such, allow for the construction of a single object (the transseries itself) which
1While in this paper we shall mainly stick to the use of the word “instanton” to denote generic nonperturbative
(exponentially non-analytic) contributions, and will thus be a bit loose on its use, of course in many quantum ﬁeld
theory examples this should be more precisely replaced by the word “renormalon”; see, e.g., [40].
– 3 –
gathers all diﬀerent nonperturbative contributions to whatever observable we are computing
(where by “all” we mean all contributions having already appeared in the resurgence relations).
The simplest way to think about this is to imagine the “trans” in transseries as encompassing all
powers of the non-analytic monomial exp
 −1
x

, and generalizations thereof, with x the (small)
coupling constant of the problem under consideration. Further, the bridge equations essentially
encode the resurgent nature of each transseries component, i.e., they make precise the resurgence
link between a chosen sector (n), and all other sectors (m) associated to (n) via resurgence as in
(1.1) or (1.2). In this way, many diﬀerent problems may have the same transseries structure and
the same bridge equations. So what tells them apart? For once, obviously, the perturbative and
multi-instanton data appearing in (1.1) or (1.2). But this is not all. There is also a (possibly
inﬁnite) set of constants, the Stokes constants, Sn, which are distinct for each diﬀerent problem.
They already appear in the resurgence relations: to be more precise (1.1) and (1.2) above should
have been written in the schematic form
Φ(0)
k≫1
←→
S1
h
Φ(1)
ℓ
i
+ S2
h
Φ(2)
ℓ
i
+ S3
h
Φ(3)
ℓ
i
+ · · · .
(1.3)
In this way it should be clear that, without having the Stokes constants, any resurgence statement
will be quantitatively limited. So how do we compute them? This is generically a hard problem,
specially for nonlinear systems, and one which we shall discuss at length in this paper.
The origin of these Stokes constants predates resurgence by over one hundred years: they
of course arise with the discovery of Stokes phenomena [219] (see, e.g., the excellent review [41]
in a closely related context). When the transseries is ﬁrst assembled, all its nonperturbative
content Φ(n) is exponentially suppressed; in fact the higher the instanton number the greater the
exponential damping. This means that already the one-instanton contribution is invisible from
the point-of-view of the perturbative power series—at least as long as the (overall) argument
of the exponential is negative. But as one changes the couplings or other parameters in the
theory along the complex plane, this argument may vary and consequentially these exponentially
suppressed contributions may change dominance. In fact they can become of the same order as
the perturbative series and, eventually, even exponentially enhanced as compared to Φ(0). This
is the essence of Stokes phenomena: small, suppressed exponentials, hidden behind perturbation
theory, may actually grow to become the dominant contribution.
The transseries formalism
already incorporates Stokes phenomena in the sense that it assembles all non-analytic exponential
contributions together. The Stokes constants then precisely control how the transseries changes
as one varies the couplings across their complex domains and diﬀerent types of Stokes phenomena
may occur. As we shall show later, this is accomplished by having the transseries parameters σ
transform at the Stokes lines, with these transformations explicitly dependent upon the Stokes
constants “attached” to the corresponding Stokes line (in the simplest cases these are just shifts
σ →σ + S1, such that if one starts oﬀwith the perturbative series alone, σ = 0, upon crossing
a Stokes line the exponential contributions become “turned on” with their weight measured by
S1). How general transseries incorporate Stokes phenomena was recently discussed in [15].
The fundamental role played by the Stokes constants in the nonperturbative construction of
a given observable should be now clear. They allow for precise, quantitative statements concern-
ing the large-order resurgent behaviour of its diﬀerent sectors; and they precisely quantify Stokes
phenomena, allowing for a fully nonperturbative exploration of the whole parameter (coupling)
space. Yet, computing them may be very hard. For instance, in the examples of the Painlev´e I
[180, 130, 16] or the Painlev´e II [176, 210] equations, out of a possibly inﬁnite set of Stokes
constants only one (in each problem) was accessible to analytic calculation. All others had to
– 4 –
be determined numerically. Even worse, most of these resulting numbers seemed to be transcen-
dental. Having a ﬁrst principles guide to the computation of Stokes constants is thus a critical
step towards achieving analytical control over this type of nonperturbative constructions.
There is one more feature which may be found in general resurgent asymptotics and we still
wish to mention: resonance. While we have been talking about a single instanton action, in
many scenarios one may in fact have several instanton (or renormalon) actions. The number
of nonperturbative sectors then multiplies accordingly. For simplicity, let us assume there are
only two instanton actions, A1 and A2, and the nonperturbative sectors are organized as (n, m)
corresponding to an exponential factor of the form ∼nA1 + mA2.
The reader immediately
realizes that a door is now open towards new phenomena: indeed, if the two actions happen
to be Z-linearly dependent, then there is n⋆, m⋆such that n⋆A1 + m⋆A2 = 0 and the nonper-
turbative exponential contributions “collapse” to order one, no longer suppressed or enhanced.
Such phenomena have appeared recurrently in recent string theoretic examples [130, 16, 210].
In these cases both the large-order resurgence relations as well as the transseries structure will
change, in order to incorporate new (nonperturbative) resonant sectors, and logarithms may ap-
pear throughout. Because general physical problems may depend upon many parameters, it is
conceivable that resonance is “tunable” and may generically appear in many examples. We shall
later discuss in a very explicit example how this may come about and what are its implications.
These lectures are organized as follows.
We begin in section 2 by considering a
toy model for an interacting quantum theory: a one-dimensional integral representing the par-
tition function of a system with quartic potential. Because this partition function satisﬁes a
“Schwinger–Dyson” linear diﬀerential equation, this allows us to start the analysis from simple
saddle-point arguments and, in the process of computation, introduce many basic resurgence
methods and ideas. As we turn to the free energy of this system, the problem becomes nonlinear
and full-ﬂedged resurgence is then required. We discuss its asymptotics, both analytically and
via high-precision numerical studies, and show how Stokes constants from the linear problem
may be used to ﬁnd the Stokes constants of the nonlinear problem. Most numerical tools used
in the asymptotic analyses are always introduced as needed. Section 2 also aims at being self-
contained, and enough material for the ﬁrst-time reader who is only interested in the basics of
resurgence. Having grasped the basics of resurgent analysis, we then start addressing its di-
verse generalizations. Section 3 discusses a generalization of saddle-point analysis (previously
used in section 2) to higher dimensions, replacing one-dimensional steepest-descent contours with
multi-dimensional Lefschetz thimbles, and how these are adequate tools to use when addressing
linear problems. Nonlinear problems require heavier machinery and in section 4 we discuss it
by addressing general results on Borel transforms and their associated resurgence singularities.
These linear and nonlinear discussions lead up to section 5, where we describe the (more com-
plicated) general structure of resurgent transseries, involving arbitrary instanton actions, and
always having in mind a physical point-of-view. In particular, “physical interpretations” of alien
calculus are suggested, either via statistical mechanics or via conformal ﬁeld theory. Ensemble,
these sections yield an overview of many technical ideas and concepts pertaining to resurgence
and transseries. Section 6 then reconsiders a more complicated toy model where resonance may
also appear: a one-dimensional integral representing the partition function of a system with an
elliptic-function potential. Modularity now enters the game and the instanton actions depend
upon a modulus, which may be chosen so that the system resonates. In both linear (partition
function) and nonlinear (free energy) systems we analyze how resonance appears in the asymp-
totics, and how it changes as the elliptic modulus is varied. Sections 2 and 6 thus introduce and
review, in very explicit examples, most working methods of resurgent asymptotics. There are also
– 5 –
a few appendices, collecting some technicalities and directions of further study. A more mathe-
matical approach to alien calculus, alongside further technical details, appears in appendix A.
Then, appendix B discusses (anti) Stokes lines and their wall crossing in quantum mechanics,
while appendix C discusses resummations and strong-coupling expansions—together, these two
appendices complement some discussions from section 2. Technicalities concerning generating
high-order data, used in sections 2 and 6, are collected in appendix D; while some other
further details on Borel transforms, complementing section 4, may be found in appendix E.
Finally, it is worth pointing out two interesting topics which are not included in the present work.
One of these topics is the resummation of transseries (albeit brieﬂy discussed in appendix C).
This involves not only the classical idea of Borel resummation, alongside its practical implemen-
tation as Borel–Pad´e resummation, but mainly its newer version—as it applies to transseries with
multi-instanton sectors and occurrence of Stokes phenomena—in the form of Borel–Pad´e–´Ecalle
resummation. We refer the reader to, e.g., the recent papers [176, 135, 80, 12, 79, 66, 64] for nice
illustrations of resummations within gauge and string theoretic contexts. The one other topic
which is left absent deals with reorganizations of transseries, by exchanging the order of the sums
in the perturbative and multi-instanton indexes. This actually leads to a myriad of interesting re-
sults connecting to, e.g., modular properties [46, 111, 112, 179, 17, 18], transasymptotics [72, 73]
and its “nonlinear” generalizations [17, 18] (all relating back to modularity [46, 111, 112]), and
(generalized) partition-function phases [17, 18]. The interested reader is encouraged to proceed
into the aforementioned references, given the basis acquired in the present lectures.
