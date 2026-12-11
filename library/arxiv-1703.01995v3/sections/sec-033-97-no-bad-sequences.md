---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-033-97-no-bad-sequences
section_title: "No bad sequences"
section_number: 9.7
pages: 42-43
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
all in any A(x).
Proposition 9.21. Let x ∈∆α+1. If (Ti)i∈N is a bad sequence in A(x), then there
are a bad sequence (Sj)j∈N in A(x) and some k ∈N such that size(S0) < size(Tk),
R(S0) = R(Tk) and c(S0) ≻c(Tk).
Proof. By Proposition 9.12 and Proposition 9.13, there is a subsequence (Pj)j∈N of
(Ti)i∈N of type (B). Recall that by deﬁnition of type (B), size(Pj) > 0 for all j ∈N.
Write Pj = ⟨rjeγj, nj, τj⟩. Let L0 be a leaf of P0. For j ≥1, let Uj be a child
of Pj with R(Uj) ⪯γj−1 −γj, which exists by deﬁnition of type (B), and let Lj
be a leaf of Uj. We may then assume that Uj is the minimal child with leaf Lj (if
not, just replace Uj with the minimal child U with leaf Lj, and observe that the
condition R(U) ⪯γj−1 −γj is still satisﬁed because R(U) ⪯R(Uj)).
We can write Lj = ⟨λj, 0, sj⟩, where λj ∈∆and sj = c(Lj) ∈Term(c0(λj)). By
Lemma 9.19 we have λj ⪯R(Uj); therefore, since c preserves ⪯by Proposition 9.3,
c(λj) ⪯c(R(Uj)) ⪯c(γj−1 −γj)
for all j ≥1.
By Lemma 9.2, we may extract a further subsequence of (Pj)j∈N and assume
that for all j ∈N we have

sj+1
sj

≺c(λj+1)2, so
sj+1
sj

⪯c(γj −γj+1)2.
Now let Sj := P Lj
j , which is well deﬁned since size(Pj) > 0 for all j ∈N. We shall
prove that (Sj)j∈N has the desired properties.
By Proposition 9.20, for all j ∈N we have
c(Pj) = c(P Lj
j ) · c(Lj) · tj = c(P Lj
j ) · sj · tj
where 1 ⪯tj ⪯c(R(Uj))2 for all j ∈N. In particular, tj+1
tj
⪯tj+1 ⪯c(R(Uj+1))2,
so
tj+1
tj
⪯c(γj −γj+1)2.
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
43
It follows that
c(P Lj
j )
c(P Lj+1
j+1 )
=
c(Pj)
c(Pj+1) · sj+1
sj
· tj+1
tj
⪯c(γj −γj+1)4 ·
c(Pj)
c(Pj+1).
Since (Pj)j∈N is bad, for all j, n ∈N we have
 c(Pj)
c(Pj+1)
n
⪯
c(R(Pj))
c(R(Pj+1)).
Likewise, for all j, n ∈N we also have
(c(γj −γj+1))n ⪯ec(γj−γj+1) ≍
c(R(Pj))
c(R(Pj+1))
using Lemma 9.4, Proposition 9.3 and the fact that γj −γj+1 ≻1. It follows that
for all j, n ∈N we have
 
c(P Lj
j )
c(P Lj+1
j+1 )
!n
⪯
c(R(Pj))
c(R(Pj+1)).
Recalling that R(P Lj
j ) = R(Pj) for all j ∈N, it follows that (Sj)j∈N = (P Lj
j )j∈N is
another bad sequence in A(x).
To conclude, let k ∈N be such that Tk = P0.
By construction, size(S0) =
size(P L0
0 ) < size(P0) = size(Tk), and by Lemma 9.18, c(S0) = c(P L0
0 ) ≻c(P0) =
c(Tk), as desired.
□
Proposition 9.22. Let x ∈∆α+1. Then A(x) contains no bad sequences.
Proof. Suppose by contradiction that there is a bad sequence of trees in A(x).
Among all such bad sequences, let (Ti)i∈N be the one such that size(T0) is minimal,
and ﬁxed T0, size(T1) is minimal, and so on. By Proposition 9.21, there is another
bad sequence (Sj)j∈N in A(x) and some k ∈N such that size(S0) < size(Tk),
R(S0) = R(Tk) and c(S0) ≻c(Tk).
We observe that
T0, T1, . . . , Tk−1, S0, S1, . . .
is again a bad sequence in A(x). Indeed, it suﬃces to note that for all n ∈N we
have
c(Tk−1)
c(S0)
n
≺
c(Tk−1)
c(Tk)
n
⪯c(R(Tk−1))
c(R(Tk))
= c(R(Tk−1))
c(R(S0)) .
However, since size(S0) < size(Tk), this contradicts our minimality assumption.
Therefore, there are no bad sequences in A(x), as desired.
□
By Proposition 9.6, this completes the proof of Lemma 5.21, as desired.
