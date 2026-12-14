---
doc_id: arxiv-1512.03433
doc_title: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT"
section_id: sec-002-pages-11-15
section_title: "pages 11-15"
pages: 11-15
source_file: JHEP082017016.pdf
source_sha256: 9ae028cb3781625a
toc_source: none (split by page, agent manual ingest)
text_source: embedded
doc_brief: "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT — 5 sections: pages 1-5; pages 6-10; pages 11-15"
---
Counting in mass dimension
To obtain the counting of SM operators at a given mass dimension, we re-scale the spurions
according to their mass dimension:

                                                       D → D ,
                                                                                                             (3.14)
                                                       φ a →  da φ a ,

with da the canonical scaling dimension of the field φa . The Hilbert series eq. (2.1) can
then be viewed as a series in mass dimension,




                                                                                                                      JHEP08(2017)016
                         X X                                      X
      H(, D, {φa }) =           cr k d·r+k φr11 . . . φrNN Dk ≡   i H
                                                                       b i (D, {φa }). (3.15)
                            r1 ,...,rN     k                                       i

Recalling eq. (2.7), let us define
                          Z        Z                                            X        
           0                                                         1             φa
         H (D, {φa }) = dµLorentz dµgauge                                    PE         χa ,                 (3.16)
                                                                 P (D, α, β)     a
                                                                                   D da

such that eq. (2.7) takes the form H = H 0 + ∆H. The terms in the Hilbert series of mass
dimension four and less are given by
  4
  X
        i H
           b i = H 0 ( D, {da φa })            + ∆H( D, {da φa })
  i=0                                      ≤4
                                       
                             †                                                            2                  (3.17)
                      2
              = 1 +  HH +        4
                                           BL2 + BR
                                                  2
                                                    + WL2 + WR2 + G2L + G2R + H 2 H †
                                                                                                     
                                         †         †      †         †     †    †          †    † †
                                 + eH L + e HL + dH Q + d HQ + HQu + H Q u                               ,

where the notation |≤4 means taking a Taylor expansion of the integrand of eq. (3.16) in
powers of  up to order 4 , and where ∆H was given in eq. (3.13). At mass dimension five
and above, we have
                           i≥5:      b i = H 0 (D, {da φa })
                                     H                         ,                   (3.18)
                                                                              O(i )

where the notation |O (i ) means taking the coefficient of i in the Taylor expansion of the
integrand of eq. (3.16) in powers of . In the Taylor expansion, all poles are located at the
origin. Because all poles are at 0, the computation is very straightforward and simple to
program. We see explicitly in eqs. (3.17), (3.18) that ∆H does not affect mass dimension
five and above.
     Note that: i) the Hilbert series does not include kinetic terms for scalar and fermion
fields, since in our method these are counted as zero on account of the EOM (these terms
can of course be trivially added in to eq. (3.17) such that it accounts for all the terms in
the usual ‘renormalizable’ SM Lagrangian); ii) because we work with field strength tensors
(and not gauge fields), the gauge kinetic terms are already present in the Hilbert series;
and, iii) the fields F̃ , W̃ and G̃ are used as building blocks for the Lagrangian, so that
topological terms such as F F̃ are included in the Hilbert series.




                                                           – 10 –

Example outputs: dimension 5 and 6 Hilbert series
We can expand the integrand in eq. (3.16) in  and retain only the coefficient of 5 ; per-
forming the contour integrals over the Lorentz and gauge group parameters, we pick up
residues at 0 in all the variables α, β, x, y, z1 , z2 ,
  HSM              ≡H
                    b5 =
         O(5 )
                        2 2
                                   2 I                 2 2I
                                                                                   2                   2 2
                            1−β 2                                             2                   2
                                                                                                       
             dβ 1−α                            dy 1−y           dz1 dz2 z1 −z2 (1−z1 z2 ) z1 −z2
    I          I                             I                       I
         dα                             dx 1
  =
         2πi 2πi        4α3 β 3         2πi x 2πi 2y 3          2πi 2πi                  6z15 z25
                                           2                                                    2 
           y 4 +y 2 +1 α2 +α2 y 4 + α2 +1 y 2                    y 4 +y 2 +1 β 2 +β 2 y 4 + β 2 +1 y 2
                                                                                                           
                                                     † 2    † 2
  × H 2 L2




                                                                                                                  JHEP08(2017)016
                                                 +(H  )  (L  )                                           +...
                            α2 y 4                                               β 2 y4
  = H 2 L2 +H †2 L†2 ,                                                                                  (3.19)

where the + . . . inside the large brackets are terms which evaluate to zero upon performing
the contour integrals. This is the Hilbert series for dimension-five operators in the SM
EFT. One readily identifies that the Hilbert series is picking up the well known operators
which give neutrino masses.
    Repeating this at order 6 we obtain the Hilbert series for dimension-six operators of
the SM EFT:

b 6 = H 3 H †3 +u† Q† HH †2 +2Q2 Q†2 +Q†3 L† +Q3 L+2QQ† LL† +L2 L†2 +uQH 2 H †
H
        +2uu† QQ† +uu† LL† +u2 u†2 +e† u† Q2 +e† L† H 2 H † +2e† u† Q† L† +eLHH †2 +euQ†2
        +2euQL+ee† QQ† +ee† LL† +ee† uu† +e2 e†2 +d† Q† H 2 H † +2d† u† Q†2 +d† u† QL
        +d† e† u†2 +d† eQ† L+dQHH †2 +2duQ2 +duQ† L† +de† QL† +deu2 +2dd† QQ† +dd† LL†
        +2dd† uu† +dd† ee† +d2 d†2 +u† Q† H † GR +d† Q† HGR +HH † G2R +G3R +uQHGL
        +dQH † GL +HH † G2L +G3L +u† Q† H † WR +e† L† HWR +d† Q† HWR +HH † WR2 +WR3
        +uQHWL +eLH † WL +dQH † WL +HH † WL2 +WL3 +u† Q† H † BR +e† L† HBR
        +d† Q† HBR +HH † BR WR +HH † BR
                                      2
                                        +uQHBL +eLH † BL +dQH † BL +HH † BL WL
        +HH † BL2 +2QQ† HH † D+2LL† HH † D+uu† HH † D+ee† HH † D+d† uH 2 D+du† H †2 D
        +dd† HH † D+2H 2 H †2 D2 .                                                                      (3.20)

Setting all of the spurions equal to unity gives H
                                                 b 6 = 84, the total number of independent
local operators at dimension 6, but more information is contained in eq.(3.20). For instance,
the counting can easily be further decomposed by baryon number violation, 76 + 8. The
perhaps more familiar ‘59 + 4’ counting is one in which hermitian conjugates of fermionic
operators are not counted separately (such counting can of course also be obtained from
eq. (3.20)).

Explicit form of the operators
At low dimensions (including dimension 7 and 8), explicitly constructing an operator basis
requires minimal effort. For example, the +Q3 L term in eq. (3.20) tells us that there
is one independent operator composed of three powers of Q and one power of L; the
+2LL† QQ† term that there are two independent operators composed of one power each




                                                   – 11 –

of L, L† , Q and Q† ; the +2HH † QQ† D term that there are two independent operators
composed of H, H † , Q, Q† and one covariant derivative, etc. Exactly how derivatives act
and how Lorentz and gauge indices are contracted is information beyond what the Hilbert
series can provide. However, such information can be easily deduced for low-order terms.
For example, in the 2HH † QQ† D term, because the combination QQ† has to be formed
into a Lorentz singlet, it follows there must be a D       / = γ µ Dµ , i.e. Q̄γ µ QDµ ; the gauge
indices can be contracted in two inequivalent ways: i H † (Dµ H) − (Dµ H † )H Q̄γ µ Q and
                                                                                     

i H † τ a (Dµ H) − (Dµ H † )τ a H Q̄γ µ τ a Q, where τ a are the SU(2)W generators.
                                


Multiple flavors




                                                                                                     JHEP08(2017)016
The inclusion of additional fermion families is trivial — simply add the extra fields into
the PE. Alternatively the PE of each fermion family can be raised to the power of Nf —
the results we selected to show below use this counting for ease of display, but in doing this
additional information about the flavor structure is missing compared to the case where
one distinguishes between the fermion families.

4     Selected results

Full Hilbert series for the SM EFT up to mass dimension 12 are supplied as an auxiliary
Mathematica file to this paper. In this section we present selected results. Our convention
is to separately count operators which are related by hermitian conjugation; this counts all
CP-even and CP-odd operators independently.

4.1    Operator bases at dimension 7 and 8
In this section we revisit the SM EFT operator basis at dimension 7 and 8 for arbitrary
number of flavors Nf . We find that the existing analysis [7] — which includes full Nf
dependence at dimension 7, and Nf = 1 at dimension 8 — missed some operators containing
two or more derivatives. In the present section we will explain why that analysis missed
some operators and then summarize the dim-7 and dim-8 operator content. Appendix A
contains a comprehensive listing and analysis of the operators missing from [7].
    From a strictly computational point of view, the only difference in our method com-
pared to [7] is the 1/P factor in eqs. (2.7) and (3.16). Operationally, the 1/P factor
accounts for IBP relations; in section 2.2, we presented an understanding of this using the
language of differential forms: in four dimensions, the independent IBP relations come from
non-exact 3-forms. Hence, the correct counting takes the number of 4-forms (scalars) and
subtracts the number of non-exact 3-forms. In [7], the authors take the number of 4-forms
and subtract all (exact and non-exact) 3-forms (i.e., the first two terms in eq. (2.13)); they
point out that this gives spurious results but were unable to find a systematic procedure to
correct it. Here we find that correct fix is to add in the rest of the terms of eq. (2.13); this
makes it clear that the differences we find occur when there are two or more derivatives.
    Moving to results, we follow [7] and group the counting of operators into classes
which do not mix under EOM or IBP. In the SM EFT we count classes by i) number
of derivatives D, ii) powers of Higgs field H (or H † ), iii) powers of gauge field X (i.e.




                                             – 12 –

                        Class                     Nf                   1   3
                       XH 2 ψ 2              Nf (3Nf − 1)              2 24
                        H 4ψ2                 Nf (Nf + 1)              2 12
                                            2 2      2
                                  (B)       3 Nf (14Nf + 1)           10 762
                         Hψ 4
                                   /    1 2      2
                                  (B)   3 Nf (17Nf − 3Nf − 2)          4 426
                       H 3ψ2D                     2Nf2                 2 18
                                  (B)         Nf3 (Nf + 1)             2 108




                                                                                                      JHEP08(2017)016
                         ψ4D
                                   /     1 2     2
                                  (B)    3 Nf (4Nf + 6Nf + 2)          4 168
                      H 2 ψ2 D2              2Nf (Nf + 1)              4 24
                                  (B) 31  4    3   26 2
                                       3 Nf + Nf + 3 Nf + 2Nf 22 948
                        Total
                                   /
                                  (B)          7Nf4 + Nf3              8 594

Table 2. Dimension 7 operators for arbitrary Nf as well as for Nf = 1 and Nf = 3. Lines
separate classes involving no derivatives, one derivative, and two derivatives. Operators involving
four fermions are further distinguished either as preserving baryon number (B) or violating baryon
          /
number (B).


X ∈ {BL , BR , WL , WR , GL , GR }), iv) powers of fermion fields ψ (i.e. ψ ∈ {Q, u, d, L, e}
and their conjugates).

Dimension 7. The different classes of dimension-seven operators and the number of
operators in them are summarized in table 2. In total, we find 30 operators for Nf = 1 and
1542 for Nf = 3. All dim-7 operators violate either lepton or baryon number; moreover,
all violate B − L. The dim-7 operators have either zero, one, or two derivatives. As the
additional operators we find compared to [7] all involve two or more derivatives, there is only
one term at conflict between our analyses. For the two derivative class H 2 ψ 2 D2 we find:

                                b 7 ⊃ Nf (Nf + 1)H 2 L2 D2 + h.c. .
                                H                                                            (4.1)

This is a larger coefficient than that found in [7] (that analysis produced a coefficient of
Nf (Nf + 3)/2, which numerically differs from ours for Nf > 1).

Dimension 8. Our analysis at dimension 8 is the first to include full Nf dependence.
The results are summarized in table 3. In total, we find 993 operators for Nf = 1 and
44807 for Nf = 3. We highlight:

   • There are 62 additional operators in the Nf = 1 case which were not uncovered in [7].
     These operators involve two or three derivatives, and an explicit listing of them is
     given in appendix A.

   • All baryon violating operators are ∆B = 1 and all preserve B − L.




                                              – 13 –

       Class                    Nf                1     3
        X4                      43               43    43
      X 3H 2                     6                6     6
      X 2H 4                    10               10    10
        H8                       1                1     1
     X 2 Hψ 2                  96Nf2             96   864




                                                                 JHEP08(2017)016
     XH 3 ψ 2                  22Nf2             22   198
       H 5ψ2                   6Nf2               6    54
                  (B)     4Nf2 (40Nf2 − 1)      156 12924
       Xψ 4
                   /
                  (B)     2Nf3 (21Nf + 1)        44 3456
                  (B) Nf2 (67Nf2 + Nf + 7)       75 5517
       H 2ψ4
                   / 13 Nf2 (43Nf2 − 9Nf + 2)
                  (B)                            12 1086
      X 2ψ2D                   57Nf2             57   513
     XH 2 ψ 2 D                92Nf2             92   828
      H 4ψ2D                   13Nf2             13   117
                  (B)     Nf3 (135Nf − 1)       134 10908
      Hψ 4 D
                   /
                  (B)     Nf3 (29Nf + 3)         32 2430
     X 2 H 2 D2                 18               18    18
     XH 4 D2                     6                6     6
      H 6 D2                     2                2     2
     XHψ 2 D2                  48Nf2             48   432
     H 3 ψ2 D2                 36Nf2             36   324
                          11 2     2
                  (B)      2 Nf (9Nf + 1)        55 4059
       ψ4 D2
                   /
                  (B)     Nf3 (11Nf − 1)         10   864
     H 2 ψ2 D3                 16Nf2             16   144
      H 4 D4                     3                3     3
                        823 4  789 2
                  (B)    2 Nf + 2 Nf + 89       895 36971
       Total
                   /    289 4    3   2 2
                  (B)    3 Nf + Nf + 3 Nf        98 7836

Table 3. Dimension 8 operators with conventions as in table 2.




                             – 14 –
