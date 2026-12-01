---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-010-32-the-sorted-equivalences
section_title: "The sorted equivalences"
section_number: 3.2
pages: 23-26
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
Γsort
N : N-Websort
gr → glN-Modsort
es ,
whereN-Websort
gr is the sorted web category from Deﬁnition 2.5 and glN-Modsort
es denotes the
full subcategory of glN-Modes whose objects are sorted as in (3-5).
As already explained in the introduction, we essentially deﬁne Γ sort
N such that there is a
commuting diagram
(3-6)
˙Uq(glm|n)
Φm|n
su //
Υm|n
su ’’
glN-Modsort
es
N-Websort
gr
Γsort
N
OO
The functor Υm|n
su is a ladder functor, whose deﬁnition is motivated by [3, Section 5.1].
Lemma 3.9. Letm,n∈ Z≥0. There exists a functor
Υm|n
su : ˙Uq(glm|n)→N-Websort
gr
24 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
which sends a glm|n-weight⃗k∈ Zm+n
≥0 to ((k1)g,..., (km)g, (km+1)r,..., (km+n)r) inN-Websort
gr
and all other glm|n-weights to the zero object. On morphisms Υm|n
su is given by
F (j)
i 1⃗k↦→
k1 ki ki+1 km km+1 km+n
ki−j ki+1+jk1 km km+1 km+n
j
··· ··· ··· , F (j)
i 1⃗k↦→
k1 km km+1 ki ki+1 km+n
km km+1k1 ki−j ki+1+j km+n
j
··· ··· ···
for i∈ I0−{m} or i∈ I1−{m +n} respectively, and
Fm1⃗k↦→
k1 km−1 km km+1 km+2 km+n
k1 km−1 km−1 km+1+1km+2 km+n
1
··· ···
Similarly, but with reversed horizontal orientations, for the generators E(j)
i 1⃗k and Em1⃗k.
Proof. To show that Υ m|n
su is well-deﬁned, it suﬃces to show that all relations in ˙Uq(glm|n)
are satisﬁed in N-Websort
gr . For monochromatic relations we can copy [3, Proposition 5.2.1].
Lemma 2.10 shows that the super relations (3-1) hold in N-Websort
gr . □
Deﬁnition 3.10. (The diagrammatic presentation functor Γsort
N ) We deﬁne a functor
Γsort
N : N-Websort
gr → glN-Modsort
es as follows.
• On objects: to each ⃗k = ((k1)g,..., (km)g, (km+1)r,..., (km+n)r), we assign
Γsort
N (⃗k) =
⋀⃗k0
q CN
q ⊗ Sym
⃗k1
q CN
q ,
where ⃗k0 = (k1,...,k m) and ⃗k1 = (km+1,...,k m+n). Moreover, we send the empty
tuple to the trivial Uq(glN)-module Cq and the zero object to the Uq(glN)-module 0.
• On morphisms: we use the functor Φ m|n
su from Corollary 3.8 to deﬁne Γ sort
N on the
generating trivalent vertices in N-Websort
gr (here we assume that the diagrams are the
identities outside of the illustrated part). For this, let i∈ I and we use the notation
k =ki,l =ki+1 and (k,l ) = (k1,...,k i =k,ki+1 =l,...,k m+n).
(3-7)
Γsort
N


k+l
k l

 = Φm|n
su (E(l)
i 1(k,l)), Γsort
N


k+l
k l
 = Φm|n
su (F (l)
i 1(k+l,0)),
Γsort
N


k+l
k l

 = Φm|n
su (F (k)
i 1(k,l)), Γsort
N


k+l
k l
 = Φm|n
su (E(k)
i 1(0,k+l)).
Note that these deﬁnitions include the mixed case, where we either have l = 1 (and colored
black) or k = 1 (and colored black) and we use the odd generators Fm and Em. 3
Remark 3.11. There are certain choices for the images of monochromatic merges and splits,
but these choices do not matter, see [25, Remark 2.18]. In contrast, there is no other choice
SUPER q-HOWE DUALITY AND WEB CATEGORIES 25
for the mixed merges and splits. For example, take l = 1 in the top left in (3-7). The green
edge labeled k + 1 should represent
⋀k+1
q CN
q . Thus, we have to see the top boundary of the
left-hand side as 1 (k+1,0) and not as 1 (0,k+1), which determines our choices. Similarly for the
other mixed generators. For example, if m =n = 1, and k = 1 or l = 1, then
Γsort
N


2
1 1

 = Φ1|1
su (E11(1,1))⁄= Φ1|1
su (F11(1,1)) = Γsort
N


2
1 1

.
Lemma 3.12. Γsort
N is a well-deﬁned functor Γsort
N : N-Websort
gr → glN-Modsort
es making the
diagram (3-6) commutative.
Proof. First we note that Γsort
N ◦Υm|n
su = Φm|n
su on generatorsF (j)
i 1⃗k andFm1⃗k (and analogously
forE’s) with i∈ I−{m},j ∈ Z≥0 and⃗k∈ Zm+n. This follows from the deﬁnition of Γ sort
N via
Φm|n
su and the observation that ladders can be written as compositions of merges and splits,
see also [25, Lemma 2.20].
We need to check that the images of the relations from N-Websort
gr under Γ sort
N hold in
glN-Modsort
es . Corollary 3.8 guarantees that all relations in glN-Modsort
es are induced via Φm|n
su
from relations in ˙Uq(glm|n) and the fact that Φ m|n
su kills certain glm|n-weights. It remains
to check that the relations in N-Websort
gr are, likewise, induced via Υ m|n
su from relations in
˙Uq(glm|n). For the monochromatic and isotopy relations, this follows as in [25, Lemma 2.20].
The dumbbell relation (2-9) can be recovered from ˙Uq(glm|n) as follows. Without loss of
generality we work with m =n = 1:
[2]
1 1
1 1
= Υ1|1
su ([2]1(1,1)) = Υ1|1
su (FE 1(1,1) +EF 1(1,1)) =
1 1
1 1
2 +
1 1
1 1
2
Relation (2-10) is a consequence of killing glm|n-weights⃗k = (k1,...,k m+n), one of whose ﬁrst
m entries is larger than N. □
Lemma 3.13. The functor ι∞
1 : N-WebCKM→N-Webgr is faithful.
Proof. By Lemma 3.12 and a comparison of deﬁnitions, we have a commuting diagram
glN-Mode
ιes
e // glN-Modsort
es
N-WebCKM
ΓCKM
OO
ι∞
1
//N-Websort
gr
Γsort
N
OO
where ΓCKM is the functor considered in [3, Section 3.2] and ιes
e is the evident embedding of
a full subcategory. Γ CKM is faithful by [3, Theorem 3.3.1] and thus, ι∞
1 is faithful as well. □
26 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
Remark 3.14. Let Mat(N-Websort
gr ) be the additive closure ofN-Websort
gr : objects are ﬁnite,
formal direct sums of the objects of N-Websort
gr and morphisms are matrices (whose entries
are morphisms from N-Websort
gr ). We can extend Γ sort
N additively to a functor
Γsort
N : Mat(N-Websort
gr )→ glN-Modsort
es .
Similarly for ΓN later on.
Proposition 3.15. The functor Γsort
N : N-Websort
gr → glN-Modsort
es gives rise to an equivalence
of categories Γsort
N : Mat(N-Websort
gr )→ glN-Modsort
es .
Proof. Since Γsort
N : Mat(N-Websort
gr )→ glN-Modsort
es is well-deﬁned by Lemma 3.12 and Re-
mark 3.14, it remains to show that Γ sort
N is essentially surjective, full and faithful.
Essentially surjective. This follows directly from the deﬁnitions of Γ sort
N , N-Websort
gr , its
additive closure Mat(N-Websort
gr ) and glN-Modsort
es .
Full.: It suﬃces to verify fullness for morphisms between objects of the form ⃗k∈ Xm+n,
whereXm+n = (Xb∪Xg)m∪ (Xb∪Xr)n. That it holds is clear from diagram (3-6) since Φ m|n
su
is full by Corollary 3.8.
Faithful. Again it suﬃces to verify faithfulness for morphisms between objects of the form
⃗k∈ Xm+n. Given any web u∈ HomN-W ebsort
gr
(⃗k,⃗l) for ⃗k∈ Xm+n and⃗l∈ Xm′+n′
, we can
compose u from the bottom and the top with merges and splits respectively to obtain
u′ =
···
···
···
···
u
lm′ +n′
km+n
l1
k1
lm′
km
lm′ +1
km+1
···
···
···
···
1 1
1 1
1 1
1 1
Recall that exploding edges is, by (2-7), a reversible operation. Hence, we have
Γsort
N (u) = Γsort
N (v) if and only if Γ sort
N (u′) = Γsort
N (v′),
which together with Corollary 2.16 reduces the veriﬁcation of faithfulness to the case where
all web edges are black or green. Such webs lie in ι∞
1 (N-WebCKM) and faithfulness follows as
in the proof of Lemma 3.13. □
