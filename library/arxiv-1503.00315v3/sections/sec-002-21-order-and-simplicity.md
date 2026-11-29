---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-002-21-order-and-simplicity
section_title: "Order and simplicity"
section_number: 2.1
pages: 7-8
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
bers is by transﬁnite recursion, as in [Con76]. However, it is also possible to give a
more concrete equivalent deﬁnition, as in [Gon86].
The domain of No is the class No = 2<On of all binary sequences of some
ordinal length α ∈On, namely the functions of the form s : α →2 = {0, 1}
(Gonshor writes “−, +” instead of “0, 1”). The length (also called birthday) of a
surreal number s is the ordinal number α = dom(s). Note that No is not a set
but a proper class, and all the relations and functions we shall deﬁne on No are
going to be class-relations and class-functions, usually constructed by transﬁnite
induction.
We say that x ∈No is simpler than y ∈No if x ⊆y, i.e., if x is an initial
segment of y as a binary sequence; we shall write x ≤s y when this is the case. We
say that x is strictly simpler than y, written x <s y, if x ≤s y and x̸ = y. Note
that ≤s is well-founded, and the empty sequence, which will play the role of the
number zero, is simpler than any other surreal number. Moreover, the simplicity
relation is a binary tree-like partial order on No, with the immediate successors of
a node x ∈No being the sequences x⌢0 and x⌢1 obtained by appending 0 or 1 at
the end of the binary sequence x.
We can introduce a total order < on No in the following way. Writing x⌢y for
the concatenation of binary sequences, we stipulate that x⌢0 < x < x⌢1 and more
generally x⌢0⌢u < x < x⌢1⌢v for every u, v. This deﬁnes a total order on No
which coincides with the lexicographic order on sequences of the same length.
We say that a subclass C of No is convex if whenever x < y are in C, every
surreal number z such that x < z < y is also in C. It is easy to see that every
non-empty convex class contains a simplest number (given by the intersection T C).
Given two sets A ⊆No and B ⊆No with A < B (meaning that a < b for all
a ∈A and b ∈B), the class
(A; B) := {y ∈No : A < y < B}
8
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
is non-empty and convex and therefore it contains a simplest number x which is
denoted by
x = A | B.
Such a pair A | B is called a representation of x, and we call (A; B) the associ-
ated convex class.
Every surreal number x has several diﬀerent representations x = A | B = A′ | B′.
For instance, if A is coﬁnal with A′ and B is coinitial with B′, then clearly (A; B) =
(A′; B′). In this situation, we shall say that A | B = A′ | B′ by coﬁnality. On the
other hand, it may well happen that A | B = A′ | B′ even if A is not coﬁnal with
A′ or B is not coinitial with B′, because two distinct convex classes may still have
the same simplest number in common. The canonical representation x = A | B
is the unique one such that A ∪B is exactly the set of all surreal numbers strictly
simpler than x.
Remark 2.1. By deﬁnition, if x = A | B and A < y < B, then x ≤s y.
However, it does not follow from x = A | B and x ≤s y that A < y < B.
Deﬁnition 2.2. We call a representation x = A | B simple if x ≤s y implies
A < y < B.
In other words, a representation is simple when the associated convex class (A; B)
is as large as possible. An example of simple representation is the canonical one.
In fact, we have the following.
Proposition 2.3. Let c, x, y ∈No. We have:
(1) if c <s x ≤s y, then c < x if and only if c < y;
(2) if x = A | B, and A ∪B contains only numbers strictly simpler than x,
then A | B is simple; in particular, every surreal number admits a simple
representation (for instance the canonical one).
Proof. Point (1) follows at once from the deﬁnition of <. For (2), let x = A | B be
as in the hypothesis and let c ∈A ∪B. We have c <s x. If we now assume x ≤s y,
then, by (1), c < x ↔c < y. Since c ∈A ∪B was arbitrary, we obtain A < y < B,
and therefore A | B is simple.
□
