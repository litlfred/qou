---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-004-23-hahn-fields
section_title: "Hahn fields"
section_number: 2.3
pages: 9-11
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
recall the deﬁnition of the Hahn ﬁeld R((Γ)) with coeﬃcients in R and “monomials”
in Γ. The domain of R((Γ)) consists of all the functions f : Γ →R whose support
S(f) := {m ∈Γ : f(m)̸ = 0} is a reverse well-ordered subset of Γ, namely every
non-empty subset of Γ has a maximum (when Γ is a proper class, we still require
that S(f) is a set). For each f which is not identically 0, S(f) has a maximum
element m; if f(m) > 0, we say that f is positive. For later reference, given m ∈M,
the truncation of f at m is the function f|m : M →R which coincides with f on
arguments > m and is zero on arguments ≤m.
The addition of two elements f, g ∈R((Γ)) is deﬁned as
(f + g)(m) := f(m) + g(m),
and the multiplication is given by
(f · g)(m) :=
X
n+o=m
f(n)g(o).
Since the supports are reverse well-ordered, only ﬁnitely many terms of the latter
sum can be non-zero, hence the multiplication is well deﬁned. These operations
make R((Γ)) into an ordered ﬁeld (which is real closed when Γ is divisible).
It is well known that No can be endowed with a Hahn ﬁeld structure. Towards
this goal, recall that two non-zero surreal numbers x, y ∈No∗are in the same
archimedean class if each of them is bounded in modulus by an integer multiple
of the other, namely |x| ≤k|y| and |y| ≤k|x| for some k ∈N.
A positive surreal number x ∈No∗is called a monomial if it is the simplest
positive element in its archimedean class. The class M ⊂No∗of all monomials is
a group under multiplication (see Fact 2.17). A term is a non-zero real number
r ∈R∗multiplied by a monomial; we denote by R∗M the class of all terms.
10
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
One of Conway’s remarkable insights is that we can identify No with R((M))
in the following way. Given f ∈R((M)), write fm for the real number f(m). Note
that fmm = f(m)m ∈RM is a well deﬁned element of No. We deﬁne the map
P :R((M)) →No by induction on the order type of the support.
Deﬁnition 2.5. Let f ∈R((M)).
(1) If the support of f is empty, we deﬁne P f := 0 ∈No.
(2) If the support of f contains a smallest monomial n, we deﬁne
X
f :=
X
f|n + fnn.
(3) If the support of f is non-empty and has no smallest monomial, we deﬁne
X
f :=
nX
f|m + q′m
o
|
nX
f|m + q′′m
o
where m varies in S(f) and q′, q′′ varies among the rational numbers such
that q′ < fm < q′′.
We remark that in (3), for P f to be well deﬁned, one needs to show by a
simultaneous induction that each number on the left-hand side is smaller than each
number on the right-hand side (see [Gon86, p. 59] for a detailed argument).
By [Gon86, Lemma 5.3], if S(f) contains a smallest element m, then P f =
P f|m + fmm can be characterized as the simplest surreal number such that, for
every q′, q′′ ∈Q with q′ < fm < q′′, we have P f|m+q′m < P f < P f|m+q′′m. It
then follows that the three cases in Deﬁnition 2.5 can be subsumed under a single
equation, as follows.
Proposition 2.6. For every f ∈R((M)) we have
X
f =
nX
f|m + q′m
o
|
nX
f|m + q′′m
o
where m varies in S(f) and q′, q′′ varies among the rational numbers such that
q′ < fm < q′′.
This also holds when S(f) = ∅; indeed, in this case P f is just the simplest
surreal numbers satisfying the empty set of inequalities, hence P f = 0. We could
in fact take the above equation as the deﬁnition of P f, but then it would be more
diﬃcult to verify that P(f + g) = P f + P g.
As a matter of notations, we write P
m∈M fmm for P f, namely we think of
P f as a decreasing formal inﬁnite sum of terms fmm with reverse well-ordered
support.
It turns out that the map P : R((M)) →No is an isomorphism of
ordered ﬁelds (in particular it is surjective), so we can identify f ∈R((M)) with
P f = P
m fmm ∈No and write
No = R((M)).
A short proof of surjectivity is in Conway’s book [Con76, pp. 32-33], which
however should be integrated with some details that can be found in Gonshor (in
particular [Gon86, Lemmas 5.2 and 5.3]). We remark that Conway and Gonshor
prove the result in the opposite direction, by deﬁning a map No →R((M)) which
is the inverse of our P : R((M)) →No. For a full proof see [Gon86, Thm. 5.6].
Under the identiﬁcation f = P f we can drop the summation sign in Proposition
2.6. For instance, when f is a single monomial m the equation reduces to
m = {q′m} | {q′′m}
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
11
where q′, q′′ range over the rational numbers with q′ < 1 < q′′.
The identiﬁcation No = R((M)) makes it possible to extend to No the various
notions that are given on Hahn ﬁelds:
Deﬁnition 2.7. Let x ∈No and write x = P
m xmm.
(1) The support S(x) of x is the support of the corresponding element of
R((M)), namely S(x) := {m ∈M : xm̸ = 0}.
(2) The terms of x are the numbers in the set {xmm : xm̸ = 0} ⊂R∗M.
(3) The coeﬃcient of m in x is xm.
(4) The leading monomial of x is the maximal monomial in S(x).
(5) The leading term of x is the leading monomial multiplied by its coeﬃcient.
(6) Given n ∈M, the truncation of x at n is the number x|n := P
m>n xmm.
If y ∈No is a truncation of x, we write y ⊴x, and y ⊳x if moreover x̸ = y.
The relation ⊴is clearly a partial order with a tree-like structure, and it is
actually a weakening of the simplicity relation.
Proposition 2.8. If x ⊴y, then x ≤s y.
In [Gon86, Thm. 5.12] this statement obtained as a corollary of an explicit cal-
culation of the binary sequence corresponding to an inﬁnite sum, but it can also be
immediately deduced from Proposition 2.6. We include the proof to illustrate the
method, as it will be applied again in the sequel.
Proof of Proposition 2.8. Given x ∈No, by Proposition 2.6 we can write x = A | B
where
A = {x|n + q′n} ,
B = {x|n + q′′n}
with n varying in S(x), and q′, q′′ varying among the rational numbers such that
q′ < xn < q′′. Similarly, y = A′ | B′ where
A′ = {y|n + q′n} ,
B′ = {y|n + q′′n}
with n ∈S(y) and q′ < yn < q′′ . Since x ⊴y we have S(x) ⊆S(y), and for every
n ∈S(x) we have x|n = y|n and xn = yn. It follows that A ⊆A′ and B ⊆B′, hence
x ≤s y.
□
