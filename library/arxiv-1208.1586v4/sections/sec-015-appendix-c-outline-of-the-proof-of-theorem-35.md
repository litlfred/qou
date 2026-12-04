---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-015-appendix-c-outline-of-the-proof-of-theorem-35
section_title: "Appendix C. Outline of the proof of Theorem 3.5"
section_number: null
pages: 23-24
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
Let ⟨rs⟩ be the equation for Kcmdn
a i b j as in Appendix B. We are going to prove Theorem 3.5
solely by using the ⟨rs⟩’s, i.e. the characterization of K without relying on the explicit formula
in Theorem 3.4.
Proof of claim (i) in Theorem 3.5 . From Theorem 3.4, Kcmdn
a i b j is a rational function of q. We
divide the proof into 2 Steps.
Step 1. We show Kcmdn
a i b j ∈ Z[q, q−1]. First we see that (B.1) attributes the claim to b = 0 case
Kcmdn
a i 0 j . One can utilize similar relations ⟨35⟩|b=0, ⟨45⟩|b=j=0 and ⟨44⟩|b=j=i=0 with coeﬃcients
in Z[q, q−1] to reduce the indices j, i, a successively and thereby the claim itself to Kcmdn
0 0 0 0. But
the last quantity is δc0δm0δd0δn0 by the conservation law and we are done.
Step 2 . We show Kcmdn
a i b j ∈ A, where A is the ring of rational functions of q regular at
q = 0. (Plainly, lim q→0 Kcmdn
a i b j < ∞.) Our strategy is similar to Step 1 but this time with
coeﬃcients from A instead of Z[q, q−1]. First solving (B.1) for Kc,m,d,n
a,i+1,b−1,j+1 we see that the
claim Kcmdn
a i b j ∈ A for i, j ≥ 1 is attributed to min( i, j) = 0 case. Thus we consider the reductions
of Kcmdn
a i b 0 and Kcmdn
a 0 b j . For the former, ⟨45⟩|j=0 provides the relation Kcmdn
a i b 0 = ∑ AK•,•,•,•
•,i−1,•,0.
For the latter one eliminates Kcmdn
a 1 b j between ⟨54⟩|i=0 and ⟨55⟩|i=0 to get a relation Kcmdn
a 0 b j =∑ AK•,•,•,•
•,0,•,j−1 + ∑ AK•,•,•,•
•,0,•,j−2. Thus the claim is reduced to Kcmdn
a 0 b 0 in the both cases. Next we
utilize ⟨44⟩|i=j=0 having the form Kcmdn
a 0 b 0 = ∑ AK•,m−1,•,•
•,0,•,0 + ∑ AK•,m−2,•,•
•,0,•,0 . Thus the claim
is reduced to Kc 0 d n
a 0 b 0 . Now we eliminate Kc 1 d n
a 0 b 0 between ⟨22⟩|i=j=m=0 and ⟨44⟩|i=j=m=0 to
get Kc 0 d n
a 0 b 0 = ∑ AK•,0,•,•
a−1,0,•,0 reducing the claim further to Kc 0 d n
0 0 b 0 . Similarly eliminate Kc 1 d n
0 0 b 0
between ⟨22⟩|i=j=m=a=0 and ⟨23⟩|i=j=m=a=0 to get Kc 0 d n
0 0 b 0 = ∑ AK•,0,d−1,•
0,0,•,0 reducing the claim
down to Kc 0 0 n
0 0 b 0 = δc,bδn,2bKb 0 0 2b
0 0 b 0 , where the last equality is due to the conservation law
(3.29). Finally we eliminate Kc 0 0 n
0 1 b 0 between ⟨24⟩|i=j=m=a=d=0 and ⟨45⟩|i=j=m=a=d=0 to ﬁnd
Kb 0 0 2b
0 0 b 0 = (b → b − 1) = · · · = K0000
0000 = 1. The claim (i) has been proved.
Proof of claim (ii) in Theorem 3.5 . By the deﬁnition (3.30) of K and (3.25) we a priori
know Kcmdn
a i b j = Ka i b j
cmdn. The claim (ii) must be consistent with this property. It postulates
that the map ( c, m, d, n) ↦→(c′, m′, d′, n′) deﬁned by the piecewise linear formula (3.31) must
be involutive. It is certainly so because the formula arises as the ultr adiscretization of K and
K = K−1 holds. See the comment after (3.41).
By the argument so far, the formula (3.31) for Kcmdn
a i b j is equivalent to that obtained under
the interchange (c, m, d, n) ↔ (a, i, b, j). This observation halves our task in what follows. From
(3.29) we will always take it for granted that Kcmdn
a i b j also obeys the same conservation law.
Now we begin reducing the indices as in the proof of the claim (i) by using ⟨rs⟩|q=0. Consider
for example (B.1), multiply it with qi+j+1 and set q = 0. Now that we know K’s are polynomials
in q, the result gives Kc,m,d,n
a,i+1,b−1,j+1 = Kc,m−1,d,n−1
a, i, b−1, j for the constant terms. Similarly ⟨33⟩|q=0
yields Kc,m,d,n
a−1,i+1,b−1,j+1 = Kc+1,m−1,d+1,n−1
a, i, b, j . One can check that the piecewise linear formula
(3.31) also satisﬁes these recursion relations. Thus a proof for Kcmdn
a i b j is attributed to the
situation min( a, b, c, d) = min( m, n, i, j) = 0. There are 4 × 4 = 16 such possibilities but the
symmetry ( a, m, d, n) ↔ (a, b, i, j) already established in the above halves them to the 8 cases
24 ATSUO KUNIBA AND MASATO OKADO
as follows. (Their choice is not unique.)
(I) d = n = 0, (II) c = n = 0, (III) b = n = 0, (IV) a = n = 0,
(V) d = m = 0, (VI) c = m = 0, (VII) b = m = 0, (VIII) a = m = 0.
We have proved them all case by case. Here we illustrate the proof f or (I) only. The other cases
can be treated similarly.
For (I), the formula (3.31) to be proved reads Kcm00
a i b j = δa,c+mδi,0δb,0δj,m. First note that
(B.1)|d=n=0 in the limit q → 0 tells that Kcm00
a i b j = 0 if min( i, j) ≥ 1. This agrees with the formula
to be shown in the region min( i, j) ≥ 1. Thus we are left to verify (I-1) Kcm00
a 0 b j = δa,c+mδb,0δj,m
and (I-2) Kcm00
a i b 0 = δa,cδi,0δb,0δ0,m.
To prove (I-1), we utilize ⟨54⟩|d=n=i=0 in the limit q → 0, which says Kcm00
a 0 b j = Kc,m−1,0,0
a−1,0,b,j−1.
Note that the RHS of (I-1) is also invariant under the simultaneous d ecrement of a, m, j by 1.
Since the conservation law implies a, m ≥ j for nonzero Kcm00
a 0 b j, the above recursion reduces
(I-1) to j = 0 case, namely Kcm00
a 0 b 0 = δa,cδb,0δm,0. By the conservation law, the LHS equals
δa,b+cδm,2bKc,2b,0,0
b+c,0,b,0. Thus we are to show Kc,2b,0,0
b+c,0,b,0 = δb,0. From ⟨42⟩|d=n=i=j=0 in the limit
q → 0, we ﬁnd that Kc,2b,0,0
b+c,0,b,0 indeed vanishes for b ≥ 1. It remains to check Kc000
c000 = 1.
From ⟨44⟩|d=n=i=j=m=b=0 (with q generic), we ﬁnd Kc000
c000 = ( c → c − 1) = · · · = K0000
0000 = 1,
completing the proof of (I-1).
To prove (I-2), we utilize ⟨23⟩|d=n=j=0 in the limit q → 0, which says Kcm00
a i b 0 = Kc,m−1,0,0
a−1,i+1,b−1,0.
Since the conservation law implies a, m ≥ b for nonzero Kcm00
a i b 0, the above recursion reduces the
LHS of (I-2) to b = 0 case. Thus we are to verify Kc,m−b,0,0
a−b,i+b,0,0 = δa,cδi,0δb,0δ0,m. Since the
conservation law limits the nontrivial case to a = b + c and m = i + 2b, it boils down to showing
Kαβ00
αβ00 = δβ,0. The vanishing for β ≥ 1 follows from ⟨23⟩|d=n=j=b=0 in the limit q → 0, and
β = 0 case has already been shown in the end of the proof of (I-1). We have ﬁnished the proof
of (I-2) and thereby (I).
