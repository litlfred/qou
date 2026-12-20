---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-038-66-appendix-6a-noethers-second-theorem
section_title: "Appendix 6.A: Noether’s second theorem"
section_number: 6.6
pages: 49-53
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We discuss in this appendix the general relationship betwee n Noether identities, gauge
symmetries and “dependent” ﬁeld equations.
In order to do so, it is convenient to extend the jet-spaces by introducing a new
ﬁeld ǫ. A gauge symmetry on the enlarged jet-space is deﬁned to be an inﬁnitesimal
ﬁeld transformation ⃗Q(ǫ) leaving the Lagrangian invariant up to a total derivative,
⃗Q(ǫ)L0 +∂µj′µ(ǫ) = 0. (6.27)
The characteristicQi(ǫ) = ∑
l≥0Qi(µ1...µl)ǫ(µ1...µl) depends linearly and homogeneously
on ǫ and its derivatives ǫ(µ1...µl) up to some ﬁnite order.
A “Noether operator” is a diﬀerential operator N i(µ1...µl)∂(µ1...µl) that yields an
identity between the equations of motion,
∑
l≥0
N i(µ1...µl)∂(µ1...µl)Li = 0. (6.28)
We consider theories described by a Lagrangian that fulﬁlls regularity conditions
as described in section 5.1.3 (“irreducible gauge theories ”). Namely, the original
equations of motion are equivalent to a set of independent eq uations {La} (which can
be taken as coordinates in a new coordinate system on the jet- space) and to a set of
dependent equations {L∆ } (which hold as a consequence of the independent ones).
Explicitly,∂(µ1...µl)Li = L∆ N ∆
(µ1...µl)i +LaN a
(µ1...µl)i, where the matrix N M
(µ1...µl)i, with
M = {a, ∆ } is invertible.
Furthermore, we assume that the dependent equations are gen erated by a ﬁnite
set {Lα} of equations (living on ﬁnite dimensional jet-spaces) thro ugh repeated dif-
ferentiations, {L∆ } ≡ {Lα,∂ ρLα,∂ (ρ1ρ2)Lα,... }, and that these successive derivatives
are independent among themselves. For instance, the split {L∆ ,L a} made in section
5.1.3 in the pure Yang-Mills case corresponds to {Lα} ≡ {∂0L0
I }.
Lemma 6.2 Associated to the dependent equations of motions, there exi sts a set
of Noether operators {∑ ¯lα
l≥0R+i(µ1...µl)
α ∂(µ1...µl)}, which are non trivial, in the sense
that they do not vanish weakly, and which are irreducible, in the sense that if∑
m≥0Z +α(ν1...νm)∂(ν1...νm)◦[∑ ¯lα
l≥0R+i(µ1...µl)
α ∂(µ1...µl)] ≈ 0 (as an operator identity) then∑
m≥0Z +α(ν1...νm)∂(ν1...νm) ≈ 0 (i.e. all Z’s vanish weakly).
Proof: Applying the equivalent of lemma 5.1 to the equations Lα, we getLα =L¯ak¯a
α
where {L¯a} is a ﬁnite subset of {La}. These are Noether identities whose left hand
sides can be written in terms of the original equations of mot ion,
¯lα∑
l≥0
R+i(µ1...µl)
α ∂(µ1...µl)Li =Lα −L¯ak¯a
α, (6.29)
for some R+i(µ1...µl)
α . Note that the expression on the right hand side takes the for m
Lα −L¯ak¯a
α =R+β
α Lβ +R+¯a
α L¯a, (6.30)
where R+β
α = δβ
α and R+¯a
α = −k¯a
α, i.e., R+i(µ1...µl)
α ≡ (R+β
α ,R +¯a
α ). The presence of δβ
α
then implies the ﬁrst part of the lemma.
Taking derivatives∂(ρ1...ρm), m = 0, 1,... , of (6.29) we get the identities
∂(ρ1...ρm)[R+i(µ1...µl)
α ∂(µ1...µl)Li] = [L∆ −Laka
∆ ]M∆
(ρ1...ρm)α, (6.31)
for some functions ka
∆ and for an invertible matrix M∆
(ρ1...ρm)α analogous to the one in
(5.3). The Noether identities L∆ −Laka
∆ = 0 are equivalent to R+Γ
∆ LΓ +R+a
∆ La = 0,
where R+Γ
∆ =δΓ
∆ and R+a
∆ = −ka
∆ .
Thus, because of δΓ
∆ , if Z +∆ (R+Γ
∆ ,R +a
∆ ) ≈ 0 then Z +∆ ≈ 0. The lemma follows
from the (6.31), the fact that Z +∆ is related to Z +α(ρ1...ρm),m = 0, 1,... through the
invertible matrix M∆
(ρ1...ρm)α and the fact that the ( L∆ ,L a) are related to ∂(µ1...µl)Li
through the invertible matrix N M
(µ1...µl)i.
In terms of the equations L∆ = 0 and La = 0, the acyclicity of the Koszul-Tate
operator δC ∗
∆ =φ∗
∆ −φ∗
aka
∆ ,δφ∗
∆ =L∆ ,δφ∗
a =La follows directly by introducing new
generators ˜φ∗
∆ =φ∗
∆ −φ∗
aka
∆ . Using both matrices N M
(µ1...µl)i and M∆
(ρ1...ρm)α, one can
verify that the Koszul-Tate operator is given in terms of the original equations by
(6.13).
Lemma 6.3 The irreducible set of Noether operators associated to the d ependent
equations of motion is a generating set of non trivial Noethe r identities in the follow-
ing sense: every Noether operator ∑
m≥0N i(µ1...µm)∂(µ1...µm) can be decomposed into
the direct sum of
∑
n≥0
Z +α(ρ1...ρn)∂(ρ1...ρn) ◦ [
¯l∑
l≥0
R+i(λ1...λl)
α ∂(λ1...λl)] (6.32)
with Z +α(ρ1...ρn) ⁄≈0, n = 0, 1,... and the weakly vanishing piece
∑
m,n≥0
M j(ν1...νn)i(µ1...µm)[∂(ν1...νn)Lj]∂(µ1...µm), (6.33)
where M j(ν1...νn)i(µ1...µm) is antisymmetric in the exchange of j(ν1...ν n) and
i(µ1...µ m).
Proof: Every Noether identity can be written as a δ cycle in antiﬁeld num-
ber 1, δ(∑
mN i(µ1...µm)φ∗
i|(µ1...µm)) = 0, which implies because of theorem 5.1 that∑
mN i(µ1...µm)φ∗
i|(µ1...µm) =δb2 with
b2 =
∑
n≥0
C ∗
α|(ρ1...ρn)Z +α(ρ1...ρn) + 1
2
∑
n,m≥0
φ∗
j(ν1...νn)φ∗
i(µ1...µm)M j(ν1...νn)i(µ1...µm), (6.34)
or explicitly
∑
m≥0
N i(µ1...µm)φ∗
i|(µ1...µm) =
∑
n≥0
Z +α(ρ1...ρn)∂(ρ1...ρn)[
¯lα∑
l≥0
R+i(λ1...λl)
α φ∗
i(λ1...λl)]
+
∑
m,n≥0
M j(ν1...νn)i(µ1...µm)[∂(ν1...νn)Lj]φ∗
i(µ1...µm). (6.35)
Identiﬁcation of the coeﬃcients of the independent φ∗
i|(µ1...µm) gives the result that
every Noether operator can be written as the sum of (6.32) and (6.33). In order to
prove that the decomposition is direct for non weakly vanish ing Z +α(ρ1...ρn), we have
to show that every weakly vanishing Noether identity can be w ritten as in (6.33)
(and in particular we have to show this for a Noether identity of the form (6.32),
without sum over n andZ +α(ρ1...ρn) ≈ 0 for this n). Using the set of indices ( a, ∆), a
weakly vanishing Noether identity is deﬁned by N aLa +N ∆ L∆ = 0 with N a ≈ 0 and
N ∆ ≈ 0. The last equation implies as in the proof of lemma 5.1, that N ∆ = l∆ aLa
so that the Noether identity becomes ( N a +L∆ l∆ a)La = 0. In terms of the new
generators ˜φ∗
∆ =φ∗
∆ −ka
∆ φ∗
a, ˜φ∗
a =φ∗
a the Koszul-Tate diﬀerential δ =La
∂
∂ ˜φ∗a
+ ˜φ∗
∆
∂
∂C ∗
∆
involves only the contractible pairs. The Noether identity δ[(N a +L∆ l∆ a) ˜φ∗
a] = 0
then implies (N a +L∆ l∆ a) ˜φ∗
a = δ[ 1
2
˜φ∗
b ˜φ∗
aµ[ba]]. This proves the corollary, because we
get N a =µ[ba]Lb −L∆ l∆ a and N ∆ =l∆ aLa.
Theorem 6.9 (Noether’s second theorem) To every Noether operator∑
l≥0N i(µ1...µl)∂(µ1...µl) there corresponds a gauge symmetry ⃗Q(ǫ) given by
Qi(ǫ) = ∑
l≥0(−)l∂(µ1...µl)[N i(µ1...µl)ǫ] and, vice versa, to every gauge symmetry
Qi(ǫ), there corresponds the Noether operator deﬁned by ∑
l≥0Q+i(ν1...νl)∂(ν1...νl) ≡∑
l≥0(−)l∂(µ1...µl)[Qi(µ1...µl) · ].
Proof: The ﬁrst part follows by multiplying the Noether identity
∑
l≥0
N i(µ1...µl)∂(µ1...µl)Li (6.36)
byǫ and then removing the derivatives from the equations of moti on by integrations
by parts to get ∑
l≥0(−)l∂(µ1...µl)[ǫN i(µ1...µl)]Li +∂µjµ = 0, which can be transformed
to (6.27).
The second part follows by starting from (6.27) and doing the reverse integra-
tions by parts to get ǫ(∑
l≥0(−)l∂(µ1...µl)[Qi(µ1...µl)Li]) +∂µj′′µ = 0. Taking the Euler-
Lagrange derivatives with respect to ǫ, which annihilates the total derivative accord-
ing to theorem 4.1, proves the theorem.
The gauge transformations associated with a generating (or “complete”) set of
Noether identities are said to form a generating (or complet e) set of gauge symmetries.
Trivial gauge symmetries are deﬁned as those that correspon d to weakly vanishing
Noether operators:
Qi
T (ǫ) =
∑
m,k≥0
(−)k∂(µ1...µk)[∂(ν1...νm)LjM j(ν1...νm)i(µ1...µk)ǫ]
=
∑
m,n≥0
M +j(ν1...νm)i(λ1...λn)∂(ν1...νm)Ljǫ(λ1...λn), (6.37)
where the last equation serves as the deﬁnition of the functi ons M +j(ν1...νm)i(λ1...λn).
Note that trivial gauge symmetries do not only vanish weakly , they are moreover
related to antisymmetric combinations of equations of moti ons through integrations
by parts.
Non trivial gauge transformations are deﬁned as gauge trans formations corre-
sponding to non weakly vanishing Noether identities. In par ticular, the gauge trans-
formations corresponding to the generating set constructe d above are given by
Ri
α(ǫ) =
¯lα∑
l≥0
(−)l∂(µ1...µl)[R+i(µ1...µl)
α ǫ] =
¯lα∑
l≥0
Ri(µ1...µl)
α ∂(µ1...µl)ǫ . (6.38)
The operator Z +α ≡ ∑
m≥0Z +α(ρ1...ρm)∂(ρ1...ρm) ≈ 0 iﬀ the operator Z α ≡∑
m≥0(−)m∂(ρ1...ρm) ◦Z +α(ρ1...ρm) ≈ 0. A direct consequence of theorem 6.9 and lemma
6.3 is then
Corollary 6.3 Every gauge symmetry Qi(ǫ) can be decomposed into the direct sum
Qi(ǫ) = Ri
α(Z α(ǫ)) + Qi
T (ǫ), where the operator Z α is not weakly vanishing, while
Qi
T (ǫ) is weakly vanishing. Furthermore, Qi
T (ǫ) is related to an antisymmetric com-
bination of equations of motion through integrations by par ts.
It is in that sense that a complete set of gauge transformatio ns generates all gauge
symmetries.
