---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-003-13-properties-of-lgfs-for-d-4
section_title: "Properties of LGFs for d < 4."
section_number: 1.3
pages: 7-8
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
In summary, we see that the two-dimensional LGFs for the standa rd lattices can be ex-
pressed in terms of the complete elliptic integral of the ﬁrst kind. Fo r three-dimensional
lattices, the LGF can be expressed as the product of an algebraic e xpression and two
elliptic integrals of the ﬁrst kind, with moduli that are algebraic funct ions of the ex-
pansion parameter z. In [22] Glasser has shown that this is a consequence of the fact
that the LGFs for three dimensional lattices can be reduced to the following form:
∫ b
a
K(u)√
(b − u)(a − u)
du = 2
b − a [
√
(1 − a)(1 + b) −
√
(1 + a)(1 − b)]K(k+)K(k−)
where k± is an algebraic expression of a and b.
Another way of looking at the LGFs of the three-dimensional lattice s is in terms of
the underlying ODEs. For example, for the s.c. lattice one has [31]
4x2(x− 1)(x− 9)P
′′′
(x)+12x(2x2− 15x+9)P
′′
(x)+3(9x2− 44x+12)P
′
(x)+3(x− 2)P (x) = 0
(18)
where x = z2. This ODE can be written in the form eqn (52) required by Appel’s
reduction [7] which gives the solution of certain third-order ODEs in t erms of the
squares of the solution of an associated second order ODE, notab ly (53). It turns out
that all the 3d LGFs satisfy ODEs with this very special property. The corr esponding
ODEs for the other lattices are given in Joyce [34]. In the case of the s.c. lattice, the
associated second order ODE is
y
′′
(x) +
[ 1
x + 1
2(x − 1) + 1
2(x − 9)
]
y
′
(x) +
[ 3(x − 4)
16x(x − 1)(x − 9)
]
y(x) = 0 . (19)
In this form, the ODE is readily recognised as the Heun equation, and indeed the
solution of (18) analytic around the origin is
Psc(z) = [ F (9, − 3/4; 1/4, 3/4, 1, 1/2; z2)]2 (20)
where F is a Heun function.
The LGFs of the other three-dimensional lattices (b.c.c, f.c.c, diamo nd) are also
given by third order ODEs which satisfy the Appell condition. The ODE s can be
found in Joyce [34]. For the b.c.c. lattice the reduction to a second or der ODE results
in the simpler solution in terms of the hypergeometric function,
Pbcc(z) = [ 2F1(1/4, − 1/4; 1; z2)]2. (21)
For the f.c.c. lattice one again has a solution in terms of the square of a Heun
function,
Pf cc(z) = [ F (− 3, 0; 1/2, 1, 1, 1; z)]2, (22)
while for the diamond lattice the situation is similar,
Pd(z) = [ F (4, − 1/2; 1/2, 1/2, 1, 1/2; z2)]2. (23)
7
As an aside we remark that the Heun functions above can all be expr essed as a
product of an algebraic function and a hypergeometric function, w ith a complicated
algebraic argument. So for example the diamond lattice solution (23) can be written
Pd(z) = [
√
4 − z2 −
√
1 − z2][2F1(1/2, 1/2; 1; kd)]2
where
k2
d = 1
2 − z2
4
√
4 − z2 − 1
4 (2 − z2)
√
1 − z2,
with similar results pertaining for the s.c. and f.c.c. lattices. This hype rgeometric
function is immediately recognizable as 2
π K(k4).
The value of the LGF at z = 1 gives the Watson integrals, and they can all be
expressed as powers of Gamma functions with rational arguments , times a numerical
factor involving powers of π. In two dimensions the analogous integrals are divergent.
The coeﬃcients in the series expansion of the LGF can be expressed as either
powers of a binomial coeﬃcient in the simplest case, or as sums of pro ducts of binomial
coeﬃcients, or as double sums of products of binomial coeﬃcients.
Most attention has been devoted to the calculation of the Watson in tegrals P (⃗0; 1),
but in some circumstances, such as the evaluation of eﬀective resis tance in networks of
resistors, it is useful to consider the LGF P (⃗l; 1). This has been done, by Glasser and
Boersma [23], who showed that
P (⃗l; 1) = A ·P (⃗0; 1) + B
π2P (⃗0; 1)
+ C,
where A, B, C are lattice-dependent rational numbers, which depend on ⃗l, and satisfy
simple recursions. For a discussion of resistor networks using LGFs , see also Cserti in
[17].
Other generalisations include the anisotropised version of the LGF, in which the
structure function for, say, the s.c. lattice is generalised to
λ(⃗k) = 1
2 + α (α cos k1 + cos k2 + cos k3).
The corresponding LGF is evaluated both at ⃗0 and at other points in a tour de force by
Delves and Joyce [18]. Other anisotropic structure functions, or lin ear combinations
of structure functions from diﬀerent lattices, have also been var iously treated, see for
example Joyce, Delves and Zucker in [36]. In all cases the results can be expressed as
a product of two elliptic integrals. Some insight into why this is so can be found in
Glasser’s calculation in [22], discussed above.
