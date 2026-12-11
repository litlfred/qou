---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-008-33-the-dirichlet-problem
section_title: "The Dirichlet problem"
section_number: 3.3
pages: 8-9
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
A function f ∈ RV is said to be harmonic at v if ∆ f (v) = 0. By (1)
this simply means that f (v) is a weighted average of the values of f at the
neighboring vertices, where the weights are proportional to the c onductances.
A function is harmonic if it is harmonic at all vertices. On a ﬁnite
connected graph a harmonic function must be constant, since the kernel of
∆ consists of constant functions only.
Suppose B is a nonempty set boundary vertices and u is a function on
B. A function f onV which is harmonic on I =V \B and agrees with u on
B is said to be harmonic with Dirichlet boundary conditions on B.
Such functions satisfy a maximum principle : their maximum (and mini-
mum) values occur on B (because of the above observation about weighted
averages).
Given this fact it is not hard to see that, if B is nonempty, then ∆ B is
invertible: any function f in the kernel of ∆ B can be extended to a function
on V taking values zero on B; it is thus a harmonic function with Dirichlet
8
boundary conditions at B. By the maximum principle it must take its max-
imum and minimum on B, where it has value 0. Thus f must be identically
zero.
The Dirichlet problem is the problem of ﬁnding, for a given function u
onB, a function f onV which is equal to u onB and harmonic on I =V \B:
ﬁnd f satisfying
∆f (v) = 0 for v ∈V \B
f (v) = u(v) for v ∈B. (3)
The function f is called the harmonic extension of u. For ﬁnite networks
the solution to the Dirichlet problem is straightforward using invertib ility of
∆ B. Alternatively, the solution f is the function with boundary values u
and which minimizes the Dirichlet energy Q(f ). Convexity of Q implies that
there is a unique solution.
A function on G which is harmonic on I is a solution to the Dirichlet
problem with boundary B. Such a function is also called an equilibrium
potential.
