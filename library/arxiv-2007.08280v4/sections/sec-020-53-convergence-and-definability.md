---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-020-53-convergence-and-definability
section_title: "Convergence and definability"
section_number: 5.3
pages: 32-34
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
integration can be reformulated.
Lemma 5.10. Letf : An→ P1 be a rational function over k and let G⊂ Cn
be a closed semi-algebraic set such that f is regular and proper on G. Let ω
be a rational diﬀerential form on An over k. Let X⊂ Pn be the complement
of the polar loci of f andω, ¯X a good compactiﬁcation of X relative to f , see
Section 1.3. Let ¯G be the closure of G in the real oriented blow-up B ¯X(X)
EXPONENTIAL PERIODS AND O-MINIMALITY 33
of ¯X at the divisor at inﬁnity, see Remark 4.5, and G∞ = ¯G /integerdivideG. (The case
G∞ =∅ can occur.)
Thenf extends to a semi-algebraic C ∞-map ˜f :B ¯X(X)→ ˜P1 of compact
semi-algebraic C ∞-manifolds with corners with boundary, mapping G∞ to
∂˜P1. Moreover,
(1) (Naive exponential periods) f(G)⊂Sr,s for some r,s if and only if
˜f(G∞)⊂{ 1∞}.
(2) (Generalised naive exponential periods) f(G)⊂ B◦ if and only if
˜f(G∞)⊂∂B ◦.
Proof. By deﬁnition of X, we have ¯f −1(∞)⊂ ¯X /integerdivideX. By Lemma 4.4 we
get an induced C ∞-morphism of semi-algebraic manifolds with corners ˜f.
Let (gi)i≥1 be a sequence in G converging tog∈ ¯G. Assume g∈G∞. We
haveg∈∂B ¯X(X) because G⊂X an is closed. In particular, the image of g
in ¯X an is in the complement of X an.
We claim that ˜f(g) /∈ C. Assume ˜f(g)∈ C⊂ ˜P1. Note that lim ˜f(gi) =
˜f(g) by continuity. As f is proper, f(G)⊂ C is closed. All ˜f(gi) are in
f(G), hence so is ˜f(g). Let D⊂ C be a closed disk around ˜f(g). It is
compact, hence so is its preimage E := ˜f|−1
G (D)⊂G . There is N≥ 1 such
that ˜f(gi)∈ D for all i≥ N. Hence their preimages gi are in E. As E is
compact, the limit pointg is inE, in particular inG. This is a contradiction.
We have shown that ˜f(G∞)⊂∂˜P1.
In order to follow the proofs of (1) and (2), it may helpful to c onsult the
ﬁgure in Example 4.1. Note that f(G) = ˜f( ¯G). Hence (2) is obvious. For
(1) note that ¯Sr,s∩∂˜P1 ={1∞}. Hence f(G)⊂Sr,s implies ˜f(G∞)⊂{ 1∞}.
Conversely, consider a small open neighbourhoodU of 1∞ in ˜P1. It intersects
C inside some strip of the formSr,s. As ¯G is compact, so isG′ = ¯G/integerdivide˜f −1(U).
The image f(G′) is compact, so bounded in C. By enlarging r and s, we
ensure that both f(G′) and f(G)∩U are contained in the same strip. □
Lemma 5.11. Let f and G be as in the deﬁnition of a generalised naive
exponential period. Let ¯G be the compactiﬁcation of G as in Lemma 5.10
and G∞ = ¯G /integerdivideG. Let c be a rational function on An which is regular on G.
The extension of e−fc by 0 on G∞ yields a continuous function on ¯G.
Proof. Let (gi)i≥1 be a sequence in G converging to g∈G∞. Then
|e−f (gi)| = e−ℜ(f (gi))→ 0
because f(gi) tends to ˜f(g)∈∂B ◦. The function c has at worst a pole in g,
but the exponential factors decays faster than |c(gi)| grows. In total
lim
i→∞
|e−f (gi)c(gi)| = 0. □
Corollary 5.12. Assume that G,f,ω deﬁne a generalised naive exponential
period. Then ∫
G
e−fω
converges absolutely.
34 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
Proof. We apply Theorem 3.23 to ¯G⊂ B ¯X(X) as in Lemma 5.10. It is
compact. By Lemma 5.11, the C ∞-form e−fω onG extends to a continuous
form on ¯G. This is enough. □
Theorem 5.13. If a number α∈ C is a naive exponential period over k,
then its real and imaginary part are up to signs volumes of com pact subsets
S⊂ Rn deﬁnable in the o-minimal structure Rsin,exp = (R,<, 0, 1, +,·, sin|[0,1], exp)
with parameters from k0.
Proof. By Lemma 5.6, we may assume k =k0. We use the characterisation
of naive exponential periods given in parts (2) and (3) of Lem ma 5.7. Thus
α =
∫
Ge−fω with
ℜ(α) =
∫
G
(
cos(f2)e−f1ω1 + sin(f2)e−f1ω2
)
,
ℑ(α) =
∫
G
(
− sin(f2)e−f1ω1 + cos(f2)e−f1ω2
)
where G ⊂ Rn is closed and k-semi-algebraic of dimension d carrying a
pseudo-orientation,f1,f 2∈k(z1,...,z n) are regular and proper onG,f1(G)
is bounded from below, f2(G) is bounded, and ω1,ω 2∈ Ωd
k(z1,...,zn)/k regular
on G.
We want to apply Theorem 3.23. Again we apply it to the compact k0-
semi-algebraic C ∞-manifold with corners B ¯X(X) of Lemma 5.10 and the
closure ¯G of G in B ¯X(X). It is compact and a semi-algebraic subset of
B ¯X(X), hence deﬁnable in Rsin,exp. The forms ℜ(e−fω) and ℑ(e−fω) are
deﬁnable on G∞ because they vanish identically. Hence it remains to verify
the deﬁnability on the aﬃne G itself. The forms ω1 and ω2 are algebraic,
in particular deﬁnable. By assumption f2 is bounded on G, hence using
Remark 2.14 the function sin( f2) is deﬁnable in our o-minimal structure.
The same is true for cos(f2) because cos(f) = sin(f +π/2), andπ is deﬁnable
in the o-minimal structure Rsin,exp. □
Remark 5.14. The above argument does not work for generalised naive
exponential periods. It is essential that the imaginary par t of f is bounded
on G. However, we are going to show (see Theorem 12.4) that every g ener-
alised naive exponential period is actually a naive exponential period, hence
the consequence still applies.
Remark 5.15. In contrast to the case of ordinary periods, we do not expect
that all volumes of deﬁnable sets in this o-minimal structur e are naive expo-
nential periods. The above argument only produces very spec ial deﬁnable
sets: there is no need of nesting exp or sin|[0,1]. The Euler number e is deﬁn-
able (as exp(1)), hence also e e (as exp(e)). The number e is known to be an
exponential period (e.g.,
∫ 1
0 (es + 1) ds). However, we do not see an obvious
way to write e e as an exponential period. It would be very interesting to
give a characterisation of the deﬁnable sets whose volumes a re exponential
periods.
