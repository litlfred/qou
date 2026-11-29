---
doc_id: arxiv-0801.4877v5
doc_title: "G.A. Edgar, Department of Mathematics, The Ohio State University"
section_id: sec-001-sales-pitch
section_title: "Sales Pitch"
section_number: null
pages: 3-5
source_pdf: 0801.4877v5.pdf
source_sha256: 695d8978514dce4e
toc_source: outline
doc_brief: "G.A. Edgar, Department of Mathematics, The Ohio State University — From the simplest point of view, transseries are a new kind of ex- pansion for real-valued functions."
---
Sales Pitch
One day long ago, I wrote Stirling’s formula like this:
log Γ(x) =

x −1
2

log x −x + log(2π)
2
+
∞
X
n=1
B2n
2n(2n −1)x2n−1 ,
where the B2n are the Bernoulli numbers. But my teacher gently told me that
the series diverges for every x. What a disappointment!
Leonhard Euler [22, p. 220] (the master of us all [16]) wrote:
∞
X
j=0
(−1)jj!
xj+1
= −ex Ei(−x),
where the exponential integral function is deﬁned by
Ei(−x) :=
Z −x
−∞
et
t dt.
But later mathematicians sneered at this, saying that the series diverges wildly.
To study a sequence aj, it is sometimes useful to consider the “generating
function”
∞
X
j=0
ajzj =
∞
X
j=0
aj
xj .
(The change of variables z = 1/x was made so that we can consider not z
near zero but x near inﬁnity, as we will always do here.) In fact, it is quite
useful to consider such a series “formally” even if the series diverges [54]. The
generating function for the sequence 2j is of course
∞
X
j=0
2j
xj =
1
1 −2/x.
But who among you has not secretly substituted x = 1 to get
∞
X
j=0
2j = −1
4
G.A. Edgar
and wondered at it?
To study asymptotic behavior of functions, G. H. Hardy promoted the
class L of “orders of inﬁnity”: all functions (near ∞) obtained starting with
constants and x, then applying the ﬁeld operations, exp, and log repeatedly
in any order. Function xex is a valid member of that class. Liouville had
shown that its inverse function isn’t. What cruel classiﬁcation would admit a
function but not its inverse?
Undergraduate courses in ordinary diﬀerential equations tell us how to
solve a linear diﬀerential equation with analytic coeﬃcients in terms of power
series—at least at ordinary points, and at regular singular points. But power
series solutions do not work at irregular singular points.
Is it hopeless to
understand solutions near these points?
Solving linear diﬀerential equations with constant coeﬃcients can be ap-
proached by factoring of operators. Take, for example, 3Y ′′ −5Y ′ −2Y = 3x.
Writing ∂for the derivative operator and I for the identity operator, this can
be written L[Y ] = 3x, where L = 3∂2 −5∂−2I. Then factor this polyno-
mial, L = 3(∂−2I)(∂+ (1/3)I) and solve L[Y ] = 3x with two successive
integrations: First write Y1 = (∂+ (1/3)I)Y . Then solve ∂Y1 −2Y1 = x to
get Y1 = Ae2x −1/4 −x/2. Then solve ∂Y + (1/3)Y = Ae2x −1/4 −x/2
to get Y = (3A/7)e2x + Be−x/3 + 15/4 −3x/2. Wouldn’t it be grand if this
could be done for linear diﬀerential equations with variable coeﬃcients? But
we cannot solve the diﬀerential equation Y ′′ + xY ′ + Y = 0 by factoring
∂2 + x∂+ I = (∂−α(x)I)(∂−β(x)I), where α(x) and β(x) are polynomials;
or rational functions; or elementary functions. But what if we could factor
with some new, improved, simple, versatile class of functions?
Well, brothers and sisters, I am here today to tell you: If you love these
formulas, you need no longer hide in the shadows! The answer to all of these
woes is here.
Transseries
The diﬀerential ﬁeld of transseries was discovered [or, some would say, in-
vented] independently in various parts of mathematics: asymptotic analysis,
model theory, computer algebra, surreal numbers. Some feel it was surpris-
ingly recent for something so natural. Roots of the subject go back to ´Ecalle
[18] and Il′yashenko [35] working in asymptotic analysis; Dahn and G¨oring
[12, 13] working in model theory; Geddes & Gonnet [24] working in computer
algebra; Kruskal working in surreal numbers (unpublished: see the Epilog in
the Second Edition of On Numbers and Games [7]). They arrived at eerily
similar mathematical structures, although they did not have all the same fea-
tures. It is ´Ecalle who recognized the power of these objects, coined the term,
developed them systematically and in their own right, found “the” way to as-
Transseries for Beginners
5
sociate functions to them. [I am not tracing the history here. Precursors—in
addition to G. H. Hardy, Levi-Cevita [40], du Bois-Reymond [2], even Euler—
include Lightstone & Robinson [41], Salvy & Shackell [46], Rosenlicht [45],
and Boshernitzan [3]. This listing is far from complete: Additional historical
remarks are in [33, 43, 49].]
I hope this paper will show that knowledge of model theory or asymptotic
analysis or computer algebra or surreal numbers is not required in order to
understand this new, beautiful, complex object.
In this paper, we consider only series used for x →+∞. Limits at other
locations, and from other directions, are related to this by a change of variable.
For example, to consider z →1 from the left, write z = 1−1/x or x = 1/(1−z).
