---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-017-44-reweighting-and-summary-of-main-formulas
section_title: "Reweighting and summary of main formulas"
section_number: 4.4
pages: 35-37
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Given an EFT with a set of ﬁelds{Φi} and internal symmetry groupG, the Hilbert series
counts the number of operators in the operator basisK. In this section we have shown how
– 33 –
this counting function can be explicitly computed as a matrix integral. The ﬁnal takes the
form
H({Φi},p ) =H0({Φi},p ) + ∆H({Φi},p ), (4.36)
where the bulk of the Hilbert series is contained in theH0 term. The ∆H piece, with
expression given in eq. (4.16b) (see also app. D), only contains operators of mass dimension
less than or equal to the spacetime dimensionalityd. Because almost all ofH is contained
in H0, we frequently refer toH0 as the Hilbert series.
This section made use of conformal representation theory to derive the Hilbert series.
We stress, however, that this is not necessary. The splittingH =H0 +∆H and the formula
for H0 below can be derived by other means—in sec. 7.2 we do this using Hodge theory
(see also sec. 2.6 for a heuristic physical derivation ofH0). In particular, the formula for
H0 is valid for all single particle modules, regardless of whether or not they are unitary
conformal representations. However, the explicit formula for∆H in eq. (4.16b) requires
the assumption that the single particle modules are also conformal irreps.
The starting point for a practical computation ofH0 is
H0({Φi},p ) =
∫
dµG(y)
∫
dµSO(d)(x) 1
P (p;x)PE
[∑
i
ΦiχΦi(p,x,y )
]
. (4.37)
The ingredients in the above equation are
• The Haar measures forGand the Lorentz groupSO(d). These measures are restricted
to the torus using the Weyl integration formula. The torus ofG is parameterized by
y = (y1,...,y rank(G)), while that ofSO(d) is parameterized byx = (x1,...,x ⌊d
2⌋).
Measures for the classical groups are given in app. B.
• The 1/P (p;x) factor, withP (p;x) the function in eq. (3.31), accounts for IBP redun-
dancies.
• The charactersχΦi for the single particle modulesRΦi. They are a product of the
weighted SO(d) character for the module times the character underG. If RΦi is
a conformal representation, then the weightedSO(d) character coincides with the
conformal character,i.e. (see eq. (4.21))
χΦi(p,x,y ) =~χSO(d+2,C),Φi(p;x)χG,Φi(y).
AsthesingleparticlemodulesalreadyhavetheEOMremoved, theEOMredundancies
are accounted for in these characters.
• The plethystic exponential is a generating function for symmetric or anti-symmetric
products (appropriately chosen according to the statistics of eachΦi) of the generating
representations.
• The matrix integral and the use of characters automatically accounts for group rela-
tions that stem from ﬁnite rank conditions, such as Fierz identities or Gram determi-
nant constraints.
– 34 –
To include parity as a symmetry of the EFT, the matrix integral forH includes an
integral overO(d)instead ofSO(d). The integral splits into two pieces—the parity even and
odd components—with the parity even component given by theSO(d) expression in (4.37).
The expression for the parity odd component depends on whetherdis even or odd. Relevant
formulae can be found in sec. 4.3 and app. C.
One may wish to choose diﬀerent weights to access certain information in the Hilbert
series. In this section, we have derived the Hilbert seriesH({Φi},p ) in the mass grading
scheme as a function of the weights{Φi} andp. The momentum grading scheme—which we
ﬁnd frequently useful and will use in subsequent sections—is to weight operators by their
ﬁeld content as well as the number of derivatives in them. This scheme is readily obtained
from the mass grading scheme by sending
Φi→ Φi
t∆Φi
, p→t, (4.38)
where ∆Φi is the mass dimension ofΦi and t counts powers of derivatives.
