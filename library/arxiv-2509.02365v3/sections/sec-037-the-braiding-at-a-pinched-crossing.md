---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-037-the-braiding-at-a-pinched-crossing
section_title: "The braiding at a pinched crossing"
section_number: null
pages: 55-58
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
By deﬁnition, a shadow-coloring
7. The pinched limit
55
g1, [v1], m1
g2, [v2], m2
u
of a crossing (of either sign) is pinched if [v1] = [v2] as subspaces of C2 (i.e. as points of CP1). At
any pinched crossing the segment parameters are given by
b
m1b
m2b
b
for some b ∈C×. As a consequence the arguments of the quantum dilogarithms in the braiding
kernels (5.14,5.15) lie in Z where the poles and zeros of φ are.
Given log-meridians µ1 and µ2 we are lead to consider the braiding matrix coeﬃcients
ˆcn3n4
n1n2 := Ω+
N(µ1, µ2|β + n1, β + µ1 + n2, β + µ2 + n3, β + n4)
corresponding to the diagram state
β + n1
β + µ1 + n2
β + µ2 + n3
β + n4
Here β is some logarithm of b. The ˆcn3n4
n1n2 are independent of it. We need to compute them by
taking the limit of the meromorphic function Ω+
N. For an integer n, write {n}N for the unique
integer with
0 ≤{n}N < N and n ≡{n}N
mod NZ
and set
γN(n) := n −{n}N
N
.
Theorem 7.1 ([MR25, Theorem 6.5]). With respect to the bases above the matrix coeﬃcients of the
braiding at a positive, pinched crossing are
(7.1)
ˆcn3n4
n1n2 = 1
N θn3n4
n1n2An3n4
n1n2
× ωµ1(n3−n1)−µ2(n4−n2)+n2−n1
×
φ({n4 −n1}N) φ({n2 −n3}N)
φ({n4 −n3}N) φ({n2 −n1 −1}N).
where
(7.2)
θn3n4
n1n2 =
(
1
{n4 −n3}N + {n2 −n3}N −{n4 −n3}N −{n2 −n1 −1}N = 1
0
otherwise
and
(7.3)
An3n4
n1n2 =
aW
m1aN
(aW/m1aN)γN(n2−n1−1)(m2aE/aN)γN(n4−n3)
(m2aS/m1aN)γN(n2−n3)
in terms of the region parameters of the pinched crossing.
⌟
7. The pinched limit
56
Proof. Quasi-periodicity of φ gives
φ(ζ + n) = φ(ζ + {n}N) (1 −ωNζ)−γN(n)
so we can write the braiding kernel of a generic crossing as
(7.4)
Ω+
N(µ|β) = 1
N
φ
ζ0
N + {n4 −n1}N

φ
ζ0
S + {n2 −n3}N

φ(ζ0
E + {n4 −n3}N) φ(ζ0
W + {n2 −n1 −1}N)
× ωµ1(β3−β1)+µ2(β2−β4)−µ1µ2−(N−1)(ζ0
W +n2−n1)
× (z1
E)γN(n4−n3)(z1
W)γN(n2−n1+N−1)
(z1
N)γN(n4−n1)(z1
S)γN(n2−n3)
where ζ0
N = β4 −β1 and so on are the ﬂattening parameters (4.6–4.9) and the z1
j are the shape
parameters (2.11–2.14). Since γN(k + N) = 1 + γN(k) the last line of the right-hand side of (7.1)
can be expanded as
(7.5)
K1+γN(n4−n3)+γN(n2−n1−1)−γN(n4−n1)−γN(n2−n3)
× aW
m1
(aW/m1)γN(n2−n1−1)(aEm2)γN(n2′−n1′)
(aSm2/m1)γN(n2−n1′)(aN)γN(n2′−n1)
where K = aN/(1 −b4/b1).
Now take the pinched limit, which means that each ζ0
j →0 and the aj are ﬁxed by the coloring
of the diagram. The only potentially singular term is the power of K which has a zero of order
1 + γN(n2′ −n1′) + γN(n2 −n1 −1) −γN(n2′ −n1) −γN(n2 −n1′)
As in the proof of [MR25, Theorem 5.6(a)] one can argue that this quantity is never negative, so
there are no poles. When it is positive the matrix coeﬃcient is zero, which gives the condition in
(7.2). The other terms in equation (7.5) give (7.3) after some rearranging. It is clear that the ﬁrst
two lines of the right hand side of (7.4) give the remaining terms in (7.1).
Corollary 7.2. The braiding maps are holomorphic sections of a complex vector bundle of Uω-
intertwiners over the space of admissible colorings of a crossing.
⌟
Proof. Their matrix coeﬃcients Ω±
N are meromorphic functions of the local coordinates βi, µj.
The theorem above says that the poles of the quantum dilogarithms deﬁning Ω±
N cancel at every
admissible coloring, so in fact they are holomorphic.
In practice it is usually inconvenient to work directly with the matrix coeﬃcients (7.1) because
of the complicated cutoﬀterm (7.2). If we choose an appropriate shadow coloring we can instead
work in a highest weight basis.
Deﬁnition 7.3. We say that ΓN(a, b, µ) is E-nilpotent if a = ωNµ so that E acts nilpotently. We
say a shadow-colored crossing is E-nilpotent if the modules assigned by Zψ
N are all E-nilpotent.
It is elementary to see that
g1, [v1], m1
g2, [v2], m2
u
7. The pinched limit
57
is E-nilpotent if and only if g1u = m1u and g2u = m2u (i.e. u is a simultaneous left eigenvector
with the appropriate eigenvalues). In this case it is also an eigenvector of g1 ◁g2 and g1 ◁−1 g2 so
we have uW = m1uN, uE = m2uN, and uS = m1m2uN. Thus at any E-nilpotent crossing the
region parameters are
aW = aNm1,
aE = aNm2,
aS = aNm1m2.
(7.6)
If g1 and g2 commute they have a common right eigenspace and there is an E-nilpotent shadow
coloring. Such a crossing is necessarily pinched.
Theorem 7.4 ([MR25, Theorem 5.9]). Let X be an E-nilpotent, pinched crossing with braiding
Zψ
N(X) : ΓN(m1, b1, µ1) ⊗ΓN(m2, b2, µ1) →ΓN(m2, b4, µ2) ⊗ΓN(m1, b3, µ1)
Each module has a highest-weight basis v(µi) , . . . , v(µi −(N −1)) in terms of the vectors (5.3).
The matrix coeﬃcients
Zψ
N(X) (v(µ1 −n1) ⊗v(µ1 −n4)) =
N
X
n3n4=0
cn3,n4
n1n2 v(µ2 −n4) ⊗v(µ1 −n3)
of the braiding with respect to this basis are
(7.7)
cn3n4
n1n2 = δn3+n4
n1+n2ωn′
1(n2−2µ2)+µ1µ2
ω−2µ2; ω

n2 (ω; ω)n1
(ω−2µ2; ω)n4 (ω; ω)n4−n2 (ω; ω)n3
⌟
The proof of this theorem is an involved computation using terminating q-series. It can be
understood as taking discrete Fourier transform, since the bases |β⟩and v(µ) are related by
v(µ) =
N−1
X
k=0
ω(β+k)µ |β + k⟩
At µ1 = µ2 = N −1/2 the matrix (7.1) recovers Kashaev’s R-matrix [Kas95], while (7.7) is the
braiding matrix deﬁning the Nth colored Jones polynomial at q = ω. This equivalence was ﬁrst
shown by Murakami and Murakami [MM01].
