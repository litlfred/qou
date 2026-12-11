---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-017-58-irreducibility
section_title: "Irreducibility"
section_number: 5.8
pages: 31-34
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
In general, the irreducible components of neither Bloch, nor Floquet
variety are algebraic (Feldman, Kn¨orrer, Trubowitz [140]). There exist,
however, examples of non-selfadjoint periodic operators H with
algebraic components of BH (see [240, Theorem 11] and [245, The-
orem 4.1.2]).
In discrete problems, the Floquet varieties are algebraic [28,
244], since the corresponding operators H(z) are ﬁnite Laurent series
with respect to z:
X
j∈Zn
Hjzj,
where the sum is ﬁnite and Hj are matrices of a ﬁnite size.
An impressive detailed study of the structure the Bloch variety for
discrete periodic Schr¨odinger operators on Z2 was done by Gieseker,
Kn¨orrer and Trubowitz [173,174].
Another important question is about irreducibility of the Bloch va-
riety in higher dimensions, which is addressed in the next sub-section.
5.8. Irreducibility. It is conjectured that the analog of the statement
(2) of Proposition 5.16 holds in higher dimensions:
Conjecture 5.17. The Bloch variety of the self-adjoint periodic Schr¨odinger
operator H = −∆+ V (x) is irreducible modulo Γ∗.
A stronger version conjectures the same for more general periodic
self-adjoint second order elliptic operators.
Proving this conjecture seems to be extremely hard. It has been
proven in dimension 2 by a tour de force in the paper [230] by Kn¨orrer
and Trubowitz, as well as in the 2D discrete case by them and Gieseker
[173,174].
A much weaker conjecture formulated below is already non-trivial:
Conjecture 5.18. The Bloch variety BH for a periodic elliptic second
order operator H with suﬃciently “decent” coeﬃcients does not have
any ﬂat components λ=const.
32
PETER KUCHMENT
We will see later on, how important is the resolution of this conjec-
ture for the spectral theory. That is why it has attracted attention of
many mathematicians and has been proven in many cases (albeit still
not in its full generality), see Section 6.3.
We provide here an easy to complete sketch of the proof of the fol-
lowing well known result, due to Thomas [383], although he did not
formulate the statement in this form (see also [333, Section VIII.16]):
Theorem 5.19.
[383] Let V ∈ L∞(Rn) be periodic. Then the Bloch
variety of the Schr¨odinger operator −∆+ V (x) has no ﬂat components
λ = λ0. (Notice that it is not assumed that the potential V is real.)
Proof. Suppose that this is incorrect, i.e. there exists λ0 ∈C such that
the equation −∆(k)u + V u = λ0u has a non-trivial 1-periodic solution
u for any k ∈Cn. Absorbing the spectral parameter into the potential,
we can assume that λ0 = 0. Thus, we conclude that
∆(k)u = V u has a non-trivial solution u for any k ∈Cn.
Let M := ∥V ∥L∞. Then ∥V u∥L2(T) ≤M∥u∥L2(T) and thus
∥∆(k)u∥L2(T) ≤M∥u∥L2(T)
for any k (with a non-trivial u depending on k).
Let us now pick quasimomentum with a large imaginary part and
judiciously chosen real part. Namely, assuming that Γ = Zn (analogous
consideration works for any lattice), let
k = (π + i2a, 0, ..., 0), a ∈R.
Expansion of the periodic function u into Fourier series easily leads to
the estimate
∥∆(k)u∥L2(T) ≥|a|∥u∥L2(T).
If a > M, we get a contradiction, unless ∥u∥= 0, which we assumed
does not happen.
□
The assumption of boundedness of the potential is way too strong
(see, e.g. [333, Section VIII.16]).
In fact, a stronger statement holds:
Theorem 5.20. Under the same conditions as in Theorem 5.19, for
any λ0 ∈R, the level set of the dispersion relation (isoenergy sur-
face, or Fermi surface, see Section 5.11)
(5.20)
Fλ0 = {k ∈Rn | H(k)u = λ0u has a non-zero solution }
has measure zero in Rn.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
33
We will see later that this leads to the absolute continuity of the
spectrum of periodic Schr¨odinger operators, which was the main goal
in [383]. Due to this relation, the statements of Theorems 5.19 and
5.20 have been extended in the last three decades to a large variety
of scalar and matrix periodic operators of mathematical physics (e.g.,
Pauli, Dirac, magnetic Schr¨odinger, Maxwell, and elasticity operators,
see Section 6.3 and references therein), although the proof of the full
Conjecture 5.18 remains elusive.
Remark 5.21.
(1) The consideration of the proof of Theorem 5.19 can be car-
ried over to a variety of (probably not too interesting) periodic
operators L(D) + V (x), where L(D) is a constant coeﬃcient
operator [240, p. 28 and references therein].
(2) An often overlooked interesting observation was made by Dyakin
and Petruhnovskii [116,117] that the Fermi surface cannot con-
tain not only ﬂat parts, but also open pieces of some non-ﬂat
rational curves.
We need ﬁrst the following auxiliary statement:
Lemma 5.22. Let a(k) be a real analytic function on (a connected
open domain of) Rn. If the measure of the zero set of a is positive,
then the function vanishes identically.
Remark 5.23. This claim has several elementary proofs, but for some
reason it is hard to ﬁnd it even stated in most texts on real analytic
geometry ( [237] is an exception). Due to the text size limitations, let
me just indicate three approaches, each of which can be easily com-
pleted by a graduate student: using Fubini’s theorem (as suggested
in [26, Corollary 5.2]); by induction with respect to the dimension
(suggested in [237, begginning of Section 4.1]); by covering the set
with a countable set of smooth submanifolds, obtained using implicit
function theorem [294]. It can also be derived from the Weierstrass
Preparatory Theorem (e.g., [190]). It is also a direct corollary of the
Lojasiewicz’s result on existence of Whitney stratiﬁcation of real an-
alytic sets [272, 273], as well as of the desingularization theorems by
Bierstone and Milman [32,33], which seems to be quite an overkill in
both cases. Another non-trivial derivation can be found in Federer’s
book [132, Section 3.1.24, p. 240].
Now, Theorem 5.20 becomes a simple corollary of Theorem 5.19.
Indeed, the level set of the dispersion relation is the set of real zeros of
an entire function f(k, λ0) (see Theorem 5.14 for its deﬁnition). Thus,
34
PETER KUCHMENT
if this set has a positive measure, then, according to Lemma 5.22, the
function vanishes identically, and thus f(k, λ0) = 0 for all k ∈Cn. This
is impossible according to Theorem 5.19.
One should notice that for periodic elliptic operators of orders higher
than 2 neither of these conjectures holds true. E.g., there are examples
of such operators of the 4th order whose Bloch variety is reducible, and
moreover, has a ﬂat irreducible component [245, pp. 135–136].
Let us address another issue related to irreducibility. We have seen
that in the free case any non-zero Γ∗-shift of an irreducible component
Σ of BH produces another component, diﬀerent from Σ. In other words,
irreducible components are not invariant with respect to any non-zero
Γ∗-shifts. It seems that in presence of a generic periodic potential the
situation is diﬀerent.
Conjecture 5.24. For a generic potential, unless an irreducible com-
ponent Σ ⊂BH is algebraic, there exists a non-zero Γ∗-shift that leaves
it invariant.
If this is correct, then perturbation of the free operator by a peri-
odic potential not only deforms the paraboloids, but also glues them
together.
