---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-014-44-relation-between-local-functionals-and-local
section_title: "Relation between local functionals and local functions"
section_number: 4.4
pages: 25-26
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
A familiar property of total derivatives ∂µjµ is that they have vanishing Euler-
Lagrange derivatives. The converse is also true. In fact, on e has
Theorem 4.1 (i) A local function is a total derivative iﬀ it has vanishing Euler-
Lagrange derivatives with respect to all ﬁelds,
f =∂µjµ ⇔ δf
δφi = 0 ∀φi . (4.5)
(ii) Two local functionals F, G agree for all sections s, F (f,s ) = G(g,s ) iﬀ their
integrands diﬀer by a total derivative, f = g +∂µjµ, for some local functions jµ,
whose boundary integral vanishes,
∮
∂M j = 0.
Proof: (i) Let
N =
∑
k≥0
φi
(µ1...µk)
∂
∂φi
(µ1...µk)
.
We start from the identity
f (x, [φ]) −f (x, 0) =
∫ 1
0
dλ d
dλf (x, [λφ]) =
∫ 1
0
dλ
λ [Nf ](x, [λφ]). (4.6)
Using integrations by parts and f (x, 0) = ∂µkµ(x) (which holds as a consequence of
the standard Poincar´ e lemma for Rn), one gets
f (x, [φ]) = ∂µjµ +
∫ 1
0
dλ
λ [φiδf
δφi ](x, [λφ]). (4.7)
for some local functions jµ. Thus, δf/δφ i = 0 ∀i implies f = ∂µjµ. Evidently, jµ is
polynomial whenever f is.
Conversely, we have
[ ∂
∂φi
(µ1...µk)
,∂ ν] = δµ1
(ν · · ·δµk
λk−1)
∂
∂φi
(λ1...λk−1)
. (4.8)
[Fork = 0: [∂/∂φ i,∂ ν] = 0.] This gives
∑
k≥0
(−)k∂(µ1...µk)
∂(∂νjν)
∂φi
(µ1...µk)
=
∑
k≥0
(−)k∂(µ1...µkν)
∂j ν
∂φi
(µ1...µk)
+
∑
k≥1
(−)k∂(νλ1...λk−1)
∂j ν
∂φi
(λ1...λk−1)
= 0. (4.9)
(ii) That two local functionals whose integrands diﬀer by a t otal derivative with
vanishing boundary integral agree for all sections s follows from (4.3) and Stokes theo-
rem. Conversely, F (f,s ) = G(g,s ) for all s, implies I =
∫
Mdnx (f −g)|φi(x)+εηi(x) = 0
for all ε. Thus, for sections ηi(x) which vanish with a suﬃcient number of their
derivatives at ∂M , using integrations by parts and (4.3), one gets 0 = d
dε |ǫ=0I =∫
Mdnx ηi(x) δ(f −g)
δφi |φi(x), which implies δ(f −g)
δφi = 0 for all φi and concludes the proof
by using (i).
Remarks:
(i) The ﬁrst part of this theorem can be reformulated as the st atement that “terms
in a classical Lagrangian give no contributions to the class ical equations of motion
iﬀ they are total derivatives”. It is crucial to work in jet sp ace for this statement
to be true since the Poincar´ e lemma for the standard De Rham c ohomology in Rn
implies that any function of x can be written as a total derivative. Thus, if we
were to consider na ¨ ıvely the LagrangianL as a function of the spacetime coordinates
(L = L(x)), we would get an apparent contradiction, since on the one h and the
Euler-Lagrange equations are in general not empty while on t he other hand L can be
written as a total derivative in x-space. The point is of course that L would not be
given in general by the total derivative of a local vector density.
(ii) The theorem leads to the following view on local functio nals, put forward in
explicit terms in [114]: local functionals can be identiﬁed with equivalence classes
of local functions modulo total derivatives. This is legiti mate whenever the surface
terms can be neglected or are not under focus. This is the case in the physical
situations described in the introduction (e.g. in renormal ization theory, the classical
ﬁelds in the eﬀective action Γ are in fact sources yielding 1- particle irreducible Green
functions. They can be assumed to be of compact support in tha t context). In the
remainder of the report, we always use this identiﬁcation.
