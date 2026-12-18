---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-050-d-computation-of-h
section_title: "D Computation of H"
section_number: null
pages: 98-100
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
In this appendix, we explicitly evaluate∆H({Φi},p ) for general ﬁeld content,i.e. based on
general generating representations of eq. (4.21). Generalizing∆H from eq. (4.16b) to the
general ﬁeld content, we have
∆H = (−1)d+1pd + ∆H1 + ∆H2, (D.1a)
∆H1 =p∆0+2
∫
dµG(y)
∫
dµSO(d)(x)
[
Z({Φi},q,x,y )
]⏐⏐⏐
q∆0
, (D.1b)
∆H2 =pd
∫
dµG(y)
∫
dµSO(d)(x)χ□(x)
[ 1
P (q;x)
(
Z({Φi},q,x,y )− 1
)]⏐⏐⏐⏐
qd−1
, (D.1c)
where our focus is obviously on∆H1 and ∆H2.
For ∆H1, we need the coeﬃcient ofq∆0 in Z({Φi},q,x,y ). As ∆0 is the minimum
allowed scaling dimension, saturated by the scalarsφi, a non-zero coeﬃcient ofq∆0 in Z
can only come from scalar ﬁelds. It is easy to see that
Zφi(φi,q,x,y ) = 1 +q∆0φiχG,φi(y) +O(q∆0+ 1
2 ),
and hence
∆H1 =p∆0+2
∫
dµG
∑
i
φiχG,φi(y). (D.2)
This is non-zero only if there are scalars which are singlets underG.
The other term∆H2 can be evaluated by similar considerations. However, as the ﬁeld
content depends on the spacetime dimensionality—whetherd is even or odd—so does the
result. Furthermore, the results pertaining to fermions depend onr mod 4, due to various
properties of spinors inSO(d).
For even dimensions, d = 2r, the contribution of scalars φi, and the d
2-form ﬁeld
strengths Fa and ¯Fa, are independent ofr. And we ﬁnd
∆H(2r)
2 ⊃pd
∫
dµG
[∑
i<j
φiφjχG,φiχG,φj +
∑
i
φ2
i∧2 (χG,φi) + (−1)r−1∑
a
(Fa + ¯Fa)χG,Fa
]
,
(D.3)
In many instances, the scalar terms in (D.3) will survive the integral overG: if φ is in a
complex or pseudo-real representation, then the theory necessarily containsφ†. In this case
it is guaranteed that one of theφi in the ﬁrst term of (D.3) is conjugate toφj, and hence
the productχG,φiχG,φj will contain the singlet representation,χG,φiχG,φj =χ∗
G,φjχG,φj⊃
1 +··· .
Spinors inSO(2r) are chiral, and the properties of these irreps depend onr mod 4.
– 96 –
Accounting for this we ﬁnd:
∆H(2r)
2 ⊃



r mod 4 = 2, 4 : pd
∫
dµG
∑
i,j
ψi ¯ψjχG,ψiχG, ¯ψj,
r mod 4 = 3 : pd
∫
dµG
[∑
i<j
ψiψjχG,ψiχG,ψj +
∑
i<j
¯ψi ¯ψjχG, ¯ψi
χG, ¯ψj
+
∑
i
ψ2
isym2(
χG,ψi
)
+
∑
i
¯ψ2
isym2(
χG, ¯ψi
)]
,
r mod 4 = 1 : pd
∫
dµG
[∑
i<j
ψiψjχG,ψiχG,ψj +
∑
i<j
¯ψi ¯ψjχG, ¯ψi
χG, ¯ψj
+
∑
i
ψ2
i∧2(
χG,ψi
)
+
∑
i
¯ψ2
i∧2(
χG, ¯ψi
)]
.
(D.4)
Note that the diﬀerence betweenr mod 4 = 3 and r mod 4 = 1 is only in the last terms,
whether they are symmetric or antisymmetric combinations of theχG,ψi.
The situation for odd dimensionsd = 2r + 1 is simpler and we ﬁnd:
∆H(2r+1)
2 ⊃



r mod 4 = 1, 4 : pd
∫
dµG
[∑
i<j
ψiψjχG,ψiχG,ψj +
∑
i
ψ2
i∧2χG,ψi
]
,
r mod 4 = 2, 3 : pd
∫
dµG
[∑
i<j
ψiψjχG,ψiχG,ψj +
∑
i
ψ2
isym2χG,ψi
]
.
(D.5)
Each piece in∆H2 has an intuitive meaning in terms of conserved currents. TheSO(d)
integral weighted byχ(1,0,..,0) projects out terms which correspond to the exterior derivative
of a current that vanishes through EOM. For example, consider two real scalarsφ1 and φ2
transforming trivially underG: from eq. (D.3) we ﬁnd a contribution∆H⊃pdφ1φ2. This
corresponds to the operator∂µjµ, where jµ = (φ1∂µφ2−φ2∂µφ1) is a conserved current
after use of the EOM. This operator is over-subtracted when accounting for integration
by parts inH0—it is precisely a term which, in the language of section 7, comes from a
non-exact form yet is zero through the EOM when an exterior derivative acts upon it.
– 97 –
