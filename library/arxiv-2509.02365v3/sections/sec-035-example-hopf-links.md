---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-035-example-hopf-links
section_title: "Example: Hopf links"
section_number: null
pages: 52-55
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Next we compute Zψ
N in closed form for Hopf links. Unlike for boundary-parabolic representations
we see that Zψ
N depends on the choice of decoration, and studying this dependence leads to
Conjecture 2.
Let LH be the (positively linked, zero-framed) Hopf link and K1 one of its components. The
tangle diagram below is a presentation of (LH, K1). We can parametrize representations ρ of (the
exterior of) LH by choosing matrices g1, g2 ∈SL2(C) corresponding to meridians as
g1
g1g2g−1
1
g2
g−1
2 g1g2
It is clear that this is a well-deﬁned coloring of the closure if and only if g1 and g2 commute. If
they do, then there are eigenvectors v, w and eigenvalues m1, m2 with
vg1 = m−1
1 v
wg1 = m1w
vg2 = m−1
2 v
wg2 = m1w
6. State-sum description of the invariant and examples
52
28 If ρ is boundary-parabolic then v and w are
proportional and ρ = ˜ρ as decorated represen-
tations.
(Again we note the unfortunate inverse of Deﬁnition 2.3.) Fixing the decoration of the open
component to be [v] there are two choices for the decoration of the closed component. We call
these ρ and ˜ρ as in Figure 13. They have the same underlying SL2(C) representation but diﬀerent
decorations.28 Note that for ρ both crossings are pinched and for ˜ρ neither are. A log-decoration
for ρ is given by log-meridians µ1, µ2 with e2πiµi = mi. We choose a log-decoration for ˜ρ with
the same µ1 for the open component and a log-meridian ˜µ2 with e2πi˜µ2 = m−1
2 .
Proposition 6.7.
Zψ
N(LH, K1; ρ, µ1, µ2) = ω2µ1µ2−(N−1)(µ1+µ2+ 1
2 ) 
µ1 + 1
2
	
ω
(6.8)
Zψ
N(LH, K1; ˜ρ, µ1, ˜µ2) = ω−2µ1 ˜µ2+(N−1)(µ1+˜µ2+ 1
2 ) 
µ1 + 1
2
	
ω
(6.9)
where
{λ}ω := ωNλ −ω−Nλ
ωλ −ω−λ
.
⌟
As observed in Section 5.5 this shows that Zψ
N is invariant under an appropriately-deﬁned
change of decoration. We conjecture this holds in general.
Computation for ρ. Because both crossings are pinched we can choose a shadow-coloring so
that they are E-nilpotent as in Lemma 7.6. We can therefore work in the highest-weight basis
{v(µi −k) | k = 0, . . . N −1}. In this basis the braiding coeﬃcients are given by equation (7.7):
cn3n4
n1n2 = δn3+n4
n1+n2ωn′
1(n2−2µ2)+µ1µ2
ω−2µ2; ω

n2 (ω; ω)n1
(ω−2µ2; ω)n4 (ω; ω)n4−n2 (ω; ω)n3
Assign indices to the bases of each vector space as
n1
n2
n3
n4
n5
n6
Because we are working in a highest-weight basis it suﬃces to ﬁnd the coeﬃcient n1 = n5 = 0
and the pivotal structure imposes n6 = n2. Since (ω; ω)−1
l
is 0 if l < 0 the braiding matrix of
the second crossing forces n3 = 0. Now the δ function in the matrix of the ﬁrst crossing gives
n2 = n4, so writing c(1) and c(2) for the matrix coeﬃcients of the two crossings we compute
Zψ
N(LH, K1; ρ, µ1, µ2)
=
N−1
X
n=0
c(1)0,n
0,nc(2)n,0
n,0ω−(N−1)(µ2−n)
=
N−1
X
n=0
ω−(N−1)(µ2−n)
ω−2µ2; ω

n (ω; ω)0
(ω−2µ2; ω)n (ω; ω)0 (ω; ω)n
ωn(0−2µ1)
ω−2µ1; ω

n (ω; ω)n
(ω−2µ1; ω)0 (ω; ω)0 (ω; ω)n
=
N−1
X
n=0
ω−(N−1)µ2ω−n(1+2µ1)
6. State-sum description of the invariant and examples
53
Here the factor of K−(N−1)(µ2−n) comes from the downward-oriented evaluation map. The
conclusion follows from elementary algebra and
1 −ωNγ
1 −ωγ
=
N−1
X
n=0
ωnγ.
Computation for ˜ρ. Choose an admissible shadow u for the topmost region and compute the
segment parameters of the diagram. It is not hard to see that they are given by
b
bz/m1
bm2
bz
b
for
b = −ve2
vu and z = vu
ve2
we2
wu .
Here z is the shape parameter of the north tetrahedron of the left-hand crossing. Choosing β, ζ
with e2πiβ = b, e2πiζ = z we can assign the state-sum log-parameters as
β
β + ζ −µ1 + n2
β −˜µ2 + n3
β + ζ + n4
β
β + ζ −µ1 + n2 + 1 −N
Writing
ζW = ζ −2µ2
ζS = ζ + 2˜µs −2µ1
ζE = ζ + 2˜µ2
the associated state sum is
(6.10)
ω−6µ1 ˜µ2
N 2
N−1
X
n2,n2,n4=0
φ(ζ + n4) φ(−ζ −n4)
eφ(ζW + n2) φ(−ζW −n2 + N −1)
× φ(ζS + n3 −n2) φ(−ζS −n3 + n2 + N −1)
φ(ζE + n4 −n3) eφ(−ζE −n4 + n3)
× ω2µ1n3+˜µ2(2n2−2n4+1−N)
