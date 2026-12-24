---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-061-98-appendix-9b-proof-of-theorem-92
section_title: "Appendix 9.B: Proof of theorem 9.2"
section_number: 9.8
pages: 80-82
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We verify here that if a basis (9.9) with properties (9.10) an d (9.11) exists, then a
basis of H(s|d) is given by (9.12).
The set (9.12) is complete. Suppose that sωl +dωl−1 = 0,sω l−1 +dωl−2 = 0,...,
sω0 = 0 where the superscript indicates the length of the descent (number of lifts)
rather than the form-degree. We shall prove that then
ωl =C +
∑
0≤q≤l
∑
r≥l−q
λir
qhl−q
ir +
∑
0≤p≤l
∑
s≥l−p
µαs
p el−p
αs +sηl +d[ηl−1 +
∑
r≥0
ν(l)irhr
ir ], (9.20)
with C a constant and η−1 = 0.
To prove this, we proceed recursively in the length l of the descent. For l = 0, we
havesω0 = 0. Using the assumption that the h0’s, ˆh’s,e0’s and the number 1 provide
a basis of H(s), this gives ω0 =C +∑
r≥0λir
0h0
ir +∑
s≥0µαs
0 e0
αs +∑
r≥0ν(0)ir ˆhir +s˜η0 =∑
r≥0λir
0h0
ir + ∑
s≥0µαs
0 e0
αs +sη0 +d(∑
r≥0ν(0)irhr
ir ), where η0 = ˜η0 + ∑
r≥0ν(0)irhr+1
ir .
This is (9.20) for l = 0.
We assume now that (9.20) holds for l = L. Then we have for l =
L + 1, that in sωL+1 + dωL = 0, ωL is given by (9.20) with l replaced by
L. Using (9.10) and (9.11), one gets dωL = s[− ∑
0≤q≤L
∑
r≥L−q+1λir
qhL−q+1
ir −∑
0≤p≤l
∑
s≥L−p+1µαs
p eL−p+1
αs −dηL − ∑
0≤q≤Lλ
iL−q
q hL−q+1
iL−q ] + ∑
0≤q≤Lλ
iL−q
q ˆhiL−q . In-
jecting this into sωL+1 +dωL = 0, we ﬁnd, using the properties of the basis and
the ﬁrst relation of (9.10), on the one hand that λ
iL−q
q = 0, and on the other
hand that ωL+1 =C + ∑
0≤q≤L
∑
r≥L−q+1λir
qhL−q+1
ir + ∑
0≤p≤l
∑
s≥L−p+1µαs
p eL−p+1
αs +∑
r≥0λir
L+1h0
ir + ∑
s≥0µαs
L+1e0
αs +sηL+1 +d[ηL + ∑
r≥0ν(L+1)irhr
ir ], which is precisely
(9.20) for l =L + 1.
The elements of (9.12) are cohomologically independent. Suppose now that
C +
∑
0≤q≤l
∑
r≥l−q
λir
qhl−q
ir +
∑
0≤p≤l
∑
s≥l−p
µαs
p el−p
αs =s˜η(l) +dη(l). (9.21)
We have to show that this implies that λir
q = 0, µαs
p = 0 and C = 0.
Again, we proceed recursively on the length of the descent. F or l = 0, we have
C + ∑
r≥0λir
0h0
ir + ∑
s≥0µαs
0 e0
αs = s˜η(0) +dη(0). Applying s and using the triviality
of the cohomology of d, we get that η(0) is an s modulo d cocycle, sη(0) +d(·) =
0 (without constant since the equations of motion are consis tent). Suppose that
the descent of η(0) stops after l′ steps with 0 ≤ l′ ≤ n − 1, i.e., η(0) ≡ η(0)l′
with
sη(0)l′
+dη(0)l′−1 = 0,..., sη (0)0 = 0 (again no constant here). It follows that η(0)l′
is
given by (9.20) with l replaced by l′. Evaluating then dη(0)l′
in the equation for l = 0
and using the properties of the basis implies that λir
0 =µαs
0 =C = 0.
Suppose now that the result holds for l =L. If we apply s to (9.21) at l =L + 1
and use the triviality of the cohomology of d we get ∑
0≤q≤L
∑
r≥L+1−qλir
qhL−q
ir +∑
0≤p≤L
∑
s≥L+1−pµαs
p eL−p
αs = sη(L+1) +d( ). The induction hypothesis implies then
that λir
q = 0 = µαs
p for 0 ≤ q ≤ L and 0 ≤ p ≤ L. This implies that the relation at
l =L + 1 reduces to ∑
r≥0λir
L+1h0
ir + ∑
s≥0µαs
L+1e0
αs =s˜η(l) +dη(l). As we have already
shown, this implies that λir
L+1 = 0 = µαs
L+1.
