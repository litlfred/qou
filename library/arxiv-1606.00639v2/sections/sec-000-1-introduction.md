---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-2
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
Stationary distributions in one dimensional asymmetric si mple exclusion (ASEP) have
been fully explored by Liggett [21]. The extremal ones are tr anslation-invariant iid.
Bernoulli distributions characterized by a density 0 ≤ ̺ ≤ 1, and non translation-
invariant distributions that come from a product but not ide ntically distributed Berno-
ulli measure by conditioning on a conserved quantity of the d ynamics. The former are
non-reversible, while the latter are. This manuscript focu ses on such non-homogeneous
reversible product stationary structures in several model s. Such measures are men-
tioned sporadically in the literature. A common feature of t hese distributions is that,
looking in the direction of the asymmetry, the particle numb ers go from the least
allowed per site to the most possible, hence the name blockin g measure.
The aim of this manuscript is two-fold: ﬁrst, to show that pro duct blocking mea-
sures occur very generally, and describe them in a misanthro pe-type framework that
∗ University of Bristol; m.balazs@bristol.ac.uk; research partially supported by the Hun-
garian Scientiﬁc Research Fund (OTKA/NKFIH) grants K10047 3 and K109684.
† University of Bristol
1
includes many of the known examples like ASEP, K-exclusion, zero range (ZRP). It is
remarkable, and has been known e.g., for K-exclusion, that product blocking measures
even exist in models where the translation-invariant distr ibutions are not of product
form. As it turns out the blocking scenario allows us to keep o ur state space count-
able for the cases we are interested in, hence construction o f dynamics comes cheap
using attractivity. We cite known results in particular cas es of models in Section 4.
Our treatment in the unifying framework of misanthrope proc esses adds some novelty
compared to the literature. However, it paves the way to the n ext observation which
is genuinely new and interesting.
Second, we demonstrate that blocking measures have a rather rich algebraic struc-
ture. In particular, we give a very natural (in the particle s ystems context) proof of
the Jacobi triple product , a central formula in several branches of mathematics which
seemingly had little to do with probability so far. Along the way we only use the most
classical bits of the ﬁeld of interacting particle systems, namely ASEP, constant rate
zero range, their well-known reversible blocking measures , and a much used transfor-
mation that takes one of these models into the other. The job b ecomes interesting
due to the fact that the blocking scenario of ASEP takes place on the whole of Z
with a conserved quantity, while for ZRP one restricts to the half-line Z− with an
appropriately chosen boundary reservoir at site 1. The cons erved quantity of ASEP
then requires us to do a full ergodic decomposition of the pro duct measure that arises
from the ZRP as it is transformed into ASEP. The fact that a pro babilistic proof of a
rather involved identity follows from manipulations of the most elementary objects in
particle systems came as a pleasant surprise.
We introduce our framework in Section 2, then state and expla in our results in
Section 3. Several examples that directly fall in the family under consideration are
brieﬂy mentioned in Section 4. We then turn to describing the well-known transforma-
tion of certain processes into others which are usually outs ide the misanthrope class
we started with. This is done in Section 5 together with examp les of models to which
our results extend this way. One notable exception is ZRP, wh ich the transformation
maps into ASEP, another model we fully cover. This will lead t o the proof of the
Jacobi triple product in Section 7, following some general p roofs in Section 6.
