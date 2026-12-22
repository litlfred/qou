---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-043-103-hypercovers
section_title: "Hypercovers"
section_number: 10.3
pages: 59-61
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
need to ﬁx a smooth aﬃne hypercover of our log-pair ( X,Y ). We do this
explicitly.
Letp: S→T be a morphism of schemes. Its ˇCech-nerve is the simplicial
schemeS•→T with
Sn =S×T···× T S (n + 1 factors)
and the usual face and degeneracy maps. It is a hypercover if p is a cover
for the h-topology.
Example 10.5. If T = Spec(k) and S ={s1,...,s n}, then the ˇCech-nerve
is a simplicial set, in fact the simplicial n-simplex. It is contractible and has
trivial homology.
We need two easy cases.
LetX be a smooth variety, U 1,...,U M an aﬃne open cover. We put
U0 =U 1∐···∐ UM→U.
Let U• be its ˇCech-nerve. Explicitly, we have
Un =
∐
J∈{1,...,M }n+1
UJ
60 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
with
U (j0,...,jn) =
n⋂
i=0
Uji.
Singular homology satisﬁes descent for open covers (the May er–Vietoris
property), hence U•→X is a smooth aﬃne hypercover, the ˇCech-complex
deﬁned by the open cover.
For the second special case, let X be a smooth variety, Y ⊂ X a sim-
ple normal crossings divisor with irreducible components Y 1,...,Y N. By
assumption they are smooth. We put
Y0 =Y 1∐···∐ YN→Y.
Let Y• be its ˇCech-nerve. Explicitly, we have
Yn =
∐
J∈{1,...,N }n+1
YJ
with
Y (j0,...,jn) =
n⋂
i=0
Yji.
Singular homology satisﬁes proper base change, hence the stalks of the higher
direct images of the constant sheaf Q under Y an
• → Y an are of the shape
described in Example 10.5. In particular their cohomology i s concentrated
in degree 0 and equal to Q there. This makes Y•→Y a smooth hypercover,
the ˇCech-complex deﬁned by the closed cover.
We can combine the two constructions. The bisimplicial sche me
Y•∩U•→Y
is a smooth aﬃne hypercover.
Let f∈O (X) be a regular function. We denote by fJ its restriction to
YJ and by fn : Yn→ A1 the map deﬁned by the fJ. In the notation of
Lemma 9.12, we have the equality
C(X,Y ) = Cone(Y•∩U•→U•)
in the category of complexes C+(SmAﬀ/A1) (and not in the category of
simplicial varieties!). We write Y−1 = X; then all terms of C(X,Y ) are
direct sums of objects of the form Yn∩Um for n≥− 1 and m≥ 0.
The deﬁnition of the period pairing also requires the choice of a good
compactiﬁcation of C(X,Y ) in the sense of Deﬁnition 9.1. We proceed as
follows. Let ¯X be a good compactiﬁcation of ( X,Y ) relative to f. This
implies that for each component of Y the closure in ¯X is again a good
compactiﬁcation relative to the restriction of f. We choose an open cover
U 1,...,U M by aﬃne subvarieties of X such that ¯Y + ∑ M
i=1Ui
∞ is still a
simple normal crossings divisor. This can be achieved by cho osingUi as the
intersection of X with the complement of a generic hyperplane in ¯X. It is
aﬃne as the preimage of an aﬃne variety (the complement) unde r an aﬃne
map (the inclusionX⊂ ¯X). Note that ¯X is a good compactiﬁcation of each
EXPONENTIAL PERIODS AND O-MINIMALITY 61
of the UJ. Hence the ˇCech-nerve of the map
M∐
i=1
¯X→ ¯X
is a good compactiﬁcation of U•. We denote it ¯U•. For each I⊂{ 1,...,N }
let ¯YI be the closure of YI in ¯X. By the transversality assumption it is
smooth and a good compactiﬁcation. Hence
¯Yn =
∐
J∈{1,...,N }n+1
¯YJ
deﬁnes a good compactiﬁcation of Yn and ofYn∩Um for allm. The complex
Cone( ¯U•∩ ¯Y•→ ¯U•)∈C+(SmProj/A1)
is a good compactiﬁcation of C(X,Y ).
Corollary 10.6. Let (X,Y ) be a log pair, f : X→ A1. With the notation
above
RΓdR(X,Y,f ) =RΓdR(C(X,Y )) = Ω∗(C(X,Y ))
and rapid decay homology of (X,Y,f ) is computed by
Srd
∗ (X,Y,f ) := Cone(Srd
∗ (U•∩Y•,f •)→Srd(U•,f •))
with respect to the good compactiﬁcation Cone( ¯U•∩ ¯Y•→ ¯U•).
Proof. The statement for de Rham cohomology is simply Deﬁnition 9.1 3.
The claim for rapid decay homology is Lemma 9.12. Note that U•∩Y• is
a bisimplical smooth aﬃne hypercover rather than a simplici al one, but the
results are still valid by Remark 9.11. □
Our next aim is to get a clearer understanding of B◦(−,f ) and B♯(−,f )
applied to C(X,Y ) and its good compactiﬁcation C( ¯X, ¯Y ).
