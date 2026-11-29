---
doc_id: arxiv-math-0312084v1
doc_title: "Noncommutative Hypergeometry"
section_id: sec-001-1-two-equations
section_title: "Two equations"
section_number: 1
pages: 2-2
source_pdf: 0312084.pdf
source_sha256: c075407b261434de
toc_source: outline
doc_brief: "Noncommutative Hypergeometry — A certain special function of the generalized hypergeometric vari- ety is shown to fulﬁll a host of useful noncommutative identities."
---
Note that our function satisﬁes diﬀerence equations
(2)
γ(z + τ)
γ(z)
= 1 −e −2iπz
and
γ(z + 1)
γ(z)
= 1 −e −2iπz/τ,
and is indeed their only common solution – up to multiplication by an elliptic func-
tion of periods 1 and τ that is, but this little ambiguity is easily avoided by adding
a kind of minimal asymptotic condition that γ(z) goes to 1 as z goes southeast,
that is z →∞in the sector arg(−τ) < arg z < 0. So, these two equations can and
will serve as a workable alternative to the inﬁnite product deﬁnition. They also
help explain the rather obscure title of this article.
On the one hand, each of the two resembles the most famous diﬀerence equation
Γ(z + 1)
Γ(z)
= z ,
which deﬁnes Euler’s Gamma function.
Hence ‘hypergeometry’, and hence our
function ought to be called, say, a double or elliptic gamma function – but since
those names are already taken, let us settle for γ-function.
On the other hand, our two equations can be rewritten as
e −2iπz γ(z) + γ(z + τ) = γ(z)
and
e −2iπz/τ γ(z) + γ(z + 1) = γ(z) ,
or in operator form
(2′)
(e −2iπz + e τ d/dz)γ = γ
and
(e −2iπz/τ + e d/dz)γ = γ ,
where, by usual abuse of notation, z and d/dz stand for operators of multiplication
and diﬀerentiation by z, that is
(zf)(z) = zf(z)
and
d
dz f(z) = f ′(z) .
This identiﬁes the γ-function as an eigenfunction of useful operators and so gives
everything we do some sort of ‘noncommutative’ meaning. For instance, if those
operators share one eigenfunction, might they also share the rest of them and be
therefore functions of each other? Yes indeed, it is easily checked that functions
ψλ(z) = e −2iπλz/τ γ(z −λ)
satisfy full spectral equations
(3) (e −2iπz+e τ d/dz)ψλ = e −2iπλ ψλ
and
(e −2iπz/τ+e d/dz)ψλ = e −2iπλ/τ ψλ .
Hence, by comparing the respective eigenvalues and optimistically assuming that
functions ψλ span some reasonable functional space like L2 on the dotted line in
Figure 1, follows a somewhat surprising relation
(4)
(e −2iπz + e τ d/dz) 1/τ = e −2iπz/τ + e d/dz,
which has previously only been noticed in one particular case that 1/τ is positive
integer. Let us not get ahead of ourselves, though, and get over with the hyperge-
ometric part ﬁrst.
