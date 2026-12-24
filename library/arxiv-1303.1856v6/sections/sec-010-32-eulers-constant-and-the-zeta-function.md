---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-010-32-eulers-constant-and-the-zeta-function
section_title: "Euler's constant and the zeta function"
section_number: 3.2
pages: 32-35
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
length by Euler, but is named after Riemann [259], commemora ting his epoch-making
1859 paper. Riemann showed that ζ(s) extends to a meromorphic function in the plane
with its only singularity being a simple pole at s = 1. Euler’s constant appears in the
Laurent series expansion of ζ(s) around the point s = 1, as follows.
Theorem 3.2.1. (Stieltjes 1885) The Laurent expansion of ζ(s) arounds = 1 has the
form
ζ(s) = 1
s − 1 +γ0 +
∞∑
n=1
(−1)n
n! γn(s − 1)n (3.2.1)
in which γ0 =γ is Euler’s constant, and the coeﬃcients γn for n ≥ 0 are deﬁned by
γn := lim
m→∞
( m∑
k=1
(logk)n
k − (logm)n+1
n + 1
)
(3.2.2)
Proof. We follow a proof of Bohman and Fr¨ oberg [36]. It starts from t he identity
(s − 1)ζ(s) =∑ ∞
k=1(s − 1)k−s, which is valid for Re(s)> 1. For real s> 1, one has the
telescoping sum
∞∑
k=1
(k1−s − (k + 1)1−s) = 1.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 33
Using it, one obtains
(s − 1)ζ(s) = 1 +
∞∑
k=1
{(k + 1)1−s −k1−s + (s − 1)k−s}.
Noting that at s = 1 the telescoping sum above is 0, one has
(s − 1)ζ(s) = 1 +
∞∑
k=1
{exp(−(s − 1) log(k + 1)) − exp(−(s − 1) logk)
+(s − 1) 1
k exp(−(s − 1) logk)}
= 1 +
∞∑
k=1
{ ∞∑
n=0
(−1)n(s − 1)n
n! [(log(k + 1))n − (logk)n]
+s − 1
k
∞∑
n=0
(−1)n(s − 1)n(logk)n
n!
}
.
Dividing by (s − 1) now yields
ζ(s) = 1
s − 1 +
∞∑
n=0
(−1)n
n! γn(s − 1)n,
with γ0 =γ, and with
γn =
∞∑
k=1
{ (logk)n
k − (log(k + 1))n+1 − (logk)n+1
n + 1
}
. (3.2.3)
This last formula is equivalent to (3.2.2), since the ﬁrst m terms in the sum add up to
the m-th term in (3.2.2). □
Theorem 3.2.1 gives the coeﬃcients γn of the zeta function in a form resembling the
original deﬁnition of Euler’s constant. These constants ar ose in a correspondence that
Stieltjes carried on with his mentor Hermite (cf. [23] ) from 1882 to 1894. In Letter 71 of
that correspondence, written in June 1885, Stieltjes state d that he proposed to calculate
the ﬁrst few terms in the Laurent expansion 27 of ζ(s) around s = 1,
ζ(z + 1) = 1
z +A0 +A1z +...
noting that A0 = 0.577215665... is known and that he ﬁnds A1 = −0.072815520... In
Letters 73 and 74, Hermite formulated (3.2.2), which he call ed “very interesting,” and
inquired about rigorously establishing it. 28 In Letter 75 Stieltjes [23, pp. 151–155] gave
a complete derivation of (3.2.2), writing
ζ(s + 1) = 1
s +C0 −C1s + C2
1 · 2s2 − C3
1 · 2 · 3x3 + · · ·
The Laurent series coeﬃcients An are now named the Stieltjes constants by some authors
who follow Letter 71 ([36], [39]), while other authors follo w Letter 75 and call the scaled
valuesγn =Cn the Stieltjes constants ([173], [59]).
Table 1 presents values of γn for small n as computed by Keiper [173]. A good deal
is known about the size of these constants. There are inﬁnite ly many γn of each sign
27In Letter 71 Stieltjes uses the notation C0, C1, ..., but in Letter 75 he uses the same notation with
a diﬀerent meaning. We substitute A0, A1, ... for the Letter 71 coeﬃcients following [36].
28The result (3.2.2) is misstated in Erd¨ elyi et al [87, (1.12. 17)], making the right side equal (−1)n
n! γn,
a mistake tracing back to a paper of G. H. Hardy [154].
34 JEFFREY C. LAGARIAS
n γn
0 + 0.57721 56649 01532
1 − 0.07281 58454 83676
2 − 0.00969 03631 28723
3 + 0.00205 38344 20303
4 + 0.00232 53700 65467
5 + 0.00079 33238 17301
6 − 0.00023 87693 45430
7 − 0.00052 72895 67057
8 − 0.00035 21233 53803
9 − 0.00003 43947 74418
10 + 0.00020 53328 14909
Table 1. Values for Stieltjes constants γn.
(Briggs [46]). Because ζ(s) − 1
s−1 is an entire function, the Laurent coeﬃcients An must
rapidly approach 0 in absolute value as n → ∞. However despite the sizes of the initial
values in Table 1, the scaled values γn are known to be unbounded (and to sometimes
be exponentially large) as a function of n, cf. Cohen [62, Sec. 10.3.5]. Keiper estimated
that γ150 ≈ 8.02 × 1035. More detailed asymptotic bounds on the γn are given in Coﬀey
[59] and Knessl and Coﬀey [176], [177]; see also Coﬀey [60]. At p resent nothing is known
about the irrationality or transcendence of any of the Stiel tjes constants.
Various generalizations of the Riemann zeta function play a role in theoretical physics,
especially in quantum ﬁeld theory, in connection with a meth od of “zeta function regu-
larization” for assigning ﬁnite values in certain perturba tion calculations. This method
was suggested by S. Hawking [159] in 1977, and it has now been w idely extended to other
questions in physics, see the book of Elizalde [82] (See also [83], [84].) Here one forms
a generalized “zeta function” from spectral data and evalua tes it an an integer point,
often s = 0. If the function is meromorphic at this point, then the con stant term in the
Laurent expansion at this value is taken as the “regularized ” value. This procedure can
be viewed as a quite special kind of “dimensional regulariza tion,” in which perturbation
calculations are made viewing the dimension of space-time a s a complex variable s, and
at the end of the calculation one specializes the complex var iable to the integer value of
the dimension, often s = 4, see Leibbrandt [202]. Under this convention Euler’s con stant
γ functions as a “regularized” value “ ζ(1)” of the zeta function at s = 1, because by
Theorem 3.2.1 it is the constant term in the Laurent expansio n of the Riemann zeta
function at s = 1. This interpretation as “ ζ(1)” also matches the constant term in the
Taylor expansion of the digamma function ψ(z) around z = 1 in Theorem 3.1.2.
Euler’s constant occurs in many deeper ways in connection wi th the behavior of the
Riemann zeta function. The most tantalizing open problem ab out the Riemann zeta
function is the Riemann hypothesis , which asserts that the non-real complex zeros of
the Riemann zeta function all fall on the line Re( s) = 1
2 . Sections 3.7 and 3.8 present
formulations of the Riemann hypothesis in terms of the relat ion of limiting asymptotic
behaviors of arithmetic functions to eγ. Section 3.9 presents results relating the extreme
value distribution of the Riemann zeta function on the line R e(s) = 1 to the constant
eγ.
In 1885 Stieltjes announced a proof of the Riemann hypothesi s ([286], English trans-
lation in [290, p. 561]). In Letter 71 to Hermite discussed ab ove, Stieltjes enclosed his
announcement of a proof of the Riemann hypothesis, requesti ng that it be communicated
to Comptes Rendus, if Hermite approved, and Hermite did so. I n Letter 79, written later
in 1885, Stieltjes sketched his approach, saying that his pr oof was very complicated and
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 35
that he hoped to simplify it. Stieltjes considered the Merte ns function
M (n) =
n∑
j=1
µ(j),
in which µ(j) is the M¨ obius function (deﬁned in Section 3.3) and asserte d that he could
prove that |M (n)|/√n is a bounded function, a result which would certainly imply t he
Riemann hypothesis. Stieltjes had further correspondence in 1887 with Mittag-Leﬄer,
also making the assertion that he could prove M (n)√n is bounded between two limits, see [23,
Tome II, Appendix], [258, Sect. 2]. He additionally made num erical calculations29 of the
Mertens functionM (n) for ranges 1 ≤n ≤ 1200, 2000 ≤n ≤ 2100, and 6000 ≤n ≤ 7000,
verifying it was small over these ranges. However he never pr oduced a written proof
of the Riemann hypothesis related to this announcement. Mod ern work relating the
Riemann zeta zeros and random matrix theory now indicates th at |M (n)|/√n should
be an unbounded function, although this is unproved, see te R iele [258, Sect. 4] and
Edwards [81, Sect. 12.1].
