---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-013-31-ct-formulations-and-mahler-measure
section_title: "CT formulations and Mahler measure"
section_number: 3.1
pages: 22-23
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
There is a signiﬁcant, but not yet fully understood connection betw een the CT formu-
lation of LGFs and the Mahler measure of a polynomial. Papers develop ing aspects
of this connection have been brought to my attention by Almkvist, w ho mentioned
Stienstra’s work [42, 43], Glasser who mentioned Boyd’s paper [12] an d Zucker who
drew my attention to the recent paper by Rogers [41].
If one writes a polynomial as
p(z) = α(z − α1)(z − α2) · · ·(z − αn)
then the Mahler measure M (p) of the polynomial is given by the product of the absolute
value of α and those roots with magnitude at least 1. That is to say,
M (p) = |α|
∏
|α i|≥1
|αi|.
More generally, for a Laurent polynomial F (x, y, z) one normally deﬁnes the loga-
rithmic Mahler measure m(F ), which we denote lMm, and the Mahler measure M(F ),
respectively as
m(F ) = 1
(2πi)3
∮ ∮ ∮
|x|=|y|=|z|=1
log |F (x, y, z)|dx
x
dy
y
dz
z (48)
and
M(F ) = exp( m(F )), (49)
where the generalisation to more variables is obvious.
It is not our purpose here to summarise the contents of the cited p apers, but we
mention those of direct relevance to this work. Boyd [12] considers the lMm of the
Laurent polynomial
(x + 1
x + y + 1
y + 1)
which is, apart from the additive factor 1, the CT kernel for the sq uare lattice LGF
given above. Boyd investigates generalisations of the conjecture d result of Deninger
[19] that
m(x + 1
x + y + 1
y + 1) = 15
(2π)2 L(E, 2) = L′(E, 0),
where L(E, s) is the L-function of the elliptic curve E of conductor 15 that is the
projective closure of ( x + 1
x + y + 1
y + 1). (In fact Deninger’s conjecture included a
constant multiple, which Boyd has shown to be precisely 1 to more tha n 25 digits).
Boyd goes on to conjecture a number of other evaluations of the lM m of two-variable
Laurent polynomials in terms of L′(E, 0), where E is a given elliptic curve.
Rogers [41] considers two three-variable Laurent polynomials, and studies
h(u) := m(x + 1
x + y + 1
y + z + 1
z + u),
22
and
g(u) := m
(
4 − u + (y + 1
y )(z + 1
z ) + (x + 1
x )(y + 1
y ) + (x + 1
x )(z + 1
z )
)
,
which are clearly related to the CT kernel of the simple cubic and face -centred cubic
lattices respectively. By considering these and other Laurent poly nomials, and their
lMm, Rogers establishes a number of new identities for the hypergeo metric function
5F4, and new formulae for 1 /π, some of which we have mentioned above in Section 1.3.
Other results of Rogers can be transferred to our problem. For e xample, with a
trivial change of variable, Theorem 3.1 of Rogers can be written
P (⃗0, z)diamond = 1
(1 − z2/4) 3F2
( 1
3 , 1
2 , 2
3 ; 1, 1; 27z4
64(1 − z2/4)3
)
. (50)
Given the known relationship between the diamond and f.c.c. LGFs, we can also write
P (⃗0, z)f cc = 3F2
( 1
3 , 1
2 , 2
3 ; 1, 1; z2(3 + z)
4
)
. (51)
Alternative expressions in terms of the squares of a 2F1 hypergeometric function
were ﬁrst given by Joyce in 1994 [32], who also gave expressions in ter ms of diﬀerent
3F2 hypergeometric functions. This would give a slightly diﬀerent version of Theorem
3.1 of Rogers. The expressions above for the LGFs on the f.c.c. and diamond lattices
are slightly simpler than those in [32].
Finally, Stienstra’s two rich papers [42, 43] make connections betwe en Mahler mea-
sures, the partition function of some dimer models, and instanton n umbers in string
theory. It is known that the square lattice dimer partition function can be related to
a certain class of spanning tree generating function, which can in tu rn be obtained by
integration of the LGF [28]. We will expand on these connections in a fu ture publica-
tion.
