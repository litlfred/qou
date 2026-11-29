---
doc_id: arxiv-0706.0137v1
doc_title: "Resurgent functions and splitting problems"
section_id: sec-008-the-problem-of-analytic-continuation
section_title: "The problem of analytic continuation"
section_number: null
pages: 8-14
source_pdf: 0706.0137v1.pdf
source_sha256: 8cc1fa123896c2c9
toc_source: inferred
doc_brief: "Resurgent functions and splitting problems — The present text is an introduction to ´Ecalle’s theory of resurgent functions and alien calculus, in connection with problems of exponentially small"
---
The formula can be given an analytic meaning in the case of Gevrey-1 formal series: if ˆϕ, ˆψ ∈
C{ζ}, their convolution is convergent in the intersection of the discs of convergence of ˆϕ and ˆψ
and deﬁnes a new holomorphic germ ˆϕ ∗ˆψ at the origin; formula (10) then holds as a relation
between holomorphic functions, but only for |ζ| small enough (smaller than the radii of conver-
gence of ˆϕ and ˆψ). What about the analytic continuation of ˆϕ ∗ˆψ when ˆϕ and ˆψ themselves
admit an analytic continuation beyond their discs of convergence? What about the case when ˆϕ
and ˆψ extend to meromorphic functions for instance?
A preliminary answer is that ˆϕ∗ˆψ always admit an analytic continuation in the intersection
of the “holomorphic stars” of ˆϕ and ˆψ. We deﬁne the holomorphic star of a germ as the union
of all the open sets U containing the origin in which it admits analytic continuation and which
are star-shaped with respect to the origin (i.e. ∀ζ ∈U, [0, ζ] ⊂U). And it is indeed clear that
if ˆϕ and ˆψ are holomorphic in such a U, formula (10) makes sense for all ζ ∈U and provides
the analytic continuation of ˆϕ ∗ˆψ. With a view to further use we notice that, if | ˆϕ(ζ)| ≤Φ(|ζ|)
and | ˆψ(ζ)| ≤Ψ(|ζ|) for all ζ ∈U, then
| ˆϕ ∗ˆψ(ζ)| ≤Φ ∗Ψ(|ζ|),
ζ ∈U.
(11)
The next step is to study what happens on singular rays, behind singular points. The idea
is that convolution of poles generates ramiﬁcation (“multivaluedness”) but is easy to continue
analytically. For example, since
1 ∗ˆϕ(ζ) =
Z ζ
0
ˆϕ(ζ1) dζ1,
we see that when ˆϕ is a meromorphic function with poles in a set Ω⊂C∗, 1 ∗ˆϕ admits an
analytic continuation along any path issuing from the origin and avoiding Ω; in other words, it
deﬁnes a function holomorphic on the universal cover3 of C \ Ω, with logarithmic singularities
at the poles of ˆϕ.
But convolution may also create new singular points.
For instance, if ˆϕ(ζ) =
1
ζ−ω′ and
ˆψ(ζ) =
1
ζ−ω′′ with ω′, ω′′ ∈C∗, one gets
ˆϕ ∗ˆψ(ζ) =
1
ζ −ω
Z ζ
0
dζ1
ζ1 −ω′ +
Z ζ
0
dζ1
ζ1 −ω′′

,
ω = ω′ + ω′′.
We thus have logarithmic singularities at ω′ and ω′′, but also a pole at ω, the residuum of which
is an integer multiple of 2πi which depends on the path chosen to approach ω. In other words,
ˆϕ ∗ˆψ extends meromorphically to the universal cover of C \ {ω′, ω′′}, with a pole lying over ω
(the residuum of which depends on the sheet4 of the Riemann surface which is considered; in
particular it vanishes for the principal sheet5 if arg ω′̸ = arg ω′′, which is consistent with what
was previously said on the holomorphic star).
The Riemann surface R
With a view to the diﬀerence equations we are interested in and to the expected behaviour of
the Borel transforms, we deﬁne a Riemann surface which is obtained by adding a point to the
universal cover of C \ 2πi Z.
3 Here it is understood that the base-point is at the origin. If Ωis a closed subset of C with C \ Ωconnected
and ζ0 ∈C \ Ω, the universal cover of C \ Ωwith base-point ζ0 can be deﬁned as the set of homotopy classes of
paths issuing from ζ0 and lying in C \ Ω(equivalence classes for homotopy with ﬁxed extremities). We denote it
^
(C \ Ω, ζ0). There is a covering map π :
^
(C \ Ω, ζ0) →C \ Ω, which associates with any class c the extremity γ(1)
of any path γ : [0, 1] →C \ Ωwhich represents c, and which allows one to deﬁne a Riemann surface structure
on
^
(C \ Ω, ζ0) by pulling back the complex structure of C\Ω(see [CNP93, pp. 81–89 and 105–112]). For example,
the Riemann surface of the logarithm is
^
(C \ {0}, 1), the points of which can be written “r eiθ” with r > 0 and
θ ∈R. We often use the letter ζ for points of a universal cover, and then denote by
•ζ = π(ζ) their projection.
4Again we can take the base-point at the origin to deﬁne the universal cover of C \ Ω, here with Ω= {ω′, ω′′}.
The word “sheets” usually refers to the various lifts in the cover of an open subset U of the base space which is
star-shaped with respect to one of its points, i.e. to the various connected components of π−1(U).
5In the case of a universal cover
^
(C \ Ω, ζ0), the “principal sheet” ˜U is obtained by considering the maximal
open subset U of C \ Ωwhich is star-shaped with respect to ζ0 and lifting it by means of rectilinear segments: ˜U
is the set of all the classes of segments [ζ0, ζ], ζ ∈U.
Deﬁnition 3 Let R be the set of all homotopy classes of paths issuing from the origin and lying
inside C \ 2πi Z (except for their initial point), and let π : R →C \ 2πi Z∗be the covering map,
which associates with any class c the extremity γ(1) of any path γ : [0, 1] →C which represents c.
We consider R as a Riemann surface by pulling back by π the complex structure of C \ 2πi Z∗.
Observe that π−1(0) consists of only one point (the homotopy class of the constant path),
which we may call the origin of R. Let U be the complex plane deprived from the half-lines
+2πi [1, +∞[ and −2πi [1, +∞[.
We deﬁne the “principal sheet” of R as the set of all the
classes of segments [0, ζ], ζ ∈U; equivalently, it is the connected component of π−1(U) which
contains the origin.
We deﬁne the “half-sheets” of R as the various connected components
of π−1({ℜe ζ > 0}) or of π−1({ℜe ζ < 0}).
A holomorphic function of R can be viewed as a germ of holomorphic function at the origin
of C which admits analytic continuation along any path avoiding 2πi Z; we then say that this
germ “extends holomorphically to R”.
This deﬁnition a priori does not authorize analytic
continuation along a path which leads to the origin, unless this path stays in the principal
sheet6. More precisely, one can prove
Lemma 2 If Φ is holomorphic in R, then its restriction to the principal sheet deﬁnes a holo-
morphic function ϕ of U which extends analytically along any path γ issuing from 0 and lying
in C \ 2πi Z. The analytic continuation is given by ϕ(γ(t)) = Φ(Γ(t)), where Γ is the lift of γ
which starts at the origin of R.
Conversely, given ϕ ∈C{ζ}, if any c ∈R can be represented by a path of analytic contin-
uation for ϕ, then the value of ϕ at the extremity γ(1) of this path depends only on c and the
formula Φ(c) = ϕ(γ(1)) deﬁnes a holomorphic function of R.
The absence of singularity at the origin on the principal sheet is the only diﬀerence between R
and the universal cover of C \ 2πi Z with base-point at 1. For instance, among the two series
X
m∈Z∗
1
ζ e−|m|
Z ζ
1
dζ1
ζ1 −2πim,
X
m∈Z∗
1
ζ e−|m|
Z ζ
0
dζ1
ζ1 −2πim,
the ﬁrst one deﬁnes a function which is holomorphic in the universal cover of C \ 2πi Z but not
in R, whereas the second one deﬁnes a holomorphic function of R.
Analytic continuation of convolution in R
The main result of this section is
Theorem 1 If two germs at the origin extend holomorphically to R, so does their convolution
product.
Idea of the proof. Let ˆϕ and ˆψ be holomorphic germs at the origin of C which admit analytic
continuation along any path avoiding 2πi Z; we denote by the same symbols the corresponding
6That is, unless it lies in U = C \ ±2πi [1, +∞[. We shall often identify the paths issuing from 0 in C \ 2πi Z
and their lifts starting at the origin of R. Sometimes, we shall even identify a point of R with its projection by π
(the path which leads to this point being understood), which amounts to treating a holomorphic function of R
as a multivalued function on C \ 2πi Z.
holomorphic functions of R. One could be tempted to think that, if a point ζ of R is deﬁned
by a path γ, the integral
ˆχ(ζ) =
Z
γ
ˆϕ(ζ′) ˆψ(ζ −ζ′) dζ′
(12)
would give the value of the analytic continuation of ˆϕ ∗ˆψ at ζ. However, this formula does
not always make sense, since one must worry about the path γ′ followed by ζ −ζ′ when ζ′
follows γ: is ˆψ deﬁned on this path? In fact, even if γ′ lies in C\2πi Z (and thus ˆψ(ζ −ζ′) makes
sense), even if γ′ coincides with γ, it may happen that this integral does not give the analytic
continuation of ˆϕ ∗ˆψ at ζ (usually, the value of this integral does not depend only on ζ but also
on the path γ).7
The construction of the desired analytic continuation relies on the idea of “symmetrically
contractile” paths. A path γ issuing from 0 is said to be R-symmetric if it lies in C \ 2πi Z
(except for its starting point) and is symmetric with respect to its midpoint: the paths t ∈
[0, 1] 7→γ(1) −γ(t) and t ∈[0, 1] 7→γ(1 −t) coincide up to reparametrisation. A path is said
to be R-symmetrically contractile if it is R-symmetric and can be continuously deformed and
shrunk to {0} within the class of R-symmetric paths. The main point is that any point of R
can be deﬁned by an R-symmetrically contractile path. More precisely:
Lemma 3 Let γ be a path issuing from 0 and lying in C \ 2πi Z (except for its starting point).
Then there exists an R-symmetrically contractile path Γ which is homotopic to γ. Moreover,
one can construct Γ so that there is a continuous map (s, t) 7→H(s, t) = Hs(t) satisfying
i) H0(t) ≡0 and H1(t) ≡Γ(t),
ii) each Hs is an R-symmetric path with Hs(0) = 0 and Hs(1) = γ(s).
We shall not try to write a formal proof of this lemma, but it is easy to visualize a way
of constructing H. Let a point ζ = γ(s) move along γ (as s varies from 0 to 1) and remain
connected to 0 by an extensible thread, with moving nails pointing downwards at each point
of ζ −2πi Z, while ﬁxed nails point upwards at each point of 2πi Z (imagine for instance that
the ﬁrst nails are fastened to a moving rule and the last ones to a ﬁxed rule). As s varies, the
thread is progressively stretched but it has to meander between the nails. The path Γ is given
by the thread in its ﬁnal form, when ζ has reached the extremity of γ; the paths Hs correspond
to the thread at intermediary stages8 (see Figure 5).
It is now easy to end the proof of Theorem 1. Given ˆϕ, ˆψ as above and γ a path of R along
which we wish to follow the analytic continuation of ˆϕ ∗ˆψ, we take H as in Lemma 3 and let
the reader convince himself that the formula
ˆχ(ζ) =
Z
Hs
ˆϕ(ζ′) ˆψ(ζ −ζ′) dζ′,
ζ = γ(s),
(13)
deﬁnes the analytic continuation ˆχ of ˆϕ ∗ˆψ along γ (in this formula, ζ′ and ζ −ζ′ move on the
same path Hs which avoids 2πi Z, by R-symmetry). See [Eca81, Vol. 1], [CNP93], [GS01] for
more details.
7 However, if ˆψ is entire, it is true that the integral (12) does provide the analytic continuation of ˆϕ∗ˆψ along γ.
8Note that the mere existence of a continuous H satisfying conditions i) and ii) implies that γ and Γ are
homotopic, as is visually clear (the formula
hλ(t) = H
“
λ + (1 −λ)t,
t
λ + (1 −λ)t
”
,
0 ≤λ ≤1
yields an explicit homotopy).
Figure 5: Construction of an R-symmetrically contractile path Γ homotopic to γ.
Of course, if the path γ mentioned in the last part of the proof stays in the principal sheet
of R, the analytic continuation is simply given by formula (10). In particular, if ˆϕ and ˆψ have
bounded exponential type in a direction arg ζ = θ, θ /∈π
2 + πZ, it follows from inequality (11)
that ˆϕ ∗ˆψ has the same property.
1.4
Formal and convolutive models of the algebra of resurgent functions, ˜H
and b
H(R)
In view of Theorem 1, the convolution of germs induces an internal law on the space of holo-
morphic functions of R, which is commutative and associative (being the counterpart of multi-
plication of formal series, by Lemma 1). In fact, we have a commutative algebra (without unit),
which can be viewed as a subalgebra of the convolution algebra C{ζ}, and which corresponds
via B to a subalgebra (for the ordinary product of formal series) of z−1C[[z−1]].
Deﬁnition 4 The space b
H(R) of all holomorphic functions of R, equipped with the convolution
product, is an algebra called the convolutive model of the algebra of resurgent functions. The
subalgebra ˜H = B−1  b
H(R)

of z−1C[[z−1]] is called the multiplicative model of the algebra of
resurgent functions.
The formal series in ˜H (most of which have zero radius of convergence) are called “resurgent
functions”. These deﬁnitions will in fact be extended to more general objects in the following
(see Section 3 on “singularities”).
There is no unit for the convolution in b
H(R). Introducing a new symbol δ = B1, we extend
the formal Borel transform:
B : ˜χ(z) = c0 +
X
n≥0
cnz−n−1 ∈C[[z−1]] 7→
ˆχ(ζ) = c0 δ +
X
n≥0
cn
ζn
n! ∈C δ ⊕C[[ζ]],
and also extend convolution from C[[ζ]] to C δ ⊕C[[ζ]] linearly, by treating δ as a unit (i.e. so
as to keep B a morphism of algebras). This way, C δ ⊕b
H(R) is an algebra for the convolution,
which is isomorphic via B to the algebra C ⊕˜H. Observe that
C{z−1} ⊂C ⊕˜H ⊂C[[z−1]]1.
Having dealt with multiplication of formal series, we can study composition and its image in
C δ ⊕b
H(R):
Proposition 1 Let ˜χ ∈C ⊕˜H. Then composition by z 7→z + ˜χ(z) deﬁnes a linear opera-
tor of C ⊕˜H into itself, and for any ˜ψ ∈˜H the Borel transform of ˜α(z) = ˜ψ(z + ˜χ(z)) =
P
r≥0
1
r!∂r ˜ψ(z)˜χr(z) is given by the series of functions
ˆα(ζ) =
X
r≥0
1
r!

(−ζ)r ˆψ(ζ)

∗ˆχ∗r(ζ)
(14)
(where ˆχ = B ˜χ and ˆψ = B ˜ψ), which is uniformly convergent in every compact subset of R.
The convergence of the series stems from the regularizing character of convolution (the
convergence in the principal sheet of R can be proved by use of (11); see [Eca81, Vol. 1]
or [CNP93] for the convergence in the whole Riemann surface).
The notation ˆα = ˆψ ⊛(δ′ + ˆχ) and the name “composition-convolution” are used in [Mal95],
with a symbol δ′ = Bz which must be considered as the derivative of δ. The symbols δ and δ′
will be interpreted as elementary singularities in Section 3.
In Proposition 1, the operator of composition by z 7→z + ˜χ(z) is invertible; in fact, Id +˜χ
has a well-deﬁned inverse for composition in Id +C[[z−1]], which turns out to be also resurgent:
Proposition 2 If ˜χ ∈C⊕˜H, the formal transformation Id +˜χ has an inverse (for composition)
of the form Id + ˜ϕ with ˜ϕ ∈˜H.
This can be proven by the same arguments as Proposition 1, since the Lagrange inversion
formula allows one to write
˜ϕ =
X
k≥1
(−1)k
k!
∂k−1 ˜χk
,
hence ˆϕ = −
X
k≥1
ζk−1
k!
ˆχ∗k.
(15)
One can thus think of z 7→z + ˜χ(z) as of a “resurgent change of variable”.
Similarly, substitution of a resurgent function without constant term into a convergent series
is possible:
Proposition 3 If C(w) = P
n≥0 Cnwn ∈C{w} and ˜ψ ∈˜H, then the formal series C ◦˜ψ(z) =
P
n≥0 Cn ˜ψn(z) belongs to C ⊕˜H.
The proof consists in verifying the convergence of the series B(C ◦˜ψ) = P
n≥0 Cn ˆψ∗n.
As a consequence, any resurgent function with nonzero constant term has a resurgent mul-
tiplicative inverse: 1/(c + ˜ψ) = P
n≥0(−1)nc−n−1 ˜ψn ∈C ⊕˜H. The exponential of a resurgent
function ˜ψ is also a resurgent function, the Borel transform of which is the convolutive exponen-
tial
exp∗( ˆψ) = δ + ˆψ + 1
2!
ˆψ ∗ˆψ + 1
3!
ˆψ ∗ˆψ ∗ˆψ + . . .
(in this case the substitution is well-deﬁned even if ˜ψ(z) has a constant term).
We end this section by remarking that the role of the lattice 2πi Z in the deﬁnition of R is
not essential in the theory of resurgent functions. See Section 3.3 for a more general deﬁnition of
the space of resurgent functions (in which the location of singular points is not a priori restricted
to 2πi Z), with a property of stability by convolution as in Theorem 1, and with alien derivations
more general than the ones to be deﬁned in Section 2.3.
