---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-004-23-characteristic-polynomials
section_title: "Characteristic polynomials"
section_number: 2.3
pages: 5-7
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
To a network on an annulus we can associate a polynomial P (z) which is
the determinant of the line-bundle Laplacian ∆ for a ﬂat line bundle with
monodromy z ∈ C∗ around a generator of the homology of the annulus.
One can think of this as the determinant of the Laplacian acting on th e
space of z-quasiperiodic functions: “locally deﬁned” functions whose values
1The loop-erased random walk between a and b is deﬁned as follows: talk a simple
random walk from a stopped when it reaches b, and then erase from the trace all loops in
chronological order. What remains is a simple path from a to b.
5
are multiplied by z under analytic continuation counterclockwise around the
annulus.
The polynomial P is real and symmetric (that is, P (z) = P (1/z)). There
is a nice characterization of those P which occur: they are those with positive
constant coeﬃcient, and whose roots are real, positive and distinc t except
for a double root at z = 1. See Theorem 6.1 below.
For a network on the torus one can associate a two-variable polyno mial
P (z1,z 2) in a similar way: it is the determinant of the Laplacian for a ﬂat
line bundle with monodromy z1,z 2 around generators of π1 of the torus. This
polynomial plays an important role in understanding the structure a nd large-
scale properties of the random spanning tree model on a periodic pla nar graph
[4, 16]. Like in the case of the annulus there is a characterization of t hose
P (z1,z 2) which occur: the curve {P (z1,z 2) = 0 } is a Harnack curve which
is symmetric (P (z1,z 2) = P (z−1
1 ,z −1
2 )), satisﬁes P (1, 1) = 0 and has positive
constant coeﬃcient. See the deﬁnition of Harnack curve in section 7.4. One
can show that in fact any Harnack curve satisfying the above prop erties arises
from the characteristic polynomial of some toral network.
A more recent development in networks on the torus is the underst anding
of the integrable dynamical system underlying them. Here the dyna mical
system is not related to the ﬂow of current in the network, but is a d ynamical
system on the space of conductances assigned to the edges in the network.
It is the restriction of an integrable Hamiltonian dynamical system on a
larger space (the space of line bundles on bipartite networks on the torus)
to a Lagrangian subvariety. See [12]. We will not discuss this here, mo stly
because we don’t yet have a very good understanding of this syste m except
as an invariant subvariety of a larger system.
For networks on other surfaces Σ one can also deﬁne a character istic
polynomial P = det ∆ which is a regular function on the representation
variety of π1(Σ) into SL 2(C). Here much less is known about the structure
of P . See however Theorem 8.1 below.
Finally, one would like to consider a network on a general surface with
boundary, and understand properties of the boundary measure ment map
(for the appropriate bundle Laplacian) and to what extent it deter mines the
network. We are still far from this goal but the cases of simple topo logy or
small boundary hint that there is an interesting answer.
6
