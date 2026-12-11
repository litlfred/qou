---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-004-2-lattices-in-rn
section_title: "Lattices in Rn"
section_number: 2
pages: 15-18
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
Switching to the multi-periodic case, we need ﬁrst to go through
some basics concerning lattices.
One can ﬁnd a nice more detailed
introduction in [359].
Deﬁnition 2.1. A (Bravais) lattice Γ in Rn is the set of all integer
linear combinations of n linearly independent vectors a1, ..., an (see Fig.
9:
(2.1)
Γ = {γ ∈Rn | γ =
n
X
j=1
γjaj, γj ∈Z}.
We will identify Γ with the corresponding group of shifts of Rn.
Deﬁnition 2.2. The dual (reciprocal) lattice (see Fig. 10) to Γ,
Γ∗⊂(Rn)∗is deﬁned as follows:
(2.2)
Γ∗= {k ∈(Rn)∗| ⟨k, γ⟩∈2πZ for any γ ∈Γ}.
The original lattice Γ is sometimes called the real lattice.
In particular, when Γ = Zn and the duality is coming from the
standard Euclidean scalar product, then Γ∗= 2πZn.
6We will discus this at length for the PDE case.
16
PETER KUCHMENT
Figure 9. A lattice and its fundamental domain (shaded).
Figure 10. A real and its reciprocal lattices.
Deﬁnition 2.3. We ﬁx a connected fundamental domain W (Wigner-
Seitz cell) of the (real) lattice Γ in Rn, i.e. a closed domain such that
its Γ-shifts may intersect only along their boundaries and cover the
whole space (See Fig. 9)7.
We will also ﬁx a fundamental domain B of (the reciprocal lattice)
Γ∗in (Rn)∗, which we will call the Brillouin zone. One of the op-
tions (standard in physics) is to choose the Voronoi cell, i.e. the set
of all points such that the origin is the closest point to them in Γ∗
(see Fig. 11). In this work, we’ll be choosing a parallelepiped as the
7A fundamental domain is clearly not deﬁned uniquely.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
17
fundamental domain (see below) and also skip the consideration of im-
portant so called second, third, etc. Brillouin zones (see, e.g. [72,359]
for deﬁnitions and interesting discussions).
Figure 11. A Brillouin zone of a lattice.
The particular choice of a lattice does not matter in many, and does
matter in some results, but for the sake of simplicity, we will assume,
unless noted otherwise, that
(2.3)
Γ = Zn, Γ∗= 2πZn, W = [0, 1]n, B = [−π, π]n.
We also introduce two tori that correspond to the two lattices
(2.4)
T := Rn/Γ and T∗:= (Rn)∗/Γ∗,
equipped with normalized Haar measures on both.
E.g., under our
standard choice (2.3), the measures are correspondingly dx and (2π)−ndk.
Note that under our assumption that Γ = Zn, the torus T∗can be
considered as the unit torus in Cn:
(2.5)
T∗= {(z1, ..., zn) ∈Cn | |z1| = ... = |zn| = 1}.
As usual, Γ - (Γ∗-) periodic functions on Rn (on (Rn)∗) can be
identiﬁed with functions on the torus T (T∗).
Fourier series (FS) identify L2(T) with the l2-space on Γ∗:
(2.6)
f(x) 7→{fk :=
Z
T
f(x)e−ik·xdx}k∈Γ∗.
Analogously with L2(T∗) and l2 on Γ.
One can also consider vector-valued Fourier series. Namely, let H be
a Hilbert space and L2(T, H), l2(Γ∗, H) be the spaces of H-valued L2-
18
PETER KUCHMENT
functions on T and Γ∗correspondingly and the Fourier Series expansion
is deﬁned as in (2.6). The following theorem restates standard results
concerning Fourier series:
Theorem 2.4.
• The FS expansion is an isometry of L2(T, H) onto l2(Γ∗, H).
• A function ∈L2(T, H) is inﬁnitely diﬀerentiable if and only if
the norms ∥fk∥of its Fourier coeﬃcients decay faster than any
power of k.
• A function ∈L2(T, H) allows analytic continuation into a com-
plex neighborhood of T (see (2.5)) if and only if the norms ∥fk∥
of its Fourier coeﬃcients decay exponentially.
