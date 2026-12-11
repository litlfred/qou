---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-003-3-under-fourier-transform
section_title: "Under Fourier transform"
section_number: 3
pages: 3-4
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
Recall another classical formula called Euler’s Gamma integral, which reads
Γ(z) =
Z ∞
0
dw
w w ze −w,
and says that Fourier transform (or Mellin to be precise) reduces the Gamma func-
tion to the exponential one. The same cannot be quite true of the γ-function, for,
as we remember, its deﬁning equations (2′) mix diﬀerentiation and multiplication
operators in a symmetric manner. So, since Fourier transform maps those opera-
tors more or less into each other, it will map the γ-function more or less into itself
rather than reduce it to anything else. Speciﬁcally, consider the Fourier integral
ˆγ(z) = −1
τ
Z
SE
NW
dζ e −2iπζz/τ γ(ζ)
along that same dotted line in Figure 1. Now one of equations (2′) translates into
ˆγ(z) = 1
τ
Z
SE
NW
dζ e −2iπζz/τ(e −2iπζ/τ + e d/dζ)γ(ζ) = (e d/dz + e 2iπz/τ) ˆγ(z) ,
and the other into ˆγ = · · · = (e τ d/dz+e 2iπz) ˆγ(z), which are, as expected, virtually
the same equations as (2′) themselves. Clearly, their general solution is
ˆγ(z) = an elliptic function with periods 1 and τ
γ(1 + τ −z)
,
but since our integral converges too well for elliptic functions to creep in, that elliptic
factor is again constant – and equals, of course, (2iπ/τ) Res γ(z)|z=0, that is, as
4
A. YU. VOLKOV
we already know, that same γ(1). Hence, after inversion, follows the ‘tau-gamma
integral’
(6)
γ(z) = γ(1)
Z
SE
NW
dζ
e 2iπζz/τ
γ(1 + τ −ζ) ,
which conﬁrms that the γ-function is indeed a Fourier image of more or less itself
rather than some quasiexponential function. Or is it that the γ-function somehow
emulates both the gamma and exponential functions? We will ﬁnd out in Section 6.
