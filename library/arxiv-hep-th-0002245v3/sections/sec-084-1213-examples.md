---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-084-1213-examples
section_title: "Examples"
section_number: 12.1.3
pages: 116-118
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
1. It should be noted that the gauge covariant form of a global symmetry is not
always its most familiar version. In order to make a global sy mmetry gauge
covariant, it may be necessary to add a trivial symmetry to it . We illustrate this
feature now for conformal transformations. Consider 4-dim ensional massless
scalar electrodynamics,
n = 4, L = − 1
4FµνF µν − 1
2 (Dµϕ)Dµ ¯ϕ
17To our knowledge, it is still an open problem whether in stand ard Yang-Mills theory character-
istic classes P (F ) with form-degree n can be trivial in Hchar(d, I). (The problem occurs only in the
space of forms with explict xµ -dependence.) In Section 13 of [23], we have claimed that the answer
is negative for a polynomial dependence on xµ . However, the proof of the assertion given there is
incorrect because the sl(n)-decomposition of the equations of motion used there does n ot yield pieces
which are all weakly zero separately. If the answer were posi tive (contrary to our expectations), it
would mean that non covariantizable currents could occur in standard Yang-Mills theory, contrary
to the claim in theorem 2 in [22].
where ϕ is a complex scalar ﬁeld, ¯ ϕ is the complex conjugate of ϕ, and
Fµν =∂µAν −∂νAµ , Dµϕ =∂µϕ + ieAµϕ , Dµ ¯ϕ =∂µ ¯ϕ − ieAµ ¯ϕ .
The action is invariant under the following inﬁnitesimal co nformal transforma-
tions
δconfAµ = ξν∂νAµ + (∂µξν)Aν ,
δconfϕ = ξν∂νϕ + 1
4 (∂νξν)ϕ ,
ξµ = aµ +ω[µν]xν +λxµ +bµxνxν − 2xµbνxν
where the aµ,ω[µν],λ andbµ are constant parameters of conformal transforma-
tions and xµ =ηµνxν. δconf is not gauge covariant. To make it gauge covariant
we add a trivial global symmetry to it, namely a special gauge transforma-
tion with “gauge parameter” ǫ = −ξνAν. This special gauge transformation
is δtrivialAµ = ∂µ(−ξνAν), δtrivialϕ = ieξνAνϕ. ˆδconf = δconf +δtrivial is gauge
covariant,
ˆδconfAµ =ξνFνµ , ˆδconfϕ =ξνDνϕ + 1
4 (∂νξν)ϕ .
Since ˆδconf and δconf diﬀer only by a special gauge transformation, they are
equivalent and yield the same variation of the Lagrangian,
ˆδconfL =δconfL =∂µ(ξµL −bµϕ ¯ϕ).
The Noether current corresponding to ˆδconf is gauge invariant,
jµ
inv(x, [F,ϕ, ¯ϕ]D) =
∑
Φ= Aν ,ϕ, ¯ϕ
(ˆδconfΦ) ∂L
∂(∂µΦ) −ξµL +bµϕ ¯ϕ .
2. We shall now illustrate the unusual situation in which a no ntrivial Noether
current contains a Chern-Simons term. As a ﬁrst example we co nsider 4-
dimensional Yang-Mills theory with gauge group SU (2) coupled nonminimally
to a real SU (2)-singlet scalar ﬁeld φ via the following Lagrangian,
n = 4, L = − 1
4F I
µνF µνJδIJ − 1
2 (∂µφ)∂µφ + 1
4φǫµνρσF I
µνF J
ρσδIJ
where
F I
µν =∂µAI
ν −∂νAI
µ +eǫ IJ KAJ
µAK
ν .
The action is invariant under constant shifts of φ,
δshiftφ = −1 , δ shiftAI
µ = 0 ⇒ δshiftL = −∂µqµ
CS(A,∂A ),
qµ
CS(A,∂A ) = ǫµνρσ (δIJAI
ν∂ρAJ
σ + 1
3eǫ IJ KAI
νAJ
ρAK
σ ).
δshift is obviously nontrivial and gauge covariant. The correspon ding Noether
current contains the Chern-Simons term qµ
CS(A,∂A ) and is otherwise gauge
invariant,
jµ =∂µφ +qµ
CS(A,∂A ) .
3. A variant of the previous example arises when one replaces the scalar ﬁeld by
the time coordinate x0,
n = 4, L = − 1
4F I
µνF µνJδIJ + 1
4x0ǫµνρσF I
µνF J
ρσδIJ
with F I
µν as in the previous example. This example breaks of course Lor entz
invariance and is given only for illustrative purposes. One can get rid of x0 by
integrating by parts the last term, at the price of introduci ng an undiﬀerentiated
Aµ. The action is therefore invariant under temporal translat ions,
δtimeAI
µ =F I
0µ ⇒ δtimeL =∂0L −∂µqµ
CS(A,∂A )
withqµ
CS(A,∂A ) as in the previous example. δtimeAI
µ =F I
0µ is already the gauge
covariant version of temporal translations (one has δtimeAI
µ =∂0AI
µ +δtrivialAI
µ
whereδtrivialAI
µ is a special gauge transformation with ǫI = −AI
0). Note that we
used δtimex0 = 0, i.e., we transformed only the ﬁelds. The conserved Noeth er
current corresponding to δtime is the component ν = 0 of the energy momentum
tensor Tν
µ. In the present case, it cannot be made fully gauge invariant but
contains the Chern-Simons term qµ
CS(A,∂A ),
T0
µ =F I
0ν
∂L
∂(∂µAIν) −δµ
0L +qµ
CS(A,∂A ).
