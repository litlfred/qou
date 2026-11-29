---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-005-3-periodic-operators
section_title: "Periodic operators"
section_number: 3
pages: 18-20
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
From now on, we will be interested in studying linear elliptic partial
diﬀerent operators with periodic coeﬃcients. Our main “test” example
is the Schr¨odinger operator in L2(Rn):
(3.1)
H = −∆+ V (x),
with a “suﬃciently nice” real electric potential V , periodic with respect
to the group Γ = Zn (and thus the dual lattice is Γ∗= 2πZn). The
domain of H is the Sobolev space H2(Rn). In most cases, the reader
will not be misled thinking just of this operator.
Many other periodic operators of mathematical physics arise in ap-
plications and need to be studied. The techniques described in this
survey work (sometimes with some caveats) for them as well. We will
from time to time address some of those, but so far we just brieﬂy
describe some examples worthy of studying (and being studied):
• Although we assumed above a “nice” periodic potential V (x)
(continuous or even smooth), this condition is unnecessarily
strong (e.g., L2,loc usually suﬃces). However, the main issues
already arise in the smooth case. So, unless speciﬁed otherwise,
coeﬃcients in all operators will be assumed suﬃciently
smooth (e.g., C∞), albeit in practical applications they often
are non-smooth, even discontinuous.
• The Schr¨odinger operator (3.1) is self-adjoint, however many of
the techniques and results do not require self-adjointness.
For instance, when we discuss in Section 6.3 absolute continuity
of the spectrum, we will restate it as absence of the pure point
spectrum. In this form, it holds, without any change in the
proof, in the non-self-adjoint setting as well.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
19
• More general Schr¨odinger operators are also of interest and
present more diﬃculties in studying them. These are, ﬁrst of
all, the magnetic Schr¨odinger operator
(1
i ∇−A(x))2 + V (x)
with periodic magnetic and electric potentials A(x) and V (x)
(one assumes the gauge ∇· A = 0).
Even more diﬃculties one encounters in presence of peri-
odic metric:
−∇· g(x)∇+ iA(x) · ∇+ V (x),
where g(x) is a periodic positive deﬁnite matrix-function.
• Periodic elliptic operators of higher than second order
are also of some interest. Here, one should beware that such
operators, unlike the 2nd order ones, might not obey even the
weakest uniqueness of continuation laws, which inﬂuences the
validity of some of the results (e.g., absence of the pure point
spectrum).
• Periodic elliptic systems (including overdetermined ones) can
also been considered, ﬁrst of all the Maxwell operator (in its
2nd order incarnation):
(3.2)
∇× ε−1(x)∇×,
where ε(x) is a periodic positively deﬁnite scalar function (or
tensor) and ∇× is the curl operator. Here one encounters an
additional diﬃculty, since this operator is not elliptic by itself,
but only as a member of an elliptic complex of operators.
• The natural mapping Rn 7→T is a normal abelian covering
of the torus T. The techniques that we will consider, as well as
many results, apply to periodic operators on coverings
M 7→N,
subject to the following three conditions: (1) The base N is
compact. (2) The deck group Γ of the covering is ﬁnitely gener-
ated and virtually abelian8. (3) The operator on M is “elliptic”
in the sense that being pushed down to N, it is a Fredholm
operator in appropriate spaces.
In particular, periodic operators on abelian coverings
of compact Riemannian manifolds, analytic manifolds,
and even graphs, succumb gladly to the theory.
8I.e., contains a ﬁnite index abelian subgroup.
20
PETER KUCHMENT
• Elliptic periodic boundary value problems arise in vari-
ous applications (e.g., waveguides and photonic crystals). Here
periodicity is imposed on the shape of the domain, coeﬃcients
of the operator, and boundary conditions. Some issues easily
resolved for operators in the whole space become much harder
in this new setting (see, e.g. Section 9.4).
• Ellipticity condition can be weakened to hypoellipticity, e.g.
parabolicity, although the known results are much weaker here
(see Section 9.1 and [245, Ch. 5, and references therein]).
• Non-hypoelliptic periodic equations, e.g. important time
periodic hyperbolic or non-stationary Schr¨odinger equa-
tions require diﬀerent techniques, due to lack of Fredholm
property (see, e.g. [397–399] and Section 9.1).
• Some, but not all, studies carry over to periodic elliptic pseudo-
diﬀerential operators (ΨDOs) (see, e.g., [245, Section 3.4.C],
[324,368], and references therein).
