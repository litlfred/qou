---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-023-514-inverse-problems
section_title: "Inverse problems"
section_number: 5.14
pages: 42-45
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
frequently and have been studied a lot for periodic ODEs (e.g., [1,114,
164,165,263,283,308] and references therein).
The periodic PDEs in this regard are much trickier and there are not
that many results available. We look here at a few examples.
5.14.1. Borg’s theorem. The famous Borg’s uniqueness theorem for
the Hill operator −d2
dx2 + q(x) with periodic potential q says:
Theorem 5.38. [49] The following claims are equivalent:
(1) The potential is constant.
(2) There are no spectral gaps.
(3)
[17] There exists an entire function, whose graph λ = f(k)
belongs to the dispersion relation.
The equivalence (1) ⇔(2) fails miserably in dimensions n > 1! In
fact, as we will see later, for any suﬃciently small bounded periodic
potential V (x) in R2 and R3, the Schr¨odinger operator −∆+ V (x) has
no gaps in the spectrum. Moreover, when the gaps do appear, there
are only ﬁnitely many of them. Thus, they clearly carry insuﬃcient
information for recovery of the potential. Spectral gaps in higher di-
mensions do not provide nearly as much information as in the ODE
case. However, the equivalence (1) ⇔(3) probably still holds:
Conjecture 5.39. The following claims are equivalent:
(1) The potential is constant.
(2) There exists an entire function, whose graph λ = f(k) belongs
to the dispersion relation.
In 2D, the conjecture was proven by Kn¨orrer and Trubowitz [230].
5.14.2. Floquet rigidity. Let us consider the Schr¨odinger operator H =
−∆+ V (x) with the potential periodic with respect to a lattice Γ
and the corresponding Bloch operators H(k), which have, as we know,
discrete spectra.
Deﬁnition 5.40.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
43
• The periodic spectrum is deﬁned as follows:
(5.21) σ0(H) := σ(H(0)) = spectrum of H on Γ-periodic functions.
• The k-spectrum is deﬁned as follows:
(5.22)
σk(H) := σ(H(k))
= spectrum on Bloch functions with quasimomentum k.
Clearly, the union over all k of the graphs of these spectra forms the
Bloch variety for H.
Deﬁnition 5.41.
• The Γ-periodic potentials V and W are isospectral, if
(5.23)
σ0(−∆+ V ) = σ0(−∆+ W).
• The Γ-periodic potentials V and W are Floquet isospectral,
if
(5.24)
σk(−∆+ V ) = σk(−∆+ W), ∀k ∈Rn.
One is interested in understanding when two potentials are isospec-
tral, or even Floquet isospectral. These questions have been understood
well in 1D (see, e.g., [283]), while for n ≥2 problems are far from being
resolved.
There are simple examples of isospectral potentials. For instance,
one observes
Lemma 5.42.
(1) Potentials V (x) and W(x) = V (±x + a), for any a ∈Rn, are
Floquet isospectral.
(2) If the lattice Γ is invariant with respect to an orthogonal trans-
formation O of Rn, then the potentials V (x) and V (Ox) are
isospectral.
Imposing the following condition on the lattice Γ, one eliminates the
second option in the lemma above:
Deﬁnition 5.43. A lattice Γ has a simple length spectrum, if
(5.25)
If γ1, γ2 ∈Γ and |γ1| = |γ2|, then γ2 = ±γ1.
One other option is to use the well known results on 1D isospectrality.
Indeed, let v(s) and w(s) be smooth 1-periodic functions of one variable
and δ be a vector such that
(5.26)
{δ · γ | γ ∈Γ} = Z.
It is easy to establish [126, 128] that if 1D potentials v and w are
isospectral, then the “ridge” n-dimensional potentials v(δ · x)
44
PETER KUCHMENT
and w(δ · x) are isospectral. One wonders whether there are any
other options for isospectrality (Floquet isospectrality)15.
Many signiﬁcant results on multi-dimensional isospectrality were ob-
tained by Eskin-Ralston-Trubowitz in [126,128] (see also an overview
in [127]), mostly under conditions of analyticity of the potentials and
the simplicity of the length spectrum (5.25). See also preceding and
following works of various authors with additional results and related
discussions in [22,124–126,177–179,188,189,210–212,387,394].
We present below a few results of [126,128]16.
Theorem 5.44. Suppose that the length spectrum of Γ is simple and
Γ-periodic potentials V and W are analytic, then
• If V and W are isospectral, then they are Floquet isospectral.
• Let k0 ∈Rn be such that cos(2πk0 · γ)̸ = 0 for all γ ∈Γ.
If σk0(−∆+ V ) = σk0(−∆+ W), then V and W are Floquet
isospectral.
This result shows that (under appropriate conditions) the whole Flo-
quet spectrum (i.e., the whole Bloch variety) has an overdetermined
information, and the ﬁber of BH over an appropriate quasimomentum
k0 carries as much information as the whole BH.
It is natural to look in the “horizontal,” i.e. along quasimomenta,
direction. In particular,
does the knowledge of a single band function λj(k) determine
the whole dispersion relation (Bloch variety)?
In fact, the Conjecture 5.17 (proven in 1D and 2D) implies, if correct,
that even any open part of a single branch λj(k) uniquely
determines the dispersion relation.
Let now V be a C∞Γ-periodic potential with the Fourier series
expansion
(5.27)
V (x) =
X
δ∈Γ∗
aδeiδ·x.
Deﬁnition 5.45. Let γ ∈Γ. The reduced potential Vγ(x) is deﬁned
as follows:
(5.28)
Vγ(x) =
1
Z
0
V (x + sγ)ds =
X
δ·γ=0
aδeiδ·x.
15One can easily achieve Floquet isospectrality by allowing complex potentials
[245, Theorem 4.1.2].
16The sophisticated techniques used in [126, 128] to prove the results involved,
in particular, the spectral invariants extracted from the heat and wave kernel
asymptotics.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
45
Another important observation in [126–128] concerns the relations
between the Floquet spectra of the original and reduced potentials:
Theorem 5.46. For any γ ∈Γ, the Floquet spectrum σk(−∆+ V )
determines uniquely σk(−∆+ Vγ) .
Let now δ ∈Γ∗be such that there exists γ0 ∈Γ for which δ·γ0 = 2π.
Then one can introduce the 1D directional potential
(5.29)
Vδ(s) :=
∞
X
n=−∞
anδeins
Theorem 5.47. The Floquet spectrum σk(−∆+V ) determines uniquely
the Floquet spectra of the 1D spectral problems
(5.30)

−|δ|2 d2
ds2 + Vδ(s)

u(s) = λu(s)
for any directional potential Vδ.
The isospectrality of potentials V (±x+a) suggests a question whether
under some conditions one can prove that, modulo shifts, the number
of isospectrality classes is ﬁnite. A variety of important results of this
type can be found in the paper [128] by Eskin, Ralston, and Trubowitz.
See also Gieseker, Kn¨orrer, and Trubowitz [173,174] for inverse spectral
results for discrete periodic operators on Z2.
An alternative approach to the inverse spectral problem for periodic
potentials was provided by Veliev [390, Ch. 4].
