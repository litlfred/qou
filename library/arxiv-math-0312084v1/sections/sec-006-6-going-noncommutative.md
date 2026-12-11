---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-006-6-going-noncommutative
section_title: "Going noncommutative"
section_number: 6
pages: 6-7
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
Let us go back to the tau-binomial theorem to try and interpret it as an operator
relation. The form (7′) is best suited for that. Apply the reﬂection formula (5) one
more time to obtain
(7′′)
γ(1 + τ −z) ˆγ(z −y)γ(y) =
Z
SE
NW
dζ ˆγ(z −ζ)γ(1 + τ −ζ)γ(ζ) ˆγ(ζ −y) ,
where, as before, ˆγ(z) = γ(1)/γ(1+τ −z) is Fourier image of the γ-function. This
indeed lends itself to be interpreted as operator relation
abc = bacb ,
where a and c are operators of pointwise multiplication by γ(1 + τ −z) and γ(z),
af (z) = γ(1 + τ −z)f (z)
and
cf (z) = γ(z)f (z),
and b is that of convolution with ˆγ,
bf (z) =
Z
SE
NW
dζ ˆγ(z −ζ)f (ζ).
So if z and d/dz stand, as before, for operators of multiplication and diﬀerentiation
by z, then, by near tautology,
a = γ(1 + τ −z)
and
c = γ(z) ,
and, by a textbook argument about multiplication vs convolution,
Z
SE
NW
dζ ˆγ(z −ζ)f (ζ) =
Z
SE
NW
dζ ˆγ(ζ)f (z −ζ)
=
Z
SE
NW
dζ ˆγ(ζ)e −ζ d/dz f (z) = γ

−τ
2iπ
d
dz

f (z) ,
that is
b = γ

−τ
2iπ
d
dz

.
Thus, a direct operator translation of the tau-binomial theorem reads
(12)
γ(1+τ−z)γ

−τ
2iπ
d
dz

γ(z) = γ

−τ
2iπ
d
dz

γ(1+τ−z)γ(z)γ

−τ
2iπ
d
dz

,
but before you say a word, here is another, not so direct but shorter one.
Apply the reﬂection formula (5) to a diﬀerent part of (7′) to obtain
(7′′′)
ˆγ(z −y)γ(y) = γ(z)
Z
SE
NW
dζ e iπ(ζ−z)(1+τ−ζ−z)/τ ˆγ(z −ζ) ˆγ(ζ −y) ,
or
bc = ceb ,
where operators b and c are the same as above, and e acts as
ef (z) =
Z
SE
NW
dζ e iπ(ζ−z)(1+τ−ζ−z)/τ ˆγ(z −ζ)f (ζ) .
It is then easy to ﬁgure out that
e = γ

−τ
2iπ
d
dz + z −1 + τ
2

and thus obtain Kashaev’s ‘pentagon identity’4
(13)
γ

−τ
2iπ
d
dz

γ(z) = γ(z)γ

−τ
2iπ
d
dz + z −1 + τ
2

γ

−τ
2iπ
d
dz

.
4No, it is not called that because it features ﬁve factors. See (Kashaev 2000) for an explanation
and further references.
NONCOMMUTATIVE HYPERGEOMETRY
7
If this is still not good enough, rewrite (7) as
(7′′′′)
γ(λ)ψλ(z) = γ(z)
Z
SE
NW
dζ ˆγ(z −ζ)ψλ(ζ) ,
or
γ(λ)ψλ = cb ψλ ,
where b and c are the same as above, and ψλ(z) = e −2iπλz/τ γ(z −λ) are the
same eigenfunctions that have already appeared twice on these pages (Sections 1
and 4). So, this is just another spectral equation on functions that already satisfy
two. Hence, by comparing the respective eigenvalues here and, say, in the ﬁrst of
equations (3), we have
γ

−log(e −2iπz + e τ d/dz)
2iπ

= γ(z)γ

−τ
2iπ
d
dz

,
or, more compactly,
(14)
X(e −2iπz + e τ d/dz) = X(e −2iπz) X(e τ d/dz) ,
where X is the function such that
X(e −2iπz) = γ(z) ,
that is
X(w) = γ

−log w
2iπ

=
(q 2w; q 2)∞
(w 1/τ; q −2/τ 2)∞
=
(1 −q 2w)(1 −q 4w)(1 −q 6w) . . .
1 −w 1/τ1 −q −2/τ 2w 1/τ1 −q −4/τ 2w 1/τ
. . . .
This is called ‘Sch¨utzenberger’s equation’ after the famous French combinatorialist
who discovered such noncommutative exponentiality ﬁfty years ago. He did without
those scary 1/τ-th powers though. I will explain after a remark.
Remember we were wondering how the same function could emulate the Gamma
and exponential functions at the same time?
Now we know.
The X-function
may have zeros, poles and a cut, but it is the exponential property that counts,
and on this grounds alone it should be accepted as a legitimate ‘noncommutative’
exponential function. It must be stressed, though, that the exponential property
itself has also become ‘noncommutative’. What happens, then, if the same factors
are multiplied the other way around? As it turns out, this:
(15)
X(e τ d/dz) X(e −2iπz) = X(e −2iπz −e −2iπze τ d/dz + e τ d/dz) .
The derivation is quite similar to that of Sch¨utzenberger’s equation (14) and is
therefore left as an exercise.
