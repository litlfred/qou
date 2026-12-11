---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-008-3-exponentiation
section_title: "Exponentiation"
section_number: 3
pages: 13-14
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
3.1. Gonshor’s exponentiation. The surreal numbers admit a well behaved ex-
ponential function deﬁned as follows.
Deﬁnition 3.1 ([Gon86, p. 145]). Let x = {x′} | {x′′} be the canonical represen-
tation of x. We deﬁne inductively
exp(x) := {0, exp(x′) · [x −x′]n, exp(x′′)[x −x′′]2n+1} |
 exp(x′′)
[x′′ −x]n
,
exp(x′)
[x′ −x]2n+1

,
where n ranges in N and
[x]n = 1 + x
1! + · · · + xn
n! ,
with the further convention that the expressions containing terms of the form
[y]2n+1 are to be considered only when [y]2n+1 > 0.
It can be shown that the function exp is a surjective homomorphism exp :
(No, +) →(No>0, ·) which extends exp on R and makes (No, +, ·, exp) into an
elementary extension of (R, +, ·, exp) (see [DMM94, Cor. 2.11, Cor. 4.6], [DE01]
and [Res93]).
We recall here a list of properties that were proved in [Gon86]. We shall use
them to give an alternative characterization of the function exp.
Fact 3.2. The function exp has the following properties.
(1) Deﬁnition 3.1 is uniform [Gon86, Cor. 10.1].
(2) The restriction of exp to R ⊆No is the real exponential function [Gon86,
Thm. 10.2].
(3) If ε ≺1, then the sequence ( εn
n! : n ∈N) is summable and exp(ε) = P
n
εn
n!
[Gon86, Thm. 10.3].
14
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
(4) The function exp is an isomorphism from (No, +, <) to (No>0, ·, <). In
particular, exp(0) = 1 and exp(x+ y) = exp(x)·exp(y) for every x, y ∈No
[Gon86, Cor. 10.1].
(5) If x > 0, then exp(ωx) = ωωg(x), where g : No>0 →No is deﬁned by
g(x) := {c(x), g(x′)} | {g(x′′)} ,
and c(x) is the unique number such that ωc(x) and x are in the same
archimedean class [Gon86, Thm. 10.11].
(6) If x = P
y ayωy is purely inﬁnite, then [Gon86, Thm. 10.13]
exp
 X
y
ayωy
!
= ω
P
y ayωg(y).
Deﬁnition 3.3. Let log : No>0 →No (called logarithm) be the inverse of exp.
We let expn and logn be the n-fold iterated compositions of exp and log with
themselves.
Remark 3.4. One can easily verify that if ε ≺1 we must have
log(1 + ε) =
∞
X
n=1
(−1)n−1 εn
n .
In the sequel we shall make repeated use of the fact that exp grows more than
any polynomial. In particular we have:
Remark 3.5. If x > N, then exp(x) ≻xn for every n ∈N.
