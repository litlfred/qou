---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-025
section_title: "Page 25"
section_number: null
pages: 25-25
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
G-BUNDLES, ISOMONODROMY AND QUANTUM WEYL GROUPS
25
Theorem 6. Let S be an open sector in the complex z plane with vertex 0 and opening
not exceeding
π
k−1. Let f(z, L, x) : ∆× CN × U →CN be a holomorphic map such that
(i) The Jacobian matrix

∂fi
∂(L)j
 
L=0,z=0 is invertible for all x ∈U, and
(ii) The diﬀerential equation
dL
dz = f(z, L, x)
zk
(22)
admits a formal power series solution bL = P∞
1 Lr(x)zr ∈CN[[z]] ⊗O(U).
Then there exists, for suﬃciently small z ∈S, a holomorphic solution L(z, x) of (22)
having asymptotic expansion bL in S uniformly in some neighbourhood of x0 ∈U.
Proof.
Without parameters this is Theorem 14.1 of [37].
The method of successive
approximations used there extends immediately to the case with parameters since the
uniform convergence of successive approximations does not destroy holomorphicity with
respect to parameters (cf. [32] Remark 2 p.161). Alternatively Sibuya proves a very sim-
ilar result ([31] Lemma 2) for the case where the parameters become singular on a sector.
As remarked in [21] p.100 the case when the parameters are nonsingular and on a disc
(as required here) is proved in exactly the same manner.
□
The trick to convert (21) into the form (22) is as follows. (We will have CN = u−.)
Since U−is unipotent the exponential map exp : u−→U−is an algebraic isomorphism,
and its derivative gives an isomorphism exp∗: Tu−→TU−of the tangent bundles. If we
identify Tu−∼= u−× u−using the vector space structure of u−and TU−∼= U−× u−using
left multiplication in U−then we deduce:
Lemma 26. There is an algebraic isomorphism
ψ : u−× u−
∼
=
−→U−× u−
which is linear in the second component and such that if L(z) : ∆→u−is any holomorphic
map then
ψ

L, dL
dz

=

eL, e−L d
dz(eL)

.
Thus, setting u−= eL, equation (21) is equivalent to (22) with the map f deﬁned by
(L, f(z, L, x)) = ψ−1(u−, h(z, u−, x)) ∈u−× u−
for any z ∈∆, L ∈u−, x ∈U, where u−= eL and h(z, u−, x) := ⟨zkπ−(u−1
−A(z, x)u−), ∂
∂z⟩
is from (21).
Clearly the formal solution bu−of (21) induces a formal solution of (22) of the desired
form and so all that remains to solve (22) is to check the Jacobian condition in Theorem
6. Geometrically this condition says precisely that the graph Γ(f) ⊂uh
−× uv
−of the map
f(0, ·, x) : uh
−→uv
−is transverse to the horizontal subspace uh
−at L = 0. (Here uh
−, uv
−are
just copies of u−labeled ‘horizontal’ and ‘vertical’; f is viewed as a section of the tangent
bundle to uh
−.) Since ψ is a diﬀeomorphism it is suﬃcient to check this transversality
condition on U−× u−. By deﬁnition the graph of f corresponds to the graph of h under
