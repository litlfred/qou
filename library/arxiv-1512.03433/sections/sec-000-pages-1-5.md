---
doc_id: arxiv-1512.03433
doc_title: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT"
section_id: sec-000-pages-1-5
section_title: "pages 1-5"
pages: 1-5
source_file: JHEP082017016.pdf
source_sha256: 9ae028cb3781625a
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
Published for SISSA by         Springer
                                                                        Received: July 4, 2017
                                                                       Accepted: July 15, 2017
                                                                      Published: August 4, 2017




2, 84, 30, 993, 560, 15456, 11962, 261485, . . .:
higher dimension operators in the SM EFT




                                                                                                  JHEP08(2017)016
Brian Henning,a Xiaochuan Lu,b Tom Meliac,d and Hitoshi Murayamac,d,e
a
  Department of Physics, Yale University,
  216 Prospect St, New Haven, CT 06511, U.S.A.
b
  Department of Physics, University of California Davis,
  One Shields Ave, Davis, CA 95616, U.S.A.
c
  Department of Physics, University of California,
  Berkeley, CA 94720, U.S.A.
d
  Theoretical Physics Group, Lawrence Berkeley National Laboratory,
  1 Cyclotron Rd, Berkeley, CA 94720, U.S.A.
e
  Kavli Institute for the Physics and Mathematics of the Universe (WPI),
  Todai Institutes for Advanced Study, University of Tokyo,
  Kashiwa 277-8583, Japan
    E-mail: brian.henning@yale.edu, xclu@ucdavis.edu, tmelia@lbl.gov,
    hitoshi@berkeley.edu

Abstract: In a companion paper [1], we show that operator bases for general effective
field theories are controlled by the conformal algebra. Equations of motion and integration
by parts identities can be systematically treated by organizing operators into irreducible
representations of the conformal group. In the present work, we use this result to study
the standard model effective field theory (SM EFT), determining the content and number
of higher dimension operators up to dimension 12, for an arbitrary number of fermion
generations. We find additional operators to those that have appeared in the literature at
dimension 7 (specifically in the case of more than one fermion generation) and at dimension
8. (The title sequence is the total number of independent operators in the SM EFT with one
fermion generation, including hermitian conjugates, ordered in mass dimension, starting
at dimension 5.)

Keywords: Beyond Standard Model, Effective Field Theories

ArXiv ePrint: 1512.03433




Open Access, c The Authors.
                                                     https://doi.org/10.1007/JHEP08(2017)016
Article funded by SCOAP3 .

Contents

1 Introduction                                                                             1

2 Method                                                                                   2
  2.1 Computing the Hilbert series                                                         4
  2.2 A viewpoint of IBP redundancy using differential forms                               5




                                                                                                JHEP08(2017)016
3 Hilbert series for the SM EFT                                                            7

4 Selected results                                                                        12
  4.1 Operator bases at dimension 7 and 8                                                 12
  4.2 Counting at higher dimensions with arbitrary Nf                                     15

5 Discussion                                                                              17

A Explicit comparison with [7] at dim-8                                                   17
  A.1 A quick example: operator class H 4 XD2                                             17
  A.2 LM over counts IBP relations                                                        18
  A.3 The list of dim-8 operators with two and three derivatives                          19




1   Introduction

In this paper we apply a newly developed technique which counts the dimension of operator
bases in effective field theories (EFTs) to the standard model (SM) EFT. We demonstrate
counting up to dimension 15, allowing for an arbitrary number of fermion generations Nf ,
and provide explicit results for the content of the independent operators up to dimension 12.
     Previous results have appeared in the literature at dimension 5 [2], 6 [3–5], 7 [6] and
very recently 8 [7]. This particular counting problem has a history of being tricky, due to
the somewhat complicated nature of the particle content of the SM, and the intricacies of
equations of motion (EOM) and integration by parts (IBP), which yield relations between
operators. With our new method, the procedure is for the first time completely automated,
reducing the possibility for error by putting EOM and IBP on the same footing as gauge and
global symmetries, which can then be systematically dealt with by using group theoretic
techniques. Enumeration of operators is encoded in a Hilbert series, which we compute
by making use of the plethystic exponential and Molien’s formula, as reviewed e.g. in the
phenomenological papers [8–10].
     There are two key observations in our technique, both of which rely on the conformal
group. (1) The EOM can be regarded as an ideal in a commutative ring, so that it can
be implemented in the Hilbert series. Accounting for EOM leads to generators which fall




                                           –1–

into short multiplets of the conformal group. (2) The IBP removes operators that are total
derivatives, which can be regarded as descendants in a conformal field theory. Therefore,
we only need to identify the primary fields. Note that we regard the SM with only the
kinetic terms as the zeroth order Lagrangian, where all fields are massless and hence the
theory is (classically) conformal. The we classify additional higher-dimension operators as
perturbation to the system. This technique is a natural generalization of what we studied
in 1D QFT in our previous paper [11].
     In what we intend to be the final twist in the tale of the SM EFT operator basis
dimension, we find a correction to the Nf > 1 counting at dimension 7 and an additional
62 operators at dimension 8 to those previously found in the literature at Nf = 1. The




                                                                                                JHEP08(2017)016
method is strikingly simple, as exemplified in the accompanying Mathematica notebook,
which we encourage the interested reader to study. In this paper we aim to present the
method with a minimal amount of technical details, but to the level at which it can be
reproduced and applied to other phenomenological Lagrangians of interest.
     While the SM EFT is of obvious phenomenological utility, study of it has also led to
interesting theoretical questions and developments. Our investigations are motivated by
the difficulties in determining the operator content of the SM EFT, as well as interesting
features so far uncovered in the well developed literature [3–7, 10, 12–36].
     The method is outlined in section 2; details beyond those needed for the present
purpose can be found in [1]. The ingredients to apply this method to the SM EFT are
explicitly laid out in section 3. We present some selected results in section 4: we give
corrected versions of the counting of operators at dimension 7 and at dimension 8 for general
Nf ; we give the number of independent operators as a function of Nf and split according
to baryon violating number, ∆B, up to dimension 12, and up to dimension 15 retaining
only Nf dependence. Hilbert series up to dimension 12 can be found in an accompanying
Mathematica notebook. Section 5 provides a short discussion on the application to other
phenomenological Lagrangians.


2   Method

An operator basis for an EFT is a set of local operators which give independent S-matrix
contributions. Redundancies associated with IBP and EOM must be accounted for in the
operator basis. It turns out that the conformal group organizes an operator basis, allowing
us to systematically handle IBP and EOM redundancies. A thorough investigation of this
structure and its implications is carried out in [1]; here we provide only an outline of the
method to understand what is necessary for application of the final formula, eq. (2.7), to
the SM EFT.
     The emergence of the conformal group in this problem and the main result of [1] are
schematically easy to understand. In its region of validity, an EFT is perturbative around a
free field theory. Free field theories are conformal, hence the operator-state correspondence
tells us that the space of local operators modulo EOM fall into representations of the
conformal group. Representations of the conformal group consist of a primary operator O
together with an infinite tower of descendant operators obtained by repeated differentiation




                                           –2–

of O, i.e. (O, ∂µ O, ∂µ1 ∂µ2 O, . . . ). Importantly for our purposes, descendant operators are
total derivatives.
     All local operators can be constructed as products of some generating set of opera-
tors; these generating operators fill out representations of the conformal group themselves,
so it is natural to form the space of local operators via tensor products of the generat-
ing representations. By decomposing these tensor products back into representations of
the conformal group, IBP relations can be completely accounted for. In particular, only
primary operators are not total derivatives. For a primary operator to be a part of the
operator basis, it also needs to be a Lorentz scalar. We conclude that the operator basis
consists of the scalar (spin 0) conformal primaries in the corresponding free field theory [1].




                                                                                                              JHEP08(2017)016
     As a way to study the operator basis, we wish to compute an object called the Hilbert
series, which abstractly can be viewed as a partition function on the operator basis. More
concretely, it is a generating function defined to count the number of operators of some
given field content,                         X X
                          H(D, {φa }) =                cr k φr11 . . . φrNN Dk ,          (2.1)
                                             r1 ,...,rN   k
where cr k ∈ N is the number of independent, Lorentz invariant, gauge invariant operators
composed of r = (r1 , . . . , rN ) powers of φ1 , . . . , φN and k derivatives. In the above, {φa }
are “spurions” to label the content of operators; we stress that they are not fields, just
complex numbers. Similarly, D is a spurion to represent the covariant derivative D.
     The method to compute the cr k builds upon our earlier work in (0+1) dimensions [11],
where we used an underlying SL(2, C) structure to organize operators into irreducible
representations of the group; the operator basis was spanned by operators of highest weight
of the SL(2, C) representations. This is because in each irreducible representation, operators
obtained from the one of highest weight by the lowering operators are total derivatives (the
lowering operator is the derivative). A weighted sum and integral over the maximal compact
subgroup of SL(2, C), namely SU(2), was used to project out the highest weight operators.
     The analogous situation in d dimensions is that SL(2, C) ≃ SO(1, 2) is replaced by
the conformal group in d dimensions, SO(d + 2, C) ≃ SO(d, 2). As described above, the
operator basis is spanned by the set of scalar conformal primaries formed from the fields
and their covariant derivatives. Echoing the one dimension case, the primary operators are
projected out and counted via a weighted sum and integral over SO(d + 2), the maximal
compact subgroup of SO(d + 2, C), of a generating function for tensor products of the
generating representations.
     Let us briefly describe these so-called generating representations. They consist of the
fundamental fields Φa (in four dimensions, scalars φ, fermions ψ, or self-dual/anti-self-dual
field strengths XL/R = X ± iX̃) together with an infinite tower of symmeterized deriva-
tives1 acting on Φa with the EOM removed. Removing terms proportional to the EOM in
this tower means eliminating terms proportional to D2 φ for scalars, Dψ         / for fermions, or
      µν
Dµ XL/R for field strengths. This construction is also described by Lehman and Martin [7].
   1
    When there is no gauge symmetry, Dµ = ∂µ and the derivatives are automatically symmetric. With
gauge symmetries, the anti-symmetric combination is proportional to field strengths, [Dµ , Dν ] ∼ Xµν , and
therefore already accounted for.




                                                    –3–

In the present work, we make the observation that the tower of Φa and derivatives acting on
Φa with EOM removed falls into an irreducible representation of the conformal group. In
particular, these are short representations of the conformal group that correspond to states
saturating a unitarity bound (the EOM acts as a shortening condition for the multiplet).

2.1    Computing the Hilbert series
The computation of the Hilbert series proceeds via elementary use of characters and rep-
resentation theory. Here we only provide a schematic picture of the procedure and then
quote the final formula, eq. (2.7), that is our launching point.




                                                                                                                  JHEP08(2017)016
     We start with the character for each generating representation, which is a product of
its character under the conformal group and its character under the gauge symmetries,

                                     χφa = χφa ,SO(d+2,C) χφa ,gauge .                                   (2.2)

We recall that the character for a representation R of a Lie group G is given by χR (g) =
TrR (g) for g ∈ G. For connected G, all g ∈ G may be conjugated into a maximal torus
U(1)r ⊂ G with r = rank G. Since the character is a class function, i.e. it is conjugation
invariant since Tr(hgh−1 ) = Tr(g), it is a function only of the r parameters (x1 , . . . , xr ) of
the torus which we denote by writing χR (x1 , . . . , xr ). Characters of the conformal group
in arbitrary dimension are discussed in [37], as well as in four dimensions in [38]; their
construction is also reviewed in [1].
     Taking tensor products of the generating representations amounts to character multi-
plication. A generating function known as the plethystic exponential is used to form all
possible tensor products. The plethystic exponential accounts for the statistics of the un-
derlying fields (symmetric for bosons, anti-symmetric for fermions); this is, more or less, the
meaning of “plethysm”.2 For a spurion φR in representation R, the plethystic exponential
is defined as
                                                ∞
                                               X                                         
                                                  1
                                                      (±1)n+1 φnR χR (xn1 , . . . , xnr )
                                       
             PE φR χR (x1 , . . . , xr ) = exp                                               (2.3)
                                                  n
                                                     n=1

where the +(−) sign is taken for spurions associated with bosons (fermions). The formula
may be more illuminating by recognizing that it simply comes from using log det = Tr log
and expanding a logarithm,
                                                 X∞               
                                  1                   1 n        n
                   bosons:                 = exp        φ TrR (g ) ,                                     (2.4)
                           detR (1 − φR g)            n R
                                                  n=1
                                                  ∞
                                                 X                        
                                                      1      n+1 n       n
                 fermions: detR (1 + φR g) = exp        (−1)    φR TrR (g ) .                            (2.5)
                                                      n
                                                           n=1
   2
    The words Hilbert series, Molien’s formula, and plethystic exponential often appear together. They all
have roots in the subject of invariant theory and are closely related [39]. In the context of invariant theory,
the Hilbert series is a partition function for a ring of invariants, Molien’s formula is a way to compute
the Hilbert series via a taking a tensor product of representations and averaging over the group, and the
plethystic exponential is the integrand of Molien’s formula.




                                                    –4–
