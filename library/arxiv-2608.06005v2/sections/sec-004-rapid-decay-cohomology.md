---
doc_id: arxiv-2608.06005v2
doc_title: "Periods of E-operators"
section_id: sec-004-rapid-decay-cohomology
section_title: "Rapid decay cohomology"
section_number: null
pages: 6-7
source_pdf: 2608.06005v2.pdf
source_sha256: 0720b2b66798c896
toc_source: outline
---
LetFbe an integrable connection on a smooth varietyXover a number fieldk, that is, aD X-module
which is locally free as anOX-module. Hien [Hie09] defines certain so-calledrapid decay homologygroups
Hrd
i (X,F)which are constructed so that there is a canonical perfect pairing between them and the algebraic
de Rham cohomology groups ofF. To the knowledge of the author, the definition of the dual rapid decay
cohomologygroups does not exist explicitly in the literature in generality, nor that ofrelativerapid decay
(co)homology. We thus begin with a brief recapitulation of Hien’s theory and give the definitions of these
groups.
Let Xc ⊃Xbe a so-calledgood compactificationwith respect toFas defined by Mochizuki (see
[Hie09, §3]) - such things always exist. The precise definition is rather involved, but the most important
properties are that the complementD:= Xc\Xis a divisor with simple normal crossings and that the
formal completion along each component ofDdecomposes into products of regular singular connections
and connections of the formOef, just as in the one-dimensional Levelt-Turritin case (Eqn. (2.11)).
We set(eXc,π: eXc→Xc)to be the oriented real blow-up along the normal-crossings divisorD:=Xc\X
(see [CHH20, §4] or [FJ20, §3.4]). This is a real manifold with corners. There is a natural open embedding
of the (analytified) variety˜ȷ:X ,→eXc into the blow-up.
LetA modD
eXc
(resp.A <D
eXc
) be the sheaf ofC∞(eXc)functions of moderate growth alongeD:=π −1(D)(resp.
flat functions oneD), meaning growth not faster than polynomials in local coordinates (resp. meaning all
derivatives tend to0upon approaching the divisor), whose restrictions toX⊂ eXc are holomorphic. ToF
there is an associated analytic de Rham complex DR(X,F)onX. We can also define itsmoderateand
asymptotically flatde Rham complexes as
DRmodD(eXc,eD,F) :=A modD
eXc
⊗π−1OXc
π−1DR(Xc,D,F)
DR<D(eXc,eD,F) :=A <D
eXc
⊗π−1OXc
π−1DR(Xc,D,F)
(2.1)
respectively. Denote byF∨ :=HomOX (F,O X)the dualD X-module. Hien [Hie09, Theorem 3] proves there
is a pairing
DRmodD(eXc,eD,F)⊗ C DR<D(eXc,eD,F∨)→˜ȷ!C(2.2)
which is perfect is the sense that the induced maps
DRmodD(eXc,eD,F)→RHom(DR <D(eXc,eD,F∨),˜ȷ!C),
DR<D(eXc,eD,F∨)→RHom(DR modD(eXc,eD,F),˜ȷ!C)
(2.3)
are isomorphisms inDb(C).
Rapid decay homologyis defined as
Hrd
i (X,F) :=R −iΓ(eXc,(Crd
eXc
)•(F))(2.4)
where(C rd
eXc
)•(F)is a complex of sheaves which, roughly speaking, consists of tensor products of standard
topological simplices with horizontal sections of rapid decay alongeD. See §5.1 in loc. cit. for the precise
definition. Sincetheresultingcohomologygroupsareindependentofthecompactification( Xc,D)(Corollary
1 in loc. cit.), we omit this from the notation. Furthermore, there is an isomorphism (Proposition 2 in loc.
cit.)
(Crd
eXc
)•(F)≃DR <D(eXc,eD,F)[2d].(2.5)
We therefore definerapid decay cohomologyas
Hi
rd(X,F) :=R iΓ

eXc,RHom((Crd
eX )•(F)[−2d],˜ȷ!C)

.(2.6)
Putting the above results together, we see that
Hi
rd(X,F)≃R iΓ

eXc,DRmodD(eXc,eD,F)

.(2.7)
6
LetL:= ˜ȷ∗H0 (DR(X,F))be the local system of horizontal sections ofFpushed forward toeXc. Proposition
1 in loc. cit. states that the moderate de Rham complex has non-zero cohomology only in degree0. More
precisely,
DRmodD(eXc,eD,F)≃L mod,(2.8)
that is,L mod⊂L, the sheaf of horizontal sections ofFwith moderate growth along eD, calculates rapid
decay cohomology.
LetY⊂Xbe a closed subvariety. We define eYc⊂ eXc to be the closure ofYinside eXc and we let
˜ι:eYc→ eXc be the inclusion.
Definition 2.1(Relative rapid decay cohomology).LetFbe a connection onXand let Xc⊃Xbe a good
compactification with respect toF. We define therelative rapid decay cohomologyof the triple(X,Y,F)as
Hi
rd(X,Y,F) :=R iΓ

eXc,Tot

DRmod(eXc,eD,F)→˜ι∗˜ι∗DRmod(eXc,eD,F)

,(2.9)
viewing the morphism of de Rham complexes as a double complex. Using the above results from [Hie09],
we see, recalling the notation (1.6),
Hi
rd(X,Y,F)≃R iΓ

eXc,Lmod
[ eXc, eYc]

.(2.10)
