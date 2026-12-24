---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-003-22-gauge-theories-of-the-yang-mills-type
section_title: "Gauge theories of the Yang-Mills type"
section_number: 2.2
pages: 6-9
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
the general properties of the BRST cohomology that remain va lid in other contexts.
At the end of the report, we give some references to papers whe re the local BRST
cohomology is computed for other gauge theories by means of s imilar techniques.
2.2 Gauge theories of the Yang-Mills type
We ﬁrst deﬁne the BRST diﬀerential in the Yang-Mills context . The Yang-Mills gauge
potential is a one-form, which we denote by AI = dxµAI
µ. The gauge group can be
any ﬁnite dimensional group of the form G =G0 ×G1, where G0 is Abelian and G1 is
semi-simple. In practice, G is compact so that G0 is a product of U(1) factors while
G1 is compact and semi-simple. This makes the standard Yang-Mi lls kinetic term
deﬁnite positive. However, it will not be necessary to make t his assumption for the
cohomological calculation. This is important as non-compa ct gauge groups arise in
gravity or supergravity. The Lie algebra of the gauge group i s denoted by G.
The matter ﬁelds are denoted by ψi and can be bosonic or fermionic. They
are assumed to transform linearly under the gauge group acco rding to a completely
reducible representation. The corresponding representat ion matrices of G are denoted
byTI and the structure constants of G in that basis are written fIJ
K,
[TI,T J] = fIJ
KTK . (2.1)
The ﬁeld strengths and the covariant derivatives of the matt er ﬁelds are denoted
byF I
µν and Dµψi respectively,
F I
µν = ∂µAI
ν −∂νAI
µ +ef J K
IAJ
µAK
ν , (2.2)
Dµψi = ∂µψi +eA I
µT i
Ijψj. (2.3)
Heree denotes the gauge coupling constant(s) (one for each simple or abelian factor).
The (inﬁnitesimal) gauge transformations read
δǫAI
µ =DµǫI, δ ǫψi = −eǫ IT i
Ijψj, (2.4)
where the ǫI are the ”gauge parameters” and
DµǫI =∂µǫI +ef J K
IAJ
µǫK. (2.5)
In the BRST formalism, the gauge parameters are replaced by a nticommuting ﬁelds
C I; these are the “ghost ﬁelds” of [104, 84, 102].
The Lagrangian L is a function of the ﬁelds and their derivatives up to a ﬁnite
order (“local function”),
L =L([AI
µ], [ψi]) (2.6)
(see section 1 for our notation and conventions). It is invar iant under the gauge
transformations (2.4) up to a total derivative, δǫL = ∂µkµ for some kµ that may be
zero. The detailed form of the Lagrangian is left open at this stage except that we
assume that the matter sector does not carry a gauge-invaria nce of its own, so that
(2.4) are the only gauge symmetries. This requirement is mad e for deﬁniteness. The
matter ﬁelds could carry further gauge symmetries (e.g., p-form gauge symmetries)
which would bring in further ghosts; these could be discusse d along the same lines
but for deﬁniteness and simplicity, we exclude this possibi lity.
A theory with the above ﬁeld content and gauge symmetries is s aid to be of the
“Yang-Mills type”. Speciﬁc forms of the Lagrangian are L = ( −1/4)δIJF I
µνF J µν,
for which δǫL = 0 (Yang-Mills original theory [229]) or d3xL = Tr(AdA + (e/3)A3)
which is invariant only up to a non-vanishing surface term, δǫL =∂µkµ with kµ ⁄= 0
(Chern-Simons theory in 3 dimensions [80]).
We shall also consider “eﬀective Yang-Mills theories” for w hich the Lagrangian
contains all possible terms compatible with gauge invarian ce [119, 224] and thus
involves derivatives of arbitrarily high order.
In physical applications one usually assumes, of course, th at L is in addition
Lorentz or Poincar´ e invariant. The cohomological considerations actually go through
without this assumption.
The BRST diﬀerential acts in an enlarged space that contains not only the original
ﬁelds and the ghosts, but also sources for the BRST variation s of the ﬁelds and
the ghosts. These sources are denoted by A∗µ
I , ψ∗
i and C ∗
I respectively, and have
Grassmann parity opposite to the one of the corresponding ﬁe lds. They have been
introduced in order to control how the BRST symmetry gets ren ormalized [45, 46,
47, 231, 232]. They play a crucial role in the BV construction [28, 29, 30] where they
are known as the antiﬁelds; for this reason, they will be indi ﬀerently called antiﬁelds
or BRST sources here.
The BRST-diﬀerential decomposes into the sum of two diﬀeren tials
s =δ +γ (2.7)
with δ and γ acting as
Z δZ γZ
AI
µ 0 DµC I
ψi 0 −eC IT i
Ijψj
C I 0 1
2ef KJ
IC JC K
C ∗
I −DµA∗µ
I −eψ ∗
iT i
Ijψj ef J I
KC JC ∗
K
A∗µ
I Lµ
I ef J I
KC JA∗µ
K
ψ∗
i Li eC Iψ∗
jT j
Ii
(2.8)
where
DµC I = ∂µC I +ef J K
IAJ
µC K (2.9)
DµA∗µ
I = ∂µA∗µ
I −ef J I
KAJ
µA∗µ
K (2.10)
Lµ
I = δL
δAI
µ
, L i = (−)ǫi δL
δψ i . (2.11)
HereδL/δφ denotes the Euler-Lagrange derivative of L with respect to φ (taken from
the left), and ǫi is the Grassmann parity of ψi (ǫi = 0 for a boson, ǫi = 1 for a
fermion). The parity dependent sign in Li originates from the convention that δ is
deﬁned through Euler-Lagrange right-derivatives of L.
δ, γ (and thus s) are extended to the derivatives of the variables by the rule s
δ∂µ =∂µδ, γ∂µ =∂µγ. These rules imply δd +dδ =γd +dγ =sd +ds = 0, where d
is the exterior spacetime derivative d =dxµ∂µ, because dxµ is odd. Furthermore, δ,
γ, s and d act as left (anti-)derivations, e.g., δ(ab) = (δa)b + (−1)ǫaaδb, where ǫa is
the Grassmann parity of a.
The BRST diﬀerential is usually not presented in the above ma nner in the lit-
erature; we shall make contact with the more familiar formul ation in the appendix
2.A below. However, we point out already that on the ﬁelds AI
µ, ψi and the ghosts
C I,s reduces to γ and the BRST transformation takes the familiar form of a “gau ge
transformation in which the gauge parameters are replaced b y the ghosts” (for the
ﬁelds AI
µ andψi), combined with sC I = 1
2efKJ
IC JC K in order to achieve nilpotency.
The diﬀerential δ, known as the Koszul-Tate diﬀerential, acts non-trivially only on
the antiﬁelds. It turns out to play an equally important rˆ ol e in the formalism.
The decomposition (2.7) is related to the various gradings t hat one introduces in
the algebra generated by the ﬁelds, ghosts and antiﬁelds. Th e gradings are the pure
ghost number puregh, the antiﬁeld number antifd and the (total) ghost number gh.
They are not independent but related through
gh = puregh − antifd. (2.12)
The antiﬁeld number is also known as “antighost number”. The gradings of the basic
variables are given by
Z puregh(Z) antifd (Z) gh(Z)
AI
µ 0 0 0
ψi 0 0 0
C I 1 0 1
C ∗
I 0 2 −2
A∗µ
I 0 1 −1
ψ∗
i 0 1 −1
(2.13)
The BRST diﬀerential and the diﬀerentials δ andγ all increase the ghost number
by one unit. The diﬀerential δ does so by decreasing the antiﬁeld number by one unit
while leaving the pure ghost number unchanged, while γ does so by increasing the
pure ghost number by one unit while leaving the antiﬁeld numb er unchanged. Thus,
one has antifd(δ) = −1 and antifd (γ) = 0. The decomposition (2.7) corresponds to an
expansion of s according to the antiﬁeld number, s = ∑
k≥−1sk, with antifd (sk) = k,
s−1 = δ and s0 = γ. For Yang-Mills gauge models, the expansion stops at γ. For
generic gauge theories, in particular theories with open al gebras, there are higher-
order terms sk, k ≥ 1 (when the gauge algebra closes oﬀ-shell, s1,s 2,... vanish on
the ﬁelds, but not necessarily on the antiﬁelds).
