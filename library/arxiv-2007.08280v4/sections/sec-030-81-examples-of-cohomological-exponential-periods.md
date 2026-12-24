---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-030-81-examples-of-cohomological-exponential-periods
section_title: "Examples of cohomological exponential periods"
section_number: 8.1
pages: 47-49
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
we saw explicit examples of naive exponential periods. We wi ll now look at
some examples of cohomological exponential periods, befor e considering the
case for general curves.
48 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Example 8.1. We start with the simplest non-trivial case: X = A1, Y =
{0}, f = id. Then
H rd
1 (A1,{0}, id) =H1(B◦(A1, id),{0}∪ ∂B ◦(A1, id); Q).
BothB◦ =B◦(A1, id) and its boundary are contractible, henceH rd
1 (A1,{0}, id)
is of dimension 1. The generator is the path from 0 to a point on ∂B ◦, i.e.,
one of the Gs of Example 5.3. We use G1 = [0,∞) because it is in the
subspace B♯ as deﬁned in Section 1.4.
B◦ : C 1∞
i∞
B♯ : C 1∞
The boundary in singular homology maps it to minus the class o f the point
0.
The relative de Rham complex has the shape
k[z]
P ↦→(dP −P dz,P (0))
−−−−−−−−−−−−→k[z] dz⊕k.
As in Example 6.14, the periods of ( Q dz,a ) are computed as
∫
G1
e−zQ dz−a.
The general theory tells us that H 1
dR(A1,{0}, id) also has dimension 1. It
is easy to see that (d z, 0) is not in the image of the diﬀerential: Indeed
P ↦→dP−P dz is injective, and the preimage of d z under this injection
is the constant polynomial −1, which does not have constant coeﬃcient 0.
Hence (dz, 0) generates our cohomology. The periods of ( A1,{0}, id, 1) are
precisely the elements of k as
∫
G1
e−z dz = 1.
Unsurprisingly, these elements are naive exponential periods as explained in
Example 5.3.
We now turn to X = A1,Y = {0} and f = zn for n ≥ 2. In this
case the boundary of B◦(A1,f ) has n components, hence H rd
1 (A1,{0},f )
is of dimension n. As generators for homology we can use the n diﬀerent
preimages of [0 ,∞) under z ↦→zn. They are of the form Gsm for m =
0,...,n − 1 with s = e2πi/n. The boundary map in singular homology maps
each of them to minus the class of the point 0.
In this case the de Rham complex has the shape
k[z]
P ↦→(dP −nzn−1P dz,P (0))
−−−−−−−−−−−−−−−−→k[z] dz⊕k.
All elements in H 1
dR(A1,{0},f ) are represented by pairs ( Qdz,a ). Their
periods are computed as
∫
Gsm
e−zn
Q dz−a.
EXPONENTIAL PERIODS AND O-MINIMALITY 49
These are naive exponential periods. It is easy to see that th e classes of
(zj dz, 0) for j = 0,...,n − 1 generate H 1
dR(A1,{0},f ). Hence we get k-
linear combinations of the numbers
∫
Gsm
e−zn
zj dz =
∫ ∞
0
e−tn
(e2πmi/nt)je2πim/n dt
= e2πi(j+1)m/n
∫ ∞
0
e−ss
j
n
1
ns
1
n −1 ds
= e2πi(j+1)m/n
n
∫ ∞
0
e−ss
j+1
n −1 ds
∈ Q
∗
· Γ
(j + 1
n
)
.
Remark 8.2. The preceding example provides an explicit instance of Proposition 10.4
which is an important ingredient in the ﬁnal comparison theo rem: rapid de-
cay homology is not only computed by B◦(A1,f ), but also by B♯(A1,f ) =
C∪ ˜f −1(1∞) so we can choose intervals with endpoints E in{0}∪ ˜f −1(1∞).
