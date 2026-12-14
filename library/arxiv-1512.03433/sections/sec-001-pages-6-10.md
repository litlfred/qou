---
doc_id: arxiv-1512.03433
doc_title: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT"
section_id: sec-001-pages-6-10
section_title: "pages 6-10"
pages: 6-10
source_file: JHEP082017016.pdf
source_sha256: 9ae028cb3781625a
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
These equations also make it obvious that the plethystic exponential obeys
                                                            
                     PE φR χR PE φR0 χR0 = PE φR χR + φR0 χR0 ,                                      (2.6)

with appropriate care taken for bosonic or fermionic statistics.
     The Hilbert series is obtained by counting all the gauge invariant, scalar primaries
that show up in tensor products from the plethystic exponential, weighted as in eq. (2.1).
Scalar conformal primaries are projected out via character orthogonality by multiplying by
all possible χ∗SO(d+2,C),scalar and integrating over the conformal group. Gauge singlets are
projected out by integrating over the gauge group.3




                                                                                                              JHEP08(2017)016
     Following this procedure, we arrive at a formula for the Hilbert series given by [1]
                      Z            Z                X           
                                               1           φa
      H(D, {φa }) = dµLorentz dµgauge            PE            χa + ∆H(D, {φa }) .      (2.7)
                                               P       a
                                                          D da

This formula generates the Hilbert series which counts Lorentz and gauge singlets modulo
EOM and IBP. Here da is the canonical mass dimension of the field φa and the integrals
are over Lorentz and gauge group parameters, with group measures dµ. The ∆H is a
small modification term due to subtle issues regarding lack of orthonormality of conformal
characters (arising because the conformal group is non-compact), whose form is given for
a general EFT in [1]. We evaluate ∆H explicitly for the SM below — importantly, it is
comprised only of terms with mass dimension four and less. To arrive at the first term on
the r.h.s. of eq. (2.7), we performed the integral associated with dilatations in the conformal
group, leaving a remaining integral over the Lorentz group (this step is the generalization
of performing the α integral in [11]). The factor
                                          1
                                            ≡ det (1 − Dg),                                         (2.8)
                                          P
where the determinant is taken over the vector () representation of g ∈ SO(d), is a
remnant of the Haar measure for the conformal group. The function P plays an important
role in the connection with characters of the conformal group, as it is the generating function
for symmetric products of the vector representation (recall that a conformal representation
contains an infinite tower of symmeterized derivatives acting on a primary operator), see
eq. (3.3).

2.2    A viewpoint of IBP redundancy using differential forms
The IBP redundancy states that total derivative operators are zero. In our method, this
redundancy is accounted for by throwing away all the descendants while only keeping
the primaries in each irreducible conformal group representation. However, with a little
help from the Hodge dual of differential forms, one can obtain a quite useful alternative
treatment of the IBP redundancy, which reveals the cohomological nature of this problem.
This picture makes contact with the way that IBP relations were discussed for one space-
time dimension in [11], where it is explained how IBP relations for operators composed of
   3
    This is also character orthogonality, where we multiply by the character of the singlet representation,
which is unity, and integrate over the group.




                                                  –5–

r1 , . . . , rN powers of φ1 , . . . , φN and k derivatives (schematically φr11 . . . φrNN ∂ k ) arise from
considering a total derivative acting on the independent operators with one less derivative
(schematically 0 = ∂(φr11 . . . φrNN ∂ k−1 )). We will see that the language of differential forms
allows a straightforward answer to this question.
       Since we are counting Lorentz scalar operators, any total derivative scalar operator
must have the form ∂α Aα , where Aα is a Lorentz 1-form operator. In d dimensions, the
Hodge dual of each scalar operator is a d-form; the dual of each total derivative operator
∂α Aα is an exact d-form:

                ∗ (∂α Aα ) = (∂α Aβ ) δαβ dx1 ∧ dx2 · · · ∧ dxd




                                                                                                              JHEP08(2017)016
                                          1
                           = (∂α Aβ )           βν ···ν (αν2 ···νd dx1 ∧ dx2 · · · ∧ dxd )
                                      (d − 1)! 2 d
                                 1
                           =           βν ···ν (∂α Aβ ) dxα ∧ dxν2 · · · ∧ dxνd
                             (d − 1)! 2 d
                                                                        
                                    1
                           =d             βν ···ν Aβ dxν2 · · · ∧ dxνd .                            (2.9)
                                 (d − 1)! 2 d

Therefore, the Hodge dual picture makes it clear that counting scalar operators which are
not total derivatives amounts to counting the number of non-exact d-forms:

    #(Indep scalar ops) = #(non-exact d-form) = #(d-form) − #(exact d-form).                        (2.10)

Since each exact k-form comes from a non-exact (k − 1)-form, we arrive at the sequence
truncated by the spacetime dimension:

   #(non-exact d-form) = #(d-form) − #(non-exact (d − 1)-form)
                              = #(d-form) − [#((d − 1)-form) − #(non-exact (d − 2)-form)]
                              = ···
                                  d
                                  X
                              =         (−1)k #((d − k)-form).                                      (2.11)
                                  k=0

The number of each SO(d) rank k-form above can be easily projected out using character
orthonormality dµLorentz χ∗a χb = δab . In particular, to appropriately count the k-forms,
               R

under the Lorentz SO(d) integral we insert

                d
                X                               d
                                                X
                          k   k
                      (−1) D χ(d−k)-form =            (−1)k Dk Tr (∧k g) = det (1 − Dg)           (2.12)
                k=0                             k=0

where we have used the fact the k-form representation is obtained by the k-th exterior
(antisymmetric) product of the vector () representation. We see that this corresponds
to the 1/P factor, eq. (2.8), that enters into the Hilbert series integral in eq. (2.7). We
understood eq. (2.8) to arise as a result of integrating over the conformal group; here
we get a more operational understanding of how it is counting total derivative relations.




                                                      –6–

Explicitly, and for future reference, we record here the result in four dimensions using
SO(4) = SU(2)L × SU(2)R ,

                                                                                         1
1−D(α+α−1 )(β+β −1 )+D2 (α2 +α−2 +β 2 +β −2 +2)−D3 (α+α−1 )(β+β −1 )+D4 =                      .
                                                                                    P (D,α,β)
                                                                                          (2.13)
     Although the sequence eq. (2.11) nicely gives the 1/P factor in eq. (2.7), we emphasize
that it is not yet fully correct in accounting for the IBP relation. There are exceptions to
the rule “an exact k-form comes from a non-exact (k − 1)-form”: sometimes even though a
(k − 1)-form is non-exact, its exterior derivative could still identically vanish, due to EOM




                                                                                                               JHEP08(2017)016
or simply that it is a constant. In these exceptional cases, the (k − 1)-form gives no k-form.
In order to avoid over counting, one needs to carefully track these exceptional cases and
make a corresponding fix, which amounts to including the ∆H term in eq. (2.7) (and given
explicitly below for the SM).


3      Hilbert series for the SM EFT

In this section we discuss each of the elements of eq. (2.7) explicitly for application to
the SM EFT. We then explain how operators are counted in mass dimension, provide an
example calculation for the SM Hilbert series, discuss how one can use the Hilbert series to
aid in obtaining the explicit form of higher dimension operators, and show how to include
multiple fermion flavors.

Elements of eq. (2.7)
We work in Euclidean space with Lorentz group SO(4) ≃ SU(2)L ×SU(2)R . Representations
are labeled by (j1 , j2 ); those needed are for scalars (0, 0), left-handed fermions ( 12 , 0) and
their right-handed conjugates (0, 12 ), and field strengths XL/R = 12 (X ± X)   e in the (1, 0)
and (0, 1) representations.
     The field content of the SM is listed in table 1. Spurions in the Hilbert series are labeled
by their field name, although we drop the subscript “c” for the left-handed conjugate fields
uc , dc , and ec . That is, the Hilbert series is a function of the variables (for one fermion
generation),

    H(D, {φa }) = H(D, Q, Q† , L, L† , H, H † , u, u† , d, d† , e, e† , BL , BR , WL , WR , GL , GR ). (3.1)

     In addition to the spacetime symmetry group, we impose invariance under the SM
gauge group. Computations occur on the tori of these groups; we will use α and β to param-
eterize the torus of SU(2)L × SU(2)R , z1 and z2 for SU(3)c , y for SU(2)W , and x for U(1)Y .
     For a field φa , the character that enters the argument of the plethystic exponential is
given by eq. (2.2),
                          χa (D, α, β, x, y, z1 , z2 ) = χ[da ,(j1 , j2 )a ] χgauge
                                                                              a     ,   (3.2)

where χ[∆,(j1 ,j2 )] is the character of the conformal group in four dimensions for a represen-
tation of scaling dimension ∆ and spin (j1 , j2 ). The characters necessary for the SM are




                                                    –7–

                                 SU(2)L SU(2)R SU(3)c SU(2)W U(1)Y
                            H      1      1      1       2      1/2
                            Q      2      1      3       2      1/6
                            uc     2      1      3       1     −2/3
                            dc     2      1      3       1      1/3
                            L      2      1      1       2     −1/2
                            ec     2      1      1       1         1




                                                                                                 JHEP08(2017)016
                            GL     3      1      8       1         0
                            WL     3      1      1       3         0
                            BL     3      1      1       1         0


Table 1. The SM field content and their charges under Lorentz and gauge groups. For each φa ,
the hermitian conjugate field φ†a is also to be included.




   χ[1,(0,0)] (D, α, β) = D1 P (D, α, β)(1 − D2 )                                       (3.3a)
                                                          
                                3                1        1
  χ[ 3 ,( 1 , 0)] (D, α, β) = D 2 P (D, α, β) α + − D β +                               (3.3b)
     2 2                                         α        β
                                                          
                                3                1        1
  χ[ 3 ,(0, 1 )] (D, α, β) = D P (D, α, β) β + − D α +
                                2                                                       (3.3c)
     2        2                                  β        α
                                                                          
                               2               2    1         1       1      2
   χ[2,(1,0)] (D, α, β) = D P (D, α, β) α + 1 + − D α +            β+     +D            (3.3d)
                                                    α         α       β
                                                                          
                               2               2    1         1       1      2
   χ[2,(0,1)] (D, α, β) = D P (D, α, β) β + 1 + − D β +           α+      +D     ,      (3.3e)
                                                    β        β        α
The function P is
                                                     1
                  P (D, α, β) =                                           .              (3.4)
                                  (1 − Dαβ)(1 − D/αβ)(1 − Dα/β)(1 − Dβ/α)
The conformal characters in eq. (3.3) correspond to free fields with the EOM removed from
the descendant operators [37, 38]. Note that the multiplicative D∆ factors in eq. (3.3)
cancels against the factor D−da that enters the argument of the plethystic exponential in
eq. (2.7).
                                                                 U(1) SU(2) SU(3)
     The character for the gauge group in the SM is χgauge
                                                       R     = χR χR χR , where the
characters for the representations needed in the SM are
          U(1)
        χQ       (x) = xQ                                                                (3.5)
         SU(2)         SU(2)        1                         SU(2)                1
       χ2        (y) = χ2   (y) = y+ ,                       χad     (y) = y 2 +1+ 2     (3.6)
                                    y                                              y
    SU(3)                 z2 1                            SU(3)                 z1 1
   χ3     (z1 ,z2 ) = z1 + + ,                           χ3     (z1 ,z2 ) = z2 + +       (3.7)
                          z1 z2                                                 z2 z1




                                              –8–

        SU(3)                      z2 z2     z1 z2    1
       χad      (z1 ,z2 ) = z1 z2 + 2 + 1 +2+ 2 + 2 +                                                                 (3.8)
                                   z1 z2     z2 z 1 z1 z2
       For example, the character of the spurion Q in the SM is,
                                                          U(1)       SU(2)                SU(3)
                      χQ = χ[ 3 ,( 1 , 0)] (D, α, β) χ1/6 (x) χ2              (y) χ3              (z1 , z2 ) ,
                                2    2

and the plethystic exponential is
                                                ∞
                                                                     Qr
                         
                   Q                            X 1
             PE      3 χ Q = exp                          (−1)r+1       3     χ[ 3 ,( 1 , 0)] (Dr ; αr , β r )        (3.9)
                   D2                                 r             D   2
                                                                          r      2    2
                                                r=1
                                                                                                            !




                                                                                                                              JHEP08(2017)016
                                                      U(1)          SU(2) r    SU(3) r r
                                                ×χ 1         (xr ) χ2    (y ) χ3    (z1 , z2 )                   .
                                                      6


    The measures of the integrals in eq. (2.7) are the invariant group measures (Haar
                                  R                            R
measures), normalized such that dµG = 1. For an integral dµG f (g) with f (g) a class
function, we can restrict the integration to the maximal torus using the Weyl integration
formula.4 The Haar measures we give in the following are written in this way. For the
Lorentz group
 Z                             I     I                                         
                      1 1                  dα dβ      2
                                                              1       2
                                                                               1
   dµSU(2)L ×SU(2)R =                             1−α       1− 2 1−β         1− 2 , (3.10)
                      4 (2πi)2 |α|=1 |β|=1 α β                α                β
where α is the parameter associated with SU(2)L and β with SU(2)R . For the SM gauge
group we have        Z             Z       Z         Z
                                    dµgauge =     dµU(1)          dµSU(2)            dµSU(3) ,                       (3.11)

with
        Z                   I
                       1      dx
             dµU(1) =            ,                                                          (3.12a)
                      2πi
                        |x|=1 x
       Z                 I                          
                   1 1         dy         2
                                                  1
         dµSU(2) =                  1−y         1− 2 ,                                     (3.12b)
                   2 2πi |y|=1 y                   y
                                                                  z12       z22
       Z                    I      I                                                    
                   1 1                       dz1 dz2                                  1
         dµSU(3) =                                   1−z1 z2 1−          1−        1−
                   6 (2πi)2 |z1 |=1 |z2 |=1 z1 z2                 z2        z1        z1 z 2
                                                                       
                                                              z2       z1
                                                       × 1− 2       1− 2 .                  (3.12c)
                                                              z1       z2
    Finally, the ∆H modification term in eq. (2.7) can be obtained from the general formula
presented in [1]. Explicitly, for the SM (with one fermion generation) it is given by

 ∆H(D, {φa }) = dd† D+ee† D+LL† D+QQ† D+uu† D−BL D2 −BR D2 +HH † D2 −D4 . (3.13)

Note that all of these terms are non-sensical when interpreted as operators; their job is to
cancel such terms coming from the remainder of eq. (2.7).
   4
    We are unaware of a great physics-oriented reference for this. Weyl’s work [40] might actually be the
most straightforward to understand. We will attempt to give a readable derivation in [1]. Most math
textbooks on group theory cover the Weyl integration formula; one that we like is [41]. Formulas for the
present Haar measures can be found in the, e.g., the physics paper [42].




                                                           –9–
