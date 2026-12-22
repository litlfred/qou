---
doc_id: arxiv-2608.06005v2
doc_title: "Periods of E-operators"
section_id: sec-002-comparison-with-previous-work
section_title: "Comparison with previous work"
section_number: null
pages: 4-5
source_pdf: 2608.06005v2.pdf
source_sha256: 0720b2b66798c896
toc_source: outline
---
The main inspiration for this article is the body of work on algebraic connections twisted by a regular
function and the associated tools. In vague terms, what we show here is that some methods in the twisted
case can be applied in a similar way to study a class of connections that are, on the face of it, significantly
more complicated. The main obstruction is the Stokes phenomenon, which states that the behaviour of a
solution to a differential equation around an irregular singularity is usually extremely erratic, whicha priori
makes its rapid decay cohomology groups very difficult to calculate.
In [FSY23], a similar line of investigation is carried out. They also endow their cohomology groups with
a rational structure over a fieldKunder a certain assumption (Assumption 2.22 in loc. cit.)1. In Hien’s
original article [Hie09, §3.3], a similar assumption is made in order to define a ‘period determinant’. If
the connection is irregular however, this field must usually be taken to be very large in order to allow the
assumption to be satisfied. To see this, one does not need to look further than the main example in this
paper:E-operators. In [FR14], it is shown that the so-calledStokes constantsof anE-operatorΨlie in the
ring
Q[{G-values},{Γ(a)a∈Q∩(0,1)},γ],(1.5)
whereG-values are defined as the complex numbers obtained by evaluating aG-function at an algebraic
argument andγis the Euler constant. Conjecturally,G-values are exactly the classical periods; needless to
say, this ring contains many transcendental numbers. If we wish to have aK-structure compatible with a
basis as in (1.1),Kmust contain all of the Stokes constants ofΨ. To get around this, one would need to
find a different basis such that the respective Stokes constants lie in a ‘small’ field. To verify to what extent
this is possible would be arduous, and the ‘optimal’ choices would likely not be natural or satisfactory.
In this paper, we concentrate on a particular class of connections and replace the assumption in loc. cit.
by another (2.12), which is satisfied very often and is elementary to check. Under this assumption,anyK-
structureonthesheafofhorizontalsectionsinducescanonicallyaK-structureontherapiddecaycohomology
groups (Thm. 6.2). In other words, the Stokes constants do not come into play. This means we can take
Kto be vastly smaller than typically necessary to fulfil the assumption in either of the aforementioned
papers; in fact, the only limiting factor is the monodromy of the horizontal sections. If the monodromy
representation has algebraic eigenvalues for example, it is possible to takeKto be a number field.
Outline of structure
In Section 2, we perform the calculations that will allow us to endow the rapid decay cohomology groups
with anK-rational structure. In Section 3, we review the category Perv0 and a construction of the perverse
realisation of a variety with potential. In Section 4, we show that applying a similar construction to a larger
class of local systemsLonG m (instead of the trivial one) also results in a perverse sheaf. We next use
the findings of Section 2 in Section 5 to interpret certain stalks of the perverse sheaves we constructed in
Section 4 as the rapid decay cohomology of the connectionf∗E, wheref,Eare as above. As an immediate
corollary of this, we show that a basic lemma holds also in our setting. In Section 6 we present our main
result and defineE-periods. Finally, in Section 7 we speculate about the relationship between exponential
periods, the ring ofE-values (special values ofE-functions) andE-periods.
Acknowledgements
IthankmyPhDsupervisor, AnnetteHuber, forsuggestingthatIinvestigateperiodsofirregularconnections.
I am grateful also to Javier Fresán for his guidance and many enlightening discussions.
In keeping with the guidelines of the Leiden Declaration [ABCV+26], the author hereby discloses that
Artificial Intelligence, namely Claude (Anthropic), was used in the research leading to this manuscript
solely as an occasional tool to survey literature, that is, for enquiries pertaining to the existence of results
and research directions. All text, images, proof ideas and examples appearing in the following text were
produced without the help of AI.
1In the notation of Sec. 2 in this paper, their assumption is equivalent to the givenK-structure onLdescending toL mod.
4
Notation and conventions
Throughout, we stick to the following notation:
1.kwill denote a number field with a fixed (implicit) embeddingk ,→C,
2. (unless otherwise stated)Xis a smooth variety overkandY⊂Xa divisor with simple normal
crossings,
3.p 1 :X×A 1→Xandp 2 :X×A 1→A 1 denote the projections,
4. (unless otherwise stated),fwill be a morphismf:X→G m,
5.Γ⊂X×A 1 denotes the graph of the compositeX
f
− →Gm ,→A1.
Although we work almost exclusively with algebraic vector bundles with connection, we use the convenient
language ofD-modules throughout.
Usually, we work in the analytic topology of each variety. However, allD-modules are assumed to be
the analytification of algebraicD-modules defined overk. Furthermore, a constructible sheaf is taken to be
constructible with respect to analgebraicstratification.
LetA⊂Zbe a closed subset of a topological spaceZ. We denote the embeddings ofAand its
complement asA
ιA
−→Z
jA
←−Z\Aand for a sheafFonZwe use the notation
F[Z,A] := (jA)!(jA)−1F.(1.6)
Note that the functorF→F [Z,A] is exact. For any sheaf of abelian groupsFonZ, there is the associated
exact sequence
0→F [Z,A]→F→(ι A)∗ι−1
A F→0,(1.7)
which induces the long exact sequence in relative cohomology with coefficients inF. We shall use the fact
that given another topological spaceYand a mapg:Y→Z, we have
g−1F[Z,A]≃(g−1F) [Y,g−1(A)].(1.8)
In the definition of rapid decay cohomology, theoriented real blow-upof a varietyXalong a simple
normal crossings divisorD⊂ Xis required, which we write as OBlD(X). We set throughout
gGm :=OBl∞(P1\{0}),(1.9)
which is diffeomorphic to a closed punctured disc. In particular, it isnotOBl{0,∞}P1, which is a punctured
disc compactified by two circles; one at its centre, one at its outer boundary.
N.B.In this paper, Xis not typically compact; a compactification of a varietyXis written asXc.
