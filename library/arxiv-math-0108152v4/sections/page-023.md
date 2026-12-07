---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-023
section_title: "Page 23"
section_number: null
pages: 23-23
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
G-BUNDLES, ISOMONODROMY AND QUANTUM WEYL GROUPS
23
Bs = −s∗(B) as usual. (Here s is the identity section of the trivial G-bundle G ×∆.) Let
χj(z) be the canonical fundamental solution of B on Sectj from Deﬁnition 5 and deﬁne
χ(z) := χjKχ−1
j . Let edj be the lift of the direction dj to the universal cover e∆∗of the
punctured disk determined by the chosen branch of log(z) and let g
Sectj be the lift of
Sectj. Let S∗denote the sector in e∆∗(of opening more than 2π) from edj −
π
2k−2 + δ to
edj +2π+
π
2k−2 −δ, and let S = Sect(edj −
π
2k−2 +δ, edj +
π
2k−2 −δ). Here δ > 0 is ﬁxed so that
no Stokes directions lie in the interior of either component of Sect(edj −
π
2k−2, edj +
π
2k−2)\S
(i.e. δ < min{|dj−dj±1|}). We now claim that there exists a holomorphic map τ : S∗→G
having an asymptotic expansion with constant term 1 in S∗and such that
τ(ze2πi) = τ(z)χ(z)
(18)
for any z ∈g
Sectj ∩S, where χ is pulled up to g
Sectj in the obvious way.
Such τ may be constructed as follows. Let S′ = Sect(edj −
π
2k−2 + δ, edj + π) and (as in [3]
Lemma 4.3.2 and using the exponential map for G) extend χ to a C∞map f : S′ →G
such that f|S = χ, f(z) = 1 for arg(z) in some neighbourhood of edj + π and f ∼1 on
all S′. (By construction χ ∼1 on Sect(edj −
π
2k−2, edj +
π
2k−2).) Then deﬁne a C∞g-valued
one-form α on ∆by letting α = f −1∂f on S′ and extending by zero. Now solve the
∂-problem g−1∂g = α for a smooth map g from some neighbourhood of 0 ∈∆to G, with
g(0) = 1. (This is possible for the same reasons as in the GLn(C) case, for which cf. e.g.
[1] p.555.) Finally deﬁne τ : S∗→G by τ = gf −1 for arg(z) ≤edj + π and τ = g for
arg(z) ≥edj + π; one easily checks this has the properties claimed.
To complete the proof deﬁne eχ(z) := τ(z)χj(z) for z in S∗(where χj is continued from
g
Sectj as a fundamental solution of B). Then (18) implies As := (deχ)eχ−1 is invariant
under rotation by 2π and so deﬁnes a g-valued one-form on a neighbourhood of 0 in
∆∗. We will show that the corresponding connection A on the trivial principal G-bundle
has the desired properties. First observe that As = τ[Bs] by holomorphicity, since this
certainly holds near 0 in g
Sectj. Since τ admits an asymptotic expansion bτ ∈G[[z]] in S∗
it follows that As admits Laurent expansion bτ[Bs]. Thus if Bs = bF[A0] (from Lemma 1)
then As = (bτ ◦bF)[A0], and so A has formal type A0 as required. Now from the range
of validity of the asymptotic expansion of τ, and from the uniqueness of the sums in
Theorem 1, we deduce that for z ∈Secti:
Σi(bτ ◦bF)(z) = τ(ez) · Σi( bF)(z)
where ez ∈e∆∗lies over z and between directions edj and edj + 2π. (On Sectj−1 and Sectj
one needs to use the extension lemma, Lemma 24, as well—which is applicable by the
choice of δ.) In turn we immediately ﬁnd that A has the same Stokes factors as B except
in Stodj(A0). Here (across dj) by deﬁnition A has Stokes factor
Φ−1
j Φj−1 = χ−1
j τ −1(z)τ(ze2πi)χj−1
if j̸ = #A, where Φi, χi denote canonical solutions of A, B respectively.
Since B has
trivial Stokes factor here χj−1 = χj and so by (18) and the deﬁnition of χ we ﬁnd
