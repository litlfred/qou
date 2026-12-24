---
doc_id: arxiv-2305.18229v1
doc_title: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts"
section_id: sec-050-generating-function-for-the-shifts
section_title: "Generating Function for the Shifts"
section_number: null
pages: 60-61
source_pdf: 2305.18229v1.pdf
source_sha256: 5436037262882357
toc_source: outline
doc_brief: "Dynamical Symmetries of the H Atom, One of the Most Important Tools Of Modern Physics: SO(4) to SO(4,2), Background, Theory, and Use in Calculating Radiative Shifts — Understanding the hydrogen atom"
---
We can derive a generating function for the shifts for any eigenstate characterized by N and L
if we multiply Eq. 297 by N4eβN and sum over all N, N≥ L + 1. To simplify the right side of the
resulting equation we use the fact that the O(2,1) algebra of Γ0, Γ4, and S closes. We can compute the
sum on the right hand side:
∞
∑
N=L+1
e−βN MNL =
∞
∑
N=L+1
(NL|e−j·ψ|NL ). (303)
where
e−j·ψ≡ e−βΓ0e−sΓn(ξ). (304)
We perform a j transformation (which leaves the trace invariant) such that
e−j·ψ→ e−j3ψ = e−Γ0ψ (305)
so ∞
∑
N=L+1
e−βN MNL =
∞
∑
N=L+1
(NL|e−j3ψ|NL ) =
∞
∑
N=L+1
e−Nψ (306)
= e−ψ(L+1)
1− e−ψ . (307)
In order to find a particular MNL we must expand the right hand side of the equation in powers of e−β
and equate the coefficients to those on the left hand side. First we need an equation for e−ψ. This can
be obtained using the isomorphism between j and the Pauli σ matrices:
(Γ4, S, Γ0)→ (j1, j2, j3)→ ( i
2 σ1, i
2 σ2, 1
2 σ3) (308)
Using the formula
e
i
2 sn·σ = cos s
2 + in· σ sin s
2 (309)
where|n| = 1, we find
cosh ψ
2 = cosh β
2 cosh s
2 + sinh β
2 sinh s
2 cosh ϕ. (310)
We can rewrite this equation in a form easier for expansion
e+ 1
2 ψ = de
1
2 β + be− 1
2 β− e− 1
2 ψ (311)
where
d = cosh s
2 + sinh s
2 cosh ϕ
b = cosh s
2− sinh s
2 cosh ϕ . (312)
Let β become very large and iterate the equation for e− 1
2 ψ to obtain the result
e−ψ = Ae−β
h
1 + A1e−β + A2e−2β + . . .
i
(313)
Symmetry 2023, 00, 0 61 of 68
where
A = A0 = 1
d2
A1 =−
 2
d

b− d−1

A2 = 3d−2

b− d−1
2
− 2−2

b− d−1

...
(314)
Note b− d−1 =−d−1 sinh2 s
2 sinh2 ϕ.
