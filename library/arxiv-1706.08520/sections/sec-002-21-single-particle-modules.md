---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-002-21-single-particle-modules
section_title: "Single particle modules"
section_number: 2.1
pages: 8-11
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
we appeal to formulation (1) and use Hodge theory to address the IBP redundancy. The
Hilbert series takes a form very similar to the case where the single particle modules coin-
cide with conformal irreps; here, however, we appeal to Hodge theory to determine (what
turn out to be) the relevant and marginal operators belonging to∆H.
We conclude with a short discussion in Section 8.
2 The operator basis
Under some mild physical assumptions, at low enough energies a relativistic system is
described either by an interacting CFT or an infrared free theory. We are concerned with
the latter, and we look to build the EFT to describe theS-matrix. We proceed on this
route by imposing the consequences of Poincaré symmetry.
2.1 Single particle modules
Assume that we are given a set of particles that we have asymptotic access to—i.e. these
are particles which can be part of in and out states in scattering experiments. The single
particle states are speciﬁed by their massm2 =p2, spin under the relevant little group, and
other possible internal quantum numbers. Let|pσ⟩ denote such a state with spinσ (for
now, we ignore other possible quantum numbers for simplicity of discussion). Following the
standard pathway to ﬁeld theory [49], local ﬁeldsΦl(x) are constructed which interpolate
this single particle state
⟨0|Φl(x)|pσ⟩∼ Uσ
l (p)e−ip·x, (2.1)
where l is some unspeciﬁed Lorentz index structure. Up to some normalization (hence the
∼ in the above equation), the right hand side is determined purely by properties of|pσ⟩
– 6 –
under Poincaré transformations. In turn, this dictates the ﬁeld equation(s) obeyed byΦl(x).
There are many—in fact, inﬁnite—diﬀerent types of interpolating ﬁelds; equivalently, there
is an entire set of distinct wavefunctionsUσ
l (p) consistent with locality. To capture the
most general set of local interactions, we must take all distinct interpolating ﬁelds.
The diﬀerent types of interpolating ﬁelds are not mysterious. There is some basic ﬁeld
φl whichhasaminimumnumberofLorentzindicestospecifythespincomponent σ. Beyond
this, the only available object on the RHS of (2.1) is the momentumpµ, corresponding to
derivatives acting onφl. Importantly, these derivatives can only be added in a manner
consistent with the ﬁeld equations obeyed byφl(x). It is worth elaborating on this point.
From
⟨0|φl(x)|pσ⟩∼ uσ
l (p)e−ip·x, (2.2)
and assumingφl(x) is linear in the creation operatora†
p,σ, the ﬁeld equations can be de-
termined via consistency with|pσ⟩→ U(Λ,a )|pσ⟩ with U(Λ,a ) a Poincaré transforma-
tion [49]. Speciﬁcally, every ﬁeld obeys a Klein-Gordon equation due to the on-shell con-
dition p2 =m2; ﬁelds with spin will have a transverse conditionpµuσ
µ... = 0; and spinning,
massless ﬁelds have further constraints in the form of Bianchi identities. Taken together,
they are relativistic wave equations [50]. Because|pσ⟩ is an asymptotic particle state,
these look like free-ﬁeld equations of motion but involve the physical massm. They are
structurally equivalent to the linearized equation of motion obtained from the ﬁeld theory
Lagrangian.3
We deﬁne thesingle particle module Rφl to be the set of all distinct interpolating
ﬁelds for|pσ⟩, i.e. Rφl consists ofφl(x) together with an inﬁnite tower of derivatives on
top ofφl modulo EOM. Equivalently,Rφl can be represented by the set of wavefunctions
{Uσ
l (p)}. The correspondence between these two representations—interpolating ﬁeldsΦl(x)
versus wavefunctionsUσ
l (p)—is eq. (2.1), which is simply the starting point for the familiar
correspondence between operators and Feynman rules. In practice, it can be thought of as
simplya Fouriertransform, althoughthis slightlyobscuresthe Hilbert space state|pσ⟩from
which these objects arise. This dual momentum space picture will prove useful, especially
in giving a concrete algorithm to obtainK. For now, however, we stick to the position space
picture in terms of interpolating ﬁelds.
To clear up the abstraction, let’s look at a speciﬁc example. Consider some scalar
particle state,σ = 0. The possible interpolating ﬁelds are
⟨0|φ|p⟩∼ e−ip·x
⟨0|∂µφ|p⟩∼ pµe−ip·x
⟨0|∂{µ1∂µ2}φ|p⟩∼ p{µ1pµ2}e−ip·x
...
, (2.3)
where{···} denotes the symmetric, traceless component—the trace is removed because of
3Recall that it is the linearized EOM which determines the propagator and is used in LSZ reduction.
– 7 –
the on-shell conditionp2 =m2. The single particle module is
Rφ =


φ
∂µφ
∂{µ1∂µ2}φ
...


. (2.4)
For future reference, we note thatRφ coincides with the conformal representation of a free
scalar ﬁeld.
As a second example, consider a massless spin-one particle. The basic interpolating
ﬁeld isFµν(x) =−Fνµ(x) giving the wavefunctionuσ
µν(p) = pµϵσ
ν(p)−pνϵσ
µ(p) with ϵσ
µ(p)
the polarization vector. By on-shell p2 = 0, transversalitypµϵσ
µ(p) = 0 , and (obviously)
p[µpν] = 0, allowed wavefunctions take the formp{µ1
...p µnp[µ}ϵσ
ν]. Correspondingly, the
ﬁeld equations are∂µFµν = ϵµ1...µd∂µ1Fµ2µ3 = ∂2Fµν = 0, leading to the single particle
module
RF =


Fµν
∂{µ1Fµ}ν
∂{µ1∂µ2Fµ}ν
...


. (2.5)
In four dimensions,RF coincides with the conformal representation for a free vector. Out-
side of four dimensionsRF is not a unitary conformal representation (one indication of this
is that the coupling constant in the Maxwell action,
∫
ddx 1
4g2F 2, is dimensionless only in
d = 4).
Let us brieﬂy pause to emphasize a well known point concerning removing the EOM
redundancy. In the full ﬂedged ﬁeld theory—which requires additional structure such as a
Lagrangian and a renormalization prescription—operators proportional to the EOM gener-
ically appear in the Lagrangian as one ﬂows between various energy scales. Such operators
can always be removed by a ﬁeld redeﬁnition. (Here we emphasize that the valid oper-
ation in a Lagrangian is performing a ﬁeld redeﬁnition, not plugging in the EOM.4 This
is well known and has been explicitly emphasized in the literature,e.g. [51].) The ability
to perform ﬁeld redeﬁnitions is formally justiﬁed by the LSZ reduction procedure [35–37];
it tells us that in computing theS-matrix elements, the only thing that matters is that
an interpolating ﬁeld give the proper wavefunction (⟨0|φl(x)|pσ⟩) for creating the single
particle state. This clearly allows for redeﬁnitions of an interpolating ﬁeld.
4A generic EFT Lagrangian is a truncated expansionL =L(0) +L(1) +··· +L(n) withL(0) the leading
order term,L(k) suppressed by 1
Λk, and terms suppressed by more than 1
Λn dropped. An order k > 0
redundant operator 1
ΛkOδL(0)
δφ ⊂L (k) (proportional to theleading order EOM) can be eliminated in favor
of higher order terms through the ﬁeld redeﬁnitionφ→φ− 1
ΛkO, which changes the Lagrangian by
∆L =
(δL(0)
δφ + δL(1)
δφ +···
)(
− 1
ΛkO
)
+ 1
2
δ2L
δφ2
(
− 1
ΛkO
)2
+ 1
6
δ3L
δφ3
(
− 1
ΛkO
)3
+···
The very ﬁrst term cancels the redundant operator, while all the other terms give its higher order com-
pensation. This is clearly diﬀerent from plugging in the full EOM, which amounts to keeping only the ﬁrst
variation terms in the∆L above. However, in the special case ofn =k = 1, the two are equivalent.
– 8 –
