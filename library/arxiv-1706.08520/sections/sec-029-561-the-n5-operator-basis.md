---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-029-561-the-n5-operator-basis
section_title: "The n=5 operator basis"
section_number: 5.6.1
pages: 54-56
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We now use the above algorithm to obtain the operator basis forn = 5 identical scalars in
d≥ 4 dimensions, i.e. ﬁnd a set of primary and secondary invariants forM (S)O(d≥4)×S5
5,K .
This ring is isomorphic to the invariant ringC[x1,...,x 5]S5 where thexi are a basis for the
S5 representationV(3,2), eq. (5.42).30
The Hilbert series is readily calculated as
H(S)O(d≥4)×S5
5,K = 1 +t6 +t7 +t8 +t9 +t15
(1−t2)(1−t3)(1−t4)(1−t5)(1−t6) (deg(sij) = 1) (5.50a)
= 1 +t2 +t3 + 2t4 + 2t5 + 5t6 + 4t7 + 8t8 + 9t9 + 13t10 +..., (5.50b)
where, for simplicity, we set deg(sij) = deg(xa) = 1 (send t → t2 to obtain our con-
ventional grading deg(sij) = 2 ). The Hilbert series indicates that a minimal set of gen-
erators consists of ﬁve primary invariants{θ2,θ 3,θ 4,θ 5,θ 6} and six secondary invariants
{η0,η 6,η 7,η 8,η 9,η 15} where the subscript indicates the degree. The degree-zero secondary
is just the trivial element, η0 = 1. We note in passing the palindromic nature of the
numerator, which indicates the ring is Gorenstein.
Eq. (5.50b) indicates there are no degree one elements. Indeed, all degree one elements
of C[x1,...,x 5] vanish under symmetrization,e.g. (x1)∗ = 1
5!
∑
σ∈S5ρ(3,2)(σ)x1 = 0.
The degree two elements of C[x1,...,x 5] are spanned by the monomials xaxb; we
symmetrize over these to obtain elements ofC[x1,...,x 5]S5. We only need to symmetrize
overx2
1 and x1x2, so that the set in eq. (5.48) is
A(2) ={(x2
1)∗, (x1x2)∗},
30Explicitly, the change of basis is


X1
X2
X3
X4
X5
x1
x2
x3
x4
x5


=


1 1 1 1 −1−1−1−1
1 −1 1 1 1
−1 1 1 1 1
1 1 1 1
1 1 1 1
1 −1 −1 1
1 −1−1 1
1 −1 −1 1
1 −1−1 1
1 −1 −1 1




s12
s13
s14
s15
s23
s24
s25
s34
s35
s45


(5.49)
– 52 –
where the symmetrization gives31
(x2
1)∗ = (x1x2)∗ = 3x2
1− 2x1x2 + 3x2
2− 2x1x3− 2x2x3 + 3x2
3− 2x1x4
− 2x2x4 + 2x3x4 + 3x2
4 + 4x1x5− 4x3x5− 4x4x5 + 4x2
5. (5.51)
The linear dependence between(x2
1)∗ and (x1x2)∗ is trivial to solve and we may simply take
B(2) ={(x2
1)∗}. The Hilbert series tells us this element is a primary invariant, so we set
θ2 = (x2
1)∗. (5.52)
We note thatθ2, as given in eq. (5.51), is precisely what is obtained by takings2
12 +s2
13 +
··· +s2
45 and converting thesij→ (Xi,xa) (using eq. (5.49)) and settingXi = 0.
At degree three we considerA(3) ={(x3
1)∗, (x2
1x2)∗, (x1x2x3)∗}. The ﬁrst two elements
vanish; the last one does not and we can take it to be the primary invariantθ3,
θ3 = (x1x2x3)∗ = x3
1−x2
1x2−x1x2
2 +x3
2−x2
1x3 + 4x1x2x3−x2
2x3−x1x2
3−x2x2
3
+x3
3−x2
1x4 + 2x1x2x4−x2
2x4−x1x3x4−x2x3x4 +x2
3x4−x1x2
4
−x2x2
4 +x3x2
4 +x3
4 + 2x2
1x5− 3x1x2x5 + 3x2x3x5− 2x2
3x5 + 2x1x4x5
+x2x4x5− 2x3x4x5− 2x2
4x5−x2x2
5 + 2x4x2
5 (5.53)
At degree fourA(4) ={(x4
1)∗, (x3
1x2)∗, (x2
1x2
2)∗, (x2
1x2x3)∗, (x1x2x3x4)∗}. By direct cal-
culation, the ﬁrst four elements are equal to each other; therefore, we can takeB(4) =
{(x4
1)∗, (x1x2x3x4)∗}. The Hilbert series indicates there is a new primary invariant at de-
gree four, while the other degree four element comes fromθ2
2. Therefore there must be some
linear combination such thata1(x4
1)∗ +a2(x1x2x3x4)∗ =θ2
2.
Let us use the numerical evaluation described above to ﬁnd the relationship between
θ2
2 and the elements ofB(4) (although the relationship is not hard to ﬁnd by hand in this
case). Since
⏐⏐B(4)⏐⏐ = 2, we need two random pointsx(i)≡ (x(i)
1 ,...,x (i)
5 )∈ R5, i = 1, 2, to
evaluate the polynomials on:
RowReduce
[(
(x4
1)∗⏐⏐
x(1) (x1x2x3x4)∗|x(1) θ2
2
⏐⏐
x(1)
(x4
1)∗⏐⏐
x(2) (x1x2x3x4)∗|x(2) θ2
2
⏐⏐
x(2)
)]
=
( 1 0 3
0 1 2
)
.
The relationship lies in the kernel of this matrix,
NullSpace
[( 1 0 3
0 1 2
)]
=
(
3 2−1
)
⇒ 0 = 3(x4
1)∗ + 2(x1x2x3x4)∗−θ2
2.
(We have cast the above equations asMathematica commands.) We then choose some other
linear combination to serve as the primary invariantθ4, e.g.
θ4≡ 5(x4
1)∗− 2(x1x2x3x4)∗. (5.54)
(This is the linear combination that comes from convertings4
12 +··· +s4
45 into a polynomial
in thexa.)
This algorithm proceeds in a straightforward manner. We make a few ﬁnal comments
31Throughout this section, we take the symmetrization operation up to a constant. We choose to
normalize f∗ so that all terms in f∗ have the smallest possible integer coeﬃcients, e.g. if (x2
1)∗ =
1
5!
∑
σ∈S5(ρ(3,2)(σ)x1)2 = 2
15(3x2
1 +... ) we drop the 2
15 factor and take (x2
1)∗ = 3x2
1 +... . In particu-
lar, equalities like eqs. (5.51) or (5.54) should be understood under this convention.
– 53 –
Primary invariants: Per the discussion around eq. (5.39b), the primary invariants can
be chosen to be the polynomialssi
12 +··· +si
45, i = 2,..., 6. This will always be
true when there are no Gram conditions to consider. Of course, the above algorithm
can always be used. For example, we found a diﬀerent degree six invariant that has
a more compact form (in terms of thexa).
(
x1x3x4−x2x3x4−x1x2x5 +x2x3x5 +x2x4x5−x2x2
5
)2
.
(We found this by noting the degree three polynomial in parentheses is invariant under
the alternating groupA5 but odd underS5, so that its square is invariant underS5.)
Expandings6
12 +··· +s6
45 intox1,...,x 5 results in an expression over half a page long,
so the above is quite a simpliﬁcation.
Algebraic independence: One needs to ensure that the candidate primary invariants
are algebraically independent, e.g. by checking the rank of the Jacobian matrix.
Another option is to run an elimination routine using, for example, Gröbner bases.
Secondary invariants: There are six secondaries{η0 = 1,η 6,η 7,η 8,η 9,η 15}. It turns
out we can take η15 = η6η9 or η7η8, so a set of irreducible secondary invariants
can be given by{η6,η 7,η 8,η 9}. The expressions for the secondary invariants are,
unfortunately, too long to include in this paper.
Computer packages: The softwareSingular contains algorithms devoted to describing
invariant rings [72, 73]. With a few lines of input, it returns a set of primary and
secondary invariants:
>LIB “finvar.lib”;
>ring R=0,(x1,x2,x3,x4,x5),dp;
>matrix A[5][5] = ... (input matrices which generate the group,e.g. A,B,C,D
corresponding to the permutations(12), (23), (34), (45))
>matrix P,S,IS = invariant_ring (A,B,C,D);
The output matrices P, S, and IS give a set of primary, secondary, and irreducible
secondary invariants, respectively.
