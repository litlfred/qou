---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 2-4
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
Euler discovered the constant γ, deﬁned by
γ := lim
n→∞


n∑
j=1
1
j − logn

.
This is a fundamental constant, now called Euler’s constant. We give it to 50 decimal
places as
γ = 0.57721 56649 01532 86060 65120 90082 40243 10421 59335 93992 ...
In this paper we shall describe Euler’s work on it, and its con nection with values of
the gamma function and Riemann zeta function. We consider as well its close relatives
eγ = 1.7810724... and e−γ = 0.561459.... We also inquire as to its possible meaning, by
describing many situations in mathematics where it occurs.
The constant γ is often known as the Euler-Mascheroni constant , after later work
of Mascheroni discussed in Section 2.6. As explained there, based on their relative
contributions it seems appropriate to name it after Euler.
There are many famous unsolved problems about the nature of t his constant. The
most well known one is:
Conjecture 1.0.1. Euler’s constant is irrational.
This is a long-standing open problem. A recent and stronger v ersion of it is the
following.
Conjecture 1.0.2. Euler’s constant is not a Kontsevich-Zagier period. In parti cular,
Euler’s constant is transcendental.
A period is deﬁned by Kontsevich and Zagier [186] to be a complex const ant whose real
and imaginary parts separately are given as a ﬁnite sum of abs olutely convergent integrals
of rational functions in any number of variables with ration al coeﬃcients, integrated over
a domain cut out by a ﬁnite set of polynomial equalities and in equalities with rational
coeﬃcients, see Section 3.14. Many constants are known to be periods, in particular all
zeta values {ζ(n) : n ≥ 2}. The set of all periods forms a ring P which includes the ﬁeld
Q of all algebraic numbers. It follows that if Euler’s constan t is not a period, then it must
be a transcendenta numberl. Conjecture 1.0.2 also implies t hat γ would be Q-linearly
independent of all odd zeta values ζ(3),ζ (5),ζ (7),... and of π.
This paper also presents results on another constant deﬁned by Euler, the Euler-
Gompertz constant
δ :=
∫ 1
0
dv
1 − logv =
∫ ∞
0
e−t
1 +tdt = 0.59634 73623 23194... (1.1)
Here we adopt the notation of Aptekarev [13] for this constan t (in which δ follows γ)
and refer to it by the name given by Finch [116, Sec. 6.2] (who d enotes it C2). Some
results about δ intertwine directly with Euler’s constant, see Sections 3. 5, 3.6, 3.15 and
3.16.
Euler’s name is also associated with other constants such as e = 2.71828... given by
e :=
∞∑
n=0
1
n!.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 3
He did not discover this constant, but did standardize the sy mbol “e” for its use. He
used the notation e in his 1737 essay on continued fractions ([97, p. 120], cf. [9 8]), where
he determined its continued fraction expansion
e = [2; 1, 2, 1, 1, 4, 1, 1, 6, 1, 1, 8, · · ·] = 2 + 1
1 + 1
2 + 1
1 + 1
1 + · · ·
and from its form deduced that it was irrational. Elsewhere h e found the famous relation
eπi = −1. The constant e is also conjectured not to be a Kontsevich-Zagier period. It is
well known to be a transcendental number, consistent with th is conjecture.
In this paper we review Euler’s work on the constant γ and on mathematical topics
connected to it and survey subsequent developments. It is co rrespondingly divided into
two parts, which may be read independently. We have also aime d to make individual
subsections readable out of order.
The ﬁrst part of this paper considers the work of Euler. Its em phasis is historical, and
it retains some of the original notation of Euler. It is a tour of part of Euler’s work related
to zeta values and other constants and methods of ﬁnding rela tions between them. Euler
did extensive work related to his constant: he returned to it s study many times. The
basic fact to take away is that Euler did an enormous amount of work directly on his
constant and related areas, far more than is commonly apprec iated.
The second part of this paper addresses mathematical develo pments made since Euler’s
time concerning. Euler’s constant. Since Euler’s constant is an unusual constant that
seems unrelated to other known constants, its appearance in diﬀerent mathematical
subjects can be a signal of possible connections between the se subjects. We present many
contexts in which Euler’s constant appears. These include c onnections to the Riemann
hypothesis, to random matrix theory, to probability theory and to other subjects. There
is a set of strong analogies between factorizations of rando m integers in the interval [1,n ]
and cycle structures of random permutations in the symmetri c group SN , taking N to
be proportional to log n. In this analogy there appears another constant that might h ave
appealed to Euler: the Golomb-Dickman constant, which can be deﬁned as
λ :=
∫ 1
0
eLi(x)dx = 0.62432 99885 43550...
where Li(x) :=
∫x
0
dt
logt , see Section 3.10. The constant λ appears in connection with
the distribution of the longest cycle of a random permutatio n, while the constant e−γ
appears in connection with the distribution of the shortest cycle. The discovery of this
analogy is described at the beginning of Section 3.11. It was found by Knuth and Trabb-
Pardo [180] through noticing a numerical coincidence to 10 d ecimal places between two
computed constants, both subsequently identiﬁed with the G olomb-Dickman constant.
In passing we present many striking and elegant formulas, wh ich exert a certain fasci-
nation in themselves. Some of the formulas presented were ob tained by specialization of
more general results in the literature. Other works present ing striking formulas include
the popular book of J. Havil [158] devoted extensively to mat hematics around Euler’s
constant, and Finch [116, Sections 1.5 and 4.5].
In Section 4 we make concluding remarks and brieﬂy describe o ther directions of work
related to Euler’s constant.
4 JEFFREY C. LAGARIAS
