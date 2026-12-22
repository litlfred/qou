---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-020-312-eulers-constant-and-random-finite-functions
section_title: "Euler's constant and random finite functions"
section_number: 3.12
pages: 59-60
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
in connection with the distribution of cycles in a random ﬁni te function F : [1,N ] →
[1,N ]. Iteration of a ﬁnite function on a given initial seed leads to iterates of an element
having a preperiodic part, followed by arrival at a cycle of t he function. Thus not every
element of N belongs to a cycle.
In 1968 Purdom and Williams [251] established results for ra ndom ﬁnite functions
that are analogous to results for random permutations given in Section 3.10. They
studied the length of the longest and shortest cycles for a ra ndom function; note however
that the expected length of the longest cycle grows proporti onally to
√
N, rather than
proportional to N as in the case of a random permutation.
Theorem 3.12.1. (Purdom and Williams 1968) Pick a random function F : [1,N ] →
[1,N ] with the uniform distribution over all NN such functions.
(1) The length M (F ) of the longest cycle of F under iteration satisﬁes
lim
N →∞
E[M (F )]√
N
=λ
√ π
2,
in which λ is the Golomb-Dickman constant.
(2) Let m(F ) denote the length of the shortest cycle under iteration of th e function
F . Then the expected value E[m(F )] satisﬁes
lim
N →∞
E[m(F )]
logN = 1
2e−γ.
Proof. For ﬁxedN , Purdom and Williams [251] use the notation E[M (F )] = EFN,1(ℓ) :=
E[M (F )] and EFN,1(s) := E[m(F )]. The result (1) follows from [251, p. 550, second
equation from bottom]. Purdom and Williams state a result re lated to (2) without
detailed proof. Namely, the top equation on [251, p. 551] sta tes
E[m(F )] = S1,1Qn(1, 1) +o(Qn(1, 1)),
60 JEFFREY C. LAGARIAS
where
Qn(1, 1) =
n∑
j=1
(n − 1)!j(logj)
(n −j)!nj . (3.12.1)
Here the values Sr,k are taken from Shepp and Lloyd [268], where for k = 1 they are
given by the right hand side of (3.10.5), and for k ≥ 2 by the right hand side of (3.10.6),
and in particular S1,1 =e−γ. To estimate Qn(1, 1) given by (3.12.1) we use the identity
( [251, p. 550])
Qn(0) =
n∑
j=1
(n − 1)!j
(n −j)!nj = 1.
We observe that Qn(1, 1) is the expected value of the function log j with respect to the
probability distribution given by the individual terms in Qn(0). One may deduce that
Qn(1, 1) = 1
2 logn +o(logn) by showing that this probability distribution is concentr ated
on values j = √n +o(√n). This gives (2) . □
The study of random ﬁnite functions is relevant for understa nding the behavior of the
Pollard [247] “rho” method of factoring large integers. The paper of Knuth and Trabb-
Pardo [180] analyzed the performance of this algorithm, but their model used random
permutations rather than random functions. An extensive st udy of limit theorems for
statistics for random ﬁnite functions was made by V. F. Kolch in [182]. A very nice
asymptotic analysis of the major statistics for random ﬁnit e functions is given in Flajolet
and Odlyzko [119, Theorems 2 and 3].
