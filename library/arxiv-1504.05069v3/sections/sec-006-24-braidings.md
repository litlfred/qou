---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-006-24-braidings
section_title: "Braidings"
section_number: 2.4
pages: 14-16
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
Deﬁnition 2.17. Deﬁne for k,l∈ Z≥0 an elementary crossing depending on four cases. The
monochromatic crossings (note the diﬀerent powers of q)
(2-11)
βg
k,l =
k l
= (−1)k+klqk ∑
j1,j2≥0
j1−j2=k−l
(−q)−j1
k l
l k
k−j1 l+j1
j1
j2
βr
k,l =
k l
= (−1)kq−k ∑
j1,j2≥0
j1−j2=k−l
(−q)+j1
k l
l k
k−j1 l+j1
j1
j2
The mixed crossings are deﬁned via explosion of the strand going over:
(2-12) βm
k,l =
k l
= 1
[k]!
k l
1 1···
···
and β ˜m
k,l =
k l
= 1
[k]!
k l
1 1···
···
where the remaining crossings are of the form βr
1,l or βg
1,l respectively. 3
Example 2.18. The case k =l = 1 is not ambiguous, since we have
βg
1,1 =q


1 1
1 1
−q−1
1 1
1 1
2


(2-9)
= −q−1


1 1
1 1
−q
1 1
1 1
2


=βr
1,1,
as a small calculation shows. ◁
As shorthand notation, we write β•
k,l where• stands for either g, r, m or ˜m from now on.
Note that the sums in (2-11) are ﬁnite, because webs with negative labels are zero.
Lemma 2.19. (Pitchfork relations ) We have
k l
1
1
···
=
k l
1
1
···
,
lk
1
1
···
=
lk
1
1
···
Similar with exchanged roles of green and red, for the monochromatic cases and with merges.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 15
Note that the pitchfork lemma directly implies that (2-12) could also be done by exploding
the edges going underneath instead of the edges going over (or exploding both).
Proof. The pitchfork lemma with only green colored edges follows as in [22, Lemma 5.3]. By
symmetry, the arguments go through for the monochromatic red case as well.
The mixed, left-hand equation is easy to verify by the above, since we explode the over-
crossing edge and we thus, can directly use the monochromatic case. It remains to prove the
mixed, right-hand equation. We only need to check the case k = 2, the case k∈ Z>2 then
follows easily from this case by using Lemma 2.9. We write
l2
1
1
= 1
[2]
l2
1
1
2
1
1 (2-9)
=
l2
1
1
− 1
[2]
l2
1
1
2
1
1
The rightmost diagram is zero by Lemma 2.9 and the monochromatic pitchfork relations. This
proves the mixed right-hand equation. The other cases are analogous. □
Let ⃗k∈ XL
≥0 be an object in ∞-Webgr. We deﬁne for i = 1,...,L − 1 the crossing β•
i 1⃗k
to be the corresponding elementary crossing β•
ki,ki+1 between the strands i and i + 1 and the
identity elsewhere. Clearly, it suﬃces to indicate the rightmost 1 ⃗k in a sequence of the β•
i 1⃗k.
Lemma 2.20. The crossings β•
i 1⃗k satisfy the braid relations, that is, they are invertible, they
satisfy the commutation relations β•
iβ•
j 1⃗k = β•
jβ•
i 1⃗k for|i−j| > 2 and the Reidemeister 3
relationsβ•
iβ•
jβ•
i 1⃗k =β•
jβ•
iβ•
j 1⃗k for|i−j| = 1.
The inverses (β•
i )−1 are given as in (2-11), but with q→q−1. See also [22, Section 5].
Proof. By Lemma 2.19, since the black case can be veriﬁed as in [22, Section 5]. □
Remark 2.21. Let SK denote the symmetric group on K letters. Moreover, let w∈ SK
and let β•
w∈ End∞-W ebgr(⃗K) be the permutation braid associated to w (this is a well-deﬁned
assignment by Lemma 2.20). Let 𝓁(w) be the length of w. Following [14, Chapter 3, Section
2], one can show that
CLg
K =q
K(K−1)
2
1
[K]!
∑
w∈SK
(−q)−𝓁(w)β•
w , CLr
K =q−K(K−1)
2
1
[K]!
∑
w∈SK
q𝓁(w)β•
w.
The factors q
K(K−1)
2 and q−K(K−1)
2 come from our conventions for crossings.
Deﬁne β•
⃗k,⃗l for objects ⃗k = (k1,...,k a) and⃗l = (l1,...,l b) via
β•
⃗k,⃗l =
k1 ... ka l1 ... lb
l1 ... lb k1 ... ka
∈ Hom∞-W ebgr(⃗k⊗⃗l,⃗l⊗⃗k),
where blue stands for all suitable color possibilities.
16 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
Recall that a braided monoidal category (with an underlying strict monoidal category) is
a pair ( C,β C
·,·) consisting of a monoidal category C and a collection of natural isomorphisms
βC
⃗k,⃗l :⃗k⊗⃗l→⃗l⊗⃗k such that the hexagon identities hold for any objects ⃗k,⃗l,⃗ mof C:
(2-13) βC
⃗k,⃗l⊗⃗ m= (id⃗l⊗βC
⃗k,⃗ m)◦ (βC
⃗k,⃗l⊗ id⃗ m) , β C
⃗k⊗⃗l,⃗ m= (βC
⃗k,⃗ m⊗ id⃗l)◦ (id⃗k⊗βC
⃗l,⃗ m).
Proposition 2.22. The pair (∞-Webgr,β•
·,·) is a braided monoidal category.
Proof. Since∞-Webgr is a monoidal category and theβ•
⃗k,⃗l are isomorphisms that clearly satisfy
(2-13), we only need to prove that they are natural. That is, we need to show that, for each
webu∈ Hom∞-W ebgr(⃗k,⃗l) and each other object ⃗ m= (m1,...,m c) of∞-Webgr, we have (we
again use blue as a generic color):
k1 ... ka m1 ... mc
m1 ... mc l1 ... lb
u id⃗ m
=
k1 ... ka m1 ... mc
m1 ... mc l1 ... lb
uid⃗ m
The equality follows from Lemma 2.19. This proves the statement. □
The braiding β•
·,· descends to the subquotients N-Webgr, N-Webg and N-Webr and we
denote all induced braidings also by β•
·,·. They are all given by the formulas in Deﬁnition 2.17,
but some diagrams might be zero due to (2-10).
Corollary 2.23. (N-Webgr,β•
·,·), (N-Webg,β•
·,·) and (N-Webr,β•
·,·), with the braiding β•
·,·
induced from (∞-Webgr,β•
·,·), are braided monoidal categories. □
Note that N-WebCKM is also a braided monoidal category, see [3, Corollary 6.2.3]. We
rescale their braiding by multiplying it withq
kl
N and we denote the resulting braided monoidal
category by (N-WebCKM,β•
·,·). The following corollary is immediate from Corollary 2.16.
Corollary 2.24. The functor ι∞
1 : (N-WebCKM,β•
·,·)→ (N-Webgr,β•
·,·) is an inclusion of a
full, braided monoidal subcategory. □
