---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-003-22-the-operator-basis-via-cohomology-and-conform
section_title: "The operator basis via cohomology and conformal representation theory"
section_number: 2.2
pages: 11-12
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Local operators are built by taking products of the interpolating ﬁelds. Viewing composite
operators as simply a product of other operators is a perturbative statement, which is
justiﬁedinourframeworkbecausetheasymptoticmulti-particlestatesinscatteringarebuilt
as a Fock space from the single particle states.5 LetJ denote the set of all operators formed
from products of the interpolating ﬁelds,i.e. J is the set of all local operators modulo
equations of motion. Mathematically,J is a diﬀerential ring formed from implementing
the equations of motion as an ideal. Explicitly, for a single scalar ﬁeld
J = C[φ;∂µ]
/
⟨∂2φ⟩
= C[φ, ∂µφ, ∂{µ1∂µ2}φ,... ]. (2.6)
Making use of the single particle modules,J can equivalently be built by taking tensor
products of theRΦi. For the single scalar ﬁeld we then have
J =
∞⨁
n=0
symn(
Rφ
)
, (2.7)
where we take symmetric tensor products due to Bose statistics. In the case that the single
particle modules form free ﬁeld representations of the conformal group,J is the set of
operators which participate in the operator state correspondence.6
The operator basis is clearly a subset ofJ. To select outK⊂J we need to apply
Poincaré invariance of theS-matrix. Use crossing symmetry to take all particles as incoming
and let|α⟩ =|p1σ1;··· ; pnσn⟩ denote an asymptotic multiparticle state. Then, in order
for⟨0|S|α⟩ to be non-trivial,α must have the same quantum numbers as the vacuum. In
particular, it is a Lorentz scalar and carries no momentum,pµ
1 +··· +pµ
n = 0. Interactions
must respect this invariance as well: operators are Lorentz singlets and carry no momentum,
meaning they cannot be a total derivative.
It is at least conceptually clear how to get Lorentz singlets, although determining inde-
pendent scalars can be extraordinarily diﬃcult due toSO(d) group relations like Fierz iden-
tities, Gram determinants,etc. What is conceptually less obvious is how to determine oper-
ators up to a total derivative. This is an equivalence relation,Ol∼O′
l ifOl =O′
l + (∂O′′)l.
Implementing this equivalence relation allows us to formally identify the operator basis as
the diﬀerential ring
K =
[J/
dJ
]SO(d)
, (2.8)
where dJ denotes taking the derivative of every element ofJ, i.e. J/
dJ is the set of
equivalence classes with relation∼ deﬁned above. The superscriptSO(d) means that we
apply SO(d) invariance. Since we know that we want Lorentz scalar operators—and that
a scalar which is a total derivative must be the divergence of some vector—we can be even
more precise in the equivalence relation: the operator basis consists of co-closed but not
co-exact 0-forms.7
5In other words, this is justiﬁed because we are perturbing free ﬁelds.
6If there is a gauge symmetry, one further restrictsJ to gauge invariant operators.
7Some basic deﬁnitions of Hodge theory are reviewed in sec. 7.2.
– 9 –
The construction of the the single particle modules is a great hint at how to handle the
equivalence up to total derivatives. ViewingRφl as some column vector withφl at the top
of the multiplet followed by a tower of derivatives,e.g. eqs. (2.4, 2.5), we have solved the
total derivative equivalence problem for operators inJ consisting of only oneφl ﬁeld plus
derivatives. In buildingJ via tensor products of theRΦi clearly we solve total derivative
equivalence if we can decompose back into a sum of multiplets consisting of a non-total
derivative operatorO followed by a tower of derivatives acting onO, schematically,


φl
∂φl
∂2φl
...


⨂n
∼
∑
O


O
∂O
∂2O
...


. (2.9)
These multiplets follow precisely the structure of conformal multiplets. Conformal repre-
sentations are reviewed in detail in sec. 3, but the essential feature is that the derivative
is a lowering operator within the conformal algebra. What is obviously suggested is to
use conformal representation theory to organize the total derivative equivalence: we take
tensor products of theRΦi and decompose these into conformal representations. Only the
primary operators are not total derivatives. Lorentz invariance means we take scalar oper-
ators. Therefore, we arrive at the conclusion thatthe operator basis is spanned by scalar,
conformal primaries.
These conclusions about the conformal group are established rigorously when the single
particle modules are unitary representations of the conformal group. This is the case for
free scalars and spinors in any dimension as well as free spin(l,...,l, ±l) ﬁelds in even
dimensions [52] (see sec. 3 for notation). Note that this covers gauge ﬁelds ind = 4 where
FL,R =F±i~F correspond to spin(1,±1) ﬁelds. Generically, theRΦi do not coincide with
unitary representations of the conformal group.8 However, our experience indicates that
this largely does not matter for determining the majority ofK. We will see an example of
this when we study non-linear realizations in sec. 7. We will be liberal with terminology
and say “primary” and “descendant”, although it is to be understood that, in general, there
is no special conformal generator which makes these words precise.
