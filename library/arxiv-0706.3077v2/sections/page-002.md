---
doc_id: arxiv-0706.3077v2
doc_title: "Exact solution of the Faddeev-Volkov model"
section_id: page-002
section_title: "Page 2"
section_number: null
pages: 2-2
source_pdf: arxiv-0706.3077v2.pdf
source_sha256: 9dbd98ab03230325
toc_source: undetermined
---
The main physical regimes of the model
(i) b> 0, and (ii) |b| = 1, Im(b2)> 0. (3)
correspond to real values of η. For the regime (i) it is
enough to consider the range 0 < b ≤ 1 (due to the
symmetry b ↔ b− 1).
Introduce the non-compact quantum dilogarithm [3],
ϕ (z) = exp
( 1
4
∫
R+i0
e− 2izw
sinh(wb)sinh(w/ b)
dw
w
)
= (−qe2πz b ; q2)∞
(−˜qe2πz b− 1
; ˜q 2)∞
, (4)
where (x, q)∞ =
∏ ∞
k=0
(1 − qkx). The product represen-
tation above is valid for Im( b2)> 0.
The Boltzmann weights Wθ (s) and Wθ (s) are deﬁned
as
Wθ (s) = 1
Fθ
e2ηθs ϕ (s + iηθ/π )
ϕ (s − iηθ/π ) , Wθ (s) = Wπ − θ (s),
(5)
whereθ ands stand for the rapidity and spin diﬀerences,
respectively. The normalization factor Fθ has the form
Fθ = eiη 2θ 2/π +iπ (1− 8η 2)/ 24 Φ(2 iηθ/π ). (6)
where
Φ(z) = exp
( 1
8
∫
R+i0
e− 2izw
sinh(wb) sinh(w/ b) cosh(2wη)
dw
w
)
= (q2e2πz b; q4)∞
(˜q 2e2πz b− 1
; ˜q 4)∞
(−qeπz/ (2η ); q 2)∞
(qeπz/ (2η ); q 2)∞
(7)
with q deﬁned in (2). The main properties of ϕ (z) and
Φ(z) are discussed in [10].
When the parameter b belongs to either of the regimes
(3), the Boltzmann weights Wθ (s) and Wθ (s) are real
and positive for 0 < θ < π and real s. They are
even functions of the variable s and decay exponentially,
Wθ (s) ≃ F − 1
θ e− 2ηθ |s|, when s → ±∞ . The weight
Wθ (s), considered as a function of θ at ﬁxed real s, is
analytic and non-zero in the strip 0 < Reθ<π .
The weights Wθ and Wθ satisfy several functional re-
lations: the duality relation
Wθ (s) =
∫
R
dx e2π ixs Wθ (x), (8)
the inversion relations,
lim
ε→ 0+
∫
R
dcW it+ε (a −c)W − it+ε (c −b) = δ(a −b),
Wθ (a −b)W− θ (a −b) = 1 , (9)
where t is real, and the star-triangle relation, Fig.3:
∫
R
dσ Wq− r (a −σ ) Wp− r (c −σ ) Wp− q (σ −b)
=Wp− q (c −a)Wp− r (a −b) Wq− r (c −b). (10)
·····················✕
q
·····················❑
r
·· ··· ······ ·· ··· ··· ··✲p
b c
a
=
·····················❑
r·····················✕
q
··· ··· ··· ··· ··· ·· ··· ·✲p
b c
a
FIG. 3: Star-triangle relation.
We used the inversion relation method [17, 18, 19] to
exactly calculate the partition function (1) in the thermo-
dynamic limit. The result is included in the normaliza-
tion of the of Boltzmann weights, so that the free energy
per edge,
βfedge = − lim
N →∞
N − 1 logZ = 0 , (11)
vanishes when the number of edges, N , tends to inﬁn-
ity (provided the boundary spins are kept ﬁnite). The
weights (5) attain their maximal values at s = 0. In the
quasi-classical regime (i), 0 < b < 1, the value of the
constantW π
2 (0) slowly interpolates between the values
W π
2 (0)
⏐⏐⏐
b=0
= e
G
π , W π
2 (s)
⏐⏐⏐
b=1
=
√
2, (12)
where G = 0. 915965... is the Catalan’s constant. The
s-dependence of the two-spin interaction energy E(s) =
− logW π
2 (s) is quadratic, E(s) −E(0) ≃ s2, for small s
and gradually becomes linear, E(s) ≃πη |s|, for large s.
The parameter b2 plays the role of the Planck constant.
The quasi-classical limit b → 0 (where the model reveals
remarkable connections with the discrete geometry) was
considered in [10]. It is worth mentioning some details
here. When b → 0 the weight function Wθ (s) acquires a
very narrow bell-shaped form and rapidly decays outside
the small interval |s| < b/θ . The partition function (1)
can be then calculated with saddle point method. It is
convenient to deﬁne θ = p − q and use rescaled spin
variables ρ = {ρ1,ρ 2,... }, given by ρi = 2π bσi. The
leading asymptotics of (5) reads
Wθ (ρ/ 2π b) = e− A(θ|ρ)/ 2π b2+O(b0) , b → 0 , (13)
where the function
A(θ|ρ) = 1
i
∫ ρ
0
logfθ(ξ)dξ , f θ(ξ) = 1 + eξ+iθ
eξ + eiθ (14)
