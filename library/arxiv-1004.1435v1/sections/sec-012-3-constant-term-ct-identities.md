---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-012-3-constant-term-ct-identities
section_title: "Constant term (CT) identities"
section_number: 3
pages: 20-22
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
An alternative way to view the series expansions for the number of d istinct returns
to the origin of a random walker after n steps, which is given by the (appropriately
scaled) LGF, is to ask for a constant term formulation. The CT is man ifestly a more
obviously combinatorial approach than the integral representat ion of the LGF. The CT
enumerates the number of distinct n-step returns to the origin by directly generating
all possible sums of lattice basis vectors that sum to zero. It is also im mediate that the
value is an integer - something that is not so obvious from the integra l formulation.
The idea here is to write down a function which when raised to the nth power has
a constant term equal to the number of n-step returns. For the d-dimensional hyper
cubic and hyper b.c.c. lattices, only even values of n are used, as returns to the origin
must have an even number of steps. For the triangular and hyper f .c.c lattices, all
values of n are used. For lattices with two types of site, such as the honeycom b and
diamond lattices, all values of n are used, but the result is the number of 2 n step
returns to the origin.
20
For example, for the square lattice the required expression is
f (x, y) = ( x + 1
x )(y + 1
y ).
Then CT f (x, y)2n =
( 2n
n
) 2
. Alternatively, if
g(x, y) = ( x + 1
x + y + 1
y ),
then CT g(x, y)2n =
( 2n
n
) 2
.
For the triangular lattice the relevant function is
h(x, y) = ( x + 1
x + y + 1
y + y
x + x
y ).
For the honeycomb lattice one has
u(x, y) = (1 + x + y)(1 + 1/x + 1/y)
For the diamond, s.c, b.c.c, f.c.c. lattices respectively the relevant f unctions are:
(1/x + x + z(y + 1/y))(x + 1/x + (y + 1/y)/z) diamond
(x + 1
x + y + 1
y + z + 1
z ) s .c.
(x + 1
x )(y + 1
y )(z + 1
z ) b .c.c.
(x + 1
x )(y + 1
y ) + (x + 1
x )(z + 1
z ) + (z + 1
z )(y + 1
y ) f .c..c.
Some of these results were ﬁrst given by Domb in [20].
For the four dimensional diamond, s.c, b.c.c, f.c.c. lattices respectiv ely the relevant
functions are:
(1/x + x + zy + z/y + w/x)(x + 1/x + y/z + 1/yz + x/w) 4d diamond
(x + 1
x + y + 1
y + z + 1
z + w + 1
w ) 4d s .c.
(x + 1
x )(y + 1
y )(z + 1
z )(w + 1
w ) 4d b .c..c.
(x+ 1
x )(y + 1
y )+( x+ 1
x )(z + 1
z )+( z + 1
z )(y + 1
y )+( w+ 1
w )(x+ 1
x +y + 1
y +z + 1
z ) 4d f .c.c.
These then give constant term formulae for the C-Y ODEs numbers 34, 16, 3 and
366 respectively in the list of Almkvist et al. [4].
21
