---
doc_id: arxiv-1108.2164v2
doc_title: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices"
section_id: sec-003-13-lattice-greens-function
section_title: "Lattice Green’s Function"
section_number: 1.3
pages: 3-5
source_pdf: arxiv-1108.2164v2.pdf
source_sha256: 7d04e08c5129d37a
toc_source: inferred
doc_brief: "Lattice Green’s Functions of the Higher-Dimensional Face-Centered Cubic Lattices — We study the face-centered cubic lattice (fcc) in up to six di mensions."
---
Let pn(x) denote the probability that a random walk which started at the orig in 0
ends at point x after n steps. Note that in our setting of unrestricted walks, cnpn(x)
is an integer and gives the total number of walks that end at location x after n steps,
where c is the coordination number of the lattice.
In order to achieve information about random walks on the fcc lattic e, the follow-
ing multivariate generating function is introduced:
P (x; z) =
∞∑
n=0
pn(x)zn. (2)
3
This function is called the lattice Green’s function (LGF). By deﬁning the structure
function λ(k) = λ(k1, . . . , k d) of a lattice to be the discrete Fourier transform
λ(k) =
∑
x∈ /CA
d
p1(x)eix·k
of the single-step probability function p1(x), the generating function (2) can be ex-
pressed as the d-dimensional integral
P (x; z) = 1
π d
∫ π
0
. . .
∫ π
0
eix·k
1 − zλ (k) dk1 . . . dkd.
We shall be interested in walks which return to the origin and which we t herefore
call excursions. The LGF for excursions is given by
P (0; z) =
∞∑
n=0
pn(0)zn = 1
π d
∫ π
0
. . .
∫ π
0
dk1 . . . dkd
1 − zλ (k) . (3)
In the following, we will only refer to this special instance when talking about LGFs.
This function allows one to calculate the return probability R, sometimes also referred
to as the P´ olya number, of the lattice. It signiﬁes the probability that a random walk
that started at the origin will eventually return to the origin. It can be computed
via the formula
R = 1 − 1
P (0; 1) = 1 − 1∑ ∞
n=0 pn(0) . (4)
Example 1. Consider the square lattice /CI
2 which admits the steps ( −1, 0), (1 , 0),
(0, −1), and (0 , 1). Its structure function is
λ(k1, k 2) = 1
4
(
e−ik1 + eik1 + e−ik2 + eik2
)
= 1
2 (cos k1 + cos k2) .
and therefore its LGF is (see, e.g., [4])
P (0, 0; z) = 1
π 2
∫ π
0
∫ π
0
dk1 dk2
1 − z
2 (cos k1 + cos k2) = 2
π K(z2)
where K(z) is the complete elliptic integral of the ﬁrst kind. The fact that the a bove
integral diverges for z = 1 immediately implies that the return probability R = 1;
in other words that every random walk will eventually return to the o rigin, a result
that was already proven in 1921 by P´ olya [6].
Example 2. We have already remarked that the two-dimensional fcc lattice is no th-
ing else but a rotated and stretched version of the square lattice. Nevertheless let’s
have a look at the LGF when the step set {(−1, −1), (−1, 1), (1, −1), (1, 1)} is taken.
Its structure function is
λ(k1, k 2) = 1
4
(
e−i(k1+k2) + e−i(k1−k2) + ei(k1−k2) + ei(k1+k2))
= 1
2
(
cos(k1 + k2) + cos(k1 − k2)
)
= cos k1 cos k2,
4
using the well-known angle-sum identity cos(x±y) = cos x cos y∓sin x sin y. Although
the structure function diﬀers from that in Example 1 the LGF is the s ame:
P (0, 0, z ) = 1
π 2
∫ π
0
∫ π
0
dk1 dk2
1 − z cos k1 cos k2
= 2
π K(z2) (5)
as shown in Equation (6) of [4]. Note also that the diﬀerent distances between nearest-
neighboring lattice points—1 in Example 1 and
√
2 in Example 2—carry no weight
since only excursions (and not walks with arbitrary end points) are in vestigated.
It is now an easy exercise to compute the structure function λ(k) for the d-
dimensional fcc lattice:
λ(k) =
( d
2
) −1 d∑
m=1
d∑
n=m+1
cos km cos kn.
The LGF is then given as the d-fold integral (3) and the return probability can be
computed by integrating over 1 / (1 − λ(k))
