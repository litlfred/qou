---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-019-52-g2-structures
section_title: "G2-Structures"
section_number: 5.2
pages: 31-33
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Recall, that geometrically G2 is deﬁned to be the Lie group acting on R7 and pre-
serving the 3-form
5.2.1
ϕ = α1∧α2∧α3+α1∧(α4∧α5−α6∧α7)+α2∧(α4∧α6−α7∧α5)+α3∧(α4∧α7−α5∧α6),
where {αi}7
i=1 is a ﬁxed orthonormal basis of the dual of R7. A G2 structure on a 7-
manifold M is, by deﬁnition, a reduction of the structure group of the tangent bundle to
G2. This is equivalent to the existence of a global 3-form ϕ ∈Ω3(M) which may be written
locally as 5.2.1. Such a 3-form deﬁnes an associated Riemannian metric, an orientation
class, and a spinor ﬁeld of constant length. The following terminology is due to Gray [Gra
2]:
Definition 5.2.2: Let (M, g) be a complete 7-dimensional Riemannian manifold. We say
that that (M, g) has weak holonomy G2 if there exist a global 3-form ϕ ∈Ω3(M) which
locally can be written in terms of a local orthonormal basis as in 5.2.1, and dϕ = c ⋆ϕ,
where ⋆is the Hodge star operator associated to g and c is a constant whose sign is ﬁxed
by an orientation convention.
The equation dϕ = c ⋆ϕ implies that ϕ is ‘nearly parallel’ in the sense that only a 1-
dimensional component of ∇ϕ is diﬀerent from zero [Fe-Gra]. Thus, a weak holonomy G2
structure is sometimes called a nearly parallel G2 structure. The case of c = 0 is somewhat
special. In particular, it is known [Sal 4] that the condition dϕ = 0 = d ⋆ϕ is equivalent
to the condition that ϕ be parallel, i.e., ∇ϕ = 0 which is equivalent to the condition that
the metric g has holonomy group contained in G2. For a discussion of this very interesting
and very diﬃcult case, see the article by D. Joyce in this volume. The following theorem
provides the connection with the previous discussion on Killing spinors [B¨ar]
Theorem 5.2.3: Let (M, g) be a complete 7-dimensional Riemannian manifold with weak
holonomy G2. Then the holonomy group Hol(¯g) of the metric cone (C(M), ¯g) is contained
in Spin(7). In particular, C(M) is Ricci-ﬂat and M is Einstein with positive Einstein
constant λ = 6.
Remark 5.2.4: The sphere S7 with its constant curvature metric is isometric to the
isotropy irreducible space Spin(7)/G2. The fact that G2 leaves invariant (up to constants)
a unique 3-form and a unique 4-form on R7 implies immediately that this space has weak
holonomy G2.
31
Definition 5.2.5: Let (M, g) be a complete 7-dimensional Riemannian manifold. We say
that g is a proper G2-metric if Hol(¯g) = Spin(7).
Theorem 5.2.6: Let (M 7, g) be a complete simply-connected Riemannian spin manifold
of dimension 7 admitting a non-trivial Killing spinor with α > 0 or α < 0. Then there are
four possibilities:
(i) (M, g) is of type (1, 0) and it is a proper G2-manifold,
(ii) (M, g) is of type (2, 0) and it is a Sasakian-Einstein manifold, but (M, g) is not 3-
Sasakian,
(iii) (M, g) is of type (3, 0) and it is 3-Sasakian,
(iv) (M, g) = (S7, gcan) and is of type (8, 8).
Conversly, if (M, g) is a compact simply-connected proper G2-manifold then it carries
a Killing spinor with α > 0. If (M, g) is a compact simply-connected Sasakian-Einstein
7-manifold which is not 3-Sasakian then M carries 2 linearly independent Killing spinors
with α > 0. Finally, if (M, g) is a 3-Sasakian 7-manifold, which is not of constant curvature,
then M carries 3 linearly independent Killing spinors with α > 0.
Remark 5.2.7 The four possibilities of the Theorem 5.2.6 correspond to the sequence of
inclusions
Spin(7) ⊃SU(4) ⊃Sp(2) ⊃{id}.
All of the corresponding cases are examples of weak holonomy G2 metrics. If we exclude
the trivial case when the associated cone is ﬂat, we have three types of the weak holonomy
G2 geometries. Following [F-K-M-S] we use the number of linearly independent Killing
spinors to classify the types of weak holonomy G2 geometries. We call these type I, II,
and III corresponding to cases (i), (ii), and (iii) of Theorem 5.2.6, respectively.
Remark 5.2.8 In the case π1(M)̸ = 0, then M is either a spin spherical space form or
Hol(¯g) equals to SU(4), SU(4)>⊳Z2, Sp(2), or Spin(7) of type (2, 0), (1, 0), (3, 0), (1, 0),
respectively. Hence, we have just one more possible geometry for M [Wan 3]. Note that
in the case Hol(¯g) = SU(4)>⊳Z2, the cone C(M) is not K¨ahler so that M cannot be
Sasakian, but it is locally so.
Recall that S7, regarded as the space Sp(2)/Sp(1) and ﬁbering over S4, admits a
‘squashed’ Einstein metric which does not have constant curvature. This metric also has
weak holonomy G2 since the associated cone metric has holonomy equal to Spin(7) and
therefore S7 with this metric is a proper G2-manifold. We can generalize this example to
get [G-Sal, F-K-M-S]:
Theorem 5.2.9: Let (S, g) be a 7-dimensional 3-Sasakian manifold. Then the metric g
has weak holonomy G2. Moreover, the second Einstein metric g′ given by Theorem 2.4.2
has weak holonomy G2. In fact g′ is a proper G2 metric.
Proof: For the second Einstein metric g′ we have three mutually orthonormal 1-forms
α1 =
√
tη1,
α2 =
√
tη2,
α3 =
√
tη3, where t is the parameter of the canonical variation
discussed in section 2.4. Let {α4, α5, α6, α7} be local 1-forms spanning the annihilator of
V3 in T ∗S such that
¯Φ1 = 2(α4 ∧α5 −α6 ∧α7),
¯Φ2 = 2(α4 ∧α6 −α7 ∧α5),
¯Φ3 = 2(α4 ∧α7 −α5 ∧α6).
32
Then the set {α1, · · ·α7} forms a local orthonormal coframe for the metric g′. In terms of
the 3-forms Υ and Θ of 4.2.2 we have ϕ = 1
2
√
tΘ +
√
t
3Υ. One easily sees that this is of
the type of Equation 5.2.1 and, therefore, deﬁnes a compatible G2-structure. Moreover, a
straightforward computation gives
dϕ = 1
2
√
tΩ+
√
t(t + 1)dΥ,
⋆ϕ = −1
2tdΥ −1
24Ω.
Thus, dϕ = c ⋆ϕ is solved with
√
t = 1/
√
5, and c = −12/
√
5. So g′ has weak holonomy
G2. That g′ is a proper G2 metric is due to [F-K-M-S]. The idea is to use Theorem 5.2.6.
Looking at the four possibilities given in that theorem, we see that it suﬃces to show that
g′ is not Sasakian-Einstein. The details are in [F-K-M-S].
Examples 5.2.10: 3-Sasakian 7-manifolds are plentiful and examples will be discussed
in next section. These give, by Theorem 5.2.9, many examples of type I and type III ge-
ometries. Examples of simply-connected type I geometries that do not arise via Theorem
5.2.9 are the homogeneous Aloﬀ-Wallach spaces Nk,l = SU(3)/T 1
k,l, with gcd(k, l) = 1 and
(k, l)̸ = (1, 1) [C-M-Sw, B-G-F-K] together with the homogeneous real Stiefel manifold
SO(5)/SO(3) [Bry].
All the known type II geometries are the 3 homogeneous exam-
ples from the list of Corollary 3.1.3(iii) (not 3-Sasakian) and the inhomogeneous simply-
connected circle bundles over Pk × CP1, where Pk is the del Pezzo surface with 2 < k < 9
[F-K-M-S]. Actually, N1,1 has three Einstein metrics. One is 3-Sasakian and is denoted by
S(1, 1, 1) in section 7.4 below. The second is the proper G2 metric of Theorem 5.9, while
the third Einstein metric also has weak holonomy G2 most likely of type I but we could
not positively exclude type II as a possibility [C-M-Sw].
