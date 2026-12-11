---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-4
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
Lattice Green functions arise in numerous problems in condensed ma tter physics, such
as lattice vibration problems, luminescence, diﬀusion in solids and the d ynamics of
spin waves [8]. They are also central to the theory of random walks o n a lattice [30],
and to the calculation of the eﬀective resistance of resistor netwo rks [17].
In the framework of random walks, for a translationally invariant wa lk on a d-
dimensional periodic Bravais lattice, a natural question to ask is the probability that
a walker starting at the origin of a lattice will be at position ⃗l after n steps. The
probability generating function is known as the Lattice Green Funct ion (LGF). It is
P (⃗l; z) = 1
(2π)d
∫ π
−π
· · ·
∫ π
−π
exp(− i⃗l.⃗k)dd⃗k
1 − zλ(⃗k)
. (1)
The coeﬃcient of zn, denoted [ zn]P (⃗l; z), is the probability that a walker starting
at the origin will be at position ⃗l after n steps. Here λ(⃗k) is the structure function
of the lattice, and is given by the discrete Fourier transform of the individual step
probabilities. Note that the structure function is not unique, as a g iven lattice may
usually be represented by more than one set of basis vectors. We g ive a simple example
of this in eqn (6) below.
For example, for the d-dimensional hypercubic lattice, the structure function is
λ(⃗k) = 1
d (cos k1 + cos k2 + · · ·cos kd). The probability of return to the origin is
1 − 1/P (⃗0; 1).
1
In two dimensions we have
P (⃗0; 1) = 1
(2π)2
∫ π
−π
∫ π
−π
dk1 dk2
1 − λ(⃗k)
.
Since P (⃗0; 1) diverges for two-dimensional lattices, this leads to the well-kn own result
that the probability of return to the origin by a random walker in two d imensions is
certain.
Of broader interest are LGFs deﬁned by:
P (⃗0; z) = 1
(2π)d
∫ π
−π
· · ·
∫ π
−π
dd⃗k
1 − zλ(⃗k)
. (2)
The coeﬃcient [ zn]P (⃗0; z) is the probability that a walker starting at the origin returns
there after n steps. For a regular lattice of co-ordination number q, an equivalent
statement is that qn[zn]P (⃗0; z) is the number of returns to the origin of an n-step
random walker (and is of course an integer). For the regular two-d imensional lattices
the structure functions are 1:
λ(⃗k)honeycomb = 1
9 (1 + 4 cos2 k1 + 4 cos k1 cos k2).
λ(⃗k)square = 1
2 (cos k1 + cos k2).
λ(⃗k)triang = 1
3 (cos k1 + cos k2 + cos (k1 + k2)).
The corresponding LGFs are:
P (⃗0; z)honey = 6
√
3
π(3 − z)
√
(3 − z)(1 + z)
K(k) (3)
where
k = 4z2
(3 − z)
√
z(3 − z)(1 + z)
and K(k) is the complete elliptic integral of the ﬁrst kind. For readers who pr efer
hypergeometric representations, recall that
K(k) = π
2 2F1( 1
2 , 1
2 ; 1; k).
For the square lattice, the result is remarkably simple,
P (⃗0; z)sq = 2
π K(z), (4)
while for the triangular lattice it is a bit more complicated:
P (⃗0; z)tri = 6
πz√ c K(k′) (5)
1Because the honeycomb lattice has two types of site, the expa nsion parameter z in eqn (2) should be
replaced by z2.
2
where c = (a + 1)(b − 1), and
a = 3
z + 1 −
√
3 + 6
z , and b = 3
z + 1 +
√
3 + 6
z
and
k′ =
√
2(b − a)
c .
For the square lattice, we can also use the equivalent structure fu nction
λ(⃗k)square = cos k1 cos k2.
as the square lattice can be considered either as the two dimensiona l hyper-cubic lattice,
which gives the ﬁrst form of the structure function (above), or a s the two-dimensional
hyper-body-centred cubic lattice, giving the second form. While th e integrands are
clearly diﬀerent, the integrals are equal, demonstrating the point m ade above that
structure functions for a given lattice are not unique. We have
4π2P (⃗0; z)square =
∫ π
−π
∫ π
−π
dk1dk2
1 − z
2 (cos k1 + cos k2) =
∫ π
−π
∫ π
−π
dk1dk2
1 − z(cos k1 cos k2) .
(6)
Similarly, for the honeycomb lattice we can exploit the duality with the t riangular
lattice and write the structure function as
λ(⃗k)honey = 2
3
( 1
2 + λ(⃗k)tri
)
.
It follows that
P (⃗0; z)honey = 1
(2π)2
∫ π
−π
∫ π
−π
dk1dk2
1 − z2
3 (1 + 2
3 [cos k1 + cos k2 + cos(k1 + k2)])
(7)
= 1
(2π)2
∫ π
−π
∫ π
−π
dk1dk2
1 − z2
9 (1 + 4 cos2 k1 + 4 cos k1 cos k2)
.
It is also instructive to consider the coeﬃcients in the expansion of t he LGFs, as
these immediately give the number of returns to the origin after a giv en number of
steps. We have:
P (⃗0; z) =
∑
n≥0
an( z
q )n (8)
where q is the co-ordination number of the lattice. Thus q = 3 for the honeycomb
lattice, q = 4 for the square lattice and q = 6 for the triangular lattice. For the
honeycomb lattice,
a2n =
∑
j+k+l=n
( n!
j!k!l!
) 2
=
n∑
j=0
( n
j
) 2( 2j
j
)
. (9)
For the square lattice,
a2n =
( 2n
n
) ∑
j+k=n
( n!
j!k!
) 2
=
( 2n
n
) 2
. (10)
3
For the triangular lattice,
an =
n∑
j=0
( n
j
)
(− 3)n−jbj, where bj = a2j(honeycomb). (11)
The result for the triangular lattice appears to be new and has been derived by
exploiting the connection between the triangular and honeycomb st ructure functions,
following a similar calculation in [13] for the diamond-f.c.c. pair.
