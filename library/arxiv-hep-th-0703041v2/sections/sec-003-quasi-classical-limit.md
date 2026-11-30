---
doc_id: arxiv-hep-th-0703041v2
doc_title: "Faddeev-Volkov solution of the Yang-Baxter Equation and Discrete Conformal Symmetry"
section_id: sec-003-quasi-classical-limit
section_title: "Quasi-classical limit"
section_number: null
pages: 11-13
source_pdf: arxiv-hep-th-0703041v2.pdf
source_sha256: 6afbc1890e524f7c
toc_source: outline
---
Consider the limit η → ∞ which corresponds to the quasi-classical limit of the model . The
parameter η becomes large when b → 0 or b → ∞ . For deﬁniteness assume b → 0, then
η ≃ (2b)−1. The weight function Wθ(s) acquires a very narrow bell-shaped form and rapidly
decays outside a small interval |s|<b/θ . The integral (22) can be then calculated with a saddle
point method. The asymptotic expansion of the Boltzmann wei ght (6) reads
Wθ
( ρ
2πb
)
= exp
{
− 1
2πb2A(θ|ρ) +B(θ|ρ) +O(b2)
}
, b → 0 , (28)
where
A(θ|ρ) = A(θ| −ρ) = 1
i
∫ ρ
0
log
( 1 + eξ+iθ
eξ + eiθ
)
dξ . (29)
Note that A(θ|ρ) ≥ 0. It is a smooth even function of ρ with the minimum value A(θ|0) = 0
reached at ρ = 0. It is simply related to the Euler dilogarithm function
A(θ|ρ) = iLi 2
(
−eρ−iθ
)
−iLi 2
(
−eρ+iθ
)
−θρ, Li 2(x) = −
∫ x
0
log(1 −x)
x dx . (30)
The constant term in (28) reads
B(θ|ρ) = − θ
2π
∂
∂θ A(θ|ρ) + 1
2π
∫ θ
0
zdz
sinz . (31)
Estimating the integral (22) for small b one gets
logZ = − 1
2πb2 A[ρ(cl)] + B[ρ(cl)] +O(b2) , (32)
where
A[ρ ] =
∑
(ij)∈E(G)
A
(
θ(ij) |ρi −ρj
)
(33)
and
B[ρ ] = − 1
2 log det
‖‖‖∂2A[ρ ]
∂ρi∂ρj
‖‖‖ +
∑
(ij)∈E(G)
B
(
θ(ij) |ρi −ρj
)
. (34)
Here we use rescaled spin variables ρ = {ρ1,ρ 2,... }, given by ρi = 2πbσi. The symbol ρ(cl)
denotes the stationary point of the action (33), deﬁned by th e classical equations of motion
∂A[ρ ]
∂ρi
⏐⏐⏐
ρ=ρ(cl)
= 0, i =∈Vint(G) . (35)
Explicitly, they read
∏
(ij)∈star(i)
eρj + eρi+iθ(ij)
eρi + eρj +iθ(ij)
= 1 , i =∈Vint(G) , (36)
11
Figure 10: A star four edges on the square lattice. The ψ-variables are placed in the sites of the
dual lattice, located in the shaded areas.
where the product is taken over the star of edges connected to the site i. These are the so-called
cross ratio equations [22]. They arise in connection with th e circle patterns [22], which will be
considered in the next section.
The cross ratio equations (36) are closely related to the Hir ota diﬀerence equation [23]. As
an illustration consider the case regular square lattice G shown in Fig. 1. A typical “star” of
four edges is shown in Fig. 10. The corresponding equation in (36) takes the form
( eρW + eρ+iθ
eρ + eρW +iθ
) ( eρN + eρ+iθ∗
eρ + eρN +iθ∗
) ( eρE + eρ+iθ
eρ + eρE +iθ
) ( eρS + eρ+iθ∗
eρ + eρS +iθ∗
)
= 1 , (37)
where θ = p −q and θ∗ = π −θ. Now place a purely imaginary variable ψi, 0 ≤ Imψi < 2π,
on every site i of the dual lattice. These sites are shown by black dots locat ed in shaded areas
in Figs. 10 and 11. Connect these new variables to the existin g variables ρi by the following
relations. Let ψN and ψS be the variables located above and below of a horizontal edge , as in
Fig. 11. Then, we require that
eψN −ψS = eρW + eρE +iθ
eρE + eρW +iθ . (38)
Similarly for a vertical edge,
eψE −ψW = eρN + eρS+iθ∗
eρS + eρN +iθ∗ ⇒ eρN −ρS = eψW + eψE +iθ
eψE + eψW +iθ . (39)
The consistency of these deﬁnitions across the lattice is pr ovided by (37). Note that the second
form of (39) is identical to (38) upon interchanging all ψ- and ρ-variables. Therefore it is natural
to associate this universal equation with every face of the g raph L∗ (there are two type of faces,
as shown in Fig. 9).
This the famous Hirota equation [23], which was the starting point of various considerations
in [24]. A special feature of the present case is that the ρ-variables are real ρ ∈ R, while the
ψ-variables are purely imaginary, |eψi| = 1.
12
Figure 11: Faces of the graph G∗ associated with the equations (38) and (39).
