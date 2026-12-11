---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-021-71-linear-algebra
section_title: "Linear algebra"
section_number: 7.1
pages: 28-31
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
Linear algebra
We have seen above how the consideration of a diﬀeomorphism-invariant functional
on the space of 3-forms on a 6-manifold leads in a natural way to complex threefolds
28
with trivial canonical bundle and the special structure of their moduli space. We
conclude now by addressing the analogous question in 7 dimensions.
Let W be a 7-dimensional real vector space, and Λ3W ∗the 35-dimensional vector
space of alternating multilinear 3-forms on W. Take Ω∈Λ3W ∗and v, w ∈W and
the interior products ι(v)Ω, ι(w)Ω∈Λ2W ∗. Then deﬁne BΩ: W ⊗W →Λ7W ∗by
BΩ(v, w) = −1
6ι(v)Ω∧ι(w)Ω∧Ω.
Since 2-forms commute this is symmetric in v, w. It is a symmetric bilinear form
on W with values in the one-dimensional space Λ7W ∗, so it deﬁnes a linear map
KΩ: W →W ∗⊗Λ7W ∗and we then have
det KΩ∈(Λ7W ∗)9.
Since the exponent 9 is odd, if det KΩ̸ = 0 then it deﬁnes this way an orientation on
W and, relative to this orientation we choose the positive root
(det KΩ)1/9 ∈Λ7W ∗.
We then have an inner product naturally deﬁned by Ω:
gΩ(v, w) = BΩ(v, w)(det KΩ)−1/9
and det K1/9
Ω
is its volume form.
Let w1, . . . , w7 be a basis of W and θ1, . . . , θ7 the dual basis of W ∗. For the 3-form
ϕ = (θ1∧θ2 −θ3 ∧θ4)∧θ5 +(θ1∧θ3 −θ4 ∧θ2)∧θ6 +(θ1∧θ4 −θ2 ∧θ3)∧θ7+θ4θ6θ7 (30)
an easy calculation gives the standard Euclidean metric
gϕ =
7
X
1
θ2
i
(31)
The stabilizer of ϕ in GL(7, R) therefore preserves a metric and so is compact. It is
(see [13]) the 14-dimensional Lie group G2: the metric and 3-form deﬁne the structure
constants of the multiplication of the imaginary octonions. Since
dim GL(7, R) −dim G2 = 49 −14 = 35 = dim Λ3W ∗
the form ϕ has an open orbit U ⊂Λ3W ∗. We call a form in this orbit positive.
29
Deﬁnition 4 Fix a basis vector ǫ ∈Λ7W ∗, and for a positive form Ωdeﬁne φ(Ω) ∈R
by
φ(Ω)ǫ = det K1/9
Ω
Note that since KΩis homogeneous of degree 3 in Ω, φ(Ω) is homogeneous of degree
3 × 7/9 = 7/3.
There is a formula for the invariant φ analogous to (16). Let ∗: Λ3W ∗→Λ4W ∗be
the Hodge star operator of the metric gΩ, then
Ω∧∗Ω= 6φ
(32)
This follows from consideration of the standard 3-form ϕ. As in [13], we have
∗ϕ
=
θ1 ∧θ2 ∧θ3 ∧θ4 −(θ1 ∧θ2 −θ3 ∧θ4) ∧θ6 ∧θ7 −(θ1 ∧θ3 −θ4 ∧θ2) ∧θ7 ∧θ5
−
(θ1 ∧θ4 −θ2 ∧θ3) ∧θ5 ∧θ6
We want to ﬁnd the derivative of φ : U →Λ3W ∗. The exterior product deﬁnes a
non-degenerate pairing
Λ3W ∗⊗Λ4W ∗→Λ7W ∗
and having ﬁxed ǫ ∈Λ7W ∗this deﬁnes an isomorphism
(Λ3W ∗)∗∼= Λ4W ∗.
Thus dφ takes values in Λ4W ∗. We have
Proposition 18 The derivative of φ is given by:
dφ( ˙Ω)ǫ = 7
18 ∗Ω∧˙Ω
where ∗: Λ3W ∗→Λ4W ∗is the Hodge star operator of the metric gΩ.
Proof: The group G2 which stabilizes Ωhas only one invariant in its action on Λ3W ∗,
namely the orthogonal projection onto Ω(see [13]). Thus, since ∗identiﬁes Λ3W ∗
and Λ4W ∗in an invariant way we can only have
dφ( ˙Ω) = C ∗Ω∧˙Ω
for some real number C, possibly dependent on Ω.
But taking ˙Ω= Ω, we have
C(∗Ω∧Ω) = dφ(Ω) = 7
3φ(Ω)
since φ is homogeneous of degree 7/3. From (32), C = 7/18.
✷
30
