---
doc_id: arxiv-math-0601019v1
doc_title: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006"
section_id: sec-009-front-matter-page-10
section_title: "Front matter (page 10)"
section_number: null
pages: 10-10
source_pdf: 0601019v1.pdf
source_sha256: c08f79d3b76a8398
toc_source: inferred
doc_brief: "arXiv:math/0601019v1 [math.CO] 1 Jan 2006 — Periodic Schur process is a generalization of the Schur proc ess intro- duced in [OR1] (math.CO/0107056)."
---
10 ALEXEI BORODIN
To conclude the introduction, let us mention two circles of questions which we
do not discuss in this paper, but which are certainly very interesting .
The existence of limit correlation functions which decay fast enough when the
distance between the arguments grows, is a strong indication for t he existence of a
limit shape of the corresponding random (ordinary, plane or cylindric) partitio ns.
Such a decay is present in all the cases we considered. The limit densit y function
allows one to predict what the limit shape would look like (see, for examp le, Com-
ment 3 after Theorem 3.1 below), but one needs additional argumen ts to actually
prove the concentration phenomenon. For example, for the meas ures Mµ,t consid-
ered in Corollary 2 above (and, in fact, for a substantially larger clas s of measures
on partitions), the existence of the limit shape as µ → ±i∞ was proved in [NO] by
variational techniques.
Also observe that in this paper we consider only what is usually called “t he bulk
scaling limit” of the correlation functions. It would be very interestin g to study the
“edge scaling limit” as well. In the case of the uniform measure on (ske w) plane
partitions diﬀerent edge scaling limits were computed in [OR2].
Acknowledgements. The author is very grateful to Grigori Olshanski for numer-
ous discussions which were extremely useful and stimulating. In par ticular, a large
part of §8 below consists of results of such discussions. The author would als o like
to thank Eric Rains for pointing out a Cauchy type determinant form ula for theta
functions due to Frobenius; it is used in the proof of Corollary 2.8 belo w.
This research was partially supported by the NSF grant DMS-04020 47 and the
CRDF grant RIM1-2622-ST-04.
1. Periodic Schur process
Fix a natural number N and consider a measure on periodic sequences of 2 N
partitions
λ(N ) =λ(0) ⊃µ(1) ⊂λ(1) ⊃ · · · ⊂ λ(N−1) ⊃µ(N ) ⊂λ(N ) =λ(0)
by specifying the weight of such a sequence to be equal to
W(λ,µ ) = t|λ(0)|sλ(0)/µ(1) (a[1])sλ(1)/µ(1)(b[1]) · · ·sλ(N −1)/µ(N ) (a[N ])sλ(N )/µ(N ) (b[N ]).
Heret is a parameter and a[m],b [m],m = 1,...,N , are arbitrary specializations of
the algebra Λ of symmetric functions. 8 We will use the notation
ak[m] := 1
kpk(a[m]), b k[m] := 1
kpk(b[m]),
where pk’s are the Newton power sums.
The weights W( λ,µ ) may also be viewed as elements of Λ ⊗2N [t]; in that case
the notation f (a[k]) or f (b[k]) for f ∈ Λ just indicates to which of the copies of Λ
in Λ⊗2N this symmetric function belongs.
The partition function of such a measure will be denoted as (the not ation Y
below stands for the set of all partitions including the empty one)
Z(N,t,a,b ) :=
∑
λ(1),µ(1),...,λ(N ),µ(N )∈Y
W(λ,µ ).
8A specialization of Λ is an algebra homomorphism of Λ to C.
