---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-055-92-general-properties-of-the-descent-equations
section_title: "General properties of the descent equations"
section_number: 9.2
pages: 71-73
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We shall now review the derivation and some basic properties of the descent equations,
assuming that (9.1) holds.
Derivation of the descent equations. Let ωm be a cocycle of H ∗,m(s|d),
sωm +dωm−1 = 0. (9.2)
Two cocycles are equivalent in H ∗,m(s|d) when they diﬀer by a trivial solution of the
consistency condition,
ωm ∼ω′m ⇔ ωm −ω′m =sηm +dηm−1. (9.3)
Applying s to Eq. (9.2) yields d(sωm−1) = 0 (due to s2 = 0 and sd +ds = 0),
i.e., sωm−1 is a d-closed (m − 1)-form. Let us assume that m − 1 > 0 (the case
m − 1 = 0 is treated below). Using (9.1), we conclude that sωm−1 is d-exact, i.e.,
there is an ( m − 2)-form such that sωm−1 +dωm−2 = 0. Hence, ωm−1 is a cocycle of
H ∗,m−1(s|d). Moreover, due to the ambiguity (9.3) in ωm, ωm−1 is also determined
only up to a coboundary of H ∗,m−1(s|d). Indeed, when ωm solves Eq. (9.2), then
ω′m =ωm+sηm+dηm−1 fulﬁlls sω′m+dω′m−1 = 0 with ω′m−1 =ωm−1+sηm−1+dηm−2.
Now, two things can happen:
(a) either ωm−1 is trivial in H ∗,m−1(s|d), ωm−1 = sηm−1 +dηm−2; then we can
substituteω′m−1 =ωm−1 −sηm−1 −dηm−2 = 0 and ω′m =ωm −dηm−1 for ωm−1 and
ωm respectively and obtain sω′m = 0; we say that ωm has a trivial descent;
(b) or ωm−1 is nontrivial in H ∗,m−1(s|d); then there is no way to make ωm s-
invariant by adding a trivial solution to it; we say that ωm has a nontrivial descent.
In case (b), we treat sωm−1 +dωm−2 = 0 as Eq. (9.2) before: acting with s on it
givesd(sωm−2) = 0; if m − 2 ⁄= 0, this implies sωm−2 +dωm−3 = 0 for some ( m − 3)-
form thanks to (9.1). Again there are two possibilities: eit herωm−2 is trivial and can
be removed through suitable redeﬁnitions such that sω′m−1 = 0; or it is nontrivial.
In the latter case one continues the procedure until one arri ves at sωm = 0 at some
nonvanishing form-degree m (possibly after suitable redeﬁnitions), or until the form-
degree drops to zero and one gets the equation d(sω0) = 0.
From the equation d(sω0) = 0, one derives, using once again (9.1), sω0 = α for
some constant α ∈ R. If one assumes that the equations of motion are consistent -
which one better does! - , then α must vanish and the conclusion is the same as in the
previous case. This is seen by decomposing sω0 =α into pieces with deﬁnite antiﬁeld
number and pure ghost number. Since α is a pure number and has thus vanishing
antiﬁeld number and pure ghost number, the decomposition yi elds in particular the
equation δa = α where a is the piece contained in ω0 which has antiﬁeld number 1
and pure ghost number 0. Due to δa ≈ 0, this makes only sense if α = 0 because
otherwise the equations of motion would be inconsistent (as one could have, e.g.,
0 = 1 on-shell 9).
9Such an inconsistency would arise, for instance, if one had a neutral scalar ﬁeld Φ with La-
grangian L = Φ. This Lagrangian yields the equation of motion 1 = 0 and mus t be excluded.
Having 1 = sω would of course completely kill the cohomology of s. We have not investigated
whether inconsistent Lagrangians (in the above sense) are e liminated by the general conditions im-
posed on L in the introduction, and so, we make the assumption separate ly. Note that a similar
diﬃculty does not arise in the descent associated with γ; an equation like 1 = γω is simply impos-
sible, independently of the Lagrangian, because 1 has vanis hing pure ghost number while γω has
pure ghost number equal to or greater than 1. For s, the relevant grading is the total ghost number
and can be negative.
We conclude: when (9.1) holds, Eq. (9.2) implies in physical ly meaningful theories
that there are forms ωp, p =m,...,m fulﬁlling
sωp +dωp−1 = 0 for p =m + 1,...,m , sω m = 0 (9.4)
with m ∈ {0,...,m }. Eqs. (9.4) are called the descent equations. We call the for ms
ωp, p = m,...,m − 1 descendants of ωm, and ωm the bottom form of the descent
equations.
Furthermore we have seen that ωm and its descendants are determined only up
to coboundaries of H(s|d). In fact, for given cohomology class H ∗,m(s|d) represented
by ωm, this is the only ambiguity in the solution of the descent equ ations, modulo
constant forms at form-degree 0. This is so because a trivial solution of the consistency
condition can only have trivial descendants, except that ω0 can contain a constant.
Indeed, assume that ωp is trivial, ωp =sηp +dηp−1. Inserting this in sωp +dωp−1 = 0
gives d(ωp−1 −sηp−1) = 0 and thus, by (9.1), ωp−1 = sηp−1 +dηp−2 +δp−1
0 α where
α ∈ R can occur only when p − 1 = 0. Hence, when ωp is trivial, its ﬁrst descendant
ωp−1 is necessarily trivial too, except for a possible pure numbe r when p = 1. By
induction this applies to all further descendants too.
Shortest descents. The ambiguity in the solution of the descent equations impli es
in particular that all nonvanishing forms which appear in th e descent equations can
be chosen such that none of them is trivial in H(s|d) because otherwise we can
“shorten” the descent equations. In particular, there is th us a “shortest descent” (i.e.,
a maximal value of m) for every nontrivial cohomology class H ∗,m(s|d). A shortest
descent is realized precisely when all the forms in the desce nt equations are nontrivial.
An equivalent characterization of a shortest descent is tha t the bottom form ωm is
nontrivial in H ∗,m(s|d) if m > 0, respectively that it is nontrivial in H ∗,0(s|d) even
up to a constant if m = 0 (i.e., that ωm ⁄= sηm +dηm−1 +δm−1
0 α, α ∈ R). The
latter statement holds because the triviality of any nonvan ishing form in the descent
equations implies necessarily that all its descendants, an d thus in particular ωm, are
trivial too except for a number that can contribute to ω0. Of course, the shortest
descent is not unique since one may still make trivial redeﬁn itions which do not
change the length of a descent.
