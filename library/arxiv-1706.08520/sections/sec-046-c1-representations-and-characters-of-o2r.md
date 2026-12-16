---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-046-c1-representations-and-characters-of-o2r
section_title: "C.1 Representations and characters of O(2r)"
section_number: null
pages: 88-89
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We adopt the convention that the parity elementP ﬂips the last component of the vector,
i.e. its representation matrix isρ□(P) = diag(1,..., 1,−1). P does not commute with
generic rotations, and hence the orthogonal groupO(2r) is a semidirect product of its two
subgroups SO(2r) and Z2 ={e,P}, i.e. O(2r) = SO(2r) ⋉Z2. One can segmentO(2r)
by the cosets of its subgroupSO(2r), which yields two connected componentsO(2r) =
{O+(2r)≡SO(2r),O−(2r)≡SO(2r)P}. In other words,g−∈O−(2r) can be taken in the
form g− =g+P with g+∈SO(2r).49
The deﬁning representation and the torus of the parity odd component
The deﬁning/vector representation matrixρ□(g−) for any parity odd elementg− can be
brought to the form


(
c1 s1
−s1 c1
)
0 ··· 0 0
0
(
c2 s2
−s2 c2
)
··· 0 0
... ... ... ... ...
0 0 ···
(
cr−1 sr−1
−sr−1 cr−1
)
0
0 0 ··· 0
(
1 0
0−1
)


(C.1)
48In odd dimensions, parity is simpler to deal with since it can be taken to commute with rotations; the
relevant details were explained in section 4.3.
49We note that the results in this appendix apply for spinor representations as well. We will not be
careful to distinguish betweenO(2r) and its covering groupPin (2r) (or the fact that there is a choice in
this covering). For the character theory required here, it is enough to take theSpin(2r) characters together
with the deﬁnition of parity as an outer-automorphism of the Lie algebra.
– 86 –
by an orthogonal transformation,i.e. by a group conjugation, whereci = cosθi,si = sinθi.
The corresponding eigenvalues are
x1,x−1
1 ,x 2,x−1
2 ,...,x r−1,x−1
r−1, +1,−1, (C.2)
withxi =eiθi. An immediate consequence is that the characterχ−
l ≡ Trl(g−) only depends
on these (r− 1) arguments, which we collectively denote by
˜x≡ (x1,...,x r−1). (C.3)
General irreps and characters
The irreps ofO(2r) can be induced from the irreps of its subgroupSO(2r) (e.g. [90]). In-
stead of following this standard technical procedure, let us understand it in a more heuristic
way.
Consider theSO(2r) representation spaceRl labeled byl = (l1,...,l r). Whenlr⁄= 0,
parity exchanges the two chiral spacesR(l1,...,lr−1,lr) andR(l1,...,lr−1,−lr), and hence the direct
sum of the two is an irrep ofO(2r). In this case, the parity even characterχ+
l is a sum of
the twoSO(2r) characters, while the parity odd characterχ−
l vanishes as its representation
matrix is oﬀ block diagonal.
Whenlr = 0,Rl itself forms an irrep ofO(2r), with parity exchanging chiral subspaces
withinRl. We can assign an intrinsic parity to these representations—as anSO(2r) repre-
sentation,Rl actually induces two inequivalent irreps ofO(2r), e.g. scalar vs pseudo-scalar,
vector vs pseudo-vector,etc. In this case, the parity even characterχ+
l is theSO(2r) char-
acter, while the parity odd characterχ−
l coincides with a character ofSp(2r− 2) (up to an
overall sign reﬂecting the intrinsic parity assignment), a result worked out a Weyl ago [47].
This coincidence might be a bit mysterious; in the next subsection, we explain how it arises
from folding the Lie algebraso2r.
Insummary, thegeneralirreduciblerepresentationsof O(2r)arelabeledby l = (l1,...,l r)
with l1≥···≥ lr≥ 0,
lr > 0 : RO(2r)
(l1,...,lr−1,lr) =RSO(2r)
(l1,...,lr−1,lr)⊕RSO(2r)
(l1,...,lr−1,−lr), (C.4a)
lr = 0 : RO(2r)
(l1,...,lr−1,0) =RSO(2r)
(l1,...,lr−1,0) with± intrinsic parity, (C.4b)
with corresponding characters
lr > 0 : χ+
l (x) =χ(l1,···,lr)(x) +χ(l1,...,−lr)(x) , χ−
l (˜x) = 0, (C.5a)
lr = 0 : χ+
l (x) =χl(x) , χ−
l (˜x) =±χSp(2r−2)
(l1,...,lr−1)(˜x). (C.5b)
Throughout this appendix, we use the label l to denote the O(2r) irrep with positive
intrinsic parity assignment. It is straightforward to modify formulae for the case of a
negative intrinsic parity assignment (see the discussion in section 4.3).
