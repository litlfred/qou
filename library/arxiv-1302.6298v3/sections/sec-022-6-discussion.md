---
doc_id: arxiv-1302.6298v3
doc_title: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆"
section_id: sec-022-6-discussion
section_title: "Discussion"
section_number: 6
pages: 21-22
source_pdf: arxiv-1302.6298v3.pdf
source_sha256: ea50f3161eece08c
toc_source: outline
doc_brief: "A Common Structure in PBW Bases of the Nilpotent Subalgebra of Uq(g) and Quantized Algebra of Functions ⋆ — For a finite-dimensional simple Lie algebra g, let U + q (g) be the positive part of the"
---
In view of Proposition 2 it is natural to expect that the map defined on generators of U +
q (g)
as ei↦→ ηi := σiei/σi extends to an algebra homomorphism from U +
q (g) to Aq(g)S, namely,
ηi satisfies q-Serre relations. In fact, it is true not only for rank 2 cases but also for any g.
Theorem 6. In Aq(g)S the following relation holds for any i, j (i⁄=j):
1−aij∑
r=0
(−1)rη(r)
i ηjη(1−aij−r)
i = 0.
Proof. By relabeling of Dynkin indices we can assume i = 1, j = 2. Set τi =σiei for i = 1, 2.
Then from Proposition 1 we have
σiτi =qiτiσi, i = 1, 2, σ iτj =τjσi, i,j = 1, 2; i⁄=j. (43)
Using (12) with these relations one verifies
ηr
1η2ηs
1 =q(r+s)(r+s−1)/2
1
(
τr
1τ2τs
1
)
/
(
σr
1σ2σs
1
)
.
Here we have set s = 1−a12−r. Recalling that σ1 and σ2 commute with each other, we can
reduce the claim to showing
Z :=
1−a12∑
r=0
(−1)rτ (r)
1 τ2τ (s)
1 = 0.
Note that the right (resp. left) weight of Z is (1−a12)(ϖ1−α1) + (ϖ2−α2) (resp. w0((1−
a12)ϖ1 +ϖ2)). The two weights are not related by the longest element w0∈ W . Hence if we
show fiZ = Zfi = 0 for any i, we can conclude Z = 0 by the remark after Lemma 1. The
properties fiZ = 0 for any i and Zfi = 0 for i⁄= 1, 2 are trivial.
First we show Zf2 = 0. We have
(
τr
1τ2τs
1
)
f2 =τr
1 (τ2f2)
(
τ1k−1
2
)s =τr
1σ2(βτ1)s =βsτr+s
1 σ2,
where β =q−⟨h2,ϖ1−α1⟩
2 =qa21
2 =qa12
1 and we have used (43). Hence,
Zf2 =
( ∑
r+s=1−a12
(−q−a12
1 )s
[r]1![s]1!
)
(−τ1)1−a12σ2 = 0.
In the last equality we have used the following formula:
m∑
i=0
(−z)i
[m
i
]
=
m∏
j=1
(
1−zq2j−m−1)
,
where
[m
i
]
= [m]!/([i]![m−i]!).
22 A. Kuniba, M. Okado and Y. Yamada
Next, we show Zf1 = 0.
(
τr
1τ2τs
1
)
f1 =
r∑
i=1
τr−i
1 σ1
(
τ1k−1
1
)i−1(
τ2k−1
1
)(
τ1k−1
1
)s +τr
1τ2
s∑
i=1
τs−i
1 σ1
(
τ1k−1
1
)i−1
=
r∑
i=1
δγi−1−sτr−1
1 τ2τs
1σ1 +
s∑
i=1
γi−1τr
1τ2τs−1
1 σ1,
where constants γ, δ are determined by σ1
(
τ1k−1
1
)
= γτ1σ1, σ1
(
τ2k−1
1
)
= δτ2σ1 and hence we
haveγ =q1q−⟨h1,ϖ1−α1⟩
1 =q2
1, δ =q−⟨h1,ϖ2−α2⟩
1 =qa12
1 . Then, we obtain
Zf1 =
∑
r+s=1−a12
(−1)r
[r]1![s]1!
( r∑
i=1
δγi−1+sτr−1
1 τ2τs
1σ1 +
s∑
i=1
γi−1τr
1τ2τs−1
1 σ1
)
=
∑
r+s=1−a12
(−1)r
[r]1![s]1!
(
δγs 1−γr
1−γ τr−1
1 τ2τs
1σ1 + 1−γs
1−γ τr
1τ2τs−1
1 σ1
)
=
∑
r+s=1−a12
(
−(−1)r−1qs
1τ (r−1)
1 τ2τ (s)
1 + (−1)rqs−1
1 τ (r)
1 τ2τ (s−1)
1
)
σ1 = 0
as desired. ■
Remark 1. The special case w = w0 of [26, Theorem 3.7] gives Theorem 6 here. Moreover
[26, Theorem 3.7] also shows that U +
q (g) is isomorphic to an explicit subalgebra of Aq(g)S. We
would like to thank the referee for pointing this out and for giving helpful comments.
It will be interesting to investigate it further in the light of the quantum cluster algebra which
has been recognized as a fundamental structure in the quantized algebra of functions [6]. The
representations via multiplication on PBW bases also play a fundamental role in the study of
the positive principal series representations and modular double [7].
In this paper we have not discussed the analogue of the tetrahedron and 3D reflection equa-
tions for general g. However, from our proof of Theorem 5, we expect that the basic constituents
are R and K only, and their compatibility condition is reduced to the rank 2 cases (2) and (3).
Acknowledgments
The authors thank Ivan C.H. Ip, Anatol N. Kirillov, Toshiki Nakashima and Masatoshi Noumi
for communications. They also thank one of the referees for drawing attention to the referen-
ces [9, 26]. This work is supported by Grants-in-Aid for Scientific Research No. 23340007,
No. 24540203, No. 23654007 and No. 21340036 from JSPS.
