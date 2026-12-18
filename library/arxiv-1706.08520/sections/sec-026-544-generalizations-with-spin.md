---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-026-544-generalizations-with-spin
section_title: "Generalizations with spin"
section_number: 5.4.4
pages: 50-51
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Here we make a few comments when spin enters the problem. Moving beyond scalar ﬁelds,
what algebraic properties do we expect if we have fermions, gauge ﬁelds, or other parti-
cles with spin? Physically, each ﬁeld that composes an operatorO∈K has an associated
momentum (continuous degree of freedom) and a polarization tensor (or spinor) parameter-
izing aﬁnitenumber of polarization states. Hence, the appropriate algebraic formulation
will still consist of polynomials in thesij, but will also include a ﬁnite number of terms
accounting for how the polarization tensors can be contracted amongst themselves or with
the pµ
i to form Lorentz invariants.
The above indicates that, for ﬁxed ﬁeld content and arbitrary numbers of derivatives,
the relevant rings involving ﬁelds with spin (whose precise description we have not yet
formulated) will be ﬁnitely generated and of the same dimension as the rings involving only
scalar ﬁelds. In particular, theMG
n,I describe kinematics of the momenta—universal to all
operators—so that the primary and secondary invariants ofMG
n,I will still appear and the
primary invariants{θ1,...,θ m} can serve as a HSOP in this case as well. However, the rings
– 48 –
for operators composed of spinning particles in general willnot be free as C[θ1,...,θ m]-
modules, i.e. they will not be Cohen-Macaulay. This happens because Gram conditions
now involve the polarization tensors in addition to the momenta. In keeping with our
theme, these properties are reﬂected in the Hilbert series—see sec. 6 for examples.
Although this paper is focused on operators belonging to the operator basisK, which
are necessarily Lorentz scalars, a natural generalization (for example, in studying operator
content of free CFTs) is to look at operators carrying spin. The Hilbert series formula
eq.(4.37)istriviallygeneralizedtocountprimaryoperatorsinthefreetheoryofagivenspin.
What about explicit construction of these operators? LetMG
n,I,l denote the set of elements
in C[pµ
1,...,p µ
n]/⟨{p2
i},∑
ipµ
i⟩ which transform as thel = (l1,...,l ⌊d
2⌋) representation of
(S)O(d). Note that the spin does not change when we multiply a polynomialf∈MG
n,I,l by
an (S)O(d) invariant polynomial. Moreover, dim(MG
n,I,l) = dim(MG
n,I). We thus see that
the MG
n,I,l are ﬁnitely generated modules overMG
n,I (but, in general, not free, and hence
not CM) [70]. In particular, any HSOP forMG
n,I will also be a HSOP forMG
n,I,l.
While scalar ﬁelds may seem like a special case in ﬁeld theory, the fact is that the
operator bases for scalar ﬁelds is actually encoding the kinematics of momenta. For this
broad reason, and more pointed ones hinted at above, understanding the ringsMG
n,I is
essential for understanding operator spectra in more general cases.
