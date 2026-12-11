---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-004-22-the-diagrammatic-super-relations
section_title: "The diagrammatic super relations"
section_number: 2.2
pages: 9-12
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
versions of the relations (3-1) in the Howe dual quantum group ˙Uq(glm|n) from Deﬁnition 3.1
hold in our diagrammatic categories ∞-Webgr and N-Webgr.
Lemma 2.9. We have the relations
k
k
1 1··· = 0 =
k
k
1 1···
10 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
where the dots indicate k parallel black edges with label 1 which split oﬀ the bottom and merge
with the top in any order (the order does not matter because of (2-6)).
Proof. It suﬃces by associativity (2-6) to show the statement for k = 2. We have
2
2
1 1
(2-7)
= 1
[2]
2
2
1 1
1 1
(2-9)
=
2
2
1 1 − 1
[2]
2
2
1 1
1 1
(2-7)
=
2
2
1 1 −
2
2
1 1
= 0.
The other k = 2 relation follows by symmetry. □
Lemma 2.10. (a) We have for all k,l∈ Z≥0
k l
k−2 l+2
k−1 l+1
1
1
=
k l
k−2 l+2
k−1 l+1
1
1
= 0 =
k l
k+2 l−2
k+1 l−1
1
1
=
k l
k+2 l−2
k+1 l−1
1
1
(b) We have for all k,l∈ Z≥0
[k +l]
k l
k l
=
k l
k l
k+1 l−1
1
1
+
k l
k l
k−1 l+1
1
1
and similarly for exchanged roles of green and red.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 11
(c) We have for all k,l∈ Z≥0
[2]
k1 k2 k3 k4
1
1
1 1
k1−1 k2−1 k3+1 k4+1
=
k1 k2 k3 k4
1
1
1
1
k1−1 k2−1 k3+1 k4+1
+
k1 k2 k3 k4
1
1
1
1
k1−1 k2−1 k3+1 k4+1
+
k1 k2 k3 k4
1
1
1
1
k1−1 k2−1 k3+1 k4+1
+
k1 k2 k3 k4
1
1
1
1
k1−1 k2−1 k3+1 k4+1
and similarly for exchanged roles of green and red and ﬂipped horizontal orientations.
Proof. (a): This follows directly from (2-6), Lemma 2.9 and symmetry.
(b): Let u and v denote the two webs on the right-hand side of (b) above. Using (2-8) for
the edges labeled k + 1 and l + 1 in u respectively v, we get
u =
k l
k l
k−1 l−1
1
1
1
1
2 − [k− 1][l]
k l
k l
, v =
k l
k l
k−1 l−1
1
1
1
1
2 + [k][1−l]
k l
k l
after collapsing appearing digons. By using (2-9) on the central vertical edges in the expan-
sions, we see that u +v =s· id(k,l). The scalar is s = [2][k][l] + [k][1−l]− [k− 1][l] = [k +l].
The other cases follow by symmetry.
(c): We start with the web on the left-hand side and ﬁrst use (2-9) on the middle two
horizontal edges. Thus, we obtain (our drawings are simpliﬁed and the orientations pointing
down could be isotoped to point up)
[2]
k1 k2 k3 k4
1
1
1 1
k1−1 k2−1 k3+1 k4+1
=
k1 k2 k3 k4
21 1
k1−1 k2−1 k3+1 k4+1
+
k1 k2 k3 k4
21 1
k1−1 k2−1 k3+1 k4+1
12 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
The two marked parts above are monochromatic squares, which can be switched to give:
1 k2
k2−1 2
k2 1
k2−1
1
=
1 k2
k2−1 2
k2+1
1
k2−1
+
1 k2
k2−1 2
k2−2
,
2 k3
k3+1 1
1 k3+1
1
k3
=
2 k3
k3+1 1
k3+2
k3
1
+
2 k3
k3+1 1
k3−1
Plugging these four terms back in, we get the four webs from the right-hand side of the
equation in (c) (in the indicated order) which can be seen by using (2-6) as for example
k1 k2 k3 k4
2 1
1
1
1
k1−1 k2−1 k3+1 k4+1
=
k1 k2 k3 k4
1
1
1
1
k1−1 k2−1 k3+1 k4+1
The other three cases in (c) follow by symmetry. □
