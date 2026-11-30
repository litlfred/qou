---
doc_id: arxiv-hep-th-0703041v2
doc_title: "Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry"
section_id: sec-001-the-faddeev-volkov-model
section_title: "The Faddeev-Volkov model"
section_number: null
pages: 3-6
source_pdf: arxiv-hep-th-0703041v2.pdf
source_sha256: 6afbc1890e524f7c
toc_source: outline
---
the Conclusion. In Appendix A we discuss some implications o f the star-triangle equation and
Z-invariance to the circle patterns and volumes of polyhedra in the Lobachevskii 3-space. The
Appendix B contains useful information on the special funct ions used in this paper.
2 The Faddeev-Volkov model
Consider an Ising-type model on the square lattice, shown in Fig.1. Each site i of the lattice is
assigned with a spin variable σi ∈ R, taking continuous real values. Two spins a and b interact
only if they are adjacent (connected with an edge of the latti ce). Typical horizontal and vertical
edges are shown in Fig.2. The corresponding Boltzmann weigh ts are parametrized through the
······························································■
q
······························································■
q
······························································■
q
······························································■
q······························································✒
p
······························································✒
p
······························································✒
p
······························································✒
p
Figure 1: The square lattice (solid lines) and its medial lattice (dashed lines).
so-called “rapidity variables” p and q associated with the oriented dashed lines in Fig.1. In our
case the weights depends only on the spin and rapidity diﬀeren cesa −b and p −q, where a and
b are the spins at the ends of the edge. We will denote them as Wp−q(a −b) and Wp−q(a −b)
for the horizontal and vertical edges, respectively.
The partition function is deﬁned as
Z =
∫ ∏
(i,j)
Wp−q(σi −σj)
∏
(k,l)
Wp−q(σk −σl)
∏
i
dσi . (3)
where the ﬁrst product is over all horizontal edges ( i,j ), the second is over all vertical edges
(k,l ). The integral is taken over all the interior spins; the boun dary spins are kept ﬁxed.
Explicit expressions for the Boltzmann weights contain two special functions. The ﬁrst one,
ϕ(z) def= exp
( 1
4
∫
R+i0
e−2izw
sinh(wb)sinh(w/b)
dw
w
)
, (4)
3
p q
ba
Wp− q(a −b)
............................................ p q
b
a
Wp− q(a −b)
.............................................
✒■ ✒■
Figure 2: Typical horizontal and vertical edges and the corresponding Bolt zmann weights.
is the Barnes double-sine function [30]. It was introduced t o this ﬁeld in [3] as the non-compact
version of the quantum dilogarithm [31]. The second functio n has no special name,
Φ(z) def= exp
( 1
8
∫
R+i0
e−2izw
sinh(wb) sinh(wb−1) cosh(w(b +b−1))
dw
w
)
, (5)
but previously appeared [32] in the context of the quantum si nh-Gordon model. The properties
of these functions are brieﬂy summarized in the Appendix B.
The Boltzmann weights Wθ (s) and Wθ (s) are deﬁned as
Wθ (s) def= 1
Fθ
e2ηθs ϕ(s + iηθ/π)
ϕ(s − iηθ/π) , Wθ (s) def= Wπ−θ(s), (6)
where θ and s stand for the rapidity and spin diﬀerences, respectively, an d the parameter η
reads
η = (b +b−1)/2 . (7)
The normalization factor Fθ has the form
Fθ
def= eiη2θ2/π+iπ(1−8η2)/24 Φ(2 iηθ/π). (8)
The positivity requirement for the Boltzmann weights (poin t (b) below) singles out two diﬀerent
regimes
(i) b> 0, or (ii) |b| = 1, Im(b2)> 0. (9)
The following consideration apply to either of these cases. Note that due to the symmetry
b ↔b−1, for the regime (i) it is enough to consider the range 0 <b ≤ 1. The weights (6) possess
the following key properties:
(a) Symmetry: Wθ(s) and Wθ(s) are even functions of s. The deﬁnition (6) implies
Wθ (s) = Wπ−θ(s). (10)
(b) Positivity: when the parameter b belongs to either of the regimes (9) the functions Wθ (s)
andWθ(s) are real and positive for 0 <θ<π and real s . They have no zeros and poles on
the real axis of s.
(c) Asymptotics:
Wθ (s) ≃ F −1
θ e−2ηθ|s|
(
1 +O(e−2πβ|s|)
)
, s → ±∞ . (11)
where β = min(Reb, Reb−1).
4
(d) Star-triangle relation:
∫
R
dσWq−r (a−σ)Wp−r (c−σ)Wp−q (σ−b) = Wp−q (c−a)Wp−r (a−b)Wq−r (c−b). (12)
(e) Inversion relations:
Wθ (a −b)W−θ (a −b) = 1 , lim
ε→0+
∫
R
dcW it+ε (a −c)W −it+ε (c −b) = δ(a −b), (13)
where t is real.
(f) Self-duality:
Wθ (s) =
∫
R
dx e2πixs Wθ (x). (14)
(g) Initial conditions:
Wθ(s) = 1 + O(θ) and Wθ(s) = δ(s) + O(θ) as θ → 0, (15)
where δ(s) is the δ-function.
The normalization factor Fθ is the “minimal” solution of the inversion and crossing symm etry
relations, [33–35]
FθF−θ = 1 , Fθ
Fπ−θ
= e−2iη2θ(π−θ)/π+iπ(1+4η2)/12 ϕ
( 2iηθ
π − iη
)
, (16)
in the sense that it does not have poles and zeroes in the strip −π < Reθ < π; it is real and
positive for real −π <θ<π , and has a simple pole at θ =π and a simple zero at θ = −π. Note
also that F0 = 1. Equation (14) is a consequence of (B.8) and the second rel ation in (16).
Let N be the total number of edges on the lattice. In the thermodyna mic limit, when N is
large, the partition function grows as
logZ = −fbulkN −fboundary
√
N +O(1), N → ∞, (17)
where the ﬁrst and second terms describe the bulk and boundar y contributions to the free energy.
The inversion relation arguments of [33–35] imply that with our normalization of Boltzmann
weights (6) the bulk free energy for the system (3) vanishes exactly
−fbulk = lim
N →∞
1
N logZ = 0 (18)
Thus, log Z can only grow linearly in the number of boundary edges, which is O(
√
N ). Here
we assume that the boundary spins are kept ﬁnite in the limit N → ∞, otherwise (18) will not
hold.
The weights (6) attain their maxima at s = 0. In the quasi-classical domain 0 < b≤ 1 the
constantW π
2
(0) slowly varies between the values
W π
2
(0)
⏐⏐⏐
b=0
= e
G
π = 1.3385..., W π
2
(0)
⏐⏐⏐
b=1
=
√
2 = 1.4142..., (19)
where G = 0.915965... is the Catalan’s constant. When the parameter b on the unit circle this
constant monotonically increases as arg( b) varies from 0 to π/2 and diverges when b →i,
W π
2
(0) ≃ (2πη)−1/2 Γ( 1
4 )
Γ( 3
4 ) +O
(
η1/2
)
, b →i . (20)
Other properties of the Faddeev-Volkov model are considere d in a separate publication [36].
5
