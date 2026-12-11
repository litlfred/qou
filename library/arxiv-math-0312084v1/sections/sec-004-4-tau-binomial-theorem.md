---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-004-4-tau-binomial-theorem
section_title: "Tau-binomial theorem"
section_number: 4
pages: 4-5
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
The more immediate question is, what about the beta integral? This is settled by
Kashaev-Ponsot-Teschner’s ‘tau-binomial theorem’: for all y̸ = k+lτ (Z ∋k, l ≤0)
we have
(7)
γ(y)γ(z)
γ(y + z) = γ(1)
Z
SE
NW
dζ e 2iπζz/τ γ(y −ζ)
γ(1 + τ −ζ)
,
provided the middle part of the integration line is rerouted, if necessary, so as to
separate zeros of γ(1 + τ −ζ) from poles of γ(y −ζ).2 This is a straightforward
extension of the tau-gamma integral (6), in the sense that it reduces to the latter
as y goes southeast, and is veriﬁed along the same lines, that is by comparing
equations with respect to z and evaluating contribution of the pole at ζ = 0. The
next question, then, is whether further extension is possible. The short answer is
no, there are no more Fourier integrals left to take. A longer answer follows in the
next section, but to wrap this one up, let us consider another two useful limit cases.
First, send y + z to zero to obtain in the limit
δ(y) = −1
τ
Z
SE
NW
dζ e −2iπζy/τ γ(y −ζ)
γ(1 + τ −ζ)
,
or, after a suitable change of variables,
(8)
δ(z −y) =
Z
SE
NW
dλ ψλ(z)ψλ(y) ,
where ψλ(y) = e −2iπζy/τ γ(y −ζ) are those same (generalized) eigenfunctions from
Section 1, and ψλ(z) = (−1/τ) e 2iπλz/τ/γ(1 + τ −λ + z). I leave it to the reader
to ﬁgure out the details, but the upshot is, anyway, that functions ψλ do indeed
span a wide range of functional spaces, which consist of functions that are, loosely
speaking, well-behaved in the northwestern and southeastern quarters (as mapped
in Figure 1) of the complex plane. This bodes well for potential ‘noncommutative’
applications, but, again, let us get over with the hypergeometric part ﬁrst.
Second, apply the reﬂection formula (5) a few times and change variables so that
the tau-binomial theorem (7) becomes
(7′)
γ(1 + τ −z)γ(y)
γ(1 + τ −z + y) = −τ γ(1)3
Z
SE
NW
dζ
e iπζ(1+τ−ζ)/τ
γ(1 + τ −z + ζ)γ(1 + τ −ζ + y) ,
then send both y and −z southeast to reduce things to the Gaussian integral
1 = −τ γ(1)3
Z
SE
NW
dζ e iπζ(1+τ−ζ)/τ .
2The same rule applies, without further mention, to all the integrals below: the integration
line must always separate the southwestern and northeastern ‘sequences’ of poles.
NONCOMMUTATIVE HYPERGEOMETRY
5
Hence an opportunity to evaluate γ(1) without Dedekind’s help. Take the integral
and then, in order to pick the right cubic root, go back to the inﬁnite product
expansion (1) and see that γ(1) should equal 1 if τ = i. Thus,
(9)
γ(1) = i 5/6 τ −1/2 e −iπ(1+τ)2/12τ,
but I am not sure what to make of it, and will be using γ(1) for shorthand anyway.
