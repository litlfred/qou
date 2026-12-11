---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-005-23-green-and-red-clasps
section_title: "Green and red clasps"
section_number: 2.3
pages: 12-14
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
Jones–Wenzl projectors of the Temperley–Lieb algebra. We call them clasps, following [15].
From now on, we denote by capital vectors as ⃗K∈XK special objects of ∞-Webgr of the
form ⃗K = (1b,..., 1b) with K entries equal 1b and no other entries.
Deﬁnition 2.11. Let K ∈ Z>0. We deﬁne the Kth green clasp CLg
K ∈ End∞-W ebgr(⃗K)
recursively:CLg
1 is the black identity strand and for K∈ Z>1 set
1 1 1 1
1 1 1 1
···
···
CLg
K =
1 1 1 1
1 1 1 1
···
···
CLg
K − [K− 1]
[K]
1 1 1 1
1 1 1 1
1
1
21 1
···
···
···
CLg
K
CLg
K
and similarly for the red claspCLr
K by exchanging green and red. 3
The following lemma identiﬁes the clasps avoiding the recursive deﬁnition.
Lemma 2.12. We have for all K∈ Z>0
CLg
K = 1
[K]!
1··· 1
1··· 1
K , CLr
K = 1
[K]!
1··· 1
1··· 1
K
where we repeatedly split an edge labeled K until all of the top and bottom edges are black.
Proof. Up to signs and drawing conventions as in [25, Lemma 2.12] and left to the reader. □
SUPER q-HOWE DUALITY AND WEB CATEGORIES 13
Corollary 2.13. For allK∈ Z>0: the projectorCLg
K can be expressed as a linear combination
of webs with only black and red edges of label 2, and similarly for CLr
K.
Proof. This follows directly from (2-9) and Lemma 2.12. □
Example 2.14. The projectorCLr
1 is just the black identity strand, the projector CLr
2 is 1
[2]
times the red dumbbell as in (2-9) and
CLr
3 = 1
[3]!
1··· 1
1··· 1
3 =
1 1 1
1 1 1
− [2]
[3]
1 1 1
1 1 1
2 + 1
[3]


1 1 1
1 1 1
1
2
2
+
111
111
1
2
2


− 1
[2][3]
1 1 1
1 1 1
2
2
21
1
1
Note that all edges appearing on the right-hand side are black or green with label 2. ◁
Proposition 2.15. Let⃗k and⃗l be sequences of black and green boundary points. Every web
u∈ Hom∞-Webgr(⃗k,⃗l) can be expressed as a sum of webs with only black and green edges.
Similarly by exchanging green and red.
Proof. We start by exploding8 every red edge. Around internal vertices of u with no outgoing
green edges we get
k+l
k l
= 1
[k]!
1
[l]!
1
[k +l]!
k+l
k l
k+l
k l
1 1···
···1
1···
1
1
Note that the marked part above is CLr
k+l up to a non-zero scalar. This can be seen by using
(co)associativity (2-6) and the expression in Lemma 2.12. Thus, we can use Corollary 2.13 to
replaceCLr
k+l by a non-zero sum of webs with only black and green edges. Repeating this for
all purely red internal vertices shows the statement, since all outer edges are assumed to be
black or green. The other statement follows by symmetry. □
Denote by N-WebCKM the subcategory given in [3, Deﬁnition 2.2] with only upward-
pointing strands, tags replaced by (untruncated) N-labeled edges and additionally allowing
0-labeled objects. As a consequence of Proposition 2.15 we see that interpreting webs in
N-WebCKM as green webs in N-Webgr gives a full functor ι∞
1 between these categories. In
Lemma 3.13 we will see that it is also faithful and we get the following corollary.
Corollary 2.16. The functor ι∞
1 : N-WebCKM→ N-Webgr, given by coloring webs green,
is an inclusion of a full, monoidal subcategory. In particular, N-WebCKM and N-Webg are
equivalent as monoidal categories.
Proof. The functor is well-deﬁned since all relations inN-WebCKM hold inN-Webgr. That ι∞
1
is monoidal is clear, fullness follows from Proposition 2.15 and faithfulness from Lemma 3.13.
Thus, we see that N-WebCKM and N-Webg are monoidally equivalent. □
8We “explode” by using (2-7) (the order does not matter by (2-6)). We indicate “explosions” with dots.
14 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
