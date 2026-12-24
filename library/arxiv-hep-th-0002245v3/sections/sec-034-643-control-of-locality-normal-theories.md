---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-034-643-control-of-locality-normal-theories
section_title: "Control of locality. Normal theories"
section_number: 6.4.3
pages: 45-46
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
For theorem 6.5 to be valid in the space of local forms, we need more information on
how the derivatives appear in the Lagrangian. Let N∂ be the counting operator of
the derivatives of the ﬁelds and antiﬁelds, N∂ = N∂φ +N∂φ∗ +N∂C ∗, where N∂φ =∑
kkφi
(λ1...λk)
∂
∂φi
(λ 1...λ k)
and similarly for the antiﬁelds. The equations of motions Li = 0
are partial diﬀerential equations of order ri and gauge transformations involve a
maximum of ¯lα derivatives (¯lα = 1 for theories of the Yang-Mills type). We deﬁne
A =
∑
k≥0
[
riφ∗
i(λ1...λk)
∂
∂φ∗
i(λ1...λk)
+mαC ∗
α(λ1...λk)
∂
∂C ∗
α(λ1...λk)
]
where mα = ¯lα + maxi,l,(ν1...νl){ri +n∂φ(R+i(ν1...νl)
α )} with n∂φ(R+i(ν1...νl)
α ) the largest
eigenvalue of N∂φ contained in R+i(ν1...νl)
α . In standard, pure Yang-Mills theory, A
reads explicitly
A =
∑
k≥0
[
2A∗µ
I(λ1...λk)
∂
∂A∗µ
I(λ1...λk)
+ 3C ∗
I(λ1...λk)
∂
∂C ∗
I(λ1...λk)
]
, (6.22)
since the equations of motion are of second order. For pure Ch ern-Simons theory in
three dimensions, A is
A =
∑
k≥0
[
A∗µ
I(λ1...λk)
∂
∂A∗µ
I(λ1...λk)
+ 2C ∗
I(λ1...λk)
∂
∂C ∗
I(λ1...λk)
]
, (6.23)
since the equations of motion are now of ﬁrst order.
The degree K =N∂ +A is such that [ K,∂ µ] = [N∂,∂ µ] = ∂µ and
[K,δ ] =
∑
k≥0
[
∂(µ1...µk)[(N∂φ −ri)Li] ∂
∂φ∗
i(µ1...µk)
+∂(µ1...µk)[
¯lα∑
l≥0
(N∂φ +ri +l −mα)R+i(ν1...νl)
α φ∗
i(ν1...νl)] ∂
∂C ∗
α(µ1...µk)
]
. (6.24)
It follows that δ = ∑
tδt, [K,δ t] = tδt with t ≤ 0. For a linearizable theory, we
have now two degrees: the degree of homogeneity in the ﬁelds, antiﬁelds and their
derivatives, for whichδ has only nonnegative eigenvalues and the K degree, for which
δ has only nonpositive eigenvalues.
A linearizable theory is called a normal theory if the homolo gy of δ(0),0 is trivial in
positive antiﬁeld number. Let us deﬁne furthermore δint,t := ∑
n≥1δ(n),t. Examples
of normal theories are (i) pure Chern-Simons theory in three dimensions, (ii) pure
Yang-Mills theory; (iii) standard model. For instance, in t he ﬁrst case, δ(0),0 reduces
to the Koszul-Tate diﬀerential of the U(1)dim(G) Chern-Simons theory, while in the
second case, it reduces to the Koszul-Tate diﬀerential for a set of free Maxwell ﬁelds.
For these free theories, we have seen that theorem 5.1 holds, and thus, indeed, we
have “normality” of the full theory.
Theorem 6.6 For normal theories, the results of theorem 6.5 extend to the space of
forms with coeﬃcients that are polynomials in the diﬀerenti ated ﬁelds, the antiﬁelds
and their derivatives and power series in the undiﬀerentiat ed ﬁelds. Furthermore, if
δint,0 = 0, they extend to the space of polynomials in the ﬁelds, the ant iﬁelds and their
derivatives.
The proof is given in the appendix 6.B.
The condition in the last part of this theorem is fulﬁlled by t he Lagrangian of pure
Chern-Simons theory, pure Yang-Mills theory or the standar d model, because the
interaction terms in the Lagrangian of those theories conta in less derivatives than the
quadratic terms. Thus theorem 6.6 holds in full in these case s. The condition would
not be fulﬁlled if the theory contained for instance the loca l function exp(∂µ∂µφ/k).
We thus see that normal, local theories and eﬀective theorie s have the same prop-
erties from the point of view of the cohomology groups H(δ|d). For this reason, the
terminology “normal theories” will cover both cases in the s equel.
Remark. Part (iii) of theorems 6.5, 6.6 means that global symmetries with on-
shell vanishing characteristics are necessarily trivial g lobal symmetries in the sense
of lemma 6.1. In particular, in the absence of non trivial Noe ther identities, weakly
vanishing global symmetries are necessarily related to ant isymmetric combinations of
the equations of motions through integrations by parts.
