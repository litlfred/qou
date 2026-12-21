---
doc_id: jhep082017016
doc_title: "JHEP08(2017)016 Published for SISSA by Springer"
section_id: sec-001-method
section_title: "Method"
section_number: null
pages: 3-5
source_pdf: JHEP082017016.pdf
source_sha256: 9ae028cb3781625a
toc_source: outline
---
ed in the accompanying Mathematica notebook,
which we encourage the interested reader to study. In this paper we aim to present the
method with a minimal amount of technical details, but to the level at which it can be
reproduced and applied to other phenomenological Lagrangians of interest.
While the SM EFT is of obvious phenomenological utility, study of it has also led to
interesting theoretical questions and developments. Our investigations are motivated by
the diculties in determining the operator content of the SM EFT, as well as interesting
features so far uncovered in the well developed literature [ 3{7, 10, 12{36].
The method is outlined in section 2 ; details beyond those needed for the present
purpose can be found in [ 1]. The ingredients to apply this method to the SM EFT are
explicitly laid out in section 3 . We present some selected results in section 4 : we give
corrected versions of the counting of operators at dimension 7 and at dimension 8 for general
Nf; we give the number of independent operators as a function of Nf and split according
to baryon violating number,  B, up to dimension 12, and up to dimension 15 retaining
only Nf dependence. Hilbert series up to dimension 12 can be found in an accompanying
Mathematica notebook. Section 5 provides a short discussion on the application to other
phenomenological Lagrangians.
2 Method
An operator basis for an EFT is a set of local operators which give independent S-matrix
contributions. Redundancies associated with IBP and EOM must be accounted for in the
operator basis. It turns out that the conformal group organizes an operator basis, allowing
us to systematically handle IBP and EOM redundancies. A thorough investigation of this
structure and its implications is carried out in [ 1]; here we provide only an outline of the
method to understand what is necessary for application of the 
nal formula, eq. ( 2.7), to
the SM EFT.
The emergence of the conformal group in this problem and the main result of [ 1] are
schematically easy to understand. In its region of validity, an EFT is perturbative around a
free 
eld theory. Free 
eld theories are conformal, hence the operator-state correspondence
tells us that the space of local operators modulo EOM fall into representations of the
conformal group. Representations of the conformal group consist of a primary operator O
together with an in
nite tower of descendant operators obtained by repeated di
erentiation
{ 2 {
JHEP08(2017)016
ofO, i.e. (O;@O;@1@2O;::: ). Importantly for our purposes, descendant operators are
total derivatives.
All local operators can be constructed as products of some generating set of opera-
tors; these generating operators 
ll out representations of the conformal group themselves,
so it is natural to form the space of local operators via tensor products of the generat-
ing representations. By decomposing these tensor products back into representations of
the conformal group, IBP relations can be completely accounted for. In particular, only
primary operators are not total derivatives. For a primary operator to be a part of the
operator basis, it also needs to be a Lorentz scalar. We conclude that the operator basis
consists of the scalar (spin 0) conformal primaries in the corresponding free 
eld theory [1].
As a way to study the operator basis, we wish to compute an object called the Hilbert
series, which abstractly can be viewed as a partition function on the operator basis. More
concretely, it is a generating function de
ned to count the number of operators of some
given 
eld content,
H(D;f
ag) =
X
r1;:::;rN
X
k
crk 
r1
1 :::
 rN
NDk; (2.1)
where crk2 N is the number of independent, Lorentz invariant, gauge invariant operators
composed of r = (r1;:::;r N) powers of 
1;:::;
 N and k derivatives. In the above, f
ag
are \spurions" to label the content of operators; we stress that they are not 
elds, just
complex numbers. Similarly,D is a spurion to represent the covariant derivative D.
The method to compute thecrk builds upon our earlier work in (0+1) dimensions [11],
where we used an underlying SL(2 ; C) structure to organize operators into irreducible
representations of the group; the operator basis was spanned by operators of highest weight
of the SL(2; C) representations. This is because in each irreducible representation, operators
obtained from the one of highest weight by the lowering operators are total derivatives (the
lowering operator is the derivative). A weighted sum and integral over the maximal compact
subgroup of SL(2; C), namely SU(2), was used to project out the highest weight operators.
The analogous situation in d dimensions is that SL(2 ; C)’SO(1; 2) is replaced by
the conformal group in d dimensions, SO(d + 2; C)’SO(d; 2). As described above, the
operator basis is spanned by the set of scalar conformal primaries formed from the 
elds
and their covariant derivatives. Echoing the one dimension case, the primary operators are
projected out and counted via a weighted sum and integral over SO( d + 2), the maximal
compact subgroup of SO( d + 2; C), of a generating function for tensor products of the
generating representations.
Let us brie
y describe these so-called generating representations. They consist of the
fundamental 
elds a (in four dimensions, scalars 
, fermions , or self-dual/anti-self-dual

eld strengths XL=R = Xi ~X) together with an in
nite tower of symmeterized deriva-
tives1 acting on a with the EOM removed. Removing terms proportional to the EOM in
this tower means eliminating terms proportional to D2
 for scalars, =D for fermions, or
DX
L=R for 
eld strengths. This construction is also described by Lehman and Martin [ 7].
1When there is no gauge symmetry, D = @ and the derivatives are automatically symmetric. With
gauge symmetries, the anti-symmetric combination is proportional to 
eld strengths, [ D;D]X, and
therefore already accounted for.
{ 3 {
JHEP08(2017)016
In the present work, we make the observation that the tower of a and derivatives acting on
a with EOM removed falls into an irreducible representation of the conformal group. In
particular, these are short representations of the conformal group that correspond to states
saturating a unitarity bound (the EOM acts as a shortening condition for the multiplet).
