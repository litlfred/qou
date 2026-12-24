---
doc_id: arxiv-2608.06005v2
doc_title: "Periods of E-operators"
section_id: sec-007-preliminaries
section_title: "Preliminaries"
section_number: null
pages: 10-11
source_pdf: 2608.06005v2.pdf
source_sha256: 0720b2b66798c896
toc_source: outline
---
The expert and the uninterested reader may look at only (2.24), the statement of Lemma 2.10 and skip to
Section 2.3.2.
First, we note that as in the twisted case [CHH20, FJ20], we do not have to use the ‘full’ blow-up; we can
safely discard parts of it without disturbing the cohomology groups of our sheaves. Take a compactification
Xc ⊃XwithD:= Xc\Xa divisor with simple normal crossings such thatfextends to a map fc :
Xc→P 1. Let( eXc, π: eXc→ Xc)be the oriented real blow-up of eXc alongD. There is a natural map
˜fc : eXc→OBl{0,∞}P1 lifting fc [CHH20, Lemma 4.4]. We decomposeD=P∪HwhereP= f−1
c (∞)and
Hare both divisors with simple normal crossings.
The horizontal sections off ∗Eare given byf −1L. Considering them as holomorphic functions, a
horizontal sectionhofEgets pulled back toh◦f. In particular,h◦fhas moderate growth on an open set
V⊂ eXc if and only ifhhas moderate growth on some open set containingf(V)⊂OBl {0,∞}P1. We can
thus identify
Hi
rd(X,f∗E) =H i(eXc, ˜f−1
c Lmod),(2.23)
whereL mod⊂Lis the subsheaf of horizontal sections of moderate growth on the boundary.
Aside2.9.IfEwere a connection onA 1, for exampleO A1ez, andfwere a morphism landing inA 1, an
equation of this form would still hold. This shows the equivalence between Hien’s definition of rapid decay
(co)homology in the twisted setting and the elementary definition via relative (co)homology [FJ20, Prop.
3.5.2].
Using a similar approach as in [CHH20, Defn. 6.3], we set
eX:= eXc\π−1(H).(2.24)
By the Collar Neighbourhood Theorem [FJ20, Thm. 3.4.6], the immersion˜ȷ: eX→ eXc is a homotopy
equivalence. The regularity ofEat0∈P 1 means precisely thatLmod|U =L| U on a neighbourhoodUof the
circle at0in OBl{0,∞}P1, in particular,Lmod|U is a local system. Putting these facts together, and noting
that f−1(0)⊂H, one can verify that the cohomology groups of˜f−1
c Lmod and ˜f−1
c Lmod| eX coincide:
Hi(eX, ˜f−1
c Lmod| eX) =H i(eXc, ˜f−1Lmod).(2.25)
The circle at0does not lie in the image ofeXunder ˜fc, thus we may set
˜f:= ˜fc| eX : eX→ gGm.(2.26)
For a closed subvarietyY⊂X, we seteY(resp. eYc) to be its closure insideeX(resp. eXc). Then the inclusion
eY→ eYc is also a homotopy equivalence. We summarise this discussion in the following.
Lemma 2.10.LetX,YandEbe as above and we keep the notation of this subsection. Then ˜f−1Lmod
calculates rapid decay cohomology, that is,
Hi
rd(X,Y,f ∗E)≃H i(eX,eY, ˜f−1Lmod).(2.27)
10
