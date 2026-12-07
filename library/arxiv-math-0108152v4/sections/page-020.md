---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-020
section_title: "Page 20"
section_number: null
pages: 20-20
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
20
P. P. BOALCH
bF is actually convergent (since on using a faithful representation we see bF solves the
diagonal system d bF = A0 bF −bFA1).
Let F : ∆→G denote the sum of bF.
Also,
if we write Ai = dQi + Λidz/z for i = 0, 1, then d(e−Q1z−Λ1FzΛ0eQ0) = 0, so that
F = zΛ1eQ1Ce−Q0z−Λ0 for some constant C ∈G.
Now F →1 on any sector and
so (since Q0 and Q1 have the same leading term) as in Lemma 22 we may deduce
C ∈U−∩U+ = {1}, and therefore F = zΛ1−Λ0eQ1−Q0. The only way this can have
a Taylor expansion with constant term 1 at 0 is if Λ1 = Λ0, Q1 = Q0 and so bF = F = 1.
□
Proof (of Lemma 4). Given a half-period d ⊂A, let θ(d) be the bisecting direction of
the sector spanned by d. By the symmetry of A, θ(d)−π/(2k−2) is half-way between two
consecutive anti-Stokes directions, so θ(d) is not a Stokes direction. Therefore we may
feed θ(d) into Lemma 22, the second part of which immediately yields the ﬁrst statement
of Lemma 4.
The third statement of Lemma 4 is now immediate from Sections 14.5-14.8 of [10],
(using the notion of ‘direct spanning’ subgroups) and then the second statement follows
provided we check R(d) is a closed set of roots, in the sense that if α, β ∈R(d) and
α + β ∈R then α + β ∈R(d). This however is immediate from the deﬁnition of R(d).
For the fourth statement simply observe λ is negated when θ(d) is rotated by
π
k−1.
□
Proof (of Theorem 1).
Uniqueness: (cf. [7] Remark 1.4) Suppose F1, F2 : Secti →G both have properties 1)
and 2). Thus (F −1
1 F2)[A0] = A0 and so
F −1
1 F2 = zΛeQCe−Qz−Λ
(15)
for some constant C ∈G. By 2), F −1
1 F2 extends to d
Secti and is asymptotic to 1 at zero
there. But d
Secti has opening greater than π/(k −1), so Lemma 22 implies C ∈U+ ∩U−=
{1} (by taking two non-Stokes directions in d
Secti diﬀering by π/(k −1)). Hence C = 1
and F1 = F2.
Existence:
Here we will use multisummation (see proof of Lemma 7 for a more
conventional approach).
Choose a faithful representation G֒ →GLn(C) such that T
maps to the diagonal subgroup.
Let d ⊂gln(C) be the diagonal subalgebra and let
αij : d →C; X 7→Xii −Xjj be the roots of GLn(C). Everything now will be written
in this representation. Thus bF is a formal solution to the system of linear diﬀerential
equations:
d bF = A bF −bFA0.
(16)
This equation has levels k := {−deg(αij ◦Q)
 i, j = 1, . . . n} \ {0}. Note that the highest
level is k −1. (If k = 2 or if G = GLn(C) then this is the only level—however generally
there may well be lower levels as well.) The singular directions Agl of (16) are the GLn(C)
anti-Stokes directions, deﬁned as follows. For each i, j, αij ◦Q is a polynomial in 1/z of
degree at most k −1. If αij ◦Q is not zero let Aij
gl be the ﬁnite number of directions along
