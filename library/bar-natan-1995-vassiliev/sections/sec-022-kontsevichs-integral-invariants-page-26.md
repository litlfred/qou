---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-022-kontsevichs-integral-invariants-page-26
section_title: "Kontsevich’s integral invariants (page 26)"
section_number: null
pages: 26-26
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
So the only terms that cause some worry are those that have some k > 1 pairs (zj1, z′
j1)
through (zjk, z′
jk) on the top part of N, with (zjk, z′
jk) being the highest of these pairs and
(zj1, z′
j1) the lowest. We might as well assume that there are no pairs other than (zi, z′
i)
that touch N only once — such pairs just shorten the domain of integration in (14) without
adding any singularity in the denominator. So what we have looks like:
i
1
k
j
...
j
ε
.
(16)
Writing δα = |zjα −z′
jα|, we see that the integral corresponding to (16) is bounded by a
constant times
Z ǫ
0
dδ1
δ1
Z δ1
0
dδ2
δ2
· · ·
Z δk−1
0
dδk
δk
Z z′
jk
zjk
dzi −dz′
i
zi −z′
i
∼ǫ.
□
Unfortunately, there is one type of deformation that (15) and lemma 4.3 cannot handle
— the total number of critical points in K cannot be changed:
.
(17)
Even if the hump on the left ﬁgure is deformed into a needle and then this needle is removed,
a (smaller) hump still remains.
4.3.4. The correction. Let the symbol ∞stand for the embedding
.
Notice that
Z(∞) =
+ (higher order terms)
(18)
and so using power series Z(∞) can be inverted and the following deﬁnition makes sense:
Deﬁnition 4.4. Let K be a knot embedded in C × R with c critical points. Notice that c
is always even and set11
˜Z(K) =
Z(K)
(Z(∞))
c
2 −1.
Theorem 13. ˜Z(K) is invariant under arbitrary deformations of the knot K.
11The non-invariance of Z(K) under the move (17) was ﬁrst noticed by R. Bott and the author. The
correction ˜Z(K) is due to Kontsevich [25].
26
