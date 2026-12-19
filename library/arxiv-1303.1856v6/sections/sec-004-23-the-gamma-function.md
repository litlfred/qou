---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-004-23-the-gamma-function
section_title: "The gamma function"
section_number: 2.3
pages: 11-13
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
tion. This function was initially studied by John Wallis (16 16–1703), followed by Abra-
ham de Moivre (1667–1754) and James Stirling (1692–1770). T heir work, together with
work of Euler, Daniel Bernoulli (1700–1782) and Lagrange (1 736–1813) is reviewed in
Dutka [79].
In 1729, in correspondence with Christian Goldbach, Euler d iscussed the problem
of obtaining continuous interpolations of discrete series . He described a (convergent)
inﬁnite product interpolating the factorial function, m!,
1 · 2m
1 +m · 21−m · 3m
2 +m · 31−m · 4m
3 +m · 41−m · 5m
4 +m ·etc.
This inﬁnite product, grouped as shown, converges absolute ly on the region C/integerdivide{−1, −2,... },
to the gamma function, which we denote Γ( m + 1), following the later notation of Le-
gendre. John Wallis (1616–1703) had earlier called this fun ction the “hypergeometric
series”. Euler substitutes m = 1
2 and ﬁnds
Γ
(3
2
)
= 1
2
√π,
by recognizing a relation of this inﬁnite product to Wallis’ s inﬁnite product for π
2 . In
this letter he also introduced the notion of fractional inte gration, see Sandifer [267].
Also in 1729 Euler [89, E19] wrote a paper presenting these re sults ( On transcendental
progressions, that is, those whose general term cannot be gi ven algebraically ), but it
was not published until 1738. This paper describes the inﬁni te products, suitable for
interpolation. It then considers Euler’s ﬁrst integral8
∫ 1
0
xe(1 −x)ndx
which in modern terms deﬁnes the Beta function B(e + 1,n + 1), derives a recurrence
relation from it, and in Sect. 9 derives B(e + 1,n + 1) = e!n!
(e+n+1)! . More generally, in the
later notation of Legendre this extends to the Beta function identity
B(r,s ) :=
∫ 1
0
xr−1(1 −x)s−1dx = Γ(r)Γ(s)
Γ(r +s). (2.3.1)
relating it to the gamma function. Euler [89, Sect. 14] goes o n to obtain a continuous
interpolation of the factorial function f (n) = n!, given by the integral
f (n) =
∫ 1
0
(− logx)ndx, (2.3.2)
wheren is to be interpreted as a continuous variable, n> −1. He then computes formulas
for Γ
(
1 + n
2
)
at half-integer values [89, Sect. 20].
In 1765, but not published until 1769, Euler [106, E368] (“ On a hypergeometric curve
expressed by the equation y = 1 ∗ 2 ∗ 3 ∗ · · · ∗ x”) studied the “hypergeometric curve”
given (using Legendre’s notation) by y = Γ(x + 1), where
Γ(x) :=
∫ ∞
0
tx−1e−tdt.
8Here the letter e denotes an integer. Only in a later paper, [E71], written in 1 734, does Euler use
the symbol e to mean the constant 2 .71828....
12 JEFFREY C. LAGARIAS
Euler interpolates the factorial function by an inﬁnite pro duct. In Sect. 5 he gives the
product formula
y =ax
∞∏
k=1
( k
k +x
( a +k
a +k − 1
) x)
with any ﬁxed a with 1 <a<x , and with a = 1+x
2 obtains
y =
(1 +x
2
) x ∞∏
k=1
( k
k +x
(2k + 1 +x
2k − 1 +x
) x)
In Sect. 9 he derives a formula, which in modern notation read s
logy = −γx +
∞∑
n=2
(−1)nζ(n)
n xn, (2.3.3)
where γ is Euler’s constant. In Sect. 11 he makes an exponential chan ge of variables
from his formula (2.3.2) to obtain the integral formula
y =
∫ ∞
0
e−vvxdv, (2.3.4)
which is (essentially) the standard integral representati on for the gamma function. This
formula shows that the “hypergeometric curve” is indeed giv en as 9
y = Γ(x + 1).
In Sect. 12 he obtains a formula for the digamma function ψ(x) = Γ ′
Γ (x), which is
Γ ′(x + 1)
Γ(x + 1) := dy
ydx = −γ +
∞∑
k=1
x
k(x +k).
In formula VII in this section he gives the asymptotic expans ion of log Γ(x+1), (Stirling’s
series), expressed as
logy = 1
2 log 2π + (x + 1
2 ) logx
(2.3.5)
−x + A
2x − 1 · 2
23
B
x3 + 1 · 2 · 3 · 4
25
C
x5 − 1 · 2 · 3 · 4 · 5 · 6
27
D
x7 + etc.
with A = 1
6, B = 1
90 , C = 1
945 , D = 1
9450 , ... Euler also gives here the value of Euler’s
constant as γ ≈ 0, 57721 56649 014 22 5. In Sect. 14 he ﬁnds the explicit value
Γ ′(1) := dy
dx |x=0 = −γ. (2.3.6)
In Sect. 15 he uses Γ( 3
2 ) = 1
2
√π to derive the formula
Γ ′
Γ
(3
2
)
= −γ + 2 − 2 log 2.
In Sect. 26 he observes that, for x = n a positive integer, and with a treated as a
variable,
Γ(x + 1) =
∞∑
k=0
(−1)k
(x
k
)
(a −k)x, (2.3.7)
9If one instead used the notation Π( x) for this integral used by Gauss, cf. Edwards [81, p. 8], then
the hypergeometric curve is y = Π( x). Gauss made an extensive study of hypergeometric functions.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 13
the series terminates at k =n, and the resulting function is independent of a. This leads
him to study in the remainder of the paper the series
s =xn −m(x − 1)n + m(m − 1)
1 · 2 (x − 2)n + m(m − 1)(m − 2)
1 · 2 · 3 (x − 3)n + &c
In this formula he sets n = m +λ, and he investigates the expansion s = s(x,λ ) as a
function of two variables ( λ,x ) which corresponds to the variables ( x −n,a ) in (2.3.7).
These expansions involve Bernoulli numbers.
