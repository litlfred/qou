---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-042-72-decomposition-of-brst-cohomology
section_title: "Decomposition of BRST cohomology"
section_number: 7.2
pages: 58-60
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
The BRST cohomology groups are entirely determined by cohom ology groups involv-
ing the ﬁrst two terms δ andγ in the decomposition s =δ +γ +s1 +... This result is
quite general, so we shall state and demonstrate it without s ticking to theories of the
Yang-Mills type. In fact, it is based solely on the acyclicit y of δ in positive antiﬁeld
number which is crucial for the whole BRST construction,
Hk(δ) = 0 for k >0. (7.4)
Theorem 7.1 In the space of local forms, one has the following isomorphis ms:
H g(s) ≃ H g
0 (γ,H (δ)), (7.5)
H g,p(s|d) ≃
{
H g,p
0 (γ,H (δ|d)) if g ≥ 0,
H p
−g(δ|d) if g <0, (7.6)
where the superscripts g and p indicate the (total) ghost number and the form-degree
respectively and the subscript indicates the antiﬁeld numb er.
Explanation and proof. Both isomorphisms are based upon the expansion in
the antiﬁeld number and state that solutions a to sa = 0 or sa +dm = 0 can be
fully characterized in the cohomological sense (i.e., up to respective trivial solutions)
through properties of the lowest term in their expansion. Le t g denote the ghost
number of a. When g is nonnegative, a may contain a piece that does not involve
7In fact, the explicit decomposition s = δ + γ appeared in print relatively recently, even though
it is of course rather direct.
an antiﬁeld at all; in contrast, when g is negative, the lowest possible term in the
expansion of a has antiﬁeld number −g,
a =ak +ak+1 +ak+2 +... , antifd (ak) = k, k ≥
{
0 if g ≥ 0,
−g if g <0, (7.7)
because there are no ﬁelds of negative ghost number.
Now, (7.5) expresses on the one hand that every nontrivial so lution a to sa = 0
has an antiﬁeld independent piece a0 which fulﬁlls
γa0 +δa1 = 0, a 0 ⁄=γb0 +δb1 (7.8)
and is thus a nontrivial element of H g
0 (γ,H (δ)) since γa0 +δa1 = 0 and a0 =γb0 +δb1
are the cocycle and coboundary condition in that cohomology respectively (a cocycle
of H g
0 (γ,H (δ)) is γ-closed up to a δ-exact form since δ-exact forms vanish in H(δ)).
Note that (7.8) means γa0 ≈ 0 and a0 ⁄≈γb0. In particular, H(s) thus vanishes
at all negative ghost numbers because then a has no antiﬁeld independent piece a0.
Furthermore (7.5) expresses that each solution a0 to (7.8) can be completed to a
nontrivials-cocycle a =a0 +a1 +... and that this correspondence between a anda0
is unique up to terms which are trivial in H g(s) and H g
0 (γ,H (δ)) respectively.
To prove these statements, we show ﬁrst that sa = 0 implies a = sb whenever
k> 0, for some b whose expansion starts at antiﬁeld number k + 1,
sa = 0, k > 0 ⇒ a =s(bk+1 +... ). (7.9)
This is seen as follows. sa = 0 contains the equation δak = 0 which implies ak =δbk+1
when k > 0, thanks to (7.4). Consider now a′ := a −sbk+1. If a′ vanishes we get
a =sbk+1 and thus that a is trivial. If a′ does not vanish, its expansion in the antiﬁeld
number readsa′ =a′
k′ +... wherek′ >k because of a′
k =ak −δbk+1 = 0. Furthermore
we have sa′ = sa −s2bk+1 = 0. Applying the same arguments to a′ as before to
a, we conclude a′
k′ = δb′
k′+1 for some b′
k′+1. We now consider a′′ = a′ −sb′
k′+1 =
a −s(bk+1 +b′
k′+1). If a′′ vanishes we get a =s(bk+1 +b′
k′+1) and stop. If a′′ does not
vanish we continue until we ﬁnally get a =sb for some b =bk+1 +b′
k′+1 +b′′
k′′+1 +...
(possibly after inﬁnitely many steps).
(7.9) shows that every s-cocycle with k > 0 is trivial. When k = 0, a0 satisﬁes
automatically δa0 = 0 since it contains no antiﬁeld. The ﬁrst nontrivial equati on in
the expansion of sa = 0 is then γa0 +δa1 = 0, while a =sb containsa0 =γb0 +δb1.
Hence, every nontrivial s-cocycle contains indeed a solution to (7.8).
To show that every solution to (7.8) can be completed to a nont rivial s-cocycle,
we consider the cocycle condition in H g
0 (γ,H (δ)), γa0 +δa1 = 0, and deﬁne X :=
s(a0 +a1). When X vanishes we have sa = 0 with a =a0 +a1 and thus that a is an
s-cocycle. When X does not vanish, its expansion starts at some antiﬁeld numbe r
≥ 1 due to X0 =γa0 +δa1 = 0. Furthermore we have sX =s2(a0 +a1) = 0. Applying
(7.9) to X yields thus X = −sY for some Y = ak +... where k ≥ 2. Hence we get
X = s(a0 +a1) = −s(ak +... ) and thus sa = 0 where a = a0 +a1 +ak +... with
k ≥ 2. So, each solution of γa0 +δa1 = 0 can indeed be completed to an s-cocycle
a. Furthermore a is trivial if a0 = γb0 +δb1 and nontrivial otherwise. Indeed, a0 =
γb0 +δb1 implies that Z :=a −s(b0 +b1) fulﬁlls sZ = 0 and Z0 =a0 − (γb0 +δb1) = 0,
and thus, by arguments used before, either Z = 0 or Z = −s(bk +... ), k ≥ 2 which
both give a = sb. a0 ⁄= γb0 +δb1 guarantees a ⁄= sb because a = sb would imply
a0 =γb0 +δb1. We have thus seen that (non)trivial elements of H(s) correspond to
(non)trivial elements of H g
0 (γ,H (δ)) and vice versa which establishes (7.5).
(7.6) expresses that every nontrivial solution a to sa +dm = 0 has a piece a0 if
g ≥ 0, or a−g if g <0, fulﬁlling
g ≥ 0 : γa0 +δa1 +dm0 = 0, a 0 ⁄=γb0 +δb1 +dn0, (7.10)
g <0 : δa−g +dm−g−1 = 0, a −g ⁄=δb−g+1 +dn−g . (7.11)
(7.10) states that a0 is a nontrivial cocycle of H g,∗
0 (γ,H (δ|d)) because γa0 +δa1 +
dm0 = 0 and a0 =γb0 +δb1 +dn0 are the cocycle and coboundary condition in that
cohomology respectively. (7.11) states that a−g is a nontrivial cocycle of H p
−g(δ|d).
Furthermore (7.6) expresses that every solution to (7.10) o r (7.11) can be completed
to a nontrivial solution a = a0 +a1 +... or a = a−g +a−g+1 +... of sa +db = 0.
Note that a0 contains no antiﬁeld, while a−g contains no ghost due to gh(a) = g.
Hence, (7.10) means γa0 +dm0 ≈ 0 and a0 ⁄≈γb0 +dn0, while (7.11) means that
a−g is related to a nontrivial element of the characteristic coh omology as explained
in detail in Section 6.
These statements can be proved along lines whose logic is ver y similar to the
derivation of (7.5) given above. Therefore we shall only ske tch the proof, leaving the
details to the reader. The derivation is based on corollary 6 .1 which itself is a direct
consequence of (7.4) as the proof of that theorem shows. The r ˆ ole of Eq. (7.9) is now
taken by the following result:
sa +dm = 0, k>
{
0 if g ≥ 0
−g if g <0 ⇒ a =s(bk+1 +... ) +d(nk +... ). (7.12)
This is proved as follows. sa +dm = 0 contains the equation δak +dmk−1 = 0.
When k > 0 and g ≥ 0, or when k > −g and g < 0, ak has both positive antiﬁeld
number and positive pureghost number (due to gh = antifd +puregh). Using theorem
6.3, we then conclude ak = δbk+1 +dnk for some bk+1 and nk. One now considers
a′ :=a −sbk+1 −dnk which fulﬁlls sa′ +dm′ = 0 (m′ =m −snk) and derives (7.12)
using recursive arguments analogous to those in the derivat ion of (7.9). The only
values of k which are not covered in (7.12) are k = 0 if g ≥ 0, and k = −g if g <0.
In these cases, sa +dm = 0 contains the equation γa0 +δa1 +dm0 = 0 if g ≥ 0, or
δa−g +dm−g−1 = 0 if g <0. These are just the ﬁrst equations in (7.10) and (7.11)
respectively. To ﬁnish the proof one ﬁnally shows that a is trivial (a =sb +dn) if and
only if a0 =γb0 +δb1 +dn0 forg ≥ 0, or a−g =δb−g+1 +dn−g forg <0 by arguments
which are again analogous to those used in the derivation of ( 7.5).
