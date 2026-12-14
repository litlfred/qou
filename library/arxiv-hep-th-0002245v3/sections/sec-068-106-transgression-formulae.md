---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-068-106-transgression-formulae
section_title: "Transgression formulae"
section_number: 10.6
pages: 88-91
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
To deriveH(s|d, B) from corollary 10.5, we need to construct the lifts of the el ements
M of the previous basis. The most expedient way to achieve this task is to use the
celebrated “transgression formula” (also called Russian f ormula) [192, 193, 234]
(s +d)qr(C +A,F ) = Tr
(
F m(r))
=fr(F ), (10.21)
where C =C ITI , A =AITI, F =F ITI, and
qr(C +A,F ) = m(r)
∫ 1
0
dt Tr
(
(C +A)
[
tF +e(t2 −t)(C +A)2] m(r)−1)
. (10.22)
Heret is just an integration variable and should not be confused wi th the spacetime
coordinate x0. A derivation of Eqs. (10.21) and (10.22) is given at the end o f this
subsection. qr(C +A,F ) is nothing but the Chern-Simons polynomial qr(A,F ) with
C +A substituting for A. It fulﬁlls dqr(A,F ) = fr(F ), as can be seen from (10.21)
in ghost number 0.
The usefulness of (10.21) for the determination of H(s|d, B) rests on the fact that
it relates θr(C) and fr(F ) via a set of equations obtained by decomposing (10.21)
into parts with deﬁnite form-degrees,
d[θr]2m(r)−1 =fr(F ),
s[θr]p +d[θr]p−1 = 0 for 0 <p< 2m(r),
s[θr]0 = 0 (10.23)
where [θr]p is the p-form contained in qr(C +A,F ),
qr(C +A,F ) =
2m(r)−1∑
p=0
[θr]p . (10.24)
The 0-form contained in qr(C +A,F ) is nothing but θr(C),
[θr]0 = m(r) Tr(C 2m(r)−1)em(r)−1
∫ 1
0
dt (t2 −t)m(r)−1
= ( −e)m(r)−1 m(r)!(m(r) − 1)!
(2m(r) − 1)! Tr(C 2m(r)−1) = θr(C). (10.25)
Note that fr(F ) and some of the [ θr]p vanish in suﬃciently low spacetime dimension
(when n< 2m(r)) but that qr(C +A,F ) never vanishes completely since it contains
θr(C). The same formulae hold in the universal algebra A, but there, of course, none
of the fr vanishes.
Consider now the polynomials Mr1...rK |s1...sN (q(C +A,F ),f (F )) arising from the
Mr1...rK |s1...sN (θ,f ) in Eq. (10.16) by substituting the qr(C +A,F ) and fr(F ) for the
corresponding θr and fr. Analogously to (10.24), these polynomials decompose into
pieces of various form-degrees,
Mr1...rK |s1...sN (q(C +A,F ),f (F )) = ∑ ¯p
p=s[Mr1...rK |s1...sN ]p ,
s = Σ K
i=12m(si), ¯p =s + Σ K
i=1(2m(ri) − 1) (10.26)
where some or all [Mr1...rK |s1...sN ]p may vanish in suﬃciently low spacetime dimension.
Due to (10.25), one has
[Mr1...rK |s1...sN ]s =Mr1...rK |s1...sN (θ(C),f (F )). (10.27)
The polynomials (10.26) give rise to transgression equatio ns that generalize Eqs.
(10.23). These equations are obtained by evaluating ( s + d)Mr1...rK |s1...sN (q(C +
A,F ),f (F )): one gets a sum of terms in which one of the qr(C +A,F ) in M is
replaced by the corresponding fr(F ) as a consequence of (10.21) (note that one has
(s +d)fr(F ) = (s +d)2qr(C +A,F ) = 0 due to ( s +d)2 = 0, i.e., ( s +d) acts non-
trivially only on the q’s contained in M). Hence, ( s +d)M is obtained by applying
the operation ∑
rfr∂/∂q r to M. This makes it easy to identify the part of lowest
form-degree contained in the resulting expression: it is Nr1...rK s1...sN (θ(C),f (F )) given
in Eq. (10.18) thanks to the ordering (10.15) of the Casimir l abels. One thus gets
generalized transgression equations
s[Mr1...rK |s1...sN ]s+2m(r1) +d[Mr1...rK |s1...sN ]s+2m(r1)−1 =Nr1...rK s1...sN (θ(C),f (F )),
s[Mr1...rK |s1...sN ]s+q +d[Mr1...rK |s1...sN ]s+q−1 = 0 for 0 <q < 2m(r1),
s[Mr1...rK |s1...sN ]s = 0. (10.28)
Note that (10.23) is just a special case of (10.28), arising f orMr1...rK |s1...sN (θ,f ) ≡θr.
Derivation of Eqs. (10.21) and (10.22). The derivation is performed in the free
diﬀerential algebra A.
As shown in subsection 10.3, the cohomology of dA is trivial in the algebra A
of polynomials in AI
A, (dA)I
A,C I
A, (dC)I
A. The contracting homotopy is explicitly
given by ρ = AI
A
∂
∂(dA)I
A
+C I
A
∂
∂(dC)I
A
. For a dA-cocycle f (AI
A, (dA)I
A,C I
A, (dC)I
A) with
f (0, 0, 0, 0) = 0, we get
f (AI
A, (dA)I
A,C I
A, (dC)I
A) = dA
∫ 1
0
dt
t [ρf ](tAI
A,t (dA)I
A,tC I
A,t (dC)I
A). (10.29)
We then consider the change of generators AI
A, (dA)I
A − →AI
A,F I
A in A (while
C I
A, (dC)I
A remain unchanged). The diﬀerential dA acts on AI
A and F I
A according to
dAAI
A = F I
A − 1
2ef J K
IAJ
AAK
A,
dAF I
A = −ef J K
IAJ
AF K
A. (10.30)
For a dA-cocycle f (AI
A,F I
A) with f (0, 0) = 0, the homotopy formula (10.29) gives
f (AI
A,F I
A) = dA
[
AL
A
∫ 1
0
dt [∂f (AI
A,F I
A)
∂F L
A
](tAI
A,tF I
A+ 1
2e (t2−t)fJ K
IAJ
AAK
A )
]
. (10.31)
This formula generalizes straightforwardly to an analogou s one for the diﬀerential
˜sA =sA +dA. (10.32)
Indeed, with ˜C I
A =C I
A +AI
A, one gets
˜sA ˜C I
A = 1
2ef J K
I ˜C K
A ˜C J
A +F I
A,
˜sAF I
A = −ef J K
I ˜C J
AF K
A. (10.33)
Comparing (10.30) and (10.33), we see that the diﬀerential a lgebras (dA, Λ( AI
A,F I
A))
and (˜sA, Λ( ˜C I
A,F I
A)) are isomorphic. It follows that
f ( ˜C I
A,F I
A) = ˜sA
[
˜C L
A
∫ 1
0
dt [∂f ( ˜C I
A,F I
A)
∂F L
A
](t ˜C I
A,tF I
A + 1
2e (t2 −t)fJ K
I ˜C J
A ˜C K
A )
]
, (10.34)
for an ˜sA-cocyclef ( ˜C I
A,F I
A) with f (0, 0) = 0. Taking f = TrF m(r)
A , this yields (10.21)
and (10.22) through the mappings (10.2).
