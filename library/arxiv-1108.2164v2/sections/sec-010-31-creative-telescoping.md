---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-010-31-creative-telescoping
section_title: "Creative Telescoping"
section_number: 3.1
pages: 9-11
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
After that we are able to state our results in the form of theorems .
3.1 Creative Telescoping
This method has been popularized by Zeilberger in his seminal paper [9]. Since then
it has been applied to innumerable identities involving hypergeometric s ummations,
multisums, integrals of special functions, and various other kinds o f problems. The
basic idea is very simple and we illustrate it on the example of a deﬁnite int egral
F (z) =
∫ b
a f (x, z ) dx. The main step in the algorithm consists in ﬁnding a partial
diﬀerential equation for f (x, z ) that can be written in the form
(
A(z, D z) + DxB(x, z, D x, D z)
)
(f (x, z )) = 0 (8)
where the telescoper A ∈ /BV (z)⟨Dz⟩ and the delta part B ∈ /BV (x, z )⟨Dx, D z⟩ are
diﬀerential operators, with the previously introduced notation of Dx being the partial
derivative w.r.t. x. By /BV (z)⟨Dz⟩ we denote the non-commutative Ore algebra that can
be viewed as a polynomial ring in the “variable” Dz with rational function coeﬃcients
in /BV (z). The result of the algorithm is a (possibly) inhomogeneous linear ODE for
the integral F (z) that is obtained by integrating Equation (8):
A
(
F (z)
)
+
[
B
(
f (x, z )
) ] x=b
x=a
= 0.
In applications one frequently encounters the situation that the s econd part vanishes,
yielding a homogeneous ODE. This is because many integrals that occu r in practice,
have natural boundaries . With our study of LGFs, we are in a similar situation:
in Section 1.4 it was shown that the telescoper of (7) automatically an nihilates the
LGF. Nevertheless, in some of the present cases we did do the addit ional (but super-
ﬂuous) check that the diﬀerential equation is indeed homogeneous by plugging in the
boundaries of the integral, and got conﬁrmation.
If this method is applied to a one-dimensional integral with hyperexp onential in-
tegrand (i.e., its logarithmic derivative is a rational function), then it is called the
Almkvist-Zeilberger algorithm. Its summation counterpart is the ce lebrated Zeil-
berger algorithm for hypergeometric summation. For our purpose s we have to gen-
eralize the input class for the integrand to the so-called ∂-ﬁnite holonomic functions:
a function f (x1, . . . , x d) is called ∂-ﬁnite if for each xi there exists a linear ODE
for f with respect to xi. If in addition f is holonomic (the deﬁnition of this notion
is somewhat technical and is omitted here) then the existence of cr eative telescoping
operators like (7) or (8) is guaranteed.
The ﬁrst algorithm to compute (8) for general ∂-ﬁnite functions (our examples
fall into this class, too) was proposed in [10]. It can deal with single int egrations
9
only and thus has to be applied iteratively for multiple integrals. Its ma in drawback
is its complexity that makes it impossible to apply it to the problems discu ssed in
this paper. In [11] we have developed a diﬀerent approach to compu te (8) which
is much better suited for large examples involving multidimensional inte grals. In
addition, it can directly deal with multiple integrals by computing opera tors of the
form (7), but in the present context it turned out to be more eﬃcie nt to do the
integrations step by step. Both algorithms are implemented in our Ma thematica
package HolonomicFunctions [12], and a detailed introduction into the topic is given
in [13]. The following example demonstrates how this method is applied to the
previously discussed two-dimensional lattice.
Example 3. Looking at the integrand of Equation (5) one realizes that it is not ∂-
ﬁnite since no linear ODE with respect to k1 can be found (and analogously for k2).
But by means of the simple substitutions cos k1 → x1 and cos k2 → x2 we can
overcome this trouble: the integral now reads
P (z) = 1
π 2
∫ 1
−1
∫ 1
−1
dx1 dx2
(1 − zx1x2)
√
1 − x2
1
√
1 − x2
2
. (9)
Let f (x1, x 2, z ) denote the above integrand; it is easily veriﬁed that it is a ∂-ﬁnite
function. The three ODEs w.r.t. x1, x2, and z are given by the operators
G1 = ( x1x2z − 1)Dz + x1x2,
G2 = ( x2
2 − 1)(x1x2z − 1)Dx2 + (2x1x2
2z − x1z − x2),
G3 = ( x2
1 − 1)(x1x2z − 1)Dx1 + (2x2
1x2z − x1 − x2z),
so that Gi
(
f (x1, x 2, z )
)
= 0 for i = 1 , 2, 3. In this example, it is an easy exercise to
check that the creative telescoping operator
z(z2 − 1)D2
z + (3z2 − 1)Dz + z + Dx1
x2 − x2
1x2
x1x2z − 1 + Dx2
x2z − x3
2z
x1x2z − 1 (10)
annihilates the integrand f . Indeed, it can be written as a linear combination
( z(z2 − 1)
x1x2z − 1 Dz + x1x2z(z2 + 1) − 3z2 + 1
(x1x2z − 1)2
)
G1 − x2
(x1x2z − 1)2 (zG2 + G3)
of the previously computed operators. It follows that the double in tegral (9) satisﬁes
the ODE
z(z2 − 1)P ′′(z) + (3z2 − 1)P ′(z) + zP (z) = 0
whose solution is the elliptic integral K(z2).
Alternatively, the two integrations can be performed in two steps ( the strategy
that will be applied to the higher-dimensional fcc lattices). In the ﬁr st step (integra-
tion w.r.t. x1) the following two creative telescoping operators are found:
(x2
2z2 − 1)Dz + x2
2z + Dx1(x2
1 − 1)x2
(x2
2 − 1)(x2
2z2 − 1)Dx2 + x2(2x2
2z2 − z2 − 1) + Dx1(x2
1 − 1)(x2
2 − 1)z.
10
They certify that the integral
∫ 1
−1 f (x1, x 2, z ) dx1 is annihilated by ( x2
2z2 − 1)Dz + x2
2z
and ( x2
2 − 1)(x2
2z2 − 1)Dx2 + x2(2x2
2z2 − z2 − 1). Next the operator
z(z2 − 1)D2
z + (3z2 − 1)Dz + z − Dx2
x2z(x2
2 − 1)
(x2
2z2 − 1)
which is a linear combination of the previous ones, again reveals the sa me ODE for
the double integral.
