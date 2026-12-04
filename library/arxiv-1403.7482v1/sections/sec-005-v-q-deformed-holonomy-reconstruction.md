---
doc_id: arxiv-1403.7482v1
doc_title: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries"
section_id: sec-005-v-q-deformed-holonomy-reconstruction
section_title: "V q-Deformed holonomy reconstruction"
section_number: null
pages: 9-12
source_pdf: arxiv-1403.7482v1.pdf
source_sha256: 9eabd4bbf29b1dfa
toc_source: outline
doc_brief: "Deformed Spinor Networks for Loop Gravity: Towards Hyperbolic Twisted Geometries — 10 sections: Front matter; Introduction; I Standard spinor phase space and"
---
Now starting from 𝓁 and ˜𝓁, i.e the 3-vectors ⃗T and ⃗˜T , we would like to reconstruct the SU(2) holonomies u and ˜u.
However, as in the undeformed case, it is impossible to fully reconstruct the holonomy g from the two 3-vectors X
and ~X. Indeed, we have an undetermined phase, corresponding to a free rotation around the ⃗X axis. Nevertheless,
using the spinor variables freezes that extra phase and we can explicitly reconstruct the whole holonomy g from z
and ˜z as shown in section I. Similarly here, we will use the spinors t and ˜t, from which we have already shown how to
reconstruct the triangular matrices 𝓁 and ˜𝓁, and we will see below how to derive the SU(2) holonomies u, ˜u and thus
ultimately the SL(2, C) group element D.
More precisely, from the triangular matrices 𝓁 and ˜𝓁, one builds the following Hermitian matrices:
T =𝓁𝓁†, ˜T = ˜𝓁˜𝓁†, T op =𝓁†𝓁, ˜Top = ˜𝓁†˜𝓁,
whose projection on the Pauli matrices deﬁne the 3-vectors ⃗T and ⃗˜T , that live on the two ends of one edge. The fact
that 𝓁 and ˜𝓁 both come from the same SL(2 , C) group element D decomposed following the left and right Iwasawa
decomposition asD =𝓁u = ˜u−1˜𝓁−1 withu, ˜u∈ SU(2) implies that those 3-vectors are related by the SU(2) holonomies
(obtained from the expression of DD† and D†D ):
⏐⏐⏐⏐⏐
T = ˜u−1 ˜Top−1˜u
⃗T =− ˜u⊿ ⃗˜Top ,
⏐⏐⏐⏐⏐
u−1Topu = ˜T−1
u⊿ ⃗Top =−⃗˜T
. (64)
FIG. 3: The diﬀerent realizations of the left SU(2) rotations in terms of ribbons.
We now consider both left and right SU(2) transformations:
D−→vDw−1 =v𝓁uw−1 =v˜u−1˜𝓁−1w−1.
The left transformations read:
D−→vD =
{
=v𝓁u = (v𝓁v′−1)(v′u)
=v˜u−1˜𝓁−1 =
(
˜uv−1)−1 ˜𝓁−1
They aﬀect 𝓁 but not ˜𝓁. On the other hand, right transformations read:
D−→Dw−1 =



=𝓁(uw−1)
= ˜u−1˜𝓁−1w−1 = (w′˜u)−1
(
w˜𝓁w′−1
)−1
and likewise aﬀect only ˜𝓁 while leaving 𝓁 unchanged. The SU(2) holonomies have slightly skewed transformations
since they are covariant on one side and braided-covariant on the other:
⏐⏐⏐⏐⏐
u−→v′uw−1
˜u−→w′˜uv−1 (65)
We are now ready to describe how to deﬁne the SU(2) holonomies u and ˜u from the spinor variables, using their
transformation properties under the SU(2) action as guide. First, one must impose a norm-matching condition,
N = ˜N, or equivalently T0 = ˜T0 or in terms of spinors ⟨t|t⟩ =⟨˜t|˜t⟩. Starting with u, its natural deﬁnition is mapping
the spinors|˜t⟩,|˜t] to|τ],−|τ⟩:
u =|τ]⟨˜t|−| τ⟩[˜t|√
⟨τ|τ⟩⟨˜t|˜t⟩
. (66)
We ﬁrst check that this ensures the correct parallel transport:
u|˜t⟩⟨˜t|u−1
⟨˜t|˜t⟩ = |τ][τ|
⟨τ|τ⟩ =⇒ u ˜T−1u−1 =Top.
Similarly, we deﬁne the SU(2) holonomy ˜u for the tilded sector as the unitary group element mapping the basis |t⟩,|t]
to−|˜τ],|˜τ⟩:
˜u =|˜τ⟩[t|−| ˜τ]⟨t|√
⟨˜τ|˜τ⟩⟨t|t⟩
. (67)
Once again, this ensures the expected parallel transport:
˜u|t⟩⟨t| ˜u−1
⟨t|t⟩ = |˜τ][˜τ|
⟨˜τ|˜τ⟩ =⇒ ˜uT ˜u−1 = ˜Top−1.
We can further check that 𝓁−1˜u−1˜𝓁−1u−1 = I, by using the maps between the covariant spinors and dual and their
braided-covariant counterparts, and that the straight and tilded sectors indeed deﬁne the same SL(2, C) group element
D =𝓁u = (˜𝓁˜u)−1
Finally, one can compute the Poisson brackets of the components of u and ˜u, and check that it provides the correct
phase space structure. Let us consider the u holonomy:
u =
(
α − ¯β
β ¯α
)
= 1√
⟨τ|τ⟩⟨˜t|˜t⟩
(
−¯τ1
¯˜t0 +τ0˜t1 −¯τ1
¯˜t1−τ0˜t0
¯τ0
¯˜t0 +τ1˜t1 ¯τ0
¯˜t1−τ1˜t0
)
.
In order to compute the Poisson brackets of the components of u, we need the Poisson algebra 2 of the spinor compo-
nents given earlier in (42), (56) and (63). Being careful to the norm factors, which are actually rather important and
not to be neglected, we compute the Poisson brackets of u with itself and ﬁnd:
{α,β}≃− iκ
2 αβ, {α, ¯β}≃− iκ
2 α ¯β, {α, ¯α}≃ iκ|β|2, {β, ¯β}≃ 0, (68)
which are weak equalities up to assuming the norm-matching constraint N− ˜N = 0. This is valid since all these
variables𝓁, ˜𝓁,u, ˜u have a vanishing Poisson bracket with that constraint. These are the expected Poisson brackets for
the SU(2) holonomy u from the SL(2, C) phase space formulas. Proceeding similarly, it is straightforward to check
that we recover the whole phase space with the correct brackets between the left decomposition variables, between
the right decomposition variables (i.e. the tilded variables) as well between these two sets of variables (63).
We have therefore the following theorem.
Theorem V.1. ConsiderSκ∼ C2 the phase space given in terms of the following (non-canonical) Poisson brackets
(tA∈ C2)
{¯t0,t 0} = iκ
2 (−|t0|2 + 2e
κ
2N), {¯t1,t 1} = iκ
2 (|t1|2 + 2e−κ
2N),
{t0,t 1} = iκ
2 t0t1, {¯t0, ¯t1} =−iκ
2
¯t0¯t1, {t0, ¯t1} ={¯t0,t 1} = 0,
and its subspace Sκ∗≡ C2/{ta∈ C2,⟨t|t⟩ = 0}.
The symplectic reduction Pκ = (Sκ∗×S κ∗)//M of the phase space Sκ∗×S κ∗ (parametrized by (tA, ˜tA)) by the
matching norm condition M =⟨t|t⟩−⟨ ˜t|˜t⟩ = 0 is isomorphic to the phase space SL(2, C) which Poisson structure is
{D1,D 2} =−rD1D2−D1D2r†, D ∈ SL(2, C), r = κ
4
∑
i
τi⊗σi, τ i =i(σi− 1
2[σ3,σi]).
2 We summarize there all the required Poisson brackets. First, the straight spinors Poisson-commute with the tilded spinors by deﬁnition.
Then, we recall the brackets for the spinors t,τ and their complex conjugates:
{t0,t 1} = iκ
2 t0t1, {¯t0, ¯t1} =−iκ
2
¯t0¯t1, {t0, ¯t1} ={¯t0,t 1} = 0,
{¯t0,t 0} =−iκ
2|t0|2 +iκe
κ
2N, {¯t1,t 1} = iκ
2|t1|2 +iκe−κ
2N,
{τ0,τ 1} =−iκ
2 τ0τ1, {¯τ0, ¯τ1} = iκ
2 ¯τ0¯τ1, {τ0, ¯τ1} =−iκ
2 τ0¯τ1, {¯τ0,τ 1} = iκ
2 ¯τ0τ1,
{¯τ0,τ 0} = +iκeκN0, {¯τ1,τ 1} = +iκeκN.
Finally, the contribution of the norm-factors is computed using the explicit expression of the norms ⟨t|t⟩ = (e
κN
2 − e
−κN
2 ) and
⟨τ|τ⟩ = (eκN− 1):
{⟨t|t⟩− 1
2,tA} =−iκ
4⟨t|t⟩− 3
2 (e
κ
2N +e−κ
2N)tA, {⟨t|t⟩− 1
2, ¯tA} = iκ
4⟨t|t⟩− 3
2 (e
κ
2N +e−κ
2N) ¯tA,
{⟨τ|τ⟩− 1
2,τA} =−iκ
2⟨τ|τ⟩− 3
2 eκNτA, {⟨τ|τ⟩− 1
2, ¯τA} = iκ
2⟨τ|τ⟩− 3
2 eκN ¯τA.
This theorem is the classical analogue of the Schwinger-Jordan representation of Uq(su(2)) in terms of harmonic
oscillators [31, 32]. Note furthermore that we can relate Sκ to the undeformed phase space C2, as we have recalled in
(29). Hence there is a symplectomorphism between the undeformed phase space C2 andSκ. This symplectomorphism
can then be naturally extended between the spaces P = (C2
∗× C2
∗)//M andPκ = (Sκ∗×Sκ∗)//M. We recall that
P is the phase space behind the (ﬂat) twisted geometries construction and is such that P∼ T∗SU(2) [18, 20]. Hence
we have recovered in a new manner the well-known fact that T∗SU(2) and SL(2, C) are symplectomorphic as phase
spaces (while still obviously diﬀerent as groups).
